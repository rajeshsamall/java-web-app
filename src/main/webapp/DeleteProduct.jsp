<%@page import="pack11.AdminBean"%>
<%@page import="pack11.ProductBean"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>

<style type="text/css">

body{
background-position:center;
background-size: cover;
background-repeat: no-repeat;
margin: 0;
padding: 0;
background-image: url("e-commerce-hero-dam-image-en-31561--data.jpg");
}

header{
position: fixed;
top: 0;
width: 100%;
background-color: rgb(255, 100, 100);
text-transform: uppercase;
font-family: sans-serif;
font-size: x-large;
font-weight: bolder;
letter-spacing: 2px;
box-shadow: 0px 0px 20px black;
opacity: 90%;
}
h4{
margin-top: 80px;
margin-bottom:0px;
text-transform: uppercase;
font-family: sans-serif;
font-size: x-large;
font-weight: bolder;
letter-spacing: 1px;
background-color: yellow;
opacity: 90%;
border-bottom: 1px red solid;
box-shadow: 0px 0px 10px black;
}
h1 {
	text-transform: uppercase;
font-family: monospace;
font-size: xx-large;
font-weight: bolder;
letter-spacing: 2px;
text-decoration:  ;
background-color: rgb(255, 100, 100);
opacity: 95%;
margin-bottom: 50px;
margin-top: 0px;
border-bottom: 1px red solid;
box-shadow: 0px 0px 10px yellow;
}

SPAN{
display:inline-block;
text-transform: uppercase;
font-family: monospace;
font-size: x-large;
font-weight: bolder;
letter-spacing: 2px;
background-color: yellow;
margin:0;
padding: 0;
border-radius: 5px;

}
button {
	background-color: darkorange;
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
}
button:hover{
background-color: green;
}
button:active {
	background-color: blue;
}
fieldset {
	background-color: yellow;
	opacity: 95%;
	width: fit-content;
	margin: 0 auto;
	border: 0;
	box-shadow: 0px 0px 10px yellow;
	border-radius: 4px;
	padding: 0.5px;
	
}

</style>

</head>
<body><center>

<%

String data=(String)request.getAttribute("msg");

AdminBean abean=(AdminBean)session.getAttribute("abean");

ProductBean  pb=(ProductBean)request.getAttribute("details");

out.println("<header>"+abean.getA_fname()+" !! "+data+" !!</header><h4>[Deleted Product Details]</h4><h1>|"+pb.getP_code()+" | "+pb.getP_name()+" | "+pb.getP_company()+" | "+pb.getP_price()+" | "+pb.getP_qty()+"|</h1>");

%>

<fieldset style="border:0px; padding: 0px; margin-top: 0px;"><span>PLEASE SELECT ANY OPTION TO CONTINUE</span></fieldset>
<br><br>

<fieldset style="margin-bottom: 40px;">
<a href="AddProduct.html"><button type="submit">Add new Product</button></a>
</fieldset>

<fieldset style="margin-bottom: 40px;">
<a href="view1"><button type="submit">View live Product</button></a>
</fieldset>

<fieldset style="margin-bottom: 40px;">
<a href="Logout"><button type="submit">Logout</button></a>
</fieldset>

</center></body>
</html>