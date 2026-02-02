package pack11;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/Cxlogin")
public class CustomerLoginServlet extends HttpServlet
{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse res)throws ServletException,IOException
	{
		
		CustomerLoginDAO obj=new CustomerLoginDAO();
		CustomerBean cbean=obj.cxLogin(req.getParameter("uname"), req.getParameter("pword"));
		
		if(cbean==null)
		{
			req.setAttribute("msg", "Login Failed Try Again");
			req.getRequestDispatcher("Cxregister.jsp").forward(req, res);
		}
		else
		{
			HttpSession session=req.getSession();
			session.setAttribute("cbean", cbean);
			req.getRequestDispatcher("CustomerHome.jsp").forward(req, res);
		}
	}

}
