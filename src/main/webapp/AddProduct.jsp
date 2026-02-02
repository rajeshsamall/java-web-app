<%@page import="pack11.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<style type="text/css">

body {
	background-color: rgb(225, 255, 225);
	background-position: center;
	background-size: cover;
	margin: 0;
	padding:0;
}
header{
position: fixed;
top:0;
width: 100%;
text-transform: uppercase;
font-family: sans-serif;
font-weight: bolder;
font-size: x-large;
letter-spacing: 2px;
box-shadow: 0px 0px 20px black;

background-color: lime;
color: black;
}

fieldset {
	background-color: rgb(225, 255, 225);
	opacity: 95%;
	width: fit-content;
	margin: 0 auto;
	border: 0;
	box-shadow: 0px 0px 10px rgb(225, 255, 225);
	border-radius: 4px;
	padding: 20px;
	border-radius: 7px;
}

button {
	background-color: orange;
	cursor: pointer;
	width: 250px;
	border-radius: 4px;
	box-shadow: 0px 0px 10px black;
	padding: 10px;
	text-transform: uppercase;
	font-family: monospace;
	font-size: x-large;
	font-weight: bolder;
	letter-spacing: 2px;
	display: block;
	line-height: 30px;
	margin-bottom: 30px;
}
button:hover{
background-color: gold;
}
button:active {
	background-color: lime;
	font-size: larger;
}
SPAN{
display:block;
text-transform: uppercase;
font-family: monospace;
font-size: x-large;
font-weight: bolder;
letter-spacing: 2px;
text-shadow:0.3px 0px 1px black;
margin:0;
padding: 0;
border-radius: 5px;

}
a{
text-decoration: none;
}

footer{
position: fixed;
bottom: 0;
width: 100%;
background-color: black;
color: gold;
text-transform: uppercase;
font-family: sans-serif;
font-weight: bolder;
font-size: x-large;
letter-spacing: 2px;
box-shadow: 0px 0px 20px gold;
opacity: 90%;

}
</style>

</head>
<body><center>

<%

 AdminBean abean=(AdminBean)session.getAttribute("abean");

String data=(String)request.getAttribute("msg");

out.println("<header>"+abean.getA_fname()+" | "+data+"</header>");

%>
<hr style="border-color: darkgreen; margin-bottom: 10px; margin-top: 60px;">
<fieldset style="border:0px; padding: 0px; margin-top: 0px; margin-bottom: 0px;"><span>PLEASE SELECT ANY OPTION TO CONTINUE</span></fieldset>
<hr style="border-color: darkgreen; margin-bottom: 40px;">

<fieldset style="margin-bottom: 40px;">
<a href="AddProduct.html"><button type="submit">Add new Product</button></a>
<hr style="border-color: darkgreen;  margin-top: 0px; margin-bottom: 20px;">

<a href="view1"><button type="submit">View live Product</button></a>
<hr style="border-color: darkgreen; margin-bottom: 20px;">

<a href="Logout"><button type="submit">Logout</button></a>
</fieldset>

<footer><marquee><span style="text-decoration: underline;">|Product is now Live on the Website for the Customers globally|</span></marquee></footer>
</body>
</html>