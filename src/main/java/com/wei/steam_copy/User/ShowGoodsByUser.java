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

@WebServlet(name = "showCC", value = "/showCC")
public class ShowGoodsByUser extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        request.setCharacterEncoding("utf-8");
        response.setContentType("text/html;charset=utf-8");
        DbUtils db  = new DbUtils();
        String sql = "select * from game";
        ArrayList<HashMap<String, Object>> list = db.query(sql);
        request.setAttribute("list", list);
        System.out.println("game list success gave to jsp");
        request.getRequestDispatcher("user_show.jsp").forward(request,response);
    }
    public void destroy() {
    }
}
