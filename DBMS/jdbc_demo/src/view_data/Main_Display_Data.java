package view_data;

import java.sql.*;

public class Main_Display_Data {

	public static void main(String[] args) {
		try {
			Class.forName("oracle.jdbc.driver.OracleDriver");
			String url = "jdbc:oracle:thin:@localhost:1521:xe";
			String user = "emp_database";
			String pass = "emp_database";
			Connection con = DriverManager.getConnection(url, user, pass);
			Statement stmt = con.createStatement();
			Statement stmt1 = con.createStatement();
			ResultSet rs = stmt.executeQuery("select * from emp");
			ResultSet rs1 = stmt1.executeQuery("select count(*) from emp");
			while(rs.next()) 
				System.out.println(rs.getInt(1)+" "+rs.getString("ename")+" "+rs.getInt("sal"));
			}
			while(rs1.next()) {
			    System.out.println("Count : " + rs1.getInt(1));
			}
			con.close();
		}
		catch(Exception e) {
			System.out.println(e.getMessage());
		}
		
	}

}
