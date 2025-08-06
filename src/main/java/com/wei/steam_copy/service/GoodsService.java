package com.wei.steam_copy.service;



import com.wei.steam_copy.utils.DbUtils;

import java.util.ArrayList;
import java.util.HashMap;

public class GoodsService {
    DbUtils db = new DbUtils();
    // 获取所有商品
    public ArrayList<HashMap<String, Object>> getAllGoods() {
        String sql = "select * from game";
        ArrayList<HashMap<String, Object>> list = db.query(sql);
        return list;
    }

    // 添加商品
    public int addGoods(String name, String type, double price,String image) {
        String sql = "INSERT INTO game(gname, gtype, gprice, gpic) VALUES ('"+name+"','"+type+"',"+price+",'"+image+"')";
        return db.update(sql);
    }

    // 修改商品
    public int updateGoods(int id, String name, String type, double price, String image) {
        String sql = "update game set gname = '"+name+"',gtype='"+type+"',gprice="+price+",gpic='"+image+"' where id = '"+id+"'";
        return db.update(sql);
    }

    // 删除商品
    public int deleteGoods(int id) {
        String sql = "DELETE FROM game WHERE id=" + id;
        return db.update(sql);
    }

    // 商品搜索
    public ArrayList<HashMap<String, Object>> searchGoods(String keyword) {
        String sql = "SELECT * FROM goods WHERE gname LIKE '%" + keyword + "%'";
        return db.query(sql);
    }
}
