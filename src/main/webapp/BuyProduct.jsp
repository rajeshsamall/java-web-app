<%@page import="pack11.CustomerBean"%>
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
background-image: url("Best-Wholesale-E-commerce-Platforms-for-B2B-Businesses.png");
background-position: center;
background-repeat: no-repeat;
margin: 0;
padding: 0;
}

header{
		background-color: rgb(213, 213, 0);
		margin: 0;
		padding: 0;
		margin-bottom: 80px;
		text-transform: uppercase;
		font-family: sans-serif;
		font-weight: bolder;
		font-size: large;
		letter-spacing: 2px;
		color: black;
		word-spacing: 5px;
		opacity: 90%;
		box-shadow: 0px 0px 20px darkgreen;
}

footer{
color:rgb(213, 213, 0);
position: fixed;
bottom: 0px;
width: 100%;
text-transform: uppercase;
font-family: sans-serif;
background-color: rgb(36, 96, 81);
		font-weight: bolder;
		font-size: large;
		letter-spacing: 2px;
		word-spacing: 5px;
		opacity: 90%;
		box-shadow: 0px 0px 10px darkgreen;
		text-decoration: underline;
}

fieldset {
	width: fit-content;
	margin: 0 auto;
	border:0px;
	box-shadow: 0px 0px 20px darkgreen;
	border-radius: 10px;
	background-color: rgb(210, 255, 210);
	opacity: 89%;
	padding: 30px;
}
label{
width: 150px;
text-transform: uppercase;
font-family: monospace;
font-weight: bolder;
font-size: large ;
text-align: left;
padding-right: 0px;
display: inline-block;
text-shadow: 0.3px 0px 1px black;
letter-spacing: 1px;
}
input{
width: 150px;
text-align: center;
box-shadow: 0px 0px 5px darkgreen;
border: 0px;
border-radius: 3px;
text-transform: uppercase;
font-weight: bolder;
font-size: small;
font-family: sans-serif;
letter-spacing: 1px;
}
button{
margin-top: 20px;
cursor: pointer;
padding: 3px;
border-radius: 4px; 
background-color: rgb(213, 213, 0);
text-transform: uppercase;
font-weight: bolder;
font-size: samll;
border: 0px darkgreen solid;
box-shadow: 0px 0px 5px darkgreen;
font-family: sans-serif;
letter-spacing: 0.5px;
margin-top: 10px;
}
button:active {
	font-size:x-small;
	background-color: lime;
	font-weight: bolder;
	
}

legend {
text-transform: uppercase;
font-weight: bolder;
font-size: large;
margin: auto;
color: black;
font-family: sans-serif;
box-shadow: 0px 0px 20px darkgreen;
background-color: rgb(213, 213, 0);
height: -40px;
letter-spacing: 2px;
opacity: 90%;
border-radius: 4px;
}

hr{
margin-top: 10px;
border: 1px green solid;
margin-bottom: 0px;
}

</style>

</head>
<body><center>

<%

CustomerBean cb=(CustomerBean)session.getAttribute("cbean");

ProductBean pb=(ProductBean)request.getAttribute("pbean");

%>

<header>Please Add the Required Quantity To Proceed</header>

<form action="update2" method="post">
<fieldset>
<legend>CheckOut</legend>

<label for="pcode">Product Code</label>
<input type="text" name="pcode" id="pcode" value="<%= pb.getP_code()%>"  readonly="readonly">
<br><br>
<label for="pname">Product Name</label>
<input type="text" name="pname" id="pname" value="<%= pb.getP_name()%>"  readonly="readonly">
<br><br>
<label for="pcompany">Product Brand</label>
<input type="text" name="pcompany" id="pcompany" value="<%= pb.getP_company()%>" readonly="readonly">
<br><br>
<label for="pprice">unit Price(INR)</label>
<input type="text" name="pprice" id="pprice" value="<%= pb.getP_price()%>" readonly="readonly">
<br><br>
<label for="pqty">Units In-Stock</label>
<input type="number" name="pqty" id="pqty" value="<%= pb.getP_qty()%>" readonly="readonly">
<br><br>
<label for="qty">Add Quantity</label>
<input type="number" name="qty" id="qty" min="1" max="<%= pb.getP_qty() %>" value="1">
<br><br>
<hr>
<button type="submit">Confirm & Proceed</button>

</fieldset>
</form>
<footer><MARQUEE>!!<span style="text-decoration: underline;"> MONSOON SALE IS NOW LIVE !! SHOP MORE TO SAVE MORE </span>!!</MARQUEE></footer>
</center>
</body>
</html>