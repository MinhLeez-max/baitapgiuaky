package com.example.studentmanagement.repository;

import com.example.studentmanagement.entity.Student;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface StudentRepository extends JpaRepository<Student, Long> {

    List<Student> findByFullNameContainingIgnoreCase(String fullName);

    List<Student> findByStudentCodeContainingIgnoreCase(String studentCode);

    Optional<Student> findByStudentCode(String studentCode);

    List<Student> findByMajorIgnoreCase(String major);
}
