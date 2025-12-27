package servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.annotation.WebServlet;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	String user = "admin";
    	String pass = "admin";
        
        // Get form values
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // Simple validation
        if (username != null && password != null && !username.isEmpty() && !password.isEmpty()) {
        	if(user.equals(username) && pass.equals(password)) {
        	    HttpSession session = request.getSession();
        	    session.setAttribute("username", username);
        	    request.getRequestDispatcher("home.jsp").forward(request, response);
        	}
        	else
        	request.setAttribute("loginError", "Wrong username or password!");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        } else {
            response.getWriter().println("Please fill in all fields.");
        }
    }
}

