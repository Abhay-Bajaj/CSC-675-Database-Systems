# Milestone 5 — CLI Implementation 

### 10 Points

![Phase](https://img.shields.io/badge/Phase-System%20Integration-blue)
![Focus](https://img.shields.io/badge/Focus-CLI%20and%20End--to--End%20Usage-important)
![Work](https://img.shields.io/badge/Work-Team--Based-important)

---

## Purpose

The goal of this milestone is to **transform your database system into a usable application** by building a Command Line Interface (CLI) on top of your services layer, and to **present and defend your system**.

In Milestone 4, you built the backend core of your system:

- ORM layer  
- models  
- services  

In this milestone, you will complete the system by adding a CLI that allows users to interact with your database through your service layer.

This milestone directly connects to the core objectives of the course:

- designing a correct and normalized relational schema  
- enforcing constraints and relationships  
- implementing consistent and safe database operations  
- and exposing the database through a structured interface  

Your CLI is not just an interface; it is the final validation that your database design, constraints, and relationships work correctly in real usage scenarios.

---

## What You Are Building

You are building a CLI application that sits on top of your services layer and interacts with your database system.

The CLI is not allowed to:

- write raw SQL  
- bypass the service layer  
- directly manipulate database connections  

Instead, the CLI must call your service methods to perform all operations.

The architectural flow must be:

CLI → Services → Models/ORM → Database

This ensures that all database interactions respect the structure, constraints, and relationships defined in your schema.

---

## Why This Matters

A database system is not complete until it can be used in a consistent and controlled way.

In previous milestones, you:

- designed your schema based on requirements  
- normalized your data to ensure consistency  
- implemented the schema using SQL and transactions  
- built an ORM and service layer to encapsulate database access  

In this milestone, you demonstrate that your database:

- correctly enforces relationships and constraints during real operations  
- supports meaningful queries and workflows  
- behaves consistently when accessed through an application layer  

This is the final step in connecting database theory with practical system design.

---

## CLI Requirements

Your CLI must provide a clear way to interact with your system through meaningful database operations.

At a minimum, your CLI must include:

- a main entry point  
- multiple commands grouped by functionality  
- integration with your service layer  
- support for at least 3 to 5 meaningful workflows  

Examples of workflows:

- create a user or entity  
- create and relate records across tables  
- retrieve data using relationships  
- update records while preserving constraints  
- delete records safely  

Each workflow should reflect real database usage and demonstrate that your schema and relationships behave correctly.

The goal is not to build a perfect CLI interface. The goal is to demonstrate that your database system works correctly when used.

---

## Expected Project Structure

Your Milestone 4 structure must remain intact. You will extend it by adding a CLI layer.

```
project/
├── app/
│   ├── orm/
│   │   ├── __init__.py
│   │   ├── base.py
│   │   ├── columns.py
│   │   ├── datatypes.py
│   │   ├── relations.py
│   │   ├── connection.py
│   │   ├── query.py
│   │   └── migrations.py          # extra credit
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
│   ├── cli/
│   │   ├── __init__.py
│   │   ├── main.py
│   │   ├── user_commands.py
│   │   ├── team_commands.py
│   │   ├── project_commands.py
│   │   └── task_commands.py
│   │
│   └── config.py
│
├── tests/
│   ├── __init__.py
│   ├── test_orm.py
│   ├── test_models.py
│   ├── test_services.py
│   └── test_cli.py
│
├── scripts/
│   └── seed_data.py
│
├── README.md
├── requirements.txt
├── .gitignore
└── run.py
```

At a minimum, your CLI layer should include:

- `main.py` as the entry point  
- one or more command modules organized by domain  

---

## CLI Design Guidelines

- The CLI must call service methods, not ORM methods directly  
- The CLI must not contain SQL  
- The CLI should reflect real database operations and workflows  
- Input handling should be clear and predictable  
- Output should reflect meaningful database results  

You are not being evaluated on advanced CLI frameworks. Focus on correctness and alignment with your database design.

---

## CLI Technology

You may implement your CLI using any standard Python approach. Acceptable options include:

- built-in Python modules such as `argparse`  
- lightweight CLI libraries such as `click` or `typer`  
- or a simple custom implementation using standard input and output  

You are not required to use any specific framework.

The focus of this milestone is not on the CLI technology itself, but on how the CLI interacts with your service layer and, ultimately, your database system.

Choose an approach that allows you to clearly demonstrate your workflows and system behavior.

---

## Optional Extension: FastAPI

As an optional extension, teams may expose their service layer through a FastAPI application.

This is not required and will not replace the CLI requirement.

If implemented, the FastAPI layer must:

- call the same service methods used by the CLI  
- not include raw SQL  
- correctly reflect the behavior of your database system  

This extension is intended for teams who want to go beyond the core requirements and explore how database systems are exposed through modern web APIs.

---

## Integration with Services and Database Design

This milestone evaluates how well your service layer exposes your database design.

Your CLI should demonstrate that:

- your schema is correctly represented in your models  
- your relationships are navigable and consistent  
- your constraints are respected during inserts, updates, and deletes  
- your service methods reflect real use cases derived from your requirements  

If your CLI cannot express your workflows cleanly, it is often a sign that your database design or service layer needs improvement.

---

## Presentation and Demonstration

> **Important:** Milestone 5 presentations are required only during Spring and Fall semesters. Students enrolled during the Summer semester may ignore this section.

In addition to building the CLI, your team will present your system.

Your presentation must include:

- a high-level overview of your database system  
- explanation of your schema and normalization decisions  
- explanation of how constraints and relationships are enforced  
- explanation of your ORM and service architecture  
- a live demonstration using your CLI  
- discussion of tradeoffs and challenges  

The presentation must clearly connect your implementation back to database concepts covered in the course.

---

## Ownership and Evaluation

All team members must be able to explain:

- how the CLI triggers database operations through services  
- how service methods translate to SQL behavior  
- how your schema design is enforced in practice  
- how relationships and constraints behave during real workflows  

You are not just demonstrating a program. You are demonstrating a database system.

---

## Testing Expectations

You must include tests or scripts that demonstrate:

- correct execution of CLI commands  
- correct interaction with the service layer  
- correct behavior of database operations  
- correct enforcement of relationships and constraints  

# Add CLI testing snippet here if desired

---

## Grading Overview (10 Points)

This milestone is graded holistically, with emphasis on database correctness and system integration.

Evaluation focuses on:

- correctness of database behavior during CLI operations  
- proper use of the service layer to enforce database access  
- alignment between CLI workflows and your schema and relationships  
- ability to demonstrate meaningful database operations end to end  
- clarity and depth of the presentation (only for Spring and Fall semesters)
- demonstrated ownership during team meetings 

Polish is less important than correctness, consistency, and understanding of database principles.

---

## Submission Guidelines

All work must be committed to your team repository under the `milestone5/` directory.

Your submission must include:

- CLI implementation  
- any supporting scripts or configuration  
- updated tests if applicable  
- a `contributions.md` file describing individual contributions  

---

## Final Notes

This milestone completes your project.

By the end of this milestone, you will have built:

- a relational database based on requirements  
- a normalized schema  
- a working SQL implementation  
- an ORM and service layer  
- a usable interface for interacting with your database  

This represents a complete database system.

Your goal is not just to show that it works, but to demonstrate that it correctly applies the principles of database design, integrity, and structured access covered throughout the course.



