<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Employee</title>

<style>
body {
	font-family: Arial, sans-serif;
	background: linear-gradient(to right, #667eea, #764ba2);
	display: flex;
	justify-content: center;
	align-items: center;
	height: 100vh;
	margin: 0;
}

.form-container {
	background: #fff;
	padding: 30px;
	border-radius: 12px;
	width: 350px;
	box-shadow: 0 5px 15px rgba(0, 0, 0, 0.3);
}

h2 {
	text-align: center;
	margin-bottom: 20px;
	color: #333;
}

label {
	font-weight: bold;
	display: block;
	margin-top: 10px;
	color: #444;
}

input {
	width: 100%;
	padding: 8px;
	margin-top: 5px;
	border-radius: 6px;
	border: 1px solid #ccc;
	outline: none;
}

input:focus {
	border-color: #667eea;
}

.btns {
	margin-top: 20px;
	text-align: center;
}

button {
	padding: 10px 15px;
	border: none;
	border-radius: 6px;
	color: white;
	font-size: 14px;
	cursor: pointer;
	margin: 5px;
}

.home-btn {
    background: linear-gradient(to right, #007bff, #00c6ff);
    text-decoration: none;
    padding: 10px 15px;
    border-radius: 6px;
    color: white;
    display: inline-block;
    font-size: 14px;
    transition: 0.3s;
}

.home-btn:hover {
    background: linear-gradient(to right, #0056b3, #0096c7);
}

.update-btn {
	background-color: #28a745;
}

.update-btn:hover {
	background-color: #218838;
}

.cancel-btn {
	background-color: #dc3545;
	text-decoration: none;
	padding: 10px 15px;
	border-radius: 6px;
	color: white;
	display: inline-block;
}

.cancel-btn:hover {
	background-color: #c82333;
}
</style>

</head>
<body>

	<div class="form-container">
		<h2>Update Employee</h2>

		<form action="update" method="POST">

			<label>Id :</label> <input type="number" name="id" value="${emp.id}"
				readonly> <label>Name :</label> <input type="text"
				name="name" value="${emp.name}"> <label>Department :</label>
			<input type="text" name="department" value="${emp.department}">

			<label>Salary :</label> <input type="number" name="salary"
				value="${emp.salary}"> <label>Designation :</label> <input
				type="text" name="designation" value="${emp.designation}">

			<div class="btns">
				<button type="submit" class="update-btn">Update</button>
				<a href="./" class="home-btn">Home</a>
				 <a href="list" class="cancel-btn">Cancel</a>
			</div>
 	</form>
	</div>

	 

</body>
</html>