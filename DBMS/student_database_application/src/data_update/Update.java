package data_update;
import java.sql.*;
import java.util.*;

public class Update {
	public static void updateMarksGrade(Connection con, int roll,int marks, String grade) throws Exception{
		PreparedStatement stmt = con.prepareStatement("update student set marks=? , grade=? where roll=?");
		stmt.setInt(1, marks);
		stmt.setString(2, grade);
		stmt.setInt(3, roll);
		int x = stmt.executeUpdate();
		System.out.println(x + " rows updated");
	}
	public static void updateLocation(Connection con, int roll,String loc) throws Exception{
		PreparedStatement stmt = con.prepareStatement("update student set location=? where roll=?");
		stmt.setString(1, loc);
		stmt.setInt(2, roll);
		int x = stmt.executeUpdate();
		System.out.println(x + " rows updated");
	}
}
