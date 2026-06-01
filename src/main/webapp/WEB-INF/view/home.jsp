<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee Dashboard</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background: linear-gradient(to right, #ff7e5f, #feb47b);
        margin: 0;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }

    .container {
        background: #fff;
        padding: 40px;
        border-radius: 15px;
        text-align: center;
        box-shadow: 0 6px 20px rgba(0,0,0,0.3);
        width: 350px;
    }

    h1 {
        font-size: 22px;
        margin-bottom: 30px;
        color: #333;
    }

    .menu-btn {
        display: block;
        width: 100%;
        margin: 10px 0;
        padding: 12px;
        text-decoration: none;
        color: white;
        border-radius: 8px;
        font-size: 16px;
        transition: 0.3s;
    }

    .list {
        background-color: #4CAF50;
    }

    .view {
        background-color: #2196F3;
    }

    .add {
        background-color: #ff9800;
    }

    .menu-btn:hover {
        opacity: 0.85;
        transform: scale(1.03);
    }
</style>

</head>
<body>

<div class="container">
    <h1>Employee Management</h1>

    <a href="list" class="menu-btn list">📋 View Employee List</a>
    <a href="show" class="menu-btn view">🔍 View Employee</a>
    <a href="add" class="menu-btn add">➕ Add Employee</a>
</div>

</body>
</html>