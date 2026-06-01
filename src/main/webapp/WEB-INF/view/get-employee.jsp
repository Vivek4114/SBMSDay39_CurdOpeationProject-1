<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Search Employee</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background: linear-gradient(to right, #36d1dc, #5b86e5);
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }

    .container {
        background: #fff;
        padding: 30px;
        border-radius: 12px;
        width: 300px;
        box-shadow: 0 5px 15px rgba(0,0,0,0.3);
        text-align: center;
    }

    h2 {
        margin-bottom: 20px;
        color: #333;
    }

    label {
        display: block;
        font-weight: bold;
        margin-bottom: 8px;
        text-align: left;
    }

    input[type="number"] {
        width: 100%;
        padding: 8px;
        border-radius: 6px;
        border: 1px solid #ccc;
        margin-bottom: 15px;
        outline: none;
    }

    input[type="number"]:focus {
        border-color: #5b86e5;
    }

    input[type="submit"] {
        width: 100%;
        padding: 10px;
        border: none;
        border-radius: 6px;
        background-color: #5b86e5;
        color: white;
        font-size: 15px;
        cursor: pointer;
    }

    input[type="submit"]:hover {
        background-color: #3f6ad8;
    }
</style>

</head>
<body>

<div class="container">
    <h2>Search Employee</h2>

    <form action="displayEmp" method="GET">
        <label>Enter Employee ID</label>
        <input type="number" name="id" placeholder="Enter ID" required>

        <input type="submit" value="Search">
    </form>
</div>

</body>
</html>