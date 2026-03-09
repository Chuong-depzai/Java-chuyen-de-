package com.example.demo.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import com.example.demo.model.TurbineUser;
import com.example.demo.service.UserService;
import com.google.gson.Gson;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
@RequestMapping("/user")
public class UserController {
    
    @Autowired
    private UserService userService;
    
    private Gson gson = new Gson();
    
    // ============ HIỂN THỊ TRANG ============
    
    // http://localhost:8080/AIPO/user/index → Hiển thị trang chủ
    @GetMapping("/index")
    public String index(Model model) {
        long totalUsers = userService.countUsers();
        model.addAttribute("totalUsers", totalUsers);
        return "index";  // Tìm file index.jsp
    }
    
    // http://localhost:8080/AIPO/user/search → Hiển thị trang tìm kiếm
    @GetMapping("/search")
    public String search(Model model) {
        List<TurbineUser> users = userService.getAllUsers();
        model.addAttribute("users", users);
        return "searchUser";  // Tìm file searchUser.jsp
    }
    
    // ============ AJAX (KHÔNG RELOAD TRANG) ============
    
    // POST /user/searchByName?loginName=admin → Tìm kiếm (AJAX)
    @PostMapping("/searchByName")
    @ResponseBody
    public String searchByName(@RequestParam(required = false) String loginName) {
        try {
            List<TurbineUser> users = userService.searchByLoginName(loginName);
            return gson.toJson(users);  // Trả về JSON
        } catch (Exception e) {
            return "[]";
        }
    }
    
    // POST /user/save → Thêm người dùng
    @PostMapping("/save")
    @ResponseBody
    public String saveUser(@ModelAttribute TurbineUser user) {
        try {
            userService.saveUser(user);
            
            Map<String, Object> result = new HashMap<>();
            result.put("success", true);
            result.put("message", "Thêm người dùng thành công!");
            return gson.toJson(result);
        } catch (Exception e) {
            Map<String, Object> result = new HashMap<>();
            result.put("success", false);
            result.put("message", "Lỗi: " + e.getMessage());
            return gson.toJson(result);
        }
    }
    
    // DELETE /user/delete/123 → Xóa người dùng ID=123
    @DeleteMapping("/delete/{id}")
    @ResponseBody
    public String deleteUser(@PathVariable Integer id) {
        try {
            userService.deleteUser(id);
            
            Map<String, Object> result = new HashMap<>();
            result.put("success", true);
            result.put("message", "Xóa thành công!");
            return gson.toJson(result);
        } catch (Exception e) {
            Map<String, Object> result = new HashMap<>();
            result.put("success", false);
            result.put("message", "Lỗi: " + e.getMessage());
            return gson.toJson(result);
        }
    }
    
    // GET /user/get/123 → Lấy thông tin người dùng ID=123
    @GetMapping("/get/{id}")
    @ResponseBody
    public String getUserById(@PathVariable Integer id) {
        try {
            TurbineUser user = userService.getUserById(id);
            if (user != null) {
                return gson.toJson(user);
            }
            return "{\"error\": \"Không tìm thấy\"}";
        } catch (Exception e) {
            return "{\"error\": \"" + e.getMessage() + "\"}";
        }
    }
}