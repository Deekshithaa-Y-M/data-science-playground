# 5. Count, Sort, Limit, Skip, and Aggregate in MongoDB

## Run

```bash
mongosh < aggregation.js
```

## Output

```text
// Count
countDocuments()                            -> 4
countDocuments({ Department: "Data Science" }) -> 2

// Aggregate
MaximumCGPA -> { _id: null, MaximumCGPA: 9.5 }
MinimumCGPA -> { _id: null, MinimumCGPA: 8.5 }

// Department-wise TotalStudents
{ _id: 'AI', TotalStudents: 1 }
{ _id: 'Data Science', TotalStudents: 2 }
{ _id: 'Computer Science', TotalStudents: 1 }

// Department-wise AverageCGPA
{ _id: 'AI', AverageCGPA: 8.5 }
{ _id: 'Data Science', AverageCGPA: 9.1 }
{ _id: 'Computer Science', AverageCGPA: 9.1 }

// Students with CGPA > 9.0
RollNo: 102 (Priya, 9.1), RollNo: 103 (Kavya, 9.5)
```
