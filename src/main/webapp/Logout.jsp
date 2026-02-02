<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>

<style type="text/css">

footer{
position: fixed;
bottom: 0;
width: 100%;
background-color: rgb(204, 204, 204);
text-transform: uppercase;
font-weight: bolder;
font-family: monospace;
letter-spacing: 2px;
height: 25px;
opacity: 90%;
padding-top: 5px;
font-size: x-large;
box-shadow: 0px 0px 10px black;
}

</style>
</head>
<body><center>

<%

session.invalidate();
out.println("<footer id='footer'></footer>");

%>
<script>

const footer = document.getElementById("footer");
const messages = ["Logged ", "Out ", "Successfully"];
let i = 0;

function showNext() {
  if(i < messages.length){
    footer.innerHTML += messages[i];
    i++;
    setTimeout(showNext, 400); // 20 milliseconds delay
  }
}

showNext();
</script>

<jsp:include page="index.html"/>
</body>
</html>