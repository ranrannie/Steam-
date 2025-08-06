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

@WebServlet(name = "buyC", value = "/buyC")
public class BuyController extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        request.setCharacterEncoding("utf-8");
        response.setContentType("text/html;charset=utf-8");
        DbUtils db  = new DbUtils();
        String uname = request.getParameter("uname");
        int id  = Integer.parseInt(request.getParameter("id"));
        String sql = "select * from goods where id='"+id+"'";
        ArrayList<HashMap<String, Object>> list = db.query(sql);

//        for(HashMap<String, Object> map : list){
//            cnt = Integer.parseInt(map.get("gcnt").toString());
//            price = Double.parseDouble(map.get("gprice").toString());
//        }
//        cnt -= 1;
//        String sql1 = "update goods set gcnt='"+cnt+"' where id='"+id+"'";
//        db.update(sql1);
//        String sql2 = "update user set money= money-'"+price+"' where uname='"+uname+"'";
//        db.update(sql2);
        request.setAttribute("list", list);
        request.setAttribute("uname", uname);
        request.setAttribute("id",id);
        request.getRequestDispatcher("Buy.jsp").forward(request, response);
    }
    public void destroy() {
    }
}
