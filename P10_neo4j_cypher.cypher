// Practical 10: Nodes, Relationships & Exploration in Cypher (Neo4j)
CREATE
  (a:Person {name: 'Alice', age: 30}),
  (b:Person {name: 'Ariba', age: 25}),
  (c:Person {name: 'Charlie', age: 35});

MERGE (a)-[:FRIENDS_WITH]->(b);
MERGE (a)-[:FRIENDS_WITH]->(c);

MATCH (p:Person) RETURN p;
MATCH (alice:Person {name: 'Alice'})-[:FRIENDS_WITH]->(f) RETURN f.name;
MATCH (alice:Person {name: 'Alice'})-[:FRIENDS_WITH]->()-[:FRIENDS_WITH]->(fof) RETURN DISTINCT fof.name;
