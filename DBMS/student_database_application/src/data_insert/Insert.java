package data_insert;
import main_menu.*;
import java.util.*;

import java.sql.*;

public class Insert {
	public static void insert(Connection con, ArrayList<Student> al) throws SQLException{
		int i=0;
		while(i<al.size()) {
			PreparedStatement stmt = con.prepareStatement("insert into student values(?,?,?,?,?)");
			stmt.setInt(1, al.get(i).getRoll());
			stmt.setString(2, al.get(i).getName());
			stmt.setInt(3, al.get(i).getMarks());
			stmt.setString(4, al.get(i).getGrade());
			stmt.setString(5, al.get(i).getLocation());
			int x = stmt.executeUpdate();
			System.out.println(x + " rows inserted");
			i++;
		}
	}
}
