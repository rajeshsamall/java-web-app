package pack11;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class CustomerUpdateDAO 

{

	public int CxUpdate(String qty, String pcode)
	{
		int rowcount=0;
		
		try
		{
			Connection con=DbConnect.getCon();
			
			PreparedStatement pstm=con.prepareStatement("update products set PQTY=PQTY-? where pcode=?");
			
			pstm.setString(1, qty);
			pstm.setString(2, pcode);
			
			rowcount=pstm.executeUpdate();
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		
		
		return rowcount;
		
	}
}
