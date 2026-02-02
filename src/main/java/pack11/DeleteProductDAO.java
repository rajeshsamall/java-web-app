package pack11;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class DeleteProductDAO 
{

	public int deleteProduct(ProductBean pbean)
	{
		int rowcount=0;
		
		try 
		{
			Connection con=DbConnect.getCon();
			
			PreparedStatement pstm=con.prepareStatement("delete from products where pcode=?");
			
			pstm.setString(1, pbean.getP_code());
			
			rowcount=pstm.executeUpdate();
			
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		
		
		return rowcount;
	}
}
