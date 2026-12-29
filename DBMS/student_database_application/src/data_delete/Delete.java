package data_delete;
import java.sql.*;

public class Delete {
	public static void deleteByRoll(Connection con, int roll) throws Exception{
		PreparedStatement stmt = con.prepareStatement("delete student where roll = ?");
		stmt.setInt(1, roll);
		int x = stmt.executeUpdate();
		System.out.println(x + " rows inserted");
	}
}
