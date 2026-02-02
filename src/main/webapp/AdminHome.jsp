<%@page import="pack11.AdminBean"%>

<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>

<style type="text/css">


td{
background-color:white;
padding: 60px;
text-transform: uppercase;
opacity: 92%;
border-radius: 2.5px;
}

th{
background-color: rgb(0, 145, 255);
opacity:92%;
font-family: monospace;
padding: 20px;
text-transform: uppercase;
font-size: large;
width: 400px;
font-weight: bolder;
border-radius: 1px;
}

button{
width: 250px;
text-transform: uppercase;
background-color: rgb(0, 145, 255);
font-family: sans-serif;
letter-spacing: 2px;
padding: 15px;
opacity: 92%;
border-radius: 5px;
}

h3{
text-transform: uppercase;
font-family: sans-serif;
background-color: rgb(0, 145, 255);
margin-bottom: 100px;
margin-top: 0px;
padding: 0 0;
box-shadow: 0px 0px 20px navy;
opacity: 90%;
letter-spacing: 2px;
word-spacing: 5px;
}

body{
background-image: url("e-commerce-9mc3i2d61p31o76n.jpg");
background-position: center;
background-size: cover;
padding: 0 0;
margin:0 0;
}
table{
display: inline-block;
margin: 0 50px;
border: 2px navy solid;
border-radius: 5px;
box-shadow: 0px 0px 20px navy;
text-align: center;
border-radius: 5px;
}

button:hover{
cursor: pointer;
background-color: orange;
}
button:active{
letter-spacing:1px;
width: 200px;
}

#lg:not(:hover){
background-color: orange;
width:150px;
padding: 10px;
}
#lg:hover{
background-color: rgb(0, 145, 255);
width:150px;
padding: 10px;
}
#lg:active{
width: 120px;
}

</style>


</head>
<body><center>

<%

AdminBean abean=(AdminBean)session.getAttribute("abean");
out.println("<h3><marquee>Welcome "+abean.getA_fname()+" To The Product Management Section</marquee></h3><br>");
%>


<table border="0" style=" border-collapse: collapse;">
<tr>
<th>To View/Edit/Delete Product</th>
</tr>
<tr>
<td><a href="view1"><button type="submit" style="font-weight: bolder;">Live Products</button></a></td>
</tr>
</table>

<table border="0" style=" border-collapse: collapse;">
<tr>
<th>To Add New Product To live Store</th>
</tr>
<tr>
<td style=""><a href="AddProduct.html"><button type="submit" style="font-weight: bolder;">Add New Product</button></a></td>
</tr>
</table>

<br><br>
<a href="Logout"><button id="lg" type="submit" style=" font-weight: bolder; margin-top: 20px;">Logout</button></a>

</body>
</html>