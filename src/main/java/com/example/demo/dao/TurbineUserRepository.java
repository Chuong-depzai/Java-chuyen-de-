package com.example.demo.dao;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import com.example.demo.model.TurbineUser;
import java.util.List;

@Repository
public interface TurbineUserRepository extends JpaRepository<TurbineUser, Integer> {
    
    
    List<TurbineUser> findByLoginNameContaining(String loginName);
    
   
    TurbineUser findByLoginName(String loginName);
}