# Milestone 3 — Business Requirements and Database Logic  

### 20 Points

![Phase](https://img.shields.io/badge/Phase-Relational-blue)
![Database](https://img.shields.io/badge/Database-MySQL-blue)
![SQL](https://img.shields.io/badge/SQL-Advanced-important)
![Work](https://img.shields.io/badge/Work-Implementation-important)
![Work](https://img.shields.io/badge/Work-Team--Based-important)

---

## Purpose

The goal of this milestone is to apply your database design to real, meaningful business requirements that reflect the unique features of your project.

Up to this point, you have focused on structure: entities, relationships, normalization, and schema design.

In this milestone, you focus on behavior: what your database must do to enforce requirements, preserve integrity, automate logic, and support real use cases.

This is a major checkpoint in the course. From this point on, your database is no longer passive storage; it becomes an active system that enforces important parts of your application’s behavior.

---

## Terminology Note

In this milestone, you will begin from business requirements and then decide how those requirements should be enforced at the database level.

A business requirement describes something the system must support or guarantee.

A database rule or piece of database logic is the mechanism the database uses to help enforce that requirement.

For example:

- requirement: a user cannot register twice for the same event  
- database enforcement: a uniqueness constraint, trigger, or procedure  

This milestone is not just about writing isolated SQL logic. It is about identifying important requirements and deciding how the database should enforce them.

---

## Ownership and Evaluation

This milestone is team-based.

All requirements and implementations must be understood and owned by the team.

Each team member must:

- contribute to at least 3 business requirements to receive credit for this milestone.   
- implement the corresponding database logic for those requirements,  
- and be able to explain their work during in-class discussions.  

During in-class meetings, you may be asked to explain:

- why a requirement exists,  
- what problem it solves,  
- why the database should enforce it,  
- and how it is implemented.  

Even correctly working SQL will not receive full credit if it cannot be explained.

Ownership and participation are required for all team members.

---

## Two-Phase Structure

Milestone 3 has two distinct phases.

---

### Phase 1 — Business Requirements Definition (Design Checkpoint)

In this phase, your team defines the business requirements your database must support or enforce.

You must create a file named: `business_requirements.md`

This file must contain at least 15 business requirements that:

- are directly tied to the unique features of your project,  
- are non-trivial and meaningful,  
- and require thoughtful database-level support, enforcement, or automation.  

#### Structure Requirements

The team must create at least 15 business requirements. 

These must:

- be tightly coupled to your schema,  
- be enforceable and implemented in Phase 2 using SQL logic with stored SQL components covered during class 
lectures. Note that requirements implemented with SQL components not covered in class will not count for credit.

---

#### Per-Requirement Specification

Each business requirement must include:

- **Owner**: The team member responsible for this requirement  
- **Purpose**: What problem does this requirement solve?  
- **Description**: What must the system guarantee, support, or prevent?  
- **Rules**: Describe all the rules that will be implemented to complete this requirement
- **Schema Reference**: Specific tables, attributes, or relationships involved  
- **Database Role**: What part of this requirement should be enforced by the database?  
- **Enforcement Type**: Triggers, procedures, functions, views, events, or not enforced in database  
- **Challenges**: Why is this requirement non-trivial?  
- **Assumptions**: Any constraints or assumptions being made  
- **Planned Approach**: High-level description of how it will be implemented (no SQL yet)  
- **Counterexample**: An example of data or behavior that would violate this requirement  

---

This file will be reviewed and discussed with the instructor during a team meeting.

Only approved requirements may be implemented in Phase 2.

This phase exists to prevent wasted work and to ensure your database logic is meaningful before implementation.

---

> ### Example Business Requirement
>
> #### Requirement 4 — Prevent Double Booking of a Room Reservation
>
> - **Owner:** Jose Ortiz  
>
> - **Purpose:**  
>   Prevent multiple users from reserving the same room during overlapping time periods.
>
> - **Description:**  
>   The system must guarantee that a room cannot have two active reservations that overlap in time.
>
> - **Rules:**  
>   - A reservation cannot overlap with another reservation for the same room  
>   - Cancelled reservations should not block future reservations  
>   - Reservations must have a valid start and end datetime  
>   - End datetime must be greater than start datetime  
>
> - **Schema Reference:**  
>   - `rooms(room_id, room_number)`  
>   - `reservations(reservation_id, room_id, user_id, start_time, end_time, status)`  
>   - Relationship: `rooms.room_id -> reservations.room_id`
>
> - **Database Role:**  
>   The database must validate that overlapping reservations do not exist before a new reservation is inserted or updated.
>
> - **Enforcement Type:**  
>   Trigger + Stored Procedure
>
> - **Challenges:**  
>   Detecting overlapping date ranges is non-trivial because reservations may partially overlap in different ways. Updates must also be validated, not only inserts.
>
> - **Assumptions:**  
>   - Reservations are stored in the same timezone  
>   - Only reservations with status `ACTIVE` should be checked  
>   - Reservation timestamps are accurate and validated by the application  
>
> - **Planned Approach:**  
>   A stored procedure will validate whether overlapping reservations already exist for the requested room and time range. A trigger will call this validation before inserts or updates occur.
>
> - **Counterexample:**  
>   Room 101 already has an ACTIVE reservation from `2026-06-01 10:00` to `2026-06-01 12:00`, and another user attempts to reserve the same room from `2026-06-01 11:00` to `2026-06-01 13:00`.

### Phase 2 — Implementation and Justification

Once your requirements are approved, your team will implement the database logic needed to support or enforce them.

You must submit:

- `m3.pdf`  
  A document containing:
  - the final, approved list of business requirements,  
  - a justification for each requirement,  
  - explanation of what is enforced at the database level,  
  - and how it connects to your schema and earlier milestones.  

- `business_requirements.sql`  
  A SQL file implementing all approved database requirements.  

Each implementation must clearly correspond to a requirement defined in Phase 1. Each requirement must 
be implemented only by the student who originally defined it in phase 1 of this milestone. Implementing requirements 
created by other team members will not count for credit in this milestone. Every team 
member is responsible for implementing their own requirements; this policy is non-negotiable 
for receiving credit.

Implementations of non-approved or unreviewed requirements will not be considered for credit.

---

Your implementations may use any combination of:
- triggers,  
- stored procedures,  
- functions,  
- views,  
- scheduled events  

You are expected to use advanced SQL features learned in class appropriately and consistently. Implementations using SQL 
components that were not covered in class will not receive credit for this milestone.

---

## Implementation Expectations

Your requirements and implementations should demonstrate:

- meaningful real-world database behavior,  
- enforcement of constraints and integrity,  
- support for project-specific use cases,  
- thoughtful use of advanced SQL,  
- and clear alignment with your schema.  

There is no single correct implementation, but there must be a clear rationale behind your choices.

---

```sql
-- =========================================================
-- Example Phase 2 Implementation
-- Requirement 4:
-- Prevent Double Booking of a Room Reservation
-- =========================================================

DELIMITER //

CREATE PROCEDURE validate_room_reservation(
    IN p_room_id INT,
    IN p_start_time DATETIME,
    IN p_end_time DATETIME,
    IN p_status VARCHAR(20),
    IN p_reservation_id INT
)
BEGIN

    -- Validate reservation time range
    IF p_end_time <= p_start_time THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Reservation end time must be greater than start time';
    END IF;

    -- Check overlapping ACTIVE reservations
    IF p_status = 'ACTIVE' THEN

        IF EXISTS (
            SELECT 1
            FROM reservations
            WHERE room_id = p_room_id
              AND status = 'ACTIVE'
              AND (
                    p_reservation_id IS NULL
                    OR reservation_id <> p_reservation_id
                  )
              AND p_start_time < end_time
              AND p_end_time > start_time
        ) THEN

            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Room is already reserved during this time period';

        END IF;

    END IF;

END//

CREATE TRIGGER before_reservation_insert
BEFORE INSERT ON reservations
FOR EACH ROW
BEGIN

    CALL validate_room_reservation(
        NEW.room_id,
        NEW.start_time,
        NEW.end_time,
        NEW.status,
        NULL
    );

END//

CREATE TRIGGER before_reservation_update
BEFORE UPDATE ON reservations
FOR EACH ROW
BEGIN

    CALL validate_room_reservation(
        NEW.room_id,
        NEW.start_time,
        NEW.end_time,
        NEW.status,
        NEW.reservation_id
    );

END//

DELIMITER ;
```

## Files to Submit

This milestone requires four files:

- `business_requirements.md` — Phase 1 design and approval  
- `m3.pdf` — Final approved requirements and justifications  
- `business_requirements.sql` — SQL implementation  
- `contributions.md` — Detailed list of contributions from all team members

---

## Grading Overview (20 Points)

Milestone 3 is graded holistically.

Evaluation focuses on:

- quality and depth of business requirements,  
- alignment with the project’s schema and features,  
- correctness and robustness of SQL implementations,  
- appropriate use of advanced SQL concepts,  
- clear mapping between requirements and implementations,  
- all business requirements are correctly implemented and working as expected without errors
- and demonstrated ownership during in-class discussions.  

Feature count is less important than correctness, depth, and understanding.

---

## Submission Guidelines

All submissions must be made through this repository.

- All required files must be present  
- Missing or incomplete files will result in a non-satisfactory grade in this milestone  

---

## Commit and Review Policy

For grading purposes, only work merged into the default branch through a pull request approved by the team lead will be considered.

Commits pushed directly to default branch, or merged without approval, will not be counted.

Approval confirms visibility, not correctness.

---

## Final Notes

This milestone represents the transition from schema design to database behavior.

Strong work demonstrates that your database enforces meaningful requirements derived from your system.

Weak or superficial requirements will make later milestones significantly harder.

Approach this milestone carefully; define requirements precisely, implement them thoughtfully, and be ready to defend every decision.

