rs.initiate({
    _id: "rs0",
    members: [
        { _id: 0, host: "mongo-node1:27017" },
        { _id: 1, host: "mongo-node2:27017" },
        { _id: 2, host: "mongo-arbiter:27017", arbiterOnly: true }
    ]
});
