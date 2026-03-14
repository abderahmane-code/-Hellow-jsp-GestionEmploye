package servlet;

import dao.EmployeDAO;
import model.Employe;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.*;
import java.util.List;

@WebServlet("/EmployeServlet")
public class EmployeServlet extends HttpServlet {
    private EmployeDAO dao = new EmployeDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        try {
            if (action == null || action.equals("add")) {
                // Ajouter
                String nom = request.getParameter("nom");
                String prenom = request.getParameter("prenom");
                String poste = request.getParameter("poste");
                double salaire = Double.parseDouble(request.getParameter("salaire"));
                dao.insertEmploye(new Employe(nom, prenom, poste, salaire));

            } else if (action.equals("update")) {
                // Modifier
                int id = Integer.parseInt(request.getParameter("id"));
                String nom = request.getParameter("nom");
                String prenom = request.getParameter("prenom");
                String poste = request.getParameter("poste");
                double salaire = Double.parseDouble(request.getParameter("salaire"));
                dao.updateEmploye(new Employe(id, nom, prenom, poste, salaire));
            }
        } catch (Exception e) { e.printStackTrace(); }

        response.sendRedirect("EmployeServlet?action=list");
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        try {
            if ("delete".equals(action)) {
                int id = Integer.parseInt(request.getParameter("id"));
                dao.deleteEmploye(id);
                response.sendRedirect("EmployeServlet?action=list");

            } else if ("edit".equals(action)) {
                int id = Integer.parseInt(request.getParameter("id"));
                Employe emp = dao.selectEmployeById(id);
                request.setAttribute("employe", emp);
                request.getRequestDispatcher("employe-form.jsp").forward(request, response);

            } else {
                // Afficher liste
                List<Employe> employes = dao.selectAllEmployes();
                request.setAttribute("employes", employes);
                request.getRequestDispatcher("employe-list.jsp").forward(request, response);
            }
        } catch (Exception e) { e.printStackTrace(); }
    }
}
