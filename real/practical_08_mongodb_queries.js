// Practical No. 08: Documents, Collections, Conditional Operators & Aggregation in MongoDB

use mydatabase
db.createCollection("employees")

db.employees.insertMany([
    { name: "Alice", age: 30, department: "HR", salary: 50000, joinDate: new Date("2018-02-15") },
    { name: "Bob", age: 40, department: "Engineering", salary: 80000, joinDate: new Date("2017-06-20") },
    { name: "Charlie", age: 35, department: "Engineering", salary: 60000, joinDate: new Date("2019-08-10") },
    { name: "David", age: 29, department: "HR", salary: 48000, joinDate: new Date("2020-01-05") },
    { name: "Eve", age: 45, department: "Marketing", salary: 75000, joinDate: new Date("2016-11-30") }
]);

db.employees.find()

db.employees.find({ salary: { $gt: 60000 } });
db.employees.find({ department: "HR", age: { $gte: 30 } });

db.employees.find({}, {
    name: 1,
    salary: 1,
    status: {
        $cond: {
            if: { $gt: ["$salary", 60000] },
            then: "High",
            else: "Low"
        }
    }
});

db.employees.aggregate([
    { $match: { joinDate: { $gt: new Date("2018-01-01") } } },
    { $group: { _id: "$department", count: { $sum: 1 } } }
]);
