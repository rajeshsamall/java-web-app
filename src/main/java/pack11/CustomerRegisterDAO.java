package pack11;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class CustomerRegisterDAO 
{
	
	public int cxRegister(CustomerBean cb)
	{
		int rowcount=0;
		
		try
		{
			Connection con=DbConnect.getCon();
			
			PreparedStatement pstm=con.prepareStatement("insert into customer values(?,?,?,?,?,?,?)");
			
			pstm.setString(1, cb.getUname());
			pstm.setString(2, cb.getPword());
			pstm.setString(3, cb.getFname());
			pstm.setString(4, cb.getLname());
			pstm.setString(5, cb.getAddr());
			pstm.setString(6, cb.getMid());
			pstm.setString(7, cb.getPhno());
			
			rowcount=pstm.executeUpdate();
			
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		
		return rowcount;
	}

}
