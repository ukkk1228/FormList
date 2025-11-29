package forms;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import forms.dao.FormDao;
import forms.model.Form;

@WebServlet("/form")
public class ListServlet extends HttpServlet {
    private FormDao dao = new FormDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Form> list = dao.findAll();
        request.setAttribute("formList", list);

        request.getRequestDispatcher("/WEB-INF/pages/showList.jsp").forward(request, response);
    }
}
