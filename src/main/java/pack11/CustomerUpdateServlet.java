package pack11;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/update2")
public class CustomerUpdateServlet extends HttpServlet
{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse res)throws ServletException,IOException
	{
		HttpSession session=req.getSession(false);
		if(session==null)
		{
			req.setAttribute("msg", "Your session Expired, Please Login again");
			req.getRequestDispatcher("Cxregister.jsp").forward(req, res);
		}
		else
		{
			String pcode3=req.getParameter("pcode");
			//int OldQty=Integer.parseInt(req.getParameter("pqty"));
			//int ReqQty=Integer.parseInt(req.getParameter("qty"));
			
			//int NewQty=OldQty-ReqQty;
			
			ArrayList<ProductBean> al=(ArrayList<ProductBean>)session.getAttribute("arraylist");
			
			ProductBean pb=null;
			
			Iterator<ProductBean> i=al.iterator();
			while(i.hasNext())
			{
				pb=i.next();
				
				if(pcode3.equals(pb.getP_code()))
				{
					break;
				}
			}
			//pb.setP_qty(String.valueOf(NewQty));
			
			CustomerUpdateDAO obj=new CustomerUpdateDAO();
			int rowcount=obj.CxUpdate(req.getParameter("qty"), pcode3);
			
			if(rowcount>0)
			{
			req.setAttribute("pcode", req.getParameter("pcode"));	
			req.setAttribute("qty", req.getParameter("qty"));	
			req.setAttribute("pbean", pb);
			req.getRequestDispatcher("OrderConfirmed.jsp").forward(req, res);
			}
			else 
			{
			req.setAttribute("omsg", "Order not Placed, Please Try Again");
			req.getRequestDispatcher("OrderConfirmed.jsp").forward(req, res);
			}
		}
		
	}
	

}
