package com.wei.steam_copy.User;



import com.wei.steam_copy.utils.DbUtils;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "cq", value = "/cq")
    public class CQ extends HttpServlet {
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        request.setCharacterEncoding("utf-8");
        response.setContentType("text/html;charset=utf-8");
        DbUtils db  = new DbUtils();
        double yue = Double.parseDouble(request.getParameter("yue"));
        System.out.println("yue:" + yue);
        double money = Double.parseDouble(request.getParameter("money"));
        System.out.println("money:" + money);
        double total = yue + money;
        String uname  = request.getParameter("uname");
        String sql = "update user set money = '"+total+"' where uname = '"+uname+"'";
        db.update(sql);
        response.sendRedirect("user_main.jsp");
    }
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        request.setCharacterEncoding("utf-8");
        response.setContentType("text/html;charset=utf-8");
        DbUtils db  = new DbUtils();
        double yue = Double.parseDouble(request.getAttribute("yue").toString());
        System.out.println("yue111:" + yue);
        double money = Double.parseDouble(request.getAttribute("money").toString());
        System.out.println("money111:" + money);
        double total = yue + money;
        String uname  = request.getAttribute("uname").toString();
        String sql = "update user set money = '"+total+"' where uname = '"+uname+"'";
        db.update(sql);
        response.sendRedirect("money");
    }
    public void destroy() {
    }
}