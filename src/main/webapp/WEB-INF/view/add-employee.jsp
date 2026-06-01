<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee Form</title>

<style>
    body {
        margin: 0;
        padding: 0;
        font-family: Arial, sans-serif;
        background: linear-gradient(to right, #667eea, #764ba2);
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .container {
        background: white;
        padding: 30px 40px;
        border-radius: 12px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        width: 350px;
    }
    
    .extra-btns {
    margin-top: 15px;
    text-align: center;
}

.extra-btns a {
    display: inline-block;
    margin: 5px;
    padding: 8px 15px;
    border-radius: 6px;
    text-decoration: none;
    color: white;
    font-size: 14px;
    transition: 0.3s;
}

/* List button */
.list-btn {
    background-color: #6c757d;
}

.list-btn:hover {
    background-color: #5a6268;
}

/* Home button */
.home-btn {
    background: linear-gradient(to right, #ff7e5f, #feb47b);
}

.home-btn:hover {
    background: linear-gradient(to right, #ff6a4a, #fda763);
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
        color: #555;
    }

    input {
        width: 100%;
        padding: 10px;
        margin-top: 5px;
        border-radius: 6px;
        border: 1px solid #ccc;
        outline: none;
        transition: 0.3s;
    }

    input:focus {
        border-color: #667eea;
        box-shadow: 0 0 5px rgba(102,126,234,0.5);
    }

    .btn {
        width: 100%;
        margin-top: 20px;
        padding: 10px;
        background: #667eea;
        color: white;
        border: none;
        border-radius: 6px;
        font-size: 16px;
        cursor: pointer;
        transition: 0.3s;
    }

    .btn:hover {
        background: #5a67d8;
    }
</style>

</head>
<body>

<div class="container">
    <h2>Employee Details</h2>

    <form action="add" method="POST">

        <label>Name :</label>
        <input type="text" name="name" placeholder="Enter Employee Name" required>

        <label>Department :</label>
        <input type="text" name="department" placeholder="Enter Department" required>

        <label>Salary :</label>
        <input type="number" name="salary" placeholder="Enter Salary" required>

        <label>Designation :</label>
        <input type="text" name="designation" placeholder="Enter Designation" required>

        <input type="submit" value="Submit" class="btn">
 
    </form>
</div>

</body>
</html>