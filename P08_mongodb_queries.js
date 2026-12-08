// Practical 8: MongoDB Collection, Operators & Aggregation
use("mydatabase");
db.employees.insertMany([
  { name: "Alice", age: 30, department: "HR", salary: 50000, joinDate: new Date("2018-02-15") },
  { name: "Bob", age: 40, department: "Engineering", salary: 80000, joinDate: new Date("2017-06-20") }
]);
db.employees.find({ salary: { $gt: 60000 } });
db.employees.find({ department: "HR", age: { $gte: 30 } });
db.employees.find({}, {
  name: 1,
  status: { $cond: { if: { $gt: ["$salary", 60000] }, then: "High", else: "Low" } }
});
db.employees.aggregate([
  { $match: { joinDate: { $gt: new Date("2018-01-01") } } },
  { $group: { _id: "$department", count: { $sum: 1 } } }
]);
