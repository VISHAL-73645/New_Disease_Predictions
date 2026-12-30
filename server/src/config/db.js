const mongoose = require('mongoose');

const connectDB = async () => {
    const mongoUri = process.env.MONGO_URI;

    // If custom remote MONGO_URI (e.g. MongoDB Atlas) is configured
    if (mongoUri && !mongoUri.includes('localhost') && !mongoUri.includes('127.0.0.1')) {
        try {
            const conn = await mongoose.connect(mongoUri);
            console.log(`MongoDB Connected: ${conn.connection.host}`);
            return;
        } catch (error) {
            console.error(`Error connecting to MongoDB Atlas: ${error.message}`);
            process.exit(1);
        }
    }

    // If localhost is specified, try connecting with a short timeout
    if (mongoUri) {
        try {
            const conn = await mongoose.connect(mongoUri, { serverSelectionTimeoutMS: 2000 });
            console.log(`MongoDB Connected: ${conn.connection.host}`);
            return;
        } catch (err) {
            console.log(`Local MongoDB not running on ${mongoUri}. Starting embedded MongoDB...`);
        }
    }

    // Embedded MongoDB fallback for zero-configuration local runs
    try {
        const { MongoMemoryServer } = require('mongodb-memory-server');
        const mongod = await MongoMemoryServer.create();
        const uri = mongod.getUri();
        const conn = await mongoose.connect(uri);
        console.log(`MongoDB Connected (Embedded): ${conn.connection.host}`);
    } catch (error) {
        console.error(`Error starting MongoDB: ${error.message}`);
        process.exit(1);
    }
};

module.exports = connectDB;

