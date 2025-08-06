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
import java.util.Map;

@WebServlet(name = "orderC", value = "/orderC")
public class OrderController extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        request.setCharacterEncoding("utf-8");
        response.setContentType("text/html;charset=utf-8");
        DbUtils db  = new DbUtils();
        String uname = request.getParameter("uname");
        String sql = "select * from orders where uname = '"+uname+"'"  ;
        ArrayList<HashMap<String, Object>> list = db.query(sql);
        request.setAttribute("list", list);
        request.getRequestDispatcher("orderShow.jsp").forward(request,response);
    }
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        request.setCharacterEncoding("utf-8");
        response.setContentType("text/html;charset=utf-8");
        DbUtils db  = new DbUtils();
        int gid = Integer.parseInt(request.getParameter("id"));//游戏id
        int cartId = Integer.parseInt(request.getParameter("cartId"));
        String uname = request.getParameter("uname");
        String gname = request.getParameter("gname");
        String gpic = request.getParameter("gpic");
        double gprice = Double.parseDouble(request.getParameter("gprice"));
        //查询当前用户的余额，看够不够购买当前游戏
        String sql2 = "select money from user where uname = '"+uname+"'";
        ArrayList<HashMap<String, Object>> list = db.query(sql2);
        double yue = 0.0;
        for(HashMap<String, Object> map : list){
            yue = Double.parseDouble(map.get("money").toString());
        }
        if(yue>gprice){
            String state = "未发货";
            String sql = "insert into orders(gname,gprice,gpic,uname,state) values ('"+gname+"',"+gprice+",'"+gpic+"','"+uname+"','"+state+"')";
            int rows = db.update(sql);
//        double kaixiao = gnum*gprice;
            String sql1 = "update user set money = money - '"+gprice+"' where uname='"+uname+"'";
            db.update(sql1);
//        String sql2 = "update goods set gcnt=gcnt - '"+gnum+"' where id='"+id+"'";
//        db.update(sql2);
            if(rows>0){
                // 3. 执行删除（关联当前用户）
                String sql3 = "DELETE FROM cart WHERE id = '"+cartId+"' AND uname = '"+uname+"'";
                db.update(sql3);
                response.sendRedirect("orderSuccess.jsp");
            }else{
                response.sendRedirect("fail.jsp");
            }
        }else{
            response.sendRedirect("nomoney.jsp");
        }
    }
    public void destroy() {
    }
}
