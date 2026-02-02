package pack11;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class UpdateProductDAO 
{
	public int updateProduct(ProductBean pb)
	{
		int rowcount=0;
		
		try
		{
			Connection con=DbConnect.getCon();
			
			PreparedStatement pstm=con.prepareStatement("update products set pprice=?, pqty=? where pcode=?");
			
			pstm.setString(1, pb.getP_price());
			pstm.setString(2, pb.getP_qty());
			
			pstm.setString(3, pb.getP_code());
			
			rowcount=pstm.executeUpdate();
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		
		
		return rowcount;
	}

}
