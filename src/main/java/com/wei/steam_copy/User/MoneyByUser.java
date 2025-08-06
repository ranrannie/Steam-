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

@WebServlet(name = "money", value = "/money")
public class MoneyByUser extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        request.setCharacterEncoding("utf-8");
        response.setContentType("text/html;charset=utf-8");
        DbUtils db  = new DbUtils();
        String uname = request.getParameter("uname");
        System.out.println("123："+uname);
        String sql = "select * from user where uname = '"+uname+"'";
        ArrayList<HashMap<String, Object>> list = db.query(sql);
        //如果money是null，将其赋值为0.0，并更改list
        Object moneyObj = 0.0;
        for(HashMap<String,Object> map : list) {
            moneyObj = map.get("money");
        }
        if(moneyObj == null){ //如果用户刚创建用户，money字段为null
            System.out.println("money is actually null!");
            double money = 0.0;
            double yue = 0.0;
            request.setAttribute("money", money);
            request.setAttribute("yue", yue);
            request.setAttribute("uname", uname);
            request.getRequestDispatcher("cq").forward(request, response);
        }
        request.setAttribute("list", list);
        request.getRequestDispatcher("balance.jsp").forward(request,response);
    }
    public void destroy() {
    }
}
