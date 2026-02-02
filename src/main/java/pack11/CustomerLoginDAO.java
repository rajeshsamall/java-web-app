package pack11;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class CustomerLoginDAO 
{
	public CustomerBean cxLogin(String username, String password)
	{
		CustomerBean cbean=null;
		
		try
		{
			Connection con=DbConnect.getCon();
			
			PreparedStatement pstm=con.prepareStatement("select * from customer where uname=? and pword=?");
			
			pstm.setString(1, username);
			pstm.setString(2, password);
			
			ResultSet rs=pstm.executeQuery();
			
			if(rs.next())
			{
				cbean=new CustomerBean();
				
				cbean.setUname(rs.getString(1));
				cbean.setPword(rs.getString(2));
				cbean.setFname(rs.getString(3));
				cbean.setLname(rs.getString(4));
				cbean.setAddr(rs.getString(5));
				cbean.setMid(rs.getString(6));
				cbean.setPhno(rs.getString(7));
			}
			
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
				
		return cbean;
	}

}
