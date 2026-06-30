<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Courses</title>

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
    padding:10px;
    text-align:center;
}

th{
    background:#0a2a5c;
    color:white;
}

button{
    padding:8px 15px;
    background:#0a2a5c;
    color:white;
    border:none;
    cursor:pointer;
}
</style>

</head>
<body>

<div class="container">

<h2>Manage Courses</h2>

<form>

<table>

<tr>
    <td>Course ID</td>
    <td><input type="text" name="courseId"></td>
</tr>

<tr>
    <td>Course Name</td>
    <td><input type="text" name="courseName"></td>
</tr>

<tr>
    <td>Duration</td>
    <td><input type="text" name="duration"></td>
</tr>

<tr>
    <td>Course Fee</td>
    <td><input type="number" name="fee"></td>
</tr>

<tr>
    <td colspan="2">
        <button type="submit">Save Course</button>
    </td>
</tr>

</table>

</form>

</div>

</body>
</html>