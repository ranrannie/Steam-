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

@WebServlet(name = "personC", value = "/personC")
public class personalCenter extends HttpServlet {
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        response.setContentType("text/html;charset=utf-8");
        request.setCharacterEncoding("UTF-8");
        String acnt = request.getParameter("uname");
        String pswd = request.getParameter("upswd");
        DbUtils dbUtils = new DbUtils();
        String sql = "update user set upassword = '"+pswd+"' where uname = '"+acnt+"'";
        int rows = dbUtils.update(sql);
        if(rows>0){
            System.out.println("yes");
            response.sendRedirect("user_main.jsp");
        }else{
            response.sendRedirect("fail.jsp");
        }
    }
    public void destroy() {
    }
}
