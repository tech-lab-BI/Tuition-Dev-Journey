package data_show;

import java.sql.*;

public class Display {
	public static void display(Connection con) throws Exception{
		PreparedStatement stmt = con.prepareStatement("select * from student");
		ResultSet rs = stmt.executeQuery();
		System.out.println("Roll Name Marks Grade Loc");
		while(rs.next()) {
			System.out.println(rs.getInt(1)+" "+rs.getString(2)+" "+rs.getInt(3)+" "+rs.getString(4)+" "+rs.getString(5));
		}
	}
	public static void display_Sorted_by_Marks(Connection con) throws Exception{
		PreparedStatement stmt = con.prepareStatement("select * from student order by marks");
		ResultSet rs = stmt.executeQuery();
		System.out.println("Roll Name Marks Grade Loc");
		while(rs.next()) {
			System.out.println(rs.getInt(1)+" "+rs.getString(2)+" "+rs.getInt(3)+" "+rs.getString(4)+" "+rs.getString(5));
		}
	}
	public static void count_each_location(Connection con) throws Exception{
		PreparedStatement stmt = con.prepareStatement("select location, count(*) from student group by location");
		ResultSet rs = stmt.executeQuery();
		System.out.println("Loc count");
		while(rs.next()) {
			System.out.println(rs.getString(1)+" "+rs.getInt(2));
		}
	}
	public static void max_min_marks(Connection con) throws Exception{
		PreparedStatement stmt = con.prepareStatement("select max(marks) from student");
		ResultSet rs = stmt.executeQuery();
		System.out.print("Max marks : ");
		while(rs.next()) {
			System.out.println(rs.getInt(1));
		}
		PreparedStatement stmt1 = con.prepareStatement("select min(marks) from student");
		ResultSet rs1 = stmt1.executeQuery();
		System.out.print("Min marks : ");
		while(rs1.next()) {
			System.out.println(rs1.getInt(1));
		}
	}
}
