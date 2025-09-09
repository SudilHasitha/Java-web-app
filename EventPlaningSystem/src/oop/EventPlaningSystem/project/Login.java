package oop.EventPlaningSystem.project;

public class Login {
	

	private String User_Name;
	private String Password;
	private String Email;
	
	


	public Login() {
		super();
	}

	public Login(String user_Name, String password, String email) {
		super();
		User_Name = user_Name;
		Password = password;
		Email = email;
	}

	public Login(String user_Name, String password) {
		super();
		User_Name = user_Name;
		Password = password;
	}


	public void setUser_Name(String user_Name) {
		User_Name = user_Name;
	}

	public void setPassword(String password) {
		Password = password;
	}

	public void setEmail(String email) {
		Email = email;
	}


	public String getUser_Name() {
		return User_Name;
	}

	public String getPassword() {
		return Password;
	}

	public String getEmail() {
		return Email;
	}
	
	

}
