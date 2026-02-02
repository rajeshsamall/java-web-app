package pack11;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

public class ViewProductDAO 
{	
	public ArrayList viewData()
	{
		ArrayList<ProductBean> al=new ArrayList<ProductBean>();
		
		try
		{
			Connection con =DbConnect.getCon();
			
			PreparedStatement pstm=con.prepareStatement("select * from products order by pcode");
			
			ResultSet rs=pstm.executeQuery();
			while(rs.next())
			{
				ProductBean pb=new ProductBean();
				
				pb.setP_code(rs.getString(1));
				pb.setP_name(rs.getString(2));
				pb.setP_company(rs.getString(3));
				pb.setP_price(rs.getString(4));
				pb.setP_qty(rs.getString(5));
				
				al.add(pb);
			}
		}
		catch(Exception e)
		{
			
		}
				
		return al;
	}

}
