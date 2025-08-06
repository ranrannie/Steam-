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

@WebServlet(name = "orderRoot", value = "/orderRoot")
public class OrderControllerByRoot extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        request.setCharacterEncoding("utf-8");
        response.setContentType("text/html;charset=utf-8");
        DbUtils db  = new DbUtils();
        int id = Integer.parseInt(request.getParameter("id"));
        int pd =  Integer.parseInt(request.getParameter("pd"));
        String uname = request.getParameter("uname");
        String gname = request.getParameter("gname");
        if(pd == 1){
            String s = "已发货";
            String sql = "update orders set state='"+s+"' where id="+id;
            db.update(sql);
            String sql1 = "insert into box (gname,uname) values ('"+gname+"','"+uname+"')";
            db.update(sql1);
            response.sendRedirect("orderShowByRoot");
        }else if(pd == 2){
            String sql = "delete from orders where id="+id;
            db.update(sql);
            response.sendRedirect("orderShowByRoot");
        }else{
            response.sendRedirect("fail.jsp");
        }
    }
    public void destroy() {
    }
}
