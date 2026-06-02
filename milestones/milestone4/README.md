# Milestone 4 — ORM and Service Layer Implementation

### 15 Points

![Phase](https://img.shields.io/badge/Phase-Backend%20Core%20Implementation-blue)
![Tool](https://img.shields.io/badge/Tool-ORM%20and%20Service%20Layer-brown)
![Language](https://img.shields.io/badge/Language-Python-green)
![Database](https://img.shields.io/badge/Database-MySQL-blue)
![Work](https://img.shields.io/badge/Work-Team--Based-red)

---

## Purpose

The goal of this milestone is to design and implement the backend core of your project using three coordinated layers: an ORM layer, domain models, and services.

You are not building a full general-purpose ORM such as SQLAlchemy. Instead, you will build a narrow ORM and service architecture tailored to your own database and application requirements. This architecture should encapsulate SQL access, expose clean service methods, and allow another developer to interact with your system without writing raw SQL directly.

This milestone brings together your schema design, normalization decisions, approved business rules, and application-level abstractions into a cohesive backend architecture similar to what real software teams build when multiple interfaces or applications need to interact with the same database through a stable internal API.

This milestone is also the foundation for Milestone 5. In Milestone 5, you will expand this backend core by adding a CLI layer on top of the services you build here.

---

## Why This Matters

In real software systems, applications usually do not interact with the database by writing raw SQL everywhere in the codebase. Instead, teams separate responsibilities across layers so the system is easier to maintain, test, and extend.

For this milestone, your project must be organized into three main layers:

### ORM Layer

The ORM layer is responsible for translating database tables and relationships into Python objects and ORM abstractions. It is the internal engine that maps classes to tables, fields to columns, and records to objects.

This layer is also responsible for database interaction, persistence behavior, metadata handling, and any query abstractions your design supports.

### Models Layer

Models represent the core entities of your system, such as users, teams, projects, tasks, reservations, products, or any other concepts relevant to your application.

Models define structure, keys, and relationships using your ORM abstractions. They should not contain raw SQL.

### Services Layer

Services contain business logic and orchestrate interactions between models. This is the public backend API of your project.

The services layer is what another developer, application, or interface would use to interact with the system. In Milestone 5, your CLI will call these services rather than interacting with the ORM or database directly.

---

## Ownership and Evaluation

This is a team-based milestone.

All code submitted must be fully understood and owned by the team members who contributed to it. During in-class team meetings, you will be asked to explain:

- how your ORM maps classes to tables,
- how your models define fields and relationships,
- how service methods coordinate application logic,
- how persistence works safely,
- and how your overall architecture separates concerns.

Even perfectly working code will not receive credit if you cannot explain how it works and why it was designed that way. Understanding and ownership matter more than output.

---

## Language Requirement

This milestone must be implemented in Python.

Python is used because it allows clear discussion of ORM concepts, object-oriented design, and service-layer architecture, and it matches the examples discussed in class. You are not expected to be a Python expert, but you are expected to learn what you need and apply it thoughtfully.

---

## Expected Project Structure

Your implementation must include a clear separation between:

- internal ORM components,
- domain models,
- and the services layer.

# Add the project structure snippet here.

You may add additional files if they help clarify your design, but the structure above must be clearly reflected in your submission.

---

## File Responsibilities

### `app/orm/base.py`

Contains the core ORM behavior shared by all mapped models.

Typical responsibilities may include:

- model registration,
- table metadata access,
- insert, update, delete, and retrieval behavior,
- object persistence,
- and any identity tracking logic your design supports.

### `app/orm/columns.py`

Defines your column abstraction and field metadata.

Typical responsibilities may include:

- column definitions,
- primary key and foreign key metadata,
- nullability,
- uniqueness,
- default values,
- and SQL type mapping support.

### `app/orm/datatypes.py`

Defines how Python-level values and ORM field types map to SQL types and constraints.

Typical responsibilities may include:

- supported data types,
- validation rules,
- serialization or formatting behavior,
- and internal type metadata.

### `app/orm/relations.py`

Defines relationship abstractions between models.

Typical responsibilities may include:

- one-to-one,
- one-to-many,
- many-to-one,
- backreferences,
- lazy loading 

### `app/orm/connection.py`

Handles the database connection and low-level execution concerns.

Typical responsibilities may include:

- opening a db connection,
- creating cursors,
- committing or rolling back transactions when appropriate,
- and safely executing generated SQL.

### `app/orm/query.py`

This file is optional in spirit, but included in the structure because it is a strong design choice if your team supports more flexible query composition.

Its purpose is not to store a list of raw SQL strings. Its purpose is to support dynamic query construction if your ORM goes beyond simple fixed operations such as `get()`, `save()`, and `delete()`.

A team may choose to keep query behavior directly inside `base.py` for a simpler implementation. If `query.py` is used, it should support query abstraction cleanly rather than serving as a raw SQL dump.

### `app/orm/migrations.py` `Extra Credit`

Implements basic migration or schema-generation support.

At a minimum, a strong extra credit implementation could detect models and create corresponding tables automatically from model definitions.

This does not need to be a complete migration framework.

### `app/models/`

Contains the domain models that map directly to your project tables.

Each model should:

- represent one database table,
- define fields and keys,
- declare relationships using your ORM abstractions,
- inherit from your ORM base class,
- and avoid raw SQL completely.

Each major tables from your database should be represented by a model. 

### `app/services/`

Contains the public backend API of your project.

Service files should:

- expose meaningful business operations,
- coordinate multiple models when needed,
- hide persistence details from the caller,
- and avoid raw SQL.

This layer should be the primary interface used by future application code and by your Milestone 5 CLI.

### `tests/`

Contains scripts or tests used to validate ORM behavior, model behavior, and service behavior.

Your tests should demonstrate that the backend core actually works end to end.

---

## ORM Layer Expectations

Your ORM does not need to replicate SQLAlchemy. This is not the goal.

Your ORM should be designed to support your own project in a clean and coherent way.

At a minimum, your ORM design should support the following ideas in some form:

- model-to-table mapping,
- field and column abstraction,
- object persistence,
- retrieval of records,
- updates and deletes,
- and enough relationship support to model your application properly.

A stronger implementation may also support:

- reusable metadata inspection,
- identity tracking,
- dynamic table creation,
- simple query composition,
- and basic relation loading.

# Add your illustrative ORM snippet here.
# Example ideas: a Base class, a Column abstraction, or a simple model definition using your ORM.

---

## Models Layer

You must provide model files inside `app/models/` defining classes that represent your database tables.

Requirements:

- Each model maps to one table.
- Models define fields, keys, and relationships.
- Models inherit from your ORM base class.
- Models must not contain raw SQL.
- Your model design must align with your schema from previous milestones.

Your ORM should support table creation or table interpretation based on model definitions, depending on your design.

# Add your illustrative models snippet here.
# Example ideas: User, Project, Task, Order, Reservation, or other entities from your own system.

---

## Services Layer

You must implement service files inside `app/services/` that expose the public backend interface of your project.

This is the layer intended for developers or other interfaces to use. All meaningful application operations should go through service methods.

Service methods should represent domain actions, not just raw CRUD wrappers.

Examples of good service ideas include:

- create, delete, and update a user,
- assign a user to a team,
- create, delete, and update a project,
- add a task to a project,
- enroll a student,
- place an order,
- reserve a room,
- or approve an application.

No raw SQL should appear in your service methods.

The goal is that a user of your backend does not need to understand SQL or database structure in order to interact with the system safely.

# Add your illustrative services snippet here.
# Example ideas: create_user(...), assign_user_to_team(...), create_project(...), get_project_tasks(...), etc.

---

## Testing Expectations

You must test your models and services using your own test scripts or test files based on your ORM implementation.

Your tests should demonstrate:

- table creation or model registration behavior,
- inserting and updating records,
- querying data through ORM methods,
- relationship behavior,
- and service-layer usage.

Tests do not need to be advanced formal unit tests, but they must be clear, meaningful, and free of errors.

The structure below is provided as a reference. File names inside the `models/` and `services/` directories are 
examples and will vary depending on your project.

```text
orm_template/
├── app/
│   ├── orm/
│   │   ├── __init__.py
│   │   ├── base.py
│   │   ├── columns.py
│   │   ├── datatypes.py
│   │   ├── relations.py
│   │   ├── connection.py
│   │   ├── query.py           # optional
│   │   └── migrations.py      # extra credit
│   │
│   ├── models/
│   │   ├── __init__.py
│   │   ├── user.py
│   │   ├── team.py
│   │   ├── project.py
│   │   └── task.py
│   │
│   ├── services/
│   │   ├── __init__.py
│   │   ├── user_service.py
│   │   ├── team_service.py
│   │   ├── project_service.py
│   │   └── task_service.py
│   │
│   └── config.py
│
├── tests/
│   ├── __init__.py
│   ├── test_orm.py
│   ├── test_models.py
│   └── test_services.py
│
├── README.md
├── requirements.txt
└── .gitignore
```

In class, we will implement parts of this architecture as demonstrations. You may reuse and adapt that code as a 
foundation for your own project.

---

## Grading Overview (15 Points)

This milestone is graded holistically, with primary emphasis on database correctness and alignment with your previous milestones.

Evaluation focuses on:

- Correctness and integrity of database interactions, including proper handling of inserts, updates, deletes, and retrieval based on your schema,
- Alignment between your relational schema from Milestone 2 and your ORM and model design,
- Proper enforcement and reflection of constraints such as primary keys, foreign keys, and relationships,
- Correctness and clarity of how relationships are implemented and accessed through your ORM and models,
- Quality and coherence of the ORM design as a layer that accurately represents your database structure,
- Appropriate separation between ORM, models, and services, ensuring that SQL is fully encapsulated,
- Quality of service methods as a database-facing API that reflects real use cases and business requirements, and 
  demonstrated ownership and understanding during in-class discussions.

Feature count is less important than correctness, consistency with your database design, and your ability to explain 
how your system enforces and uses that design.

---

## Submission Guidelines

This milestone follows the same two-version submission model used in previous milestones.

All work must be committed to your team repository under the `milestone4/` directory.

---

## Version 1 — ORM and Architecture Review

Version 1 is a design and implementation checkpoint.

By the Version 1 deadline, your repository must include:

- the internal ORM structure,
- working or partially working ORM files,
- model definitions or model design progress,
- and initial service-layer design showing how business operations will be exposed.

During in-class team meetings, we will review:

- your ORM architecture,
- how models are mapped and registered,
- how relationships are handled,
- how persistence is designed,
- and how the services layer is intended to be used.

This version is not graded, but feedback given here is expected to be incorporated into Version 2.

---

## Version 2 — Final ORM, Models, and Services Submission

Version 2 is the final graded submission.

By the Version 2 deadline, your repository must include:

- all required ORM implementation files,
- all required model files,
- all required service files,
- any test scripts used to validate functionality,
- and a `contributions.md` file describing individual contributions.

At this stage, your backend core must be functional end to end.

For grading purposes, evaluation will focus primarily on:

- the ORM design,
- the quality of the orm layer,
- the quality of the model layer
- the quality of the service layer,
- and whether the system works coherently as a backend foundation for Milestone 5.

---

## General Rules

- All required files must be present in the repository at the time of grading.
- You may organize supporting files as needed, as long as the structure is clear and imports resolve correctly.
- You may author documentation or notes in any format, but code must run as committed.


Incomplete repositories, missing required files, or non-functional imports will result in a non-passing evaluation for this milestone.

---

## Commit and Review Policy

For grading purposes, only work merged into the default branch would be graded.

Additionally, all versions of this milestone must include a clear contributions.md file listing the detailed 
contributions from every team member to the work of this milestone.

---

## Looking Ahead to Milestone 5

Milestone 4 is the backend core of your system. 

In Milestone 5, you will build a CLI layer on top of the services implemented here. That means your current design should already prepare for that next step.

A good Milestone 4 design should make it easy for a CLI to call service methods without needing direct access to SQL or low-level ORM internals.

This is one of the reasons why strong separation of concerns matters so much in this milestone.

---

## Final Notes

This milestone is intentionally challenging.

If done well, you will understand not just how ORMs are used, but how they are designed, how service layers for database architectures organize 
application logic, and how real backend systems are structured internally.

Approach this milestone the way engineers approach internal tooling: design carefully, implement deliberately, and be ready to defend every decision.

