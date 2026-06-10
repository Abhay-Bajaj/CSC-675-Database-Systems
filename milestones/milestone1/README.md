# Milestone 1 — Database Requirements & Conceptual Design 

### 10 points

![Phase](https://img.shields.io/badge/Phase-Conceptual%20Design-blue)
![Modeling](https://img.shields.io/badge/Modeling-DrawIO-lightgrey)
![Deliverable](https://img.shields.io/badge/Deliverable-Design%20Document-orange)
![Work](https://img.shields.io/badge/Work-Team--Based-important)

---

## Purpose

The goal of this milestone is to clearly define the **problem, requirements, and conceptual design** of your database system.

At this stage, you are not writing code. You are thinking like engineers who need to understand a problem before 
building a solution. Your task is to translate user needs into well-defined database requirements and a solid conceptual
model that can guide future implementation.

This is how database systems are designed in real software teams, and this milestone is meant to reflect that process.

---

## Ownership and Evaluation

This is a **team-based milestone**.

Any work you submit must be fully understood by the team members who contributed to it. During in-class team meetings, I 
will ask questions about your design decisions, assumptions, relationships, and tradeoffs.

If someone cannot explain or defend a part of the work they are responsible for, that work will not be considered 
theirs for grading purposes.

Submitting files is not enough. **You are expected to understand and own what you submit.**

---

## Two-Version Submission Model

Milestone 1 is submitted in **two versions**.

- **Version 1 (for review)**  
  Submitted by the Milestone 1 deadline. This version is used for in-class discussion and feedback. It is not final.

- **Version 2 (for grading)**   
  This version must reflect the feedback discussed during team meetings. Only Version 2 is used for final grading.

Both versions must be committed to this repository following the guidelines below.

---

## What to Include

Your Milestone 1 document must include the following sections.

### 1. Cover Page

Include:

- Project title  
- Team alias  
- Team members’ names and SFSU emails  
- GitHub repository link  
- A version history table  

Example:

| Version | Description |
|--------|-------------|
| v1     | Initial submission for review |
| v2     | Revised submission after feedback |

---

### 2. Table of Contents

Include a table of contents with clickable links and page numbers.

This document will be read by both technical and non-technical people, such as engineers, project managers, 
and technical leads. Clear navigation matters.

---

### 3. Project Description

Provide a high-level description of your database system.

For this section a complete competitive analysis of other similar products in the market is required. Your findings will
be included in your project description.

Address the following:

- What problem does your database system solve?  
- Why is this problem worth solving?  
- Describe a set of unique features that other competitors do not have based on your competitive analysis and explain why 
  your system will be different or better than existing solutions in the same domain.
- Name at least two existing tools or systems that would benefit from your database and explain why.

This section should be readable by someone without a technical background.

---

### 4. Initial List of Entities

Based on your findings from your competitive analysis. Make an initial list of at least **20 entities** for your database. The list may be updated later in future versions of this milestone.

---

### 5. Functional Database Requirements

Functional requirements describe **what services the database system provides to meet the client's needs. They focus on WHAT the database can do instead of HOW the database can do it**.

Requirements for this section:

- Provide **at least 3 database functional requirements** per entity.
- Database functional requirements must be grouped by the entity performing the action.  
- Across all requirements, you must cover:
  - One-to-One relationships  
  - One-to-Many / Many-to-One relationships  
  - Many-to-Many relationships  
  - ISA (specialization and generalization)  
  - Aggregation  
  - Recursive relationships  

Use clear and consistent language (for example, “shall”).

> **Important:**  
> Any examples shown in class during lectures are only to illustrate concepts. They are intentionally simple and are not templates you can reuse. Your project must define its own structure and relationships.

---

### 6. Non-Functional Database Requirements

Non-functional requirements describe **constraints and quality attributes** of your database system.

Provide **at least three non-functional requirements** for each of the following categories:

- Performance  
- Security  
- Scalability  
- Reliability and availability  
- Storage  
- Privacy  
- Maintainability and coding standards  

Requirements should make sense for your system and be realistic, not generic.

---

### 7. Conceptual Design — Enhanced Entity-Relationship Diagram (EER)

Create a complete **Enhanced Entity-Relationship Diagram (EER)**, also known as an **Extended Entity-Relationship Diagram (E-ERD)**, based on the relationships between entities from your database functional requirements. This diagram represents the conceptual design of your database system.

Requirements:

- Use the notation taught in class. Your EER must use Chen notation for conceptual modeling components, including entities, key and important attributes, relationships, weak entities, ISA hierarchies, and aggregation. Relationship cardinalities and participation constraints must be represented using Crow's Foot notation.
- Create an ERD first and then refine it into an EER. You only need to submit the final EER, but we will use your ERD during class discussions to identify and address design issues before they become difficult to correct.
- Use enhanced modeling features where appropriate, such as ISA hierarchies, weak entities, aggregation, and specialization/generalization.
- Ensure that the EER is consistent with your functional requirements, non-functional requirements, and overall project description.

Tooling Rules:

- You must use **draw.io**.
- Hand-drawn diagrams are not allowed.
- Your diagram must follow the notation and format taught in class. Diagrams that use alternative notations or modeling conventions will not receive credit.

Deliverables:

- Save the source file as `eer.drawio`.
- Export the diagram as PDF, PNG, or JPG and embed it in your document. Screenshots are acceptable only if they are clear, readable, and show the complete diagram.

If the diagram is unreadable, missing, inconsistent with your requirements, or does not follow the notation covered in class, or `eer.drawio` file is missing, then this section will receive no credit.

--- 

### 8. Entity Set Descriptions

Describe each entity set shown in your EER.

For each entity:

- State whether it is strong or weak  
- Identify key attributes (primary keys, foreign keys, unique constraints)  
- Define attribute types and domains  
- Use meaningful names, especially for associative entities  

This section should be completed **after** the EER is finalized.

---

## Contributions

Each team must include a `contributions.md` file describing **what each team member contributed** to this milestone.

Guidelines:

- Be specific about what you worked on  
- Vague descriptions such as “helped with design” are not acceptable  
- Contributions will be checked against commit history and in-class discussions  

If contributions are unclear, inaccurate or ownership check fails during in class meetings, then the milestone may be graded as non-satisfactory for a specific team member.



## Grading Overview (10 Points)

Milestone 1 is graded holistically rather than as a checklist of individual items.

Evaluation focuses on:

- The clarity, completeness, and quality of your functional and non-functional requirements.
- The quality, consistency, and correctness of your conceptual design.
- The alignment between your requirements and your EER.
- The overall professionalism, organization, and readability of the document.
- Your ability to explain, justify, and defend your design decisions during team meetings.
- Your demonstrated understanding and ownership of the work you contributed.

This milestone is intended to be a collaborative design effort. Team members may take the lead on specific tasks; however, all team members are expected to understand and contribute to the final requirements, conceptual design, and EER.

During team meetings, any team member may be asked to explain any part of the milestone. If the team cannot demonstrate shared understanding and ownership of the work, the milestone may receive a non-satisfactory evaluation.




## Submission Guidelines

All submissions must be made **through this repository**.

Required files:

- `m1.pdf` — the full technical document with all sections completed.
- `eer.drawio` — the source file for your EER diagram. The diagram in this file must conform exactly to the EER notation 
   and requirements covered in class. EERs containing components that were not covered in class will not count for credit.
- `contributions.md` — individual contribution descriptions.  

Submission Policies:

- All files must be committed to the default branch under the `milestone1/` directory.
- All versions of this milestone must be clearly labeled in both the document and commit history (for example, `m1v1.pdf` and `m1v2.pdf`).
- Submissions that are incomplete, contain missing sections, or demonstrate insufficient effort will be returned for revision. A 10% penalty will be applied to the milestone grade. An additional 10% penalty will be applied for each day the identified issues remain unresolved.
- Once the milestone deadline has passed, the `contributions.md` file is considered final. The instructor will assume that all team members have reviewed and agreed to the contributions listed in that file. Any concerns regarding missing, inaccurate, or incomplete contributions must be resolved before the milestone deadline.



## Commit and Review Policy

For grading purposes, only work merged into the default branch will be considered.

The team lead is responsible for reviewing contributions for coherence, completeness, and consistency with the team's work. Approval by the team lead does not constitute grading. The instructor evaluates technical correctness, understanding, participation, and ownership during team meetings and milestone reviews.

All team members are responsible for reviewing the feedback provided by the instructor on Version 1 of this milestone. Feedback is provided to the team as a whole, not to individual members.

By submitting Version 2, the team acknowledges that all members have reviewed the feedback and made a good-faith effort to address the identified issues. During team meetings, any team member may be asked to explain how specific feedback was incorporated into the revised submission.



## Final Notes

This milestone sets the foundation for the entire project.

If you take the time to do this well, later milestones will be much easier. If you rush it, problems 
will carry forward and compound.

Approach this milestone the way professional engineers approach early design work: thoughtfully, 
deliberately, and with full ownership of your decisions.
