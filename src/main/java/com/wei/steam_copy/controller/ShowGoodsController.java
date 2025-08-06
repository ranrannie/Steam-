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

@WebServlet(name = "showC", value = "/showC")
public class ShowGoodsController extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        request.setCharacterEncoding("utf-8");
        response.setContentType("text/html;charset=utf-8");
        DbUtils db  = new DbUtils();
        if(request.getAttribute("pic1") == null){
            String sql = "select * from game";
            ArrayList<HashMap<String, Object>> list = db.query(sql);
            request.setAttribute("list", list);
            request.getRequestDispatcher("showGame.jsp").forward(request,response);
        }else{
            String gname = request.getAttribute("gname").toString();
            String pic1 = request.getAttribute("pic1").toString();
            String pic2 = request.getAttribute("pic2").toString();
            String pic3 = request.getAttribute("pic3").toString();
            String text = request.getAttribute("text").toString();
            String sql = "select id from game where gname='"+gname+"'";
            ArrayList<HashMap<String, Object>> list = db.query(sql);
            //获取游戏id
            int gid = 0;
            for(HashMap<String,Object> map:list){
                gid = Integer.parseInt(map.get("id").toString());
            }
            String sql1 = "insert into gamedetil (pic1,pic2,pic3,text) values ('"+pic1+"','"+pic2+"','"+pic3+"','"+text+"')";
            int rows = db.update(sql1);
            String sql2 = "select * from game";
            ArrayList<HashMap<String, Object>> list1 = db.query(sql2);
            request.setAttribute("list", list1);
            System.out.println("mei wen ti a wo men ifelse");
            request.getRequestDispatcher("showGame.jsp").forward(request,response);
        }

    }
    public void destroy() {
    }
}