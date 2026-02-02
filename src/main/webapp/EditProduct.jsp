 <%@page import="pack11.ProductBean"%>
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
	background-color: whitesmoke;
	background-position: center;
	background-size:cover;
	background-repeat: no-repeat; 
	margin:0;
	padding:0;
}
header{
position: fixed;
top: 0;
width: 100%;
background-color: navy;
color: whitesmoke;
text-transform: uppercase;
font-weight: bolder;
font-family: sans-serif;
letter-spacing: 2px;
box-shadow: 0px 0px 10px blue;
font-size: x-large;
}
fieldset {
	border: 0;
	width: fit-content;
	margin:0 auto;
	box-shadow: 0px 0px 10px navy;
	padding: 40px;
	border-radius: 10px;
	background-color: rgb(238, 238, 238);
	opacity: 80%;
	text-align: left;
}
label{
display: inline-block;
padding: 5px;
line-height: 30px;
text-transform: uppercase;
font-family: monospace;
font-size: x-large;
font-weight: bolder;
letter-spacing: 2px;
text-shadow: 0.3px 0px 1px black;

}
input {
	margin: 0 10px;
	border: 0;
	box-shadow: 0px 0px 5px navy;
	border-radius: 3px;
	padding: 5px;
}
button {
	cursor: pointer;
	border: 0;
	border-radius: 4px;
	box-shadow: 0px 0px 5px navy;
	text-transform: uppercase;
	letter-spacing: 1px;
	width: 200px;
	padding: 5px;
	background-color: darkorange;
	display: inline-block;
	margin:0 80px;
}
#up{
display: block;
margin: 10px auto;
background-color: lime;
text-transform: uppercase;
font-family: sans-serif;
font-weight: bolder;
}
#up:hover{
background-color: orange;
}
#up:active{
background-color: blue;
}
button:hover{
background-color: lime;
}
button:active{
background-color: blue;
}

span{
display:block;
text-transform: uppercase;
font-family: sans-serif;
font-size: large;
font-weight: bolder;
letter-spacing: 2px;
padding-top: 30px;
text-shadow: 0.3px 0px 1px black;
}
span b{
text-decoration: underline;
}

</style>

</head>
<body><center><b>

<%

AdminBean abean=(AdminBean)session.getAttribute("abean");

ProductBean pb=(ProductBean)request.getAttribute("pbean");

out.println("<header><marquee>Hello "+abean.getA_fname()+" welcome to the 'edit live product section'</marquee></header><br><br><span>Editing for: <b>["+pb.getP_code()+" | "+pb.getP_name()+" | "+pb.getP_company()+"]</b></span>");

%>
<br><br><br>
<fieldset>
<form action="update" method="post">

<label for="npp">New Product Price</label> <input type="text" name="pprice" value="<%= pb.getP_price()%>" id="npp" style="margin-right: 100px;">

<label for="npq">New Product Quantity</label> <input type="number" name="pqty" value="<%= pb.getP_qty() %>" min="0" id="npq">

<input type="hidden" name="pcode" value="<%= pb.getP_code() %>">
<br><hr style="margin-top: 30px; ">

<button type="submit" id="up">Update</button>

</form>
<hr style="margin-bottom: 40px;">
<a href="AddProduct.html"><button type="submit" style="font-weight: bolder;">Add New Product</button></a>

<a href="view1"><button type="submit" style="font-weight: bolder;">View Live Products</button></a>

<a href="Logout"><button type="submit" style=" font-weight: bolder;">Logout</button></a>

</fieldset>
</body>
</html>