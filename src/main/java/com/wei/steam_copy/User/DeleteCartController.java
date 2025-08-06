package com.wei.steam_copy.User;


import com.wei.steam_copy.utils.DbUtils;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "deleteCartC", value = "/deleteCartC")
public class DeleteCartController extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doPost(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("utf-8");
        response.setContentType("text/html;charset=utf-8");
        DbUtils db = new DbUtils();

        try {
            // 1. 获取购物车项ID
            int cartId = Integer.parseInt(request.getParameter("cartId"));
            String uname = (String) request.getSession().getAttribute("uname");

            // 2. 参数校验
            if (uname == null) {
                response.sendRedirect("login.jsp");
                return;
            }

            // 3. 执行删除（关联当前用户）
            String sql = "DELETE FROM cart WHERE id = '"+cartId+"' AND uname = '"+uname+"'";
            int rows = db.update(sql);

            // 4. 结果处理
            if (rows > 0) {
                response.sendRedirect("cartShow"); // 删除成功后刷新购物车列表
            } else {
                response.sendRedirect("error.jsp?msg=删除失败，请重试");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect("error.jsp?msg=参数错误");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp?msg=系统错误");
        }
    }
}