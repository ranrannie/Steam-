package com.wei.steam_copy.controller;



import com.wei.steam_copy.utils.DbUtils;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;

@WebServlet(name = "orderShowByRoot", value = "/orderShowByRoot")
public class OrderShowByRoot extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        request.setCharacterEncoding("utf-8");
        response.setContentType("text/html;charset=utf-8");
        DbUtils db  = new DbUtils();
        String sql = "select * from orders";
        ArrayList<HashMap<String, Object>> list = db.query(sql);
        request.setAttribute("list", list);
        request.getRequestDispatcher("orderShowByRoot.jsp").forward(request,response);
    }
    public void destroy() {
    }
}
