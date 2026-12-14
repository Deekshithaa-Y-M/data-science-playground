# 4. CRUD Operations in MongoDB

## Run

```bash
mongosh < crud.js
```

## Output

```text
// Update
updateOne  -> { acknowledged: true, matchedCount: 1, modifiedCount: 1 }
updateMany -> { acknowledged: true, matchedCount: 2, modifiedCount: 2 }

// Delete
deleteOne  -> { acknowledged: true, deletedCount: 1 }
deleteMany -> { acknowledged: true, deletedCount: 1 }

// Final db.Students.find().pretty()
[
  { _id: ObjectId('...'), RollNo: 101, Name: 'Anitha', Department: 'M.Sc Data Science', Age: 20, CGPA: 9 },
  { _id: ObjectId('...'), RollNo: 103, Name: 'Kavya', Department: 'M.Sc Data Science', Age: 20, CGPA: 8.9 }
]
```
