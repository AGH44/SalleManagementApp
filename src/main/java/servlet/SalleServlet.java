package servlet;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import model.Salle;
import utils.SalleManager;

@WebServlet("/Salles")
public class SalleServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    private SalleManager sm = new SalleManager();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        // Handle filter action
        if ("filter".equals(action)) {
            request.setAttribute("listeSalles", sm.filtrer());
            request.getRequestDispatcher("listSalle.jsp").forward(request, response);
            return;
        }
        
        // Default: show all rooms
        request.setAttribute("listeSalles", sm.getAllSalles());
        request.getRequestDispatcher("listSalle.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if (action == null) {
            response.sendRedirect("Salles");
            return;
        }
        
        switch (action) {
            case "add":
                handleAdd(request, response);
                break;
                
            case "Delete":
                handleDelete(request, response);
                break;
                
            case "Update":
                handleUpdate(request, response);
                break;
                
            default:
                response.sendRedirect("Salles");
                break;
        }
    }
    
    /**
     * Handle adding a new room
     */
    private void handleAdd(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String code = request.getParameter("code");
        String name = request.getParameter("nome");
        String cap = request.getParameter("capacity");
        
        // Validate inputs
        if (code == null || name == null || cap == null) {
            request.setAttribute("codeRepeted", "All fields are required!");
            request.getRequestDispatcher("addSalle.jsp").forward(request, response);
            return;
        }
        
        // Create final variables for use in lambda
        final String finalCode = code.trim().toUpperCase();
        final String finalName = name.trim();
        
        // Check inputs validity
        String validationError = sm.checkInputs(finalCode, finalName, cap);
        if (!validationError.isEmpty()) {
            request.setAttribute("codeRepeted", validationError);
            request.getRequestDispatcher("addSalle.jsp").forward(request, response);
            return;
        }
        
        // Check if code already exists
        if (sm.getAllSalles().stream().anyMatch(s -> s.getCode().equals(finalCode))) {
            request.setAttribute("codeRepeted", "Code already exists! Please use a different code.");
            request.getRequestDispatcher("addSalle.jsp").forward(request, response);
            return;
        }
        
        // Add the room
        try {
            int capacity = Integer.parseInt(cap);
            sm.addSalle(new Salle(finalCode, finalName, capacity));
            request.setAttribute("successMessage", "Room '" + finalName + "' added successfully!");
        } catch (NumberFormatException e) {
            request.setAttribute("errorMessage", "Invalid capacity value!");
        }
        
        // Redirect to list
        request.setAttribute("listeSalles", sm.getAllSalles());
        request.getRequestDispatcher("listSalle.jsp").forward(request, response);
    }
    
    /**
     * Handle deleting a room
     */
    private void handleDelete(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String code = request.getParameter("code");
        
        if (code == null || code.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Invalid room code!");
            request.setAttribute("listeSalles", sm.getAllSalles());
            request.getRequestDispatcher("listSalle.jsp").forward(request, response);
            return;
        }
        
        // Create final variable for use in lambda
        final String finalCode = code.trim().toUpperCase();
        
        // Get room name before deletion for message
        Salle room = sm.getAllSalles().stream()
                .filter(s -> s.getCode().equals(finalCode))
                .findFirst()
                .orElse(null);
        
        // Delete the room
        boolean deleted = sm.removeSalle(finalCode);
        
        if (deleted) {
            String roomName = (room != null) ? room.getNome() : finalCode;
            request.setAttribute("successMessage", "Room '" + roomName + "' deleted successfully!");
        } else {
            request.setAttribute("errorMessage", "Failed to delete room. Room not found!");
        }
        
        // Redirect to list
        request.setAttribute("listeSalles", sm.getAllSalles());
        request.getRequestDispatcher("listSalle.jsp").forward(request, response);
    }
    
    /**
     * Handle updating a room
     */
    private void handleUpdate(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String oldCode = request.getParameter("oldCode");
        String name = request.getParameter("nome");
        String cap = request.getParameter("capacity");
        
        // Validate inputs
        if (oldCode == null || name == null || cap == null) {
            request.setAttribute("errorMessage", "All fields are required!");
            request.setAttribute("listeSalles", sm.getAllSalles());
            request.getRequestDispatcher("listSalle.jsp").forward(request, response);
            return;
        }
        
        // Create final variables
        final String finalOldCode = oldCode.trim().toUpperCase();
        final String finalName = name.trim();
        
        // Validate capacity
        try {
            int capacity = Integer.parseInt(cap);
            
            if (capacity < 1 || capacity > 1000) {
                request.setAttribute("errorMessage", "Capacity must be between 1 and 1000!");
                request.setAttribute("listeSalles", sm.getAllSalles());
                request.getRequestDispatcher("listSalle.jsp").forward(request, response);
                return;
            }
            
            // Update the room
            boolean updated = sm.update(finalOldCode, finalName, cap);
            
            if (updated) {
                request.setAttribute("successMessage", "Room '" + finalName + "' updated successfully!");
            } else {
                request.setAttribute("errorMessage", "Failed to update room. Room not found!");
            }
            
        } catch (NumberFormatException e) {
            request.setAttribute("errorMessage", "Invalid capacity value!");
        }
        
        // Redirect to list
        request.setAttribute("listeSalles", sm.getAllSalles());
        request.getRequestDispatcher("listSalle.jsp").forward(request, response);
    }
}