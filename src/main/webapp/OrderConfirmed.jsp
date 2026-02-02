<%@page import="java.security.Timestamp"%>
<%@page import="java.time.Instant"%>
<%@page import="java.util.Date"%>
<%@page import="java.util.Iterator"%>
<%@page import="java.util.ArrayList"%>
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
  background-image: url("keyboard_key_of_online_shopping_with_cart_full_of_cubes_stock_photo_Slide01.jpg");
  background-position: center;
  background-size: 100%;
  background-repeat: no-repeat;
  margin: 0;
  padding: 0;
}

header{
background-color: rgb(0, 215, 0);
text-transform: uppercase;
font-family: monospace;
font-size:large;
font-weight: bolder;
height: 40px;
padding-top: 0px;
letter-spacing: 2px;
position: fixed;
top: 0;
width: 100%;
opacity: 90%;
box-shadow: 0px 0px 10px black;
}

hr{
margin-bottom: 0px;
margin-top: 0px;
border-color: black;
}

#ofs{
margin-top: 70px;
background-color: rgb(239, 239, 239); 
opacity: 95%;
width: 700px;
border:0px;
box-shadow: 0px 0px 40px white;
border-radius: 10px;
text-align: center;
}

fieldset{
width: fit-content;
margin: 0 auto;
text-align: left;
margin-top: 2px;
border: 0px;
box-shadow: 0px 0px 40px white;
border-radius: 7px;
margin-bottom: 0px;
}

label{
display: inline-block;
padding: 10px;
text-transform: uppercase;
font-family: monospace;
font-size: large;
font-weight: bolder;
letter-spacing: 1px;
}

legend {
    text-decoration:underline;
	text-align: left;
	padding-left: 0px;
	text-transform: uppercase;
	font-weight: bolder;
	font-family: sans-serif;
	letter-spacing: 1px;
	margin-bottom: 0px;
	box-shadow: 0px 0px 50px white;
	border-radius: 5px;
	text-shadow: 0.3px 0px 1px black;
	background-color: rgb(239, 239, 239);
}

span{
   text-transform: uppercase;
	font-weight: bolder;
	font-family: monospace;
	letter-spacing: 2px;
	font-size: large;
}

table{
width: fit-content;
margin: 0 auto;
margin-top: 7px;
text-align: center;
text-transform: uppercase;
border-collapse: collapse;
font-family: monospace;
font-size: large;

letter-spacing: 1.5px;
}

th{
padding: 10px;
}

footer{
position: fixed;
bottom: 0;
width: 100%;
background-color: orange;
opacity: 90%;
text-transform: uppercase;
font-family: sans-serif;
letter-spacing: 2px;
font-weight: bolder;
box-shadow: 0px 0px 10px black;
}
button{
display: inline-flex;
justify-content: space-between;
box-shadow: 0px 0px 3px black;
border-radius: 4px;
cursor: pointer;
text-transform: uppercase;
font-weight: bolder;
}
button:hover{
background-color: blue;
}
#cs{
background-color: lime;
font-size: small;
}
#cs:hover{
background-color: orange;
}
#cs:active{
background-color: blue;
font-size: x-small;
}

button{
background-color: orange
}

button:active{
background-color: blue;
}

</style>

</head>
<body><center>

<%

CustomerBean cb=(CustomerBean)session.getAttribute("cbean");
ArrayList<ProductBean> al=(ArrayList<ProductBean>)session.getAttribute("arraylist");


if(al==null)
{
	String odata=(String)request.getAttribute("omsg");
	out.println(odata);
}
else
{
	Iterator<ProductBean> i=al.iterator();
	
	while(i.hasNext())
	{
		
		ProductBean pb=i.next();
		if(pb.getP_code().equals(request.getParameter("pcode")))
		{
		
		int price=Integer.parseInt(pb.getP_price());
		int qty=Integer.parseInt((String)request.getParameter("qty"));		
		int total=price*qty;
		
		out.println("<header>!! ORDER PLACED SUCCESSFULLY !!<BR><hr>Thank You for Shopping With us <b>"+cb.getFname()+"</b></header>");
				
%>

<fieldset id="ofs">
<legend>Billing and Shipping Details</legend>
<hr style="margin-top: 7px;">
<% 	
Date current=new Date();


		long order=System.currentTimeMillis();		
		out.println("<span>ORDER NUMBER: #OES"+order+"</span><HR style='margin-bottom: 5px'><b style='text-transform: uppercase; font-family: sans-serif; letter-spacing: 2px;'>["+pb.getP_company()+" "+pb.getP_name()+"]</b>");		
		
		out.println("<fieldset><table border='1'><tr><th>Ordered Quantity</th><th>Unit Price</th></tr><tr><td>"+qty+"</td><td>Rs "+price+"/-</td></tr><tr><th>Grand Total</th><th>Rs "+total+"/-</th></tr></table><hr style='margin-top: 10px;'>");
		out.println("<LABEL>Billing Amount(incl taxes):</LABEL><b> Rs "+total+"/-</b><br><hr style='margin-top: 0px'>");
		out.println("<LABEL>Shipping Address:</LABEL><b> "+cb.getAddr()+"<hr style='magin-top: 2px;'><label>Order Date: "+current+"</b><label>");
		
		break;
		}
	}
			
}
%>
</fieldset>
<br><hr style="margin-bottom: 6px; margin-top: 0px;">
<a href="view2"><button type="submit" id="cs">CONTINUE SHOPPING</button></a>
<a href="Logout"><button type="submit" style="margin-left: 600px;">Logout</button></a>
</fieldset>

<br><br><br><br>
<footer><marquee style=" text-decoration:underline overline double tomato;">Keep Shopping With OnlineElectronicStore!!=====**Great Offers Best Price**=====Monsoon Sale is Now LIVE!!</marquee></footer>
</center>

</body>
</html>