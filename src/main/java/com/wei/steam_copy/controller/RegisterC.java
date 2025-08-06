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

@WebServlet(name = "registerC", value = "/registerC")
public class RegisterC extends HttpServlet {
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        response.setContentType("text/html;charset=utf-8");
        request.setCharacterEncoding("UTF-8");
        String acnt = request.getParameter("uname");
        String pswd = request.getParameter("upswd");
        System.out.println(acnt + pswd);
        String sf =  request.getParameter("sf");
        DbUtils dbUtils = new DbUtils();
        String sql1 = "select * from user where uname = '"+acnt+"'";
        String temp = null;
        ArrayList<HashMap<String, Object>> list1 = dbUtils.query(sql1);
        for(HashMap<String,Object> map : list1){
            temp = map.get("uname").toString();
        }
        if(temp != null){
            response.sendRedirect("registerFail.jsp");
        }else{
            String sql = "insert into user(uname,upassword,urole) values ('"+acnt+"','"+pswd+"','"+sf+"')";
            int rows = dbUtils.update(sql);
            if(rows>0){
                System.out.println("yes");
                response.sendRedirect("Login.jsp");
            }else{
                response.sendRedirect("fail.jsp");
            }
        }

    }
    public void destroy() {

    }
}
