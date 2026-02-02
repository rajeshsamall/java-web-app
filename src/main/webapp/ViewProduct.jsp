<%@page import="java.util.Comparator"%>
<%@page import="pack11.AdminBean"%>
<%@page import="pack11.ProductBean"%>
<%@page import="java.util.Iterator"%>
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
       background-image: url("pictures-mxicxzb5ysgpep7w.jpg");
       background-size:  100%; 
       background-position: center;
       background-repeat: no-repeat;
       margin: 0 0;
       padding: 0 0;
       }

        th{
            border: 1.5px navy solid;
            padding: 10px;
            margin-left: 400px;
            font-size: medium;
            background-color: rgb(0, 145, 255);
            opacity: 85%;
            text-transform: uppercase;
            font-family: sans-serif;
        }
        
        td {
            border: 1px navy solid;
            background: rgb(234, 234, 255);
            font-weight: bolder;
            font-size: x-large;
            opacity: 90%;
            padding: 10px;
            margin-left: 400px;
            text-align: center;
            text-transform: uppercase;
            font-family: monospace;
        }
        .trData:hover{
            zoom: 102%;
            background-color: blue;
        }
        
        button:hover{
        
                background-color: orange;
        }
        
        button{
            
            font-weight: bolder;
            background-color: rgb(0, 145, 255);
            cursor: pointer;
            text-transform: uppercase;
            border-radius: 3px;
        }
        
        #log:hover{
            background-color: rgb(0, 145, 255);
        }
        #log:not(:hover){
        background-color: orange;
        }
        
        table{
        margin:auto;
        box-shadow: 0px 0px 20px navy;  
        border-radius: 5px; 
        width: 1000px;
        border-collapse: collapse;
        border: 2px navy solid;
        margin-top: 40px;
        }
        
         hr{
        margin-top: 36px;
        margin-bottom: 10px;
        border-color: white;
        }
        
        #line{
        margin-top: 0px;
        margin-bottom: 1px;
        border-color: navy;
        opacity: 30%;        
        }
        
        div{
        display: flex;
        justify-content: space-between;
        }
        
        #log{
        
        width: 120px;
        padding:5px 0;
        margin-right: 10px;
        font-size: medium;
        }
        #add{
        width: 180px;
        padding:5px 0;
        margin-left: 10px;
        font-size: medium;
        }
        
        header{
        background-color: rgb(0, 145, 255);
        text-transform: uppercase;
        text-align: center;
        opacity: 85%;
        height: 45px ;
        font-family: sans-serif;
        letter-spacing: 2px;
        font-weight: bold;
        position: fixed;
        top: 0;
        width: 100%;
        
        }
    </style>

</head>
<body>

<%
AdminBean abean=(AdminBean)session.getAttribute("abean");

ArrayList<ProductBean> al=(ArrayList<ProductBean>)session.getAttribute("arraylist");

if(al==null)
{
	out.println("No Products Found");
}
else
{
    al.sort(Comparator.comparing(ProductBean::getP_code));
    
    //Collection.sort(al,Comparator.comparing(ProductBean::getP_code));

	
	out.println("<header>Hello <b>"+abean.getA_fname()+"</b> welcome<br><hr id='line'>");
	out.println("<marquee>AVAILABLE PRODUCTS LIVE ON WEBSITE</marquee></header><br><br>");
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

		out.println("<tr class='trData'><td>"+pb.getP_code()+"</td><td>"+pb.getP_name()+"</td><td>"+pb.getP_company()+"</td><td>"+pb.getP_price()+"</td><td>"+pb.getP_qty()+"</td>"+
		"<td><a href='edit?pcode="+pb.getP_code()+"'><button type='submit' id='bu'>Edit</button></a>"+"|"+"<a href='delete?pcode="+pb.getP_code()+"'><button type='submit' id='bu'>Delete</button></a>"+"</td></tr>");		
	}
	out.println("</table>");
}

%>



<div>
<a href="AddProduct.html"><button id="add" type="submit" style="font-weight: bolder;">Add New Product</button></a>

<a href="Logout" id="aout"><button id="log" type="submit" style="margin-left: 35px; font-weight: bolder;">Logout</button></a>
</div>

</body>
</html>