<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Details</title>

<style>
body{
    font-family:Arial,sans-serif;
    background:#f4f4f4;
}

.container{
    width:600px;
    margin:50px auto;
    background:white;
    padding:20px;
    border-radius:10px;
    box-shadow:0 0 10px gray;
}

h2{
    text-align:center;
    color:#0a2a5c;
}

table{
    width:100%;
    border-collapse:collapse;
    margin-top:20px;
}

th,td{
    border:1px solid #ddd;
    padding:12px;
    text-align:center;
}

th{
    background:#0a2a5c;
    color:white;
}

a{
    text-decoration:none;
    background:#0a2a5c;
    color:white;
    padding:10px 20px;
    border-radius:5px;
}
</style>

</head>
<body>

<div class="container">

<h2>Student Details</h2>

<table>
    <tr>
        <th>ID</th>
        <td>${student.id}</td>
    </tr>

    <tr>
        <th>Name</th>
        <td>${student.name}</td>
    </tr>

    <tr>
        <th>Age</th>
        <td>${student.age}</td>
    </tr>

    <tr>
        <th>Email</th>
        <td>${student.email}</td>
    </tr>

    <tr>
        <th>Password</th>
        <td>${student.password}</td>
    </tr>

    <tr>
        <th>Gender</th>
        <td>${student.gender}</td>
    </tr>

    <tr>
        <th>Address</th>
        <td>${student.address}</td>
    </tr>
</table>

<br><br>

<a href="/search">Search Again</a>

</div>

</body>
</html>