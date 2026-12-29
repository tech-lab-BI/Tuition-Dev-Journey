package main_menu;
import java.sql.*;
import java.util.*;

import data_insert.*;
import data_update.*;
import data_delete.*;
import data_show.*;


public class Operation {
	public static void operation(Connection con, Scanner sc){
		ArrayList<Student> al = new ArrayList<Student>();
		while(true) {
			System.out.println("1. Insert 2. update 3. Delete 4. Show");
			System.out.print("Choice :: ");
			int ch = sc.nextInt();
			switch(ch) {
				case 1 : 
					System.out.println("Enter number of student :: ");
					int n = sc.nextInt();
					for(int i=0;i<n;i++) {
						System.out.println("Student "+(i+1)+" details ------ ");
						System.out.print("Roll : ");
						int r=sc.nextInt();sc.nextLine();
						System.out.print("Name : ");
						String name=sc.nextLine();
						System.out.print("Marks : ");
						int marks=sc.nextInt();
						sc.nextLine();
						System.out.print("Grade : ");
						String grade=sc.nextLine();
						System.out.print("Location : ");
						String loc=sc.nextLine();
						al.add(new Student(r,name,marks,grade,loc));
						System.out.println("-------------");
					}
					try {
						Insert.insert(con, al);
					} catch(Exception e) {
						System.out.println("Insertion error");
					}
					break;
				case 2 :
					System.out.print("1. marks_grade 2. location\nchioce : ");
					ch = sc.nextInt();
					switch(ch) {
						case 1 :
							try {
								System.out.print("Enter roll : ");
								int roll = sc.nextInt();
								System.out.print("Enter Marks : ");
								int marks = sc.nextInt();sc.nextLine();
								System.out.print("Enter Grade : ");
								String grade = sc.nextLine();
								Update.updateMarksGrade(con, roll, marks, grade);
							} catch(Exception e) {
								System.out.println("Update error");
							}
							break;
						case 2 :
							try {
								System.out.print("Enter roll : ");
								int roll = sc.nextInt();sc.nextLine();
								System.out.print("Enter Location : ");
								String loc = sc.nextLine();
								Update.updateLocation(con, roll, loc);
							} catch(Exception e) {
								System.out.println("Update error");
							}
							break;
					}
					break;
					
				case 3 :
					System.out.print("Enter roll : ");
					int roll = sc.nextInt();
					try {
						Delete.deleteByRoll(con, roll);
					} catch(Exception e) {
						System.out.println("Deletion error");
					}
					break;
				case 4 :
					System.out.print("1. Display 2. Display Sorted By marks 3. Count each location 4. Max_Min marks");
					ch = sc.nextInt();
					switch(ch) {
					case 1 :
						try {
							Display.display(con);
						} catch(Exception e) {
							System.out.println("Display error");
						}
						break;
					case 2 :
						try {
							Display.display_Sorted_by_Marks(con);
						} catch(Exception e) {
							System.out.println("Display error");
						}
						break;
					case 3 :
						try {
							Display.count_each_location(con);
						} catch(Exception e) {
							System.out.println("Display error");
						}
						break;
					case 4 :
						try {
							Display.max_min_marks(con);
						} catch(Exception e) {
							System.out.println("Display error");
						}
						break;
					}
					break;
				default:
					System.out.println("Wrong chioce !");
			}
			System.out.println("-------------------------");
		}
	}
	public static void main(String[] args) {
		Scanner sc = new Scanner(System.in);
		
		
		try {
			Class.forName("oracle.jdbc.driver.OracleDriver");
			String url = "jdbc:oracle:thin:@localhost:1521:xe";
			String user = "college";
			String pass = "college";
			Connection con = DriverManager.getConnection(url,user,pass);
			operation(con, sc);
			con.close();
			
		}catch(Exception e) {
			System.out.println("404 not found");
		}
		sc.close();
	}
}
