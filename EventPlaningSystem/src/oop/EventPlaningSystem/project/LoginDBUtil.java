package oop.EventPlaningSystem.project;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;

import javax.sql.DataSource;

public class LoginDBUtil {
	
	    // Set reference to data source
		private DataSource dataSource;

		public LoginDBUtil(DataSource thedataSource) {
			this.dataSource = thedataSource;
		}

		public void addUser(Login theLogin) throws Exception{
			
			//Create JDBC
			Connection myConn = null;
			PreparedStatement myStmt = null;
			
			
			try {
				//get DB connection
				myConn = dataSource.getConnection();
				
				//create sql for insert
				String sql = "INSERT INTO users "
							+"(User_Name,Password,Email) "
							+"VALUES (?, ?, ?)";
				
				myStmt = myConn.prepareStatement(sql);
				
				//set the parameter values for the student
				myStmt.setString(1, theLogin.getUser_Name());
				myStmt.setString(2, theLogin.getPassword());
				myStmt.setString(3, theLogin.getEmail());
				
				//execute sql insert statement
				myStmt.execute();
				
			}finally {
				
				//Cleanup JDBC objects
				close(myConn,myStmt,null);
			}
		}

		private void close(Connection myConn, Statement myStmt, ResultSet myRs) {		
		try {
			if(myRs != null) {
				myRs.close();
			}
			
			if(myStmt != null) {
				myStmt.close();
			}
			
			//put connection to connection pool of database
			if(myConn != null) {
				myConn.close();
			}
			
		}catch(Exception e) {
			e.printStackTrace();
		}
	}

		public Login checkUser(Login theLogin) throws Exception{

			//Define JDBC objects
			Connection myConn = null;
			PreparedStatement myStmt = null;
			ResultSet myRs = null;
			
			try {
				
				//get connection to database
				myConn = dataSource.getConnection();
				
				//create sql to get selected user
				String sql = "SELECT * FROM users WHERE User_Name=? and Password=?";
				
				//create prepared statement
				myStmt = myConn.prepareStatement(sql);
				
				//set parameters to above sql statement
				myStmt.setString(1, theLogin.getUser_Name());
				myStmt.setString(2, theLogin.getPassword());
				
				//execute statement
				myRs = myStmt.executeQuery();
				
				//retrieve data from result set row
				if(myRs.next()) {
					
					String name = myRs.getString("User_Name");
					String password = myRs.getString("Password");
					
					Login tempUser = new Login(name,password);

					return tempUser;
				}else {
					throw new Exception("Could not find event user: "+theLogin.getUser_Name());
				}
			
			}finally {
				//Close JDBC objects
				close(myConn,myStmt,myRs);
			}
			
		}
		
		
}
