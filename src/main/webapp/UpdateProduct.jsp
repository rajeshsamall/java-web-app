<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>

<style type="text/css">

body{
background-color: rgb(238, 238, 255);
margin: 0;
padding: 0;
}

header{
background-color: rgb(0, 215, 0);
text-transform: uppercase;
font-family: monospace;
font-size: xx-large;
font-weight: bolder;
height: 50px;
padding-top: 10px;
letter-spacing: 2px;
}
fieldset {
	width: fit-content;
	margin: 0 auto;
	padding: 40px;
	border:0px;
	box-shadow: 0px 0px 10px black;
	border-radius: 10px;
}
h2{
margin-top: 0px;
text-decoration: underline;
font-family: monospace;
margin-bottom: 25px;
text-shadow: 0.3px 0px 1.5px black;
letter-spacing: 1px;
}

th{
padding: 10px;
}
button {
	background-color: rgb(115, 115, 255);
	cursor: pointer;
	border-radius: 3px;
	text-transform: uppercase;
	font-size: large;
	font-weight: bolder;
	box-shadow: 0px 0px 5px black;
	width: 400px;
	height: 50px;
}

#lout:hover{
background-color: rgb(115, 115, 255);
}

#lout:not(:hover){
background-color: orange;
}
#lout:active{
background-color: orange;
}

#lout{
width: 100px;
height: 30px;
}

button:hover {
	background-color: orange;
} 
button:active{
    background-color: rgb(115, 115, 255);
}


</style>

</head>
<body><center>

<%

String data=(String)request.getAttribute("msg");

out.println("<header>!! "+data+" !!</header>");

%>
<br><br>
<fieldset>
<h2>PLEASE SELECT ANY OPTION TO CONTINUE</h2>
<hr style="margin-bottom: 20px;">
<table border="0">
<tr><th><a href="AddProduct.html"><button>Add MORE ProductS</button></a></th>
<th><a href="view1"><button>View UPDATED LIVE ProductS</button></a></th>
</tr>
</table>
<hr style="margin-bottom: 40px; margin-top: 20px;">
<a href="Logout"><button id="lout">Logout</button></a>
</fieldset>
</body>
</html>