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

@WebServlet(name = "checkoutAll", value = "/checkoutAll")
public class CheckAllController extends HttpServlet {
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        request.setCharacterEncoding("utf-8");
        response.setContentType("text/html;charset=utf-8");
        DbUtils db = new DbUtils();
        ArrayList<HashMap<String, Object>> list = (ArrayList<HashMap<String, Object>>) request.getSession().getAttribute("gameList");
        String uname =  request.getParameter("uname");
        double totalPrice = 0.0;
        //如果传过来的数组不为空
        if(list.isEmpty()){
            response.sendRedirect("fail.jsp");
        }else{

            for (HashMap<String, Object> map : list) {
//                int cartId = Integer.parseInt(map.get("id").toString()); // 购物车id
//                int gameId = Integer.parseInt(map.get("gid").toString()); //游戏id
//                String gname = map.get("gname").toString();
//                String gpic = map.get("gpic").toString();
                double gprice = Double.parseDouble(map.get("gprice").toString());
                totalPrice += gprice;  //获取购物车中全部游戏的价格
            }

            String sql2 = "select money from user where uname = '"+uname+"'";
            ArrayList<HashMap<String, Object>> list1 = db.query(sql2);
            double yue = 0.0;
            for(HashMap<String, Object> map1 : list1){
                yue = Double.parseDouble(map1.get("money").toString());  //获取用户的余额
            }
            if(yue>totalPrice){
                for (HashMap<String, Object> map : list) {
                    int cartId = Integer.parseInt(map.get("id").toString()); // 购物车id
                    int gameId = Integer.parseInt(map.get("gid").toString()); //游戏id
                    String gname = map.get("gname").toString();
                    String gpic = map.get("gpic").toString();
                    double gprice = Double.parseDouble(map.get("gprice").toString());
                    String state = "未发货";
                    String sql = "insert into orders(gname,gprice,gpic,uname,state) values ('" + gname + "'," + gprice + ",'" + gpic + "','" + uname + "','" + state + "')";
                    int rows = db.update(sql);
                    String sql1 = "update user set money = money - '" + gprice + "' where uname='" + uname + "'";
                    db.update(sql1);
                    if (rows > 0) {
                        // 3. 执行删除（关联当前用户）
                        String sql3 = "DELETE FROM cart WHERE id = '" + cartId + "' AND uname = '" + uname + "'";
                        db.update(sql3);

                    } else {
                        response.sendRedirect("fail.jsp");
                    }
                }
                response.sendRedirect("orderSuccess.jsp");

            }else{
                response.sendRedirect("nomoney.jsp");
            }

        }


    }
    public void destroy() {
    }
}
