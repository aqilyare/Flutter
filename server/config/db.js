import mongoose from 'mongoose';

// Connection string to MongoDB (your Atlas cluster)
const dbURL = "mongodb+srv://USERNAME:PASSWORD@cluster0.mongodb.net/?retryWrites=true&w=majority&appName=Cluster0";

// Connect to MongoDB
export const connectDb = async () => {
    try {
        await mongoose.connect(dbURL); // wait until connected
        console.log("Database connected successfully");
    } catch (error) {
        console.log("Database connection failed:", error);
    }
};