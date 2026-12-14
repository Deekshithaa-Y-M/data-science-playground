# 3. Database and Collections in MongoDB

## Run

```bash
mongosh < queries.js
```

## Output

```text
switched to db CollegeDB
{ ok: 1 }
{ ok: 1 }

// Students
[
  { _id: ObjectId('...'), student_id: 'S101', name: 'Aarav Sharma', department: 'Computer Science', year: 3 },
  { _id: ObjectId('...'), student_id: 'S102', name: 'Priya Patel', department: 'Electronics', year: 2 }
]

// Courses
[
  { _id: ObjectId('...'), course_code: 'CS301', title: 'Database Systems', credits: 4 },
  { _id: ObjectId('...'), course_code: 'EC201', title: 'Digital Circuits', credits: 3 }
]

// show collections -> Courses, Students
// show dbs         -> CollegeDB (80.00 KiB), admin (40.00 KiB), ...
```
