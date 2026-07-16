# Requirement 1: No Duplicate Uploads From the Same User

**Owner:** Kashif Zada

**Purpose:**

Right now nothing stops a user from uploading the same thing twice, which just clutters up the catalog and makes checkout history confusing.

**Description:**

A user shouldn't be able to have two media volumes with basically the same title. This is per-user, not global; two different people can upload something with the same name, that's fine.

**Rules:**

- Only checks within the same user (same `FK_MEDIAVOLUMES_USER_ACCOUNT_ID`), not across the whole table
- Compare titles ignoring case and extra spaces (so "Intro to Jazz" and "intro to jazz " count as the same)
- Needs to apply on both insert and on update (someone could rename a title into a duplicate)

**Schema Reference:**

- MediaVolumes(media_volume_id, `FK_MEDIAVOLUMES_USER_ACCOUNT_ID`, media_title)
- UserAccounts.user_account_id → MediaVolumes.`FK_MEDIAVOLUMES_USER_ACCOUNT_ID`

**Database Role:**

Before insert/update on MediaVolumes, check if that same user already has a volume with a matching title (after cleaning it up) and block it if so.

**Enforcement Type:** Trigger + Stored Procedure

**Challenges:**

A regular UNIQUE constraint won't work here since we need case-insensitive/trimmed comparison, that has to be done in logic. Also for updates we have to make sure we're not comparing a row against itself, or every update would fail.

**Assumptions:**

`media_title` is required (not null). Assuming people won't intentionally reupload the same title for something actually different.

**Planned Approach:**

Stored procedure checks MediaVolumes for the same `FK_MEDIAVOLUMES_USER_ACCOUNT_ID` + `LOWER(TRIM(media_title))` match, skipping the row being updated. Trigger calls it on BEFORE INSERT and BEFORE UPDATE.

**Counterexample:**

User 501 has a volume called "Intro to Jazz." Same user tries to upload "Intro To Jazz " — should get blocked.

---

# Requirement 2: Can't Save a Media Volume Without a Type and Classification

**Owner:** Kashif Zada

**Purpose:**

If a volume doesn't have a media type or classification, it basically doesn't work with search/browsing or the Dewey system, so it shouldn't be allowed to exist in a usable state.

**Description:**

A row in MediaVolumes can't be inserted or updated into a "finished" state unless it actually has a valid media type and decimal classification filled in.

**Rules:**

- `FK_MEDIAVOLUMES_MEDIA_TYPE_ID` must not be null and must point to a real row in MediaType
- `FK_MEDIAVOLUMES_DECIMAL_ID` must not be null and must point to a real row in MediaVolumeSystemDecimals
- Both checks run on insert and on update, directly against the MediaVolumes row itself

**Schema Reference:**

- MediaVolumes(media_volume_id, `FK_MEDIAVOLUMES_MEDIA_TYPE_ID`, `FK_MEDIAVOLUMES_DECIMAL_ID`)
- MediaType(media_type_id)
- MediaVolumeSystemDecimals(decimal_id)

**Database Role:**

FKs already stop bad IDs (references to rows that don't exist), but the database still needs logic to catch nulls — someone could leave classification blank and the FK constraint alone wouldn't stop that.

**Enforcement Type:** Trigger + Stored Procedure (on top of the existing FKs)

**Challenges:**

This means MediaVolumes can't support a true "draft" state where classification gets filled in later — the check happens right at insert/update time on the volume itself. Worth bringing up at the team meeting whether that tradeoff is acceptable.

**Assumptions:**

Every media volume is expected to have its type and classification decided before it's saved to MediaVolumes — there's no separate "draft" mechanism. Assuming MediaType and MediaVolumeSystemDecimals are already populated with real options.

**Planned Approach:**

A stored procedure checks that `FK_MEDIAVOLUMES_MEDIA_TYPE_ID` and `FK_MEDIAVOLUMES_DECIMAL_ID` are both non-null. A BEFORE INSERT and BEFORE UPDATE trigger on MediaVolumes calls this procedure and rejects the operation if either field is null.

**Counterexample:**

Someone tries to insert a new MediaVolumes row with `FK_MEDIAVOLUMES_DECIMAL_ID` = NULL — should get rejected immediately, not allowed to sit as an incomplete row.

---

# Requirement 3: Auto-Assign a Default Classification on Upload

**Owner:** Kashif Zada

**Purpose:**

Saves people the hassle of manually picking a decimal classification every time — just give it a reasonable default based on media type.

**Description:**

When someone uploads a new media volume and picks a media type but leaves the decimal classification blank, the system should try to fill in a default classification for them automatically.

**Rules:**

- If they already gave a `FK_MEDIAVOLUMES_DECIMAL_ID`, don't touch it
- If it's null, look up a default based on `FK_MEDIAVOLUMES_MEDIA_TYPE_ID`
- If there's no default set up for that type, the media volume will not receive an automatic classification. The validation described in Requirement 2 will determine whether the upload can proceed.

**Schema Reference:**

- MediaVolumes(`FK_MEDIAVOLUMES_MEDIA_TYPE_ID`, `FK_MEDIAVOLUMES_DECIMAL_ID`)
- MediaVolumeSystemDecimals(decimal_id, topic, `FK_MEDIAVOLUMESYSTEMDECIMALS_CLASS_ID`)
- MediaVolumeSystemClasses(class_id)

**Database Role:**

Auto-fill `FK_MEDIAVOLUMES_DECIMAL_ID` at insert time when we can, based on some mapping between media type and a default classification.

**Enforcement Type:** Trigger + Function

**Challenges:**

Media type doesn't map cleanly to one classification (like "Audiobook" could really be a bunch of different genres), so this is a simplified default, not a real solution. Also there's no mapping table for this yet in our schema, we'd have to add one. Need to be careful this doesn't just silently misclassify stuff that actually needed a person to look at it. Also has to run before Requirement 2's null-check trigger, or Requirement 2 could reject a row Requirement 3 would've auto-filled.

**Assumptions:**

We'll need to create a new mapping table (media_type_id → default decimal_id) since it doesn't exist right now. Auto-assigned classifications can get fixed later by a librarian if they're wrong.

**Planned Approach:**

Function `get_default_decimal_for_type(media_type_id)` that pulls from the new mapping table. BEFORE INSERT trigger on MediaVolumes calls it only when `NEW.FK_MEDIAVOLUMES_DECIMAL_ID` IS NULL, sets it to whatever the function returns (or leaving it null if there's no mapping).

**Counterexample:**

Someone uploads an audiobook without a decimal classification — should get the default audiobook classification instead of staying unclassified.