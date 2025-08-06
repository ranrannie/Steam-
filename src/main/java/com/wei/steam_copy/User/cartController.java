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

@WebServlet(name = "cartC", value = "/cartC")
public class cartController extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        request.setCharacterEncoding("utf-8");
        response.setContentType("text/html;charset=utf-8");
        DbUtils db = new DbUtils();

        // 从 session 获取用户
        String uname = (String) request.getSession().getAttribute("uname");
        if (uname == null) {
            response.sendRedirect("Login.jsp");
            return;
        }
        String idParam = request.getParameter("id");
        if (idParam == null || idParam.trim().isEmpty()) {
            throw new IllegalArgumentException("商品ID不能为空");
        }
        int gid = Integer.parseInt(request.getParameter("id"));
        String gname = request.getParameter("gname");
        String gtype = request.getParameter("gtype");
        double gprice = Double.parseDouble(request.getParameter("gprice"));
        String gpic = request.getParameter("gpic");
        System.out.println("gprice:" + gprice);
        //首先判断该用户是不是已经有了该游戏，如果有给提示然后返回游戏展示界面
        String sqll = "select * from box where uname='"+uname+"' and gname='"+gname+"'";
        if(db.query(sqll).size()>0){
            System.out.println("okkkk");
            response.sendRedirect("gameExist.jsp");
        }
        else{
            System.out.println("fuckkkkk");
            String sql = "Insert into cart (gid,gname,gtype,gprice,gpic,uname) values ("+gid+",'"+gname+"','"+gtype+"',"+gprice+",'"+gpic+"','"+uname+"')";
            int rows = db.update(sql);
            if (rows > 0) {
                request.setAttribute("gid",gid );
                request.setAttribute("uname",uname );
                request.getRequestDispatcher("cartSuccess.jsp").forward(request, response);
            }else{
                response.sendRedirect("fail.jsp");
            }
        }
    }
    public void destroy() {
    }
}
