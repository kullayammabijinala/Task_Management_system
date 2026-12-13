
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.*"%>
<%@ page import="com.model.Task"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Task Management Dashboard</title>

<style>

/* Common Button Styling */
.action-btn {
	display: inline-block;
	padding: 9px 16px;
	color: white;
	text-decoration: none;
	border-radius: 8px;
	font-size: 13px;
	font-weight: bold;
	transition: all 0.3s ease;
	margin: 3px;
}

/* Create New Task Button */
.create-btn {
	display: inline-block;
	padding: 13px 28px;
	background: linear-gradient(135deg, #667eea, #764ba2);
	color: white;
	text-decoration: none;
	border-radius: 10px;
	font-size: 16px;
	font-weight: bold;
	transition: 0.3s;
	box-shadow: 0 4px 12px rgba(118, 75, 162, 0.25);
}

.create-btn:hover {
	transform: translateY(-3px);
	box-shadow: 0 7px 18px rgba(118, 75, 162, 0.4);
}

/* Update Button */
.update-btn {
	background: linear-gradient(135deg, #36d1dc, #5b86e5);
}

.update-btn:hover {
	transform: translateY(-3px);
	box-shadow: 0 5px 12px rgba(54, 209, 220, 0.4);
}

/* Delete Button */
.delete-btn {
	background: linear-gradient(135deg, #ff6b6b, #ee0979);
}

.delete-btn:hover {
	transform: translateY(-3px);
	box-shadow: 0 5px 12px rgba(238, 9, 121, 0.3);
}

/* Logout Button Hover */
.logout-btn {
	cursor: pointer;
}

* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: Arial, sans-serif;
	min-height: 100vh;
	background: linear-gradient(135deg, #667eea, #764ba2, #f093fb);
	display: flex;
	flex-direction: column;
}

/* Header */
.header {
	width: 100%;
	padding: 20px 45px;
	background: rgba(255, 255, 255, 0.95);
	display: flex;
	justify-content: space-between;
	align-items: center;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.12);
}

.header h2 {
	color: #764ba2;
	font-size: 25px;
}

.logout-btn {
	padding: 11px 25px;
	background: linear-gradient(135deg, #f093fb, #764ba2);
	color: white;
	border: none;
	border-radius: 10px;
	font-size: 15px;
	font-weight: bold;
	text-decoration: none;
	transition: 0.3s;
}

.logout-btn:hover {
	transform: translateY(-3px);
	box-shadow: 0 5px 15px rgba(118, 75, 162, 0.3);
}

/* Main Content */
.main-content {
	flex: 1;
	width: 100%;
	padding: 45px 30px;
}

/* Dashboard Container */
.dashboard-container {
	width: 100%;
	max-width: 1150px;
	margin: auto;
	background: rgba(255, 255, 255, 0.96);
	padding: 35px;
	border-radius: 20px;
	box-shadow: 0 15px 40px rgba(0, 0, 0, 0.2);
}

/* Welcome Section */
.welcome-section {
	text-align: center;
	margin-bottom: 30px;
}

.welcome-section h1 {
	color: #764ba2;
	font-size: 30px;
	margin-bottom: 12px;
}

.welcome-section p {
	color: #888;
	font-size: 16px;
}

/* Table Container */
.table-container {
	width: 100%;
	overflow-x: auto;
	border-radius: 12px;
	border: 1px solid #ead5f3;
}

/* Table */
.task-table {
	width: 100%;
	border-collapse: collapse;
	background: white;
	text-align: center;
	min-width: 700px;
}

/* Table Header */
.task-table thead {
	background: linear-gradient(135deg, #764ba2, #b44bc4);
	color: white;
}

.task-table th {
	padding: 17px 15px;
	font-size: 15px;
	font-weight: bold;
	white-space: nowrap;
}

/* Table Body */
.task-table td {
	padding: 16px 15px;
	font-size: 14px;
	color: #555;
	border-bottom: 1px solid #eee;
}

/* Alternate Row Colors */
.task-table tbody tr:nth-child(even) {
	background-color: #faf4ff;
}

.task-table tbody tr:nth-child(odd) {
	background-color: #ffffff;
}

/* Hover Effect */
.task-table tbody tr:hover {
	background-color: #f1e2fa;
	transition: 0.3s;
}

/* Empty Message */
.empty-message {
	text-align: center;
	padding: 25px;
	color: #999;
	font-size: 16px;
}

/* Footer */
.footer {
	width: 100%;
	padding: 18px;
	text-align: center;
	background: rgba(255, 255, 255, 0.95);
	color: #8b579d;
	font-size: 14px;
}

/* Responsive */
@media ( max-width : 600px) {
	.header {
		padding: 18px;
	}
	.header h2 {
		font-size: 19px;
	}
	.main-content {
		padding: 25px 12px;
	}
	.dashboard-container {
		padding: 20px 12px;
	}
	.welcome-section h1 {
		font-size: 23px;
	}
}
</style>
</head>

<body>

	<!-- Header -->

	<header class="header">

		<h2>🌸 Task Management System</h2>

		<a href="logout" class="logout-btn"> Logout ↪ </a>

	</header>


	<!-- Main Content -->

	<main class="main-content">

		<div class="dashboard-container">

			<!-- Welcome Section -->

			<div class="welcome-section">

				<h1>🌸 Welcome to Dashboard 🌸</h1>

				<p>Manage your tasks efficiently and stay productive!</p>

			</div>

			<a href="createTask.jsp" class="create-btn"> + Create New Task </a>
			<!-- Task Table -->

			<div class="table-container">

				<table class="task-table">

					<thead>
						<tr>
							<th>Task ID</th>
							<th>Task Name</th>
							<th>Task Description</th>
							<th>Story Points</th>
							<th>Assigned To</th>
							<th>Actions</th>
						</tr>
					</thead>

					<tbody>

						<%
						List<Task> taskList = (List<Task>) request.getAttribute("alltasks");

						if (taskList != null && !taskList.isEmpty()) {

							for (Task task : taskList) {
						%>

						<tr>

							<td><%=task.getTask_id()%></td>

							<td><%=task.getTask_name()%></td>

							<td><%=task.getTask_description()%></td>

							<td><%=task.getStory_points()%></td>

							<td><%=task.getAssigned_to()%></td>
							<td><a href="update?taskid=<%=task.getTask_id()%>"
								class="action-btn update-btn">Update</a> <a
								href="delete?taskid=<%=task.getTask_id()%>"
								class="action-btn delete-btn">Delete</a></td>


						</tr>

						<%
						}

						} else {
						%>

						<tr>
							<td colspan="5" class="empty-message">🌷 No Tasks Available!
							</td>
						</tr>

						<%
						}
						%>

					</tbody>

				</table>

			</div>

		</div>

	</main>


	<!-- Footer -->

	<footer class="footer">

		<p>🌷 Made with Love & Happiness 🌷</p>

		<p style="margin-top: 6px;">© 2026 Task Management System. All
			Rights Reserved.</p>

	</footer>

</body>
</html>
