import Tasks from '../models/taskmodel.js';

// Create a new task
export const createTask = async (req, res) => {
    try {
        const { title, isDone } = req.body;

        // Validation: title must exist, isDone must not be undefined
        if (!title || isDone === undefined) {
            return res.status(400).json("Some required information are missing");
        }

        // Create new task document
        const newTask = new Tasks({ title, isDone });

        // Save to database
        const savedTask = await newTask.save();

        // Return success response
        res.status(201).json(savedTask);
    } catch (error) {
        res.status(500).json(error);
    }
};

// Get all tasks
export const getAllTasks = async (req, res) => {
    try {
        // Find all tasks from MongoDB
        const tasks = await Tasks.find();

        res.status(200).json(tasks);
    } catch (error) {
        res.status(500).json(error);
    }
};