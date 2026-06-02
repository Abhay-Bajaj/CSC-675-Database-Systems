# Milestone 2 — Database Normalization and Schema  

### 15 Points

![Phase](https://img.shields.io/badge/Phase-Logical%20Design-blue)
![Database](https://img.shields.io/badge/Database-MySQL-green)
![Process](https://img.shields.io/badge/Process-Normalization-important)
![Modeling](https://img.shields.io/badge/Modeling-DrawIO-lightgrey)
![Work](https://img.shields.io/badge/Work-Team--Based-important)

---

## Purpose

The goal of this milestone is to transform your conceptual design from Milestone 1 into a correct and well-structured relational schema.

In this milestone, you will:

- derive relations from your conceptual model  
- identify functional dependencies and candidate keys  
- apply normalization in a structured and deliberate way  
- translate your design into a concrete database schema

---

## Why This Matters

Normalization is not a checklist. It is a process used to:

- reduce redundancy  
- prevent update, insertion, and deletion anomalies  
- enforce data integrity  

In practice, strong database design depends on your ability to explain:

- what dependencies exist  
- why a relation violates a normal form  
- how your design fixes it  

This milestone is designed to evaluate that understanding.

---

## Ownership and Evaluation

This is a team-based milestone.

All work submitted must be fully understood and owned by the team.

Each team member must be able to explain:

- how functional dependencies were identified  
- how candidate keys were determined  
- why a relation violates a given normal form  
- how it was corrected  

During in-class discussions, you may be asked to explain any part of your normalization 
table or schema. If you cannot explain your work, it will be treated as incorrect for grading purposes.

---

## Submission Model

Milestone 2 is submitted as a single final version.

You are expected to make continuous progress throughout the milestone and come to class prepared to discuss your work. During in-class meetings, I will review your progress and provide feedback on your design, normalization decisions, and schema.

This feedback is part of the process and is intended to help you refine your work before the final submission.

By the deadline, your repository must contain the final version of all required files. This version will be used for grading.

---

## Required Components

Your submission must include both normalization reasoning and implementation artifacts.

---

## 1. Normalization Table

In your `m2.pdf` document, you must include all your work from milestone 1 and a new section containing a normalization table that captures your reasoning process for milestone 2

This table must include one row per entity or associative entity considered during normalization, and must include the following columns:

- Table or Entity Considered  
- Candidate Key(s)  
- List of Functional Dependencies  
- Normal Form Violated  
- Explanation of Violation  
- Proposed Fix  

This table should clearly show how your design evolved from its initial form to the final normalized schema.

The goal is not to produce a large amount of text, but to demonstrate that you understand:

- what functional dependencies exist  
- why a relation violates a normal form  
- how to correctly fix it  

During in-class discussions, you may be asked to explain any row of your table. If you cannot explain a row, it will be considered incorrect and the team will receive a non-satisfactory grade for this section.

---

## 2. Database Schema Diagram

Create a database schema diagram that reflects your final normalized design.

Requirements:

- Use MySQL Workbench  
- Include all tables, attributes, primary keys, and foreign keys  
- Ensure relationships are clearly represented  

You must include:

- schema_diagram.mwb containing your fully normalized schema diagram.
- an exported image of your diagram embedded in `m2.pdf` 

---

## 3. Forward Engineering

Generate your database schema using MySQL Workbench.

Requirements:

- Apply forward engineering from your schema diagram, as demonstrated in class, and generate a `schema.sql` file containing the generated SQL code  
- Make sure the generated SQL fully matches your schema diagram. During grading, the instructor will apply forward engineering again directly from your submitted schema diagram. If the resulting SQL does not match your submitted `schema.sql` file, no credit will be awarded for this section  
- Ensure that the generated SQL executes without errors  

You must include:

- `schema.sql` 

---

## 4. Sample Data

Populate your database with realistic sample data.

Requirements:

- Insert data into all major tables  
- Respect all foreign key constraints  
- Include enough data to demonstrate relationships  

Your sample data should be realistic and useful for testing your schema.

You must include:

- `inserts.sql` 

---

## Contributions

Each team must include a contributions.md file describing individual contributions. The team lead is responsible to create
and approve the content of this file. 

Guidelines:

- Be specific about what you worked on  
- Avoid vague statements  
- Contributions will be verified through discussions and commit history  
- When a milestone is due, all team members are considered to have approved the contents of the contributions.md 
  file. Any disagreements must be resolved before the deadline, either during in-class team meetings or in office hours. Once the milestone is submitted, the contributions file is final and will not be revised.

---

## Grading Overview (15 Points)

Milestone 2 is graded holistically, with emphasis on database reasoning and correctness.

Evaluation focuses on:

- correctness of functional dependencies and candidate keys  
- quality and correctness of normalization decisions  
- ability to explain normal form violations and fixes  
- alignment between conceptual design and relational schema  
- correctness of schema, keys, and relationships  
- quality and realism of sample data  
- demonstrated ownership during discussions 
- 3 points will be deducted for each missed ownership check for the corresponding team member in this milestone

---

## Submission Guidelines

All submissions must be made through this repository.

Required files:

- `m2.pdf`  
- `schema_diagram.mwb`  
- `schema.sql`  
- `inserts.sql` 
- `contributions.md`

Incomplete milestones will receive an unsatisfactory grade. No exceptions will be made. Ensure that all required 
work is committed to the repository by the deadline.

---

## Commit and Review Policy

For grading purposes, only work merged into the default branch and reviewed and approved by the team lead will be considered.

Commits pushed directly to branches other than the default branch will not be counted for credit.

Note that approval of your work by your team leader does not guarantee the correctness of your work, it only states that your work was approved by the team leader. 

---

## Final Notes

This milestone is where your database design becomes either robust or fragile.

Strong work demonstrates that you can:

- identify dependencies  
- remove redundancy  
- prevent anomalies  
- improving the integrity of the database
- justify your design decisions  

Weak work typically relies on tools or automation without understanding the underlying structure.

Approach this milestone carefully. Every table, key, and decomposition should be something you can explain and defend.