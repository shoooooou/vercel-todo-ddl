# vercel-todo-ddl

MySQL DDL for a Todo List Application

## Schema

This repository contains the MySQL database schema for a todo list application.

### Database Schema File

- `schema.sql` - MySQL DDL for creating the todos table

### Table: todos

The main table for storing todo items with the following structure:

| Column | Type | Description |
|--------|------|-------------|
| id | BIGINT UNSIGNED | Primary key, auto-increment |
| title | VARCHAR(255) | Todo title/summary (required) |
| description | TEXT | Detailed description of the todo item |
| completed | BOOLEAN | Whether the todo is completed (default: false) |
| created_at | TIMESTAMP | When the todo was created |
| updated_at | TIMESTAMP | When the todo was last updated |

### Indexes

- Primary key on `id`
- Index on `completed` for filtering by completion status
- Index on `created_at` for sorting by creation date

## Usage

To create the database schema, run:

```bash
mysql -u your_username -p your_database < schema.sql
```

Or import the schema into your MySQL database using your preferred method.