<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Search Student</title>

<style>
body{
    font-family:Arial,sans-serif;
    background:#f4f6f9;
}

.container{
    width:450px;
    margin:80px auto;
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0 0 15px rgba(0,0,0,0.2);
}

h2{
    text-align:center;
    color:#2c3e50;
}

input[type="number"]{
    width:100%;
    padding:12px;
    margin:15px 0;
    border:1px solid #ccc;
    border-radius:5px;
}

button{
    width:100%;
    padding:12px;
    background:#4CAF50;
    color:white;
    border:none;
    border-radius:5px;
    font-size:16px;
    cursor:pointer;
}

button:hover{
    background:#388E3C;
}

a{
    text-decoration:none;
    display:block;
    text-align:center;
    margin-top:15px;
    color:blue;
}
</style>

</head>
<body>

<div class="container">

<h2>Search Student</h2>

<form action="searchStudent" method="get">

    <label>Enter Student ID</label>

    <input type="number"
           name="id"
           placeholder="Enter Student ID"
           required>

    <button type="submit">Search</button>

</form>

<a href="/">⬅ Back to Dashboard</a>

</div>

</body>
</html>