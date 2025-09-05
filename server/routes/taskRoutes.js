import express from 'express';
import { createTask, getAllTasks } from '../controllers/taskController.js';

const route = express.Router(); // Mini express app for tasks routes

// POST /api/create-task → Add a new task
route.post('/create-task', createTask);

// GET /api/read → Fetch all tasks
route.get('/read', getAllTasks);

export default route;