<%@page import="pack11.CustomerBean"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>

<style type="text/css">

body {
	background-image: url("aaae-commerce-3692440_1280.jpg");
	background-position: center;
	background-size: cover;
	background-repeat: repeat-y;
	margin: 0;
	padding: 0;
}

header{
position: fixed;
top: 0;
width: 100%;
background-color: rgb(225, 255, 225);
text-transform: uppercase;
font-family: sans-serif;
letter-spacing: 2px;
font-size: x-large;
font-weight: bolder;
opacity: 90%;
box-shadow: 0px 0px 20px rgb(0, 85, 0);
color: rgb(0, 85, 0);
}

table{
display: inline-block;
margin: 0 50px;
border: 1px gold solid;
border-radius: 5px;
box-shadow: 0px 0px 20px rgb(225, 255, 225);
text-align: center;
border-radius: 4px;
margin-top: 150px;

}
td{
background-color:rgb(225, 255, 225);
padding: 60px;
text-transform: uppercase;
opacity: 90%;
border-radius: 2.5px;
}

th{
color:rgb(255, 255, 91);
background-color: black;
opacity:90%;
font-family: monospace;
padding: 20px;
text-transform: uppercase;
font-size: x-large;
width: 400px;
font-weight: bolder;
border-radius: 3px;
letter-spacing: 2px;

}
button{
width: 250px;
text-transform: uppercase;
background-color: rgb(255, 255, 91);
font-family: sans-serif;
letter-spacing: 2px;
padding: 15px;
border-radius: 7px;
font-weight: bolder;
font-size:large;
color: black;
border:0;
box-shadow: 0px 0px 10px rgb(0, 85, 0);
opacity: 95%;
}
button:hover{
cursor: pointer;
background-color: gold;
}
#vs:hover{
background-color: gold;
}
#vs:active {
	font-size: medium;
	background-color: lime;
}
button:active {
	font-size: medium;
	background-color: orange;
}
footer{
position: fixed;
bottom: 0;
width: 100%;
background-color: rgb(0, 85, 0);
color: rgb(225, 255, 225);
text-transform: uppercase;
font-family: sans-serif;
letter-spacing: 2px;
font-size: x-large;
font-weight: bolder;
opacity: 90%;
box-shadow: 0px 0px 20px rgb(0, 85, 0);
}

</style>

</head>
<body><center>

<%

CustomerBean cb=(CustomerBean)session.getAttribute("cbean");

out.println("<header><marquee>!! Welcome "+cb.getFname()+" to the Online-Electronic-Store !!</marquee></header>");

%>
<table border="0" style=" border-collapse: collapse;">
<tr>
<th>To View & Shop</th>
</tr>
<tr>
<td style="opacity: 95%;"><a href="view2"><button type="submit" id="vs">Start Shopping</button></a></td>
</tr>
</table>

<table border="0" style=" border-collapse: collapse; box-shadow: 0px 0px 20px black; border: 1px black solid;">
<tr>
<th style="background-color: rgb(225, 255, 225); color: black;">Planning it For later?!</th>
</tr>
<tr>
<td style="background-color: black;"><a href="Logout"><button type="submit" style="box-shadow: 0px 0px 10px gold">Logout</button></a></td>
</tr>
</table>

<footer><marquee>!! buy more save more !! best offers !! best price !! sale is live !! hurry offers available till stock !!</marquee></footer>

</center>

</body>
</html>