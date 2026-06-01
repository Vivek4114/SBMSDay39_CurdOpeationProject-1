<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee Details</title>

<style>
body {
    font-family: Arial, sans-serif;
    background: linear-gradient(to right, #74ebd5, #9face6);
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
    margin: 0;
}

/* Card */
.card {
    background: white;
    padding: 30px;
    border-radius: 12px;
    width: 350px;
    box-shadow: 0 6px 18px rgba(0, 0, 0, 0.25);
}

/* Heading */
h2 {
    text-align: center;
    margin-bottom: 20px;
    color: #333;
}

/* Rows */
.row {
    margin: 10px 0;
    font-size: 16px;
    overflow: hidden;
}

.label {
    font-weight: bold;
    color: #333;
}

.value {
    float: right;
    color: #555;
}

/* Button container */
.btns {
    margin-top: 20px;
    text-align: center;
}

/* Common button style */
.btns a {
    display: inline-block;
    text-decoration: none;
    padding: 10px 14px;
    border-radius: 6px;
    color: white;
    margin: 6px;
    font-size: 14px;
    font-weight: 500;
    transition: all 0.3s ease;
}

/* Hover effect */
.btns a:hover {
    transform: translateY(-2px);
    box-shadow: 0 4px 10px rgba(0,0,0,0.2);
    opacity: 0.95;
}

/* Edit button */
.edit {
    background: #2196F3;
}

/* Delete button */
.delete {
    background: #f44336;
}

/* List button */
.list-btn {
    background: #6c757d;
}

/* Home button (premium look) */
.home-btn {
    background: linear-gradient(135deg, #ff7e5f, #feb47b);
    font-weight: bold;
    letter-spacing: 0.5px;
}
</style>

</head>
<body>

	<div class="card">
		<h2>Employee Details</h2>

		<div class="row">
			<span class="label">Id:</span> <span class="value" >${empObj.id}</span>
		</div>

		<div class="row">
			<span class="label">Name:</span> <span class="value">${empObj.name}</span>
		</div>

		<div class="row">
			<span class="label">Department:</span> <span class="value">${empObj.department}</span>
		</div>

		<div class="row">
			<span class="label">Salary:</span> <span class="value">${empObj.salary}</span>
		</div>

		<div class="row">
			<span class="label">Designation:</span> <span class="value">${empObj.designation}</span>
		</div>

		<div class="btns">
   			 <a class="edit" href="edit?id=${empObj.id}">Edit</a> 
    		<a class="delete" href="delete?id=${empObj.id}">Delete</a>
    
 		  
		</div>
	</div>

</body>
</html>