
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.model.Task"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Create New Task</title>

<style>

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    background: linear-gradient(135deg, #667eea, #764ba2, #f093fb);
    padding: 30px 15px;
    overflow-x: hidden;
}

/* Flower Decorations */

.flower {
    position: fixed;
    font-size: 35px;
    animation: float 6s ease-in-out infinite;
    opacity: 0.8;
    pointer-events: none;
}

.flower:nth-child(1) {
    top: 10%;
    left: 10%;
}

.flower:nth-child(2) {
    top: 20%;
    right: 10%;
    animation-delay: 1s;
}

.flower:nth-child(3) {
    bottom: 15%;
    left: 8%;
    animation-delay: 2s;
}

.flower:nth-child(4) {
    bottom: 12%;
    right: 12%;
    animation-delay: 3s;
}

@keyframes float {
    0%, 100% {
        transform: translateY(0) rotate(0deg);
    }

    50% {
        transform: translateY(-25px) rotate(15deg);
    }
}

/* Form Container */

.task-container {
    width: 100%;
    max-width: 480px;
    background: rgba(255,255,255,0.96);
    padding: 35px;
    border-radius: 22px;
    box-shadow: 0 15px 40px rgba(0,0,0,0.2);
    position: relative;
    z-index: 1;
}

/* Heading */

.header {
    text-align: center;
    margin-bottom: 28px;
}

.header h1 {
    color: #764ba2;
    font-size: 29px;
    margin-bottom: 10px;
}

.header p {
    color: #888;
    font-size: 14px;
}

/* Form Fields */

.form-group {
    margin-bottom: 20px;
}

.form-group label {
    display: block;
    margin-bottom: 9px;
    color: #55415f;
    font-weight: bold;
    font-size: 15px;
}

.form-group input,
.form-group textarea {
    width: 100%;
    padding: 13px;
    border: 2px solid #ead5f3;
    border-radius: 12px;
    outline: none;
    font-size: 15px;
    background: #fffaff;
    font-family: Arial, sans-serif;
    transition: 0.3s;
}

.form-group textarea {
    height: 100px;
    resize: vertical;
}

.form-group input:focus,
.form-group textarea:focus {
    border-color: #b44bc4;
    box-shadow: 0 0 8px rgba(180,75,196,0.2);
}

/* Create Button */

.create-btn {
    width: 100%;
    padding: 15px;
    border: none;
    border-radius: 12px;
    background: linear-gradient(135deg, #f093fb, #764ba2);
    color: white;
    font-size: 17px;
    font-weight: bold;
    cursor: pointer;
    transition: 0.3s;
}

.create-btn:hover {
    transform: translateY(-3px);
    box-shadow: 0 8px 18px rgba(118,75,162,0.3);
}

/* Footer */

.footer {
    text-align: center;
    margin-top: 23px;
    font-size: 14px;
}

.footer a {
    color: #a044a9;
    font-weight: bold;
    text-decoration: none;
}

.footer a:hover {
    text-decoration: underline;
}

/* Responsive */

@media(max-width: 480px) {
    .task-container {
        padding: 25px;
    }

    .header h1 {
        font-size: 25px;
    }
}

</style>
</head>

<body>

<!-- Flower Decorations -->

<div class="flower">&#127800;</div>
<div class="flower">&#127800;</div>
<div class="flower">&#127802;</div>
<div class="flower">&#127799;</div>


<!-- Create Task Form -->

<div class="task-container">

    <div class="header">

        <h1>🌸 Create New Task</h1>

        <p>Add a new task to your task management system</p>

    </div>
    
 <%
 Task task= (Task)request.getAttribute("task"); 
 %>
    <form action="update" method="post">

        <div class="form-group">

            <label>Task Name</label>
           <input type="hidden"
                   name="task_id"
                  value=<%=task.getTask_id() %>
                   required>
            <input type="text"
                   name="task_name"
                   placeholder="Enter task name"
                   value=<%=task.getTask_name() %>
                   required>

        </div>


        <div class="form-group">

            <label>Task Description</label>

            <textarea name="task_description"
                      placeholder="Enter task description"
                     
                      required> <%=task.getTask_description()%></textarea>

        </div>


        <div class="form-group">

            <label>Story Points</label>

            <input type="number"
                   name="story_points"
                   placeholder="Enter story points"
                   value=<%=task.getStory_points() %>
                   min="0"
                   required>

        </div>


        <div class="form-group">

            <label>Assigned To</label>

            <input type="text"
                   name="assigned_to"
                   placeholder="Enter assigned user"
                   value=<%=task.getAssigned_to()%>
                   required>

        </div>


        <button type="submit" class="create-btn">
            🌷 Update Task
        </button>

    </form>


    <div class="footer">

        <a href="getalltasks">
            ← Back to Dashboard
        </a>

    </div>

</div>

</body>
</html>
