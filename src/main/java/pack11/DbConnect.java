package pack11;

import java.sql.Connection;
import java.sql.DriverManager;

public class DbConnect 
{

	private DbConnect(){}
	
	private static Connection con=null;

	static
	{
		try
		{
			Class.forName(DBinfo.driver);
			con=DriverManager.getConnection(DBinfo.url, DBinfo.uname, DBinfo.pwd);
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
	}
	
	public static Connection getCon()
	{
		return con;
	}
}
