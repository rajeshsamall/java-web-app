<%@page import="pack11.CustomerBean"%>
<%@page import="java.util.Iterator"%>
<%@page import="pack11.ProductBean"%>
<%@page import="java.util.ArrayList"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>

<style>
       body{
       background-image: url("Shopping_Electronics.png");
       background-size:  cover; 
       background-position: center;
       background-repeat: repeat-y;
       margin: 0;
       padding: 0;
       }

        th{
            padding: 10px;
            margin-left: 400px;
            font-size: medium;
            background-color: rgb(255, 255, 210);
            opacity: 95%;
            text-transform: uppercase;
            font-weight: bold;
            font-family: sans-serif;
            border: 1px darkorange solid;
            border-radius: 3px;
        }
        
        #pro:hover{
               
               background-color: darkred;
        }
        
        td {
        
            background-color: rgb(225, 225, 200);
            font-weight: bolder;
            font-size: x-large;
            opacity: 93%;
            padding: 10px;
            margin-left: 400px;
            text-align: center;   
            text-transform: uppercase;
            font-family: monospace;
            border: 1px darkorange solid;
            border-radius: 3px;
        }
        
        #bu:not(:hover){
        background-color: orange;
        font-size: small;
        }
        
        #bu:hover {
     
	           background-color: lime;
	           font-size: small;
        }
        #bu:active{
        font-size: x-small;
        }
        
        button:hover{
        
                background-color: orange;
        }
        
        button:active{
        font-size: x-small;
        }
        
        button{
            text-transform:uppercase;
            font-weight: bolder;
            cursor: pointer;
            background-color: rgb(115, 115, 255);
            font-size: small;
            border-radius: 4px;
        }
        
        table{
        margin-top:0;
        box-shadow:0px 0px 15px yellow;
        width: 1000px; 
        border-spacing:0.5px;
        border-radius: 5px;      
        border: 1px darkorange solid; 
        }
        
        header{
        margin-top: 0px;
            background-color: rgb(255, 255, 210);
            margin-bottom: 60px;
            opacity: 80%;
            box-shadow: 0px 0px 20px orange;
            font-family: sans-serif;
            font-weight: bold;
            text-transform: uppercase;
            word-spacing: 5px;
            letter-spacing: 2px;
        }
        
        h3{
        display: inline-block;
        margin:0px auto;
        font-family: sans-serif;
        text-shadow: 0.5px 0px 2px black;
        }
        
        hr{
        margin:0px auto;
        border:1px orange solid;
        opacity: 50%;
        }
        footer{
        position: fixed;
        bottom: 0;
        
        }
        
    </style>

</head>
<body><center>

<%

CustomerBean cb=(CustomerBean)session.getAttribute("cbean");

ArrayList<ProductBean> al=(ArrayList<ProductBean>)session.getAttribute("arraylist");

if(al==null)
{
	out.println("Sorry No Products Available");
}
else
{
	out.println("<HEADER><h3>Hello "+cb.getFname()+"</h3><hr><marquee>!! welcome to the festive sale !! shop now with the Best Price GUARANTEED !!</marquee></HEADER>");

	Iterator<ProductBean> i=al.iterator();
	
	out.println("<table>"+
	        "<tr>"+
			"<th>Product Code</th>"+
			"<th>Product Name</th>"+
			"<th>Product Brand</th>"+
			"<th>Product Price</th>"+
			"<th>Product Quantity</th>"+
			"<th>Action</th></tr>");
	
	while(i.hasNext())
	{
		ProductBean pb=i.next();

		out.println("<tr id='pro'><td>"+pb.getP_code()+"</td><td>"+pb.getP_name()+"</td><td>"+pb.getP_company()+"</td><td>"+pb.getP_price()+"</td><td>"+pb.getP_qty()+"</td>"+
		"<td><a href='buy?pcode="+pb.getP_code()+"'><button type='submit' id='bu'>Buy Now</button></a>"+"</td></tr>");		
	}
	out.println("</table>");
}
%>
<br><br>
<footer><a href="Logout"><button type="submit" style="margin-left: 35px; height: 30px; font-weight: bolder; border-radius:3px; width: 130px;">Logout</button></a></footer>

</center>

</body>
</html>