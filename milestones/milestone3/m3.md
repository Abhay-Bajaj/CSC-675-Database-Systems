Requirement 1 \- Prevent duplicate active checkouts of the same media volume

Owner:  
Jared

Purpose:  
The purpose of the requirement is to prevent a user from holding more than one active checkout of the same media volume at the same time

Description:  
The system must guarantee that a user can have at most one checkout record for a single media volume. A media volume should

Rules: 

- A user account cannot have two checkouts with the status Active for the same media volume  
- Checkouts with status Returned or Cancelled do not block a new checkout of the same media volume  
- Every checkout must have a due\_date that is larger than the the date of checkout\_timestamp  
- A checkout must reference a user account and media volume that exists 

Schema Reference:

- MediaVolumeCheckouts(checkout\_id, checkout\_timestamp, due\_date, late\_fee, checkout\_status, MEDIAVOLUMECHECKOUTS\_USER\_ACCOUNT\_ID, MEDIAVOLUMECHECKOUTS\_MEDIA\_VOLUME\_ID)  
- UserAccounts(user\_account\_id)  
- MediaVolumes(media\_volume\_id)

Relationships:

- UserAccounts.user\_account\_id \-\> MediaVolumeCheckouts.MEDIAVOLUMECHECKOUTS\_USERACCOUNT\_ID  
- MediaVolumes.media\_volume\_id \-\> MediaVolumeCheckouts.MEDIAVOLUMECHECKOUTS\_MEDIA\_VOLUME\_ID

Enforcement Type:

- Trigger and Stored Procedure

Challenges:

- Duplicate check will look only at ACTIVE rows so a unique constraint will not solve it since a user can check the same media volume over their life

Assumptions:

- Timestamps are stored in one timezone  
- The application sets the checkout\_timestamp at insert time  
- OVERDUE is treated as held by the user

Planned Approach:  
We need to check who is checking it out, what media volume they are checking out, the status they are trying to set, the due date, and the checkout time stamp. Then we check is the due date after the checkout data and does the user already have an ACTIVE or OVERDUE checkout for this media volume

Counter Example:

- A user checks out a volume, status is ACTIVE. They checked it out July 1st, due July 15th  
- On July 3rd, a new row is inserted, the same user and same media volume gets marked ACTIVE

Requirement 2 \- Automatically flag overdue checkouts and notify the user

Owner:   
Jared

Purpose:  
Ensure overdue checkouts are checked and make sure the system acts on it

Description:  
The system must automatically detect checkouts whose due date has passed and mark them OVERDUE, and then apply a late fee and create a notification informing the user that the media volume is overdue

Rules:

- Any checkout with the status ACTIVE and whose due\_date is earlier than the current state must have the status changed to OVERDUE  
- When a checkout become OVERDUE, a late fee is applied  
- The overdue check must run on a fixed schedule

Schema Reference:

- MediaVolumeCheckouts(checkout\_id, due\_date, late\_fee. checkout\_status)  
- MediaCheckoutNotifications(notification\_num, notification\_date, notification\_mesage, notification\_status, record\_timestamp, FK\_MEDIACHECKOUTNOTFICATIONS\_CHECKOUT\_ID)

Relationship:

- MediaVolumeCheckouts.checkout\_id \-\> MediaCheckoutNotifications.FK\_MEDIACHECKOUTNOTIFICATIONS\_CHECKOUT\_ID

Database Roles:

Enforcement Type:   
Scheduled Event and Stored Procedure

Challenges:  
This requirement handles two tables so a checkout must never be flagged OVERDUE without a notification being sent to the user

Assumptions:

- The late fee is flat  
- Notification\_status starts on UNREAD  
- Overdue means due\_date \< CURRENT\_DATE

Planned Approach:  
Once a day, a procedure runs that checks overdue media volumes. It looks for every checkout that is ACTIVE but whose date has already passed. When it finds one, it flips that status to overdue and set the late fee, and adds a new notification row telling the user the item is overdue

Conterexample:

- A checkout was due June 20th  
- It's not July 5th, two weeks late, but the status says ACTIVE  
- No late fee has been charged, and the user never told their item is overdue

Requirement 3 \- Enforce valid reviews per user for media volumes

Owner:  
Jared

Purpose:  
The purpose is to allow only those who have made a checkout to a media volume to leave a review in order to protect the integrity of the media rating system

Description:  
The system must guarantee that each user account can submit at most one review for each media volume and that each rating falls within the rating scale

Rules:

- A user account may have at most one review row per media volume  
- Rating\_number is an integer between 1 and 5  
- A review may be inserted if the reviewing user account has at least one row in MediaVolumeCheckouts

SchemaReference:

- MediaVolumeReviews(review\_id, rating\_number, review\_text, review\_timestamp, FK\_MEDIAVOLUMEREIVEWS\_USER\_ACCOUNT\_ID, FK\_MEDIAVOLUMEREVIEWS\_MEDIA\_VOLUME\_ID)  
- MediaVolumeCheckouts(MEDIAVOLUMECHECKOUTS\_USER\_ACCOUNT\_ID, FK\_MEDIAVOLUMEREVIEWS\_MEDIA\_VOLUME\_ID)

Relationships:

- UserAccounts.user\_account\_id \-\> MediaVoluemReviews.FK\_MEDIAVOLUMEREVIEWS\_USER\_ACCOUNT\_ID  
- MediaVolumes.media\_volume\_id \-\> MediaVolumeReviews.FK\_MEDIAVOLUMEREVIEWS\_MEDIA\_VOLUME\_ID

Database Role:

Enforcement Type:  
Trigger and Stored Procedure

Challenges:  
In this requirement, it must check 3 different parts, the range check, duplicate check (does another row have the same user and media volume), and if the user checked out the item

Assumptions:

- The rating scale is from 1-5  
- Reviews are edited in place and not deleted or recreated  
- The applications puts review\_timestamp at the interest time  
- Any checkout status, allows a user to leave a review, if they have borrowed the item at some point

Planned Approach:  
We check who’s writing the review, what they are reviewing, the rating they are giving, and only if it is an edit to an existing review. Then we check if the rating is between 1 and 5, if the user already has a review for the media volume, and if the user has a checkout record at all for the media volume.

Counterexample:

- A user never checked out a certain volume  
- They insert a review for it anyway, with a rating of 8