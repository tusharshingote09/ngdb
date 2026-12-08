// Practical No. 09: Aggregation using Map() and Reduce() in MongoDB

use mydatabase

var mapFunction = function () {
    emit(this.department, this.salary);
};

var reduceFunction = function (key, values) {
    return Array.sum(values);
};

db.employees.mapReduce(
    mapFunction,
    reduceFunction,
    { out: "salary_by_department" }
);

db.salary_by_department.find().pretty();
