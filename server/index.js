import express from "express";
import { connectDb } from './config/db.js';
import taskRoutes from './routes/taskRoutes.js';

// 1️⃣ Connect to MongoDB
connectDb();

const app = express();

// 2️⃣ Middleware to parse JSON bodies
app.use(express.json());

// 3️⃣ Mount routes with prefix "/api"
app.use('/api', taskRoutes);

// 4️⃣ Default test route
app.get("/", (req, res) => {
    res.send("Welcome tasks app server");
});

// 5️⃣ Start server
app.listen(5000, () => {
    console.log("Server is running on port 5000");
});