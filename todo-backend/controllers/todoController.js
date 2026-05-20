// controllers/todoController.js
const Todo = require("../models/Todo");

// @desc    Create new todo
// @route   POST /api/todos
// @access  Public
const createTodo = async (req, res) => {
    try {
        const { title, description } = req.body;

        if (!title) {
            return res.status(400).json({ status: 400,message: "Title is required" });
        }

        const todo = await Todo.create({ title, description });

        res.status(201).json({ status: 201, message: "Todo created successfully", data: todo });
    } catch (err) {
        console.error("Error creating todo:", err);
        res.status(500).json({ status: 500,message: "Server error" });
    }
};

// @desc    Get all todos
// @route   GET /api/todos
// @access  Public
const getTodos = async (req, res) => {
    try {
        const todos = await Todo.find().sort({ createdAt: -1 });
        res.json({status: 200 , message: "Success",data: todos});
    } catch (err) {
        console.error("Error getting todos:", err);
        res.status(500).json({ message: "Server error" });
    }
};

// @desc    Get single todo
// @route   GET /api/todos/:id
// @access  Public
const getTodoById = async (req, res) => {
    try {
        const todo = await Todo.findById(req.params.id);

        if (!todo) {
            return res.status(404).json({ message: "Todo not found" });
        }

        res.json({status: 200, message: "Success", data: todo});
    } catch (err) {
        console.error("Error getting todo:", err);
        // invalid ObjectId also ends here
        res.status(500).json({ message: "Server error" });
    }
};

// @desc    Update todo
// @route   PUT /api/todos/:id
// @access  Public
const updateTodo = async (req, res) => {
    try {
        const { title, description, isCompleted } = req.body;

        const todo = await Todo.findById(req.params.id);

        if (!todo) {
            return res.status(404).json({ status: 404, message: "Todo not found" });
        }

        if (title !== undefined) todo.title = title;
        if (description !== undefined) todo.description = description;
        if (isCompleted !== undefined) todo.isCompleted = isCompleted;

        const updated = await todo.save();
        res.json({ status: 200, message: "Todo updated successfully", data: updated });
    } catch (err) {
        console.error("Error updating todo:", err);
        res.status(500).json({ status: 500, message: "Server error" });
    }
};

// @desc    Delete todo
// @route   DELETE /api/todos/:id
// @access  Public
const deleteTodo = async (req, res) => {
    try {
        const todo = await Todo.findById(req.params.id);

        if (!todo) {
            return res.status(404).json({ status: 404,message: "Todo not found" });
        }

        await todo.deleteOne();
        res.json({ status: 200, message: "Todo deleted successfully" });
    } catch (err) {
        console.error("Error deleting todo:", err);
        res.status(500).json({ status: 500, message: "Server error" });
    }
};

module.exports = {
    createTodo,
    getTodos,
    getTodoById,
    updateTodo,
    deleteTodo,
};
