// Run in MongoDB Shell: mongosh < queries.js

use CollegeDB

db.createCollection("Students")
db.createCollection("Courses")

db.Students.insertMany([
  { student_id: "S101", name: "Aarav Sharma", department: "Computer Science", year: 3 },
  { student_id: "S102", name: "Priya Patel", department: "Electronics", year: 2 }
]);

db.Courses.insertMany([
  { course_code: "CS301", title: "Database Systems", credits: 4 },
  { course_code: "EC201", title: "Digital Circuits", credits: 3 }
]);

db.Students.find()
db.Courses.find()

db
show collections
show dbs
