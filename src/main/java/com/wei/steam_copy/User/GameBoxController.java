package com.wei.steam_copy.User;

import com.wei.steam_copy.utils.DbUtils;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;

@WebServlet(name = "gameBox", value = "/gameBox")
public class GameBoxController extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        request.setCharacterEncoding("utf-8");
        response.setContentType("text/html;charset=utf-8");
        DbUtils db = new DbUtils();
        // 从 session 获取用户
        String uname = (String) request.getSession().getAttribute("uname");
        if (uname == null) {
            response.sendRedirect("Login.jsp");
            return;
        }
        String sql = "SELECT g.gname,g.gtype,g.gpic\n" +
                "from game g JOIN box b\n" +
                "on g.gname = b.gname\n" +
                "WHERE b.uname = '"+uname+"'";
        ArrayList<HashMap<String, Object>> list = db.query(sql);
        request.setAttribute("list", list);
        request.getRequestDispatcher("gameBox.jsp").forward(request, response);
    }
    public void destroy() {
    }
}

