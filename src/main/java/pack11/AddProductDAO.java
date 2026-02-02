package pack11;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class AddProductDAO 
{
	public int insertProductDetails(ProductBean pb)
	{
		int rowcount=0;
		
		try
		{
			Connection con=DbConnect.getCon();
			
			PreparedStatement pstm=con.prepareStatement("insert into products values(?,?,?,?,?)");
			
			pstm.setString(1, pb.getP_code());
			pstm.setString(2, pb.getP_name());
			pstm.setString(3, pb.getP_company());
			pstm.setString(4, pb.getP_price());
			pstm.setString(5, pb.getP_qty());
			
			rowcount=pstm.executeUpdate();
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		
		return rowcount;
	}

}
