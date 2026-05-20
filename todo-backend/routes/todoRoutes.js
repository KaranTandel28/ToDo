// routes/todoRoutes.js
const express = require("express");
const {
    createTodo,
    getTodos,
    getTodoById,
    updateTodo,
    deleteTodo,
} = require("../controllers/todoController");

const router = express.Router();

router.post("/", createTodo); // Create
router.get("/", getTodos); // Read all
router.get("/:id", getTodoById); // Read one
router.put("/:id", updateTodo); // Update
router.delete("/:id", deleteTodo); // Delete

module.exports = router;
