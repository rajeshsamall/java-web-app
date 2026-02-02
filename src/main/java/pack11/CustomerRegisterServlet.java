package pack11;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/Cxreg")
public class CustomerRegisterServlet extends HttpServlet 
{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException,IOException
	{
		CustomerBean cbean=new CustomerBean();
		
		cbean.setUname(req.getParameter("uname"));
		cbean.setPword(req.getParameter("pword"));
		cbean.setFname(req.getParameter("fname"));
		cbean.setLname(req.getParameter("lname"));
		cbean.setAddr(req.getParameter("addr"));
		cbean.setMid(req.getParameter("mid"));
		cbean.setPhno(req.getParameter("phno"));
		
		CustomerRegisterDAO obj=new CustomerRegisterDAO();
		int rowcount=obj.cxRegister(cbean);
		
		if(rowcount>0)
		{
			req.setAttribute("msg", "Customer Successfully Registered<br><br>You can Now Login Here");
			req.getRequestDispatcher("Cxregister.jsp").forward(req, res);
		}
		else
		{
			req.setAttribute("msg", "Customer Registration Failed<br><br>Please Try Again!!");
			req.getRequestDispatcher("Cxregister.jsp").forward(req, res);
		}
	}

}
