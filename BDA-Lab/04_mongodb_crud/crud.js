// Run in MongoDB Shell: mongosh < crud.js

use CollegeDB

db.createCollection("Students")

db.Students.insertMany([
  { RollNo: 101, Name: "Anitha", Department: "Data Science", Age: 20, CGPA: 8.7 },
  { RollNo: 102, Name: "Priya", Department: "Computer Science", Age: 21, CGPA: 9.1 },
  { RollNo: 103, Name: "Kavya", Department: "Data Science", Age: 20, CGPA: 8.9 },
  { RollNo: 104, Name: "Deepa", Department: "AI", Age: 22, CGPA: 8.5 }
])

// READ
db.Students.find()
db.Students.findOne({ RollNo: 102 })
db.Students.find({ Department: "Data Science" })

// UPDATE
db.Students.updateOne(
  { RollNo: 101 },
  { $set: { CGPA: 9.0 } }
)

db.Students.updateMany(
  { Department: "Data Science" },
  { $set: { Department: "M.Sc Data Science" } }
)

db.Students.find({ RollNo: 101 })
db.Students.find()

// DELETE
db.Students.deleteOne({ RollNo: 104 })
db.Students.find()

db.Students.deleteMany({ Department: "Computer Science" })
db.Students.find().pretty()
