// Practical No. 10: Creating Nodes and Relationships in Neo4j using Cypher

CREATE (alice:Person {name: 'Alice', age: 30}),
       (ariba:Person {name: 'Ariba', age: 25}),
       (charlie:Person {name: 'Charlie', age: 35}),
       (david:Person {name: 'David', age: 40}),
       (eve:Person {name: 'Eve', age: 28});

MERGE (a:Person {name: 'Alice'})
MERGE (b:Person {name: 'Ariba'})
MERGE (a)-[:FRIENDS_WITH]->(b);

MERGE (a:Person {name: 'Alice'})
MERGE (c:Person {name: 'Charlie'})
MERGE (a)-[:FRIENDS_WITH]->(c);

MERGE (b:Person {name: 'Ariba'})
MERGE (d:Person {name: 'David'})
MERGE (b)-[:FRIENDS_WITH]->(d);

MERGE (c:Person {name: 'Charlie'})
MERGE (e:Person {name: 'Eve'})
MERGE (c)-[:FRIENDS_WITH]->(e);

MATCH (a:Person)-[r:FRIENDS_WITH]->(b:Person)
WITH a, b, collect(r) AS rels
WHERE size(rels) > 1
FOREACH (r IN tail(rels) | DELETE r);

// Exploration Queries
MATCH (a:Person)-[r:FRIENDS_WITH]->(b:Person)
RETURN a, r, b;

MATCH (p:Person)
RETURN p;

MATCH (alice:Person {name: 'Alice'})-[:FRIENDS_WITH]->(friends)
RETURN friends.name;

MATCH (alice:Person {name: 'Alice'})-[:FRIENDS_WITH]->(friends)-[:FRIENDS_WITH]->(friendsOfFriends)
RETURN DISTINCT friendsOfFriends.name;

MATCH (alice:Person {name: 'Alice'})
MATCH (p:Person)
WHERE (alice)-[:FRIENDS_WITH]->(p)
RETURN alice, p;

MATCH (alice:Person {name: 'Alice'})
OPTIONAL MATCH (alice)-[r:FRIENDS_WITH]->(p)
RETURN alice, p, r;
