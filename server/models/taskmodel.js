import mongoose from 'mongoose';

// Define schema (structure of each Task)
const tasksSchema = new mongoose.Schema({
    title: {
        type: String,
        required: true,
    },
    isDone: {
        type: Boolean,
        default: false, // default if not provided
    }
}, {
    timestamps: true // adds createdAt & updatedAt automatically
});

// Create model "Tasks" (collection name will be "tasks")
const Tasks = mongoose.model("Tasks", tasksSchema);

export default Tasks;