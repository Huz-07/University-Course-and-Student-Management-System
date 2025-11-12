/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.university.dao;

import com.university.config.DBConnection;
import com.university.model.Student;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class StudentDAO {

    public List<Student> findAll() throws SQLException {
        List<Student> list = new ArrayList<>();
        String sql = "SELECT id, first_name, last_name, email, dob, course_id FROM student";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement pst = con.prepareStatement(sql);
             ResultSet rs = pst.executeQuery()) {

            while (rs.next()) {
                Student s = new Student();
                s.setId(rs.getInt("id"));
                s.setFirstName(rs.getString("first_name"));
                s.setLastName(rs.getString("last_name"));
                s.setEmail(rs.getString("email"));
                s.setDob(rs.getDate("dob"));
                s.setCourseId((Integer) rs.getObject("course_id"));
                list.add(s);
            }
        }
        return list;
    }

    public boolean add(Student s) throws SQLException {
        String sql = "INSERT INTO student (first_name, last_name, email, dob, course_id) VALUES (?, ?, ?, ?, ?)";
        try (Connection con = DBConnection.getConnection(); PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setString(1, s.getFirstName());
            pst.setString(2, s.getLastName());
            pst.setString(3, s.getEmail());
            pst.setDate(4, s.getDob());
            if (s.getCourseId() == null) pst.setNull(5, Types.INTEGER);
            else pst.setInt(5, s.getCourseId());
            return pst.executeUpdate() == 1;
        }
    }
}
