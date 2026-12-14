// Run in MongoDB Shell: mongosh < aggregation.js

use CollegeDB

db.createCollection("Students")

db.Students.insertMany([
  { RollNo: 101, Name: "Anitha", Department: "Data Science", Age: 20, CGPA: 8.7 },
  { RollNo: 102, Name: "Priya", Department: "Computer Science", Age: 21, CGPA: 9.1 },
  { RollNo: 103, Name: "Kavya", Department: "Data Science", Age: 20, CGPA: 9.5 },
  { RollNo: 104, Name: "Deepa", Department: "AI", Age: 22, CGPA: 8.5 }
])

db.Students.find()

// COUNT
db.Students.countDocuments()
db.Students.countDocuments({ Department: "Data Science" })

// SORT
db.Students.find().sort({ CGPA: 1 })
db.Students.find().sort({ CGPA: -1 })

// LIMIT & SKIP
db.Students.find().limit(3)
db.Students.find().skip(2)

// AGGREGATE: Average, Maximum, Minimum CGPA
db.Students.aggregate([
  { $group: { _id: null, AverageCGPA: { $avg: "$CGPA" } } }
])

db.Students.aggregate([
  { $group: { _id: null, MaximumCGPA: { $max: "$CGPA" } } }
])

db.Students.aggregate([
  { $group: { _id: null, MinimumCGPA: { $min: "$CGPA" } } }
])

// AGGREGATE: Department-wise Count & Average CGPA
db.Students.aggregate([
  { $group: { _id: "$Department", TotalStudents: { $sum: 1 } } }
])

db.Students.aggregate([
  { $group: { _id: "$Department", AverageCGPA: { $avg: "$CGPA" } } }
])

// AGGREGATE: Filter with $match
db.Students.aggregate([
  { $match: { CGPA: { $gt: 9.0 } } }
])

db.Students.find().pretty()
