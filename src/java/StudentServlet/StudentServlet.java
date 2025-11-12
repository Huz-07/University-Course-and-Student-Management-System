/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package StudentServlet;

import com.university.dao.StudentDAO;
import com.university.model.Student;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/students")
public class StudentServlet extends HttpServlet {
    private final StudentDAO dao = new StudentDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            List<Student> students = dao.findAll();
            req.setAttribute("students", students);
            req.getRequestDispatcher("/Students/listStudents.jsp").forward(req, resp);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    // Handles create from in-page form (POST to /students)
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            String first = req.getParameter("firstName");
            String last = req.getParameter("lastName");
            String email = req.getParameter("email");
            String dob = req.getParameter("dob"); // expects yyyy-mm-dd
            String courseId = req.getParameter("courseId");

            Student s = new Student();
            s.setFirstName(first);
            s.setLastName(last);
            s.setEmail(email);
            if (dob != null && !dob.isEmpty()) s.setDob(java.sql.Date.valueOf(dob));
            if (courseId != null && !courseId.isEmpty()) s.setCourseId(Integer.parseInt(courseId));

            dao.add(s);
            resp.sendRedirect(req.getContextPath() + "/students");
        } catch (SQLException ex) {
            throw new ServletException(ex);
        } catch (IllegalArgumentException iae) {
            // date parse error
            req.setAttribute("error", "Invalid date format. Use yyyy-mm-dd.");
            doGet(req, resp);
        }
    }
}
