// server.js
const express = require("express");
const cors = require("cors");
const dotenv = require("dotenv");
const connectDB = require("./config/db");

dotenv.config();

const app = express();

// Connect DB
connectDB();

// Middlewares
app.use(cors());
app.use(express.json()); // parse JSON body

// Routes
app.get("/", (req, res) => {
    res.send("Todo API is running");
});

app.use("/api/todos", require("./routes/todoRoutes"));

// 404 handler (optional)
app.use((req, res) => {
    res.status(404).json({ message: "Route not found" });
});

const PORT = process.env.PORT || 5000;
app.listen(PORT, () => console.log(`Server running on port ${PORT}`));
