package com.wei.steam_copy.controller;

import com.wei.steam_copy.utils.DbUtils;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.HashMap;

@WebServlet(name = "loginC", value = "/loginC")
public class LoginC extends HttpServlet {
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        request.setCharacterEncoding("utf-8");
        response.setCharacterEncoding("utf-8");
        response.setContentType("text/html;charset=utf-8");
        String uname = request.getParameter("uname");
        String upswd = request.getParameter("upswd");
        DbUtils db = new DbUtils();
        String sql = "select * from user where uname='"+uname+"' and upassword='"+upswd+"'";
        ArrayList<HashMap<String, Object>> list = db.query(sql);
        System.out.println("meicuo");
        for (HashMap<String, Object> map : list) {
            System.out.println(map.get("uname"));
        }
        if(list != null && !list.isEmpty()){
            System.out.println("yes");
            //判断是用户还是管理员
            String sf = list.get(0).get("urole").toString();
            if(sf.equals("root")){
                request.setAttribute("uname", uname);
                request.getRequestDispatcher("root_main.jsp").forward(request, response);
            }else{
                request.setAttribute("uname", uname);
                request.getRequestDispatcher("user_main.jsp").forward(request, response);
            }

        }else{
            System.out.println("no");
            response.sendRedirect("fail.jsp");
        }
    }
}
