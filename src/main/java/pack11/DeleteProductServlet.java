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

@WebServlet("/delete")
public class DeleteProductServlet extends HttpServlet
{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException,IOException
	{
		HttpSession session=req.getSession(false);
		
		if(session==null)
		{
			req.getRequestDispatcher("AdminLogin.jsp").forward(req, res);
		}
		else
		{
			String pcode2=req.getParameter("pcode");
			
			ArrayList<ProductBean> al=(ArrayList<ProductBean>)session.getAttribute("arraylist");
			
			Iterator<ProductBean> i=al.iterator();
			
			ProductBean pb=null;
			
			while(i.hasNext())
			{
				pb=i.next();
				
				if(pb.getP_code().equals(pcode2))
				{
					break;
				}
			}			
			req.setAttribute("details", pb);
			
			DeleteProductDAO obj=new DeleteProductDAO();
			int rowcount=obj.deleteProduct(pb);
			
			if(rowcount>0)
			{
				req.setAttribute("msg", "Product Deleted Successfully");
				req.getRequestDispatcher("DeleteProduct.jsp").forward(req, res);
			}
			else
			{
				req.setAttribute("msg", "Product Not Deleted");
				req.getRequestDispatcher("DeleteProduct.jsp").forward(req, res);
			}
			
		}
	}

}
