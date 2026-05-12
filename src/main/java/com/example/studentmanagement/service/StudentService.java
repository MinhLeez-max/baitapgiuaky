package com.example.studentmanagement.service;

import com.example.studentmanagement.entity.Student;
import com.example.studentmanagement.repository.StudentRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class StudentService {

    private final StudentRepository studentRepository;

    public List<Student> findAll() {
        return studentRepository.findAll();
    }

    public Optional<Student> findById(Long id) {
        return studentRepository.findById(id);
    }

    public Student save(Student student) {
        return studentRepository.save(student);
    }

    public void deleteById(Long id) {
        studentRepository.deleteById(id);
    }

    public List<Student> searchByName(String keyword) {
        return studentRepository.findByFullNameContainingIgnoreCase(keyword);
    }

    public List<Student> searchByCode(String code) {
        return studentRepository.findByStudentCodeContainingIgnoreCase(code);
    }

    public List<Student> search(String keyword) {
        if (keyword == null || keyword.isBlank()) return findAll();
        List<Student> byName = studentRepository.findByFullNameContainingIgnoreCase(keyword);
        if (!byName.isEmpty()) return byName;
        return studentRepository.findByStudentCodeContainingIgnoreCase(keyword);
    }

    public long count() {
        return studentRepository.count();
    }
}
