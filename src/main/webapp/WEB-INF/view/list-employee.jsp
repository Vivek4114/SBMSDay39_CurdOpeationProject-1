<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%-- 
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
--%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee List</title>

<style>
body {
	font-family: Arial, sans-serif;
	background: linear-gradient(to right, #43cea2, #185a9d);
	margin: 0;
	padding: 20px;
}

h2 {
	text-align: center;
	color: white;
}

table {
	width: 85%;
	margin: 30px auto;
	border-collapse: collapse;
	background: #fff;
	border-radius: 10px;
	overflow: hidden;
	box-shadow: 0 5px 15px rgba(0, 0, 0, 0.3);
}

thead {
	background-color: #2c3e50;
	color: white;
}

th, td {
	padding: 12px 15px;
	text-align: center;
}

tbody tr:nth-child(even) {
	background-color: #f2f2f2;
}

tbody tr:hover {
	background-color: #ddd;
}

.top-bar {
	width: 85%;
	margin: 0 auto;
	display: flex;
	justify-content: flex-end;
}

.home-btn {
	background: linear-gradient(to right, #ff7e5f, #feb47b);
	color: white;
	padding: 8px 16px;
	border-radius: 20px;
	text-decoration: none;
	font-size: 14px;
	font-weight: bold;
	box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
	transition: 0.3s ease;
}

.add-btn {
    background-color: #28a745;
    color: white;
    padding: 8px 16px;
    border-radius: 20px;
    text-decoration: none;
    margin-right: 10px;
    transition: 0.3s;
}

.add-btn:hover {
    background-color: #218838;
}

.home-btn:hover {
	background: linear-gradient(to right, #ff6a4a, #fda763);
	transform: scale(1.05);
}

.btn {
	text-decoration: none;
	padding: 6px 12px;
	border-radius: 5px;
	color: white;
	font-size: 13px;
	margin: 2px;
	display: inline-block;
}

.edit-btn {
	background-color: #3498db;
}

.delete-btn {
	background-color: #e74c3c;
}

.edit-btn:hover {
	background-color: #2980b9;
}

.delete-btn:hover {
	background-color: #c0392b;
}

.msg {
	text-align: center;
	color: white;
	font-weight: bold;
	margin-top: 15px;
}
</style>

</head>
<body>

	<h2>Employee List</h2>

	<div class="top-bar">
		<a href="add" class="add-btn">➕ Add Employee</a>
		 <a href="./" class="home-btn">🏠 Home</a>
	</div>

	<table>
		<thead>
			<tr>
				<th>Id</th>
				<th>Name</th>
				<th>Department</th>
				<th>Salary</th>
				<th>Designation</th>
				<th>Operation</th>
			</tr>
		</thead>
		<tbody>

			<c:forEach var="emp" items="${empList}">
				<tr>
					<td>${emp.id}</td>
					<td>${emp.name}</td>
					<td>${emp.department}</td>
					<td>${emp.salary}</td>
					<td>${emp.designation}</td>
					<td><a class="btn edit-btn" href="edit?id=${emp.id}">Edit</a>
						<a class="btn delete-btn" href="delete?id=${emp.id}">Delete</a></td>
				</tr>
			</c:forEach>

		</tbody>
	</table>


	<c:if test="${action == 'add'}">
		<p class="msg">${msg}</p>
	</c:if>
	<c:if test="${action == 'update'}">
		<p class="msg">${msg}</p>
	</c:if>
	<c:if test="${action == 'deleted'}">
		<p class="msg">${deletedMsg}</p>
	</c:if>


</body>
</html>