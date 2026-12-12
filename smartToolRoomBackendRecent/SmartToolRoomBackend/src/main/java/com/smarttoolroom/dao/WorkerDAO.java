package com.smarttoolroom.dao;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import com.smarttoolroom.model.Worker;

@Repository
public class WorkerDAO {

    @Autowired
    private JdbcTemplate jdbcTemplate;


    // =====================================================
    // ADD WORKER
    // =====================================================

    @Transactional
    public int addWorker(
            Worker worker,
            String username,
            String password) {

        // ---------------------------------------------
        // 1. Create login account in users table
        // ---------------------------------------------

        String userSql =
                "INSERT INTO users(username, password, role, status) " +
                "VALUES(?, ?, 'WORKER', 'ACTIVE')";

        jdbcTemplate.update(
                userSql,
                username,
                password
        );


        // ---------------------------------------------
        // 2. Get generated user_id
        // ---------------------------------------------

        String userIdSql =
                "SELECT user_id FROM users WHERE username = ?";

        Integer userId =
                jdbcTemplate.queryForObject(
                        userIdSql,
                        Integer.class,
                        username
                );


        // ---------------------------------------------
        // 3. Insert worker profile
        // ---------------------------------------------

        String workerSql =
                "INSERT INTO worker " +
                "(user_id, name, mobile, email, skill) " +
                "VALUES(?, ?, ?, ?, ?)";

        return jdbcTemplate.update(
                workerSql,
                userId,
                worker.getName(),
                worker.getMobile(),
                worker.getEmail(),
                worker.getSkill()
        );
    }


    // =====================================================
    // VIEW ALL WORKERS
    // =====================================================

    public List<Worker> viewWorker() {

        String sql =
                "SELECT worker_id, user_id, name, mobile, email, skill " +
                "FROM worker";

        return jdbcTemplate.query(
                sql,
                new BeanPropertyRowMapper<>(Worker.class)
        );
    }

    // =====================================================
    // GET WORKER BY ID
    // =====================================================

    public Worker getWorkerById(int workerId) {

        String sql =
                "SELECT worker_id, user_id, name, mobile, email, skill " +
                "FROM worker " +
                "WHERE worker_id = ?";

        return jdbcTemplate.queryForObject(
                sql,
                new BeanPropertyRowMapper<>(Worker.class),
                workerId
        );
    }


    // =====================================================
    // EDIT WORKER
    // =====================================================

    public int editWorker(Worker worker) {

        String sql =
                "UPDATE worker " +
                "SET name = ?, mobile = ?, email = ?, skill = ? " +
                "WHERE worker_id = ?";

        return jdbcTemplate.update(
                sql,
                worker.getName(),
                worker.getMobile(),
                worker.getEmail(),
                worker.getSkill(),
                worker.getWorker_id()
        );
    }


    // =====================================================
    // DELETE WORKER
    // =====================================================

    @Transactional
    public int deleteWorker(int id) {

        // ---------------------------------------------
        // Find linked user_id
        // ---------------------------------------------

        String userIdSql =
                "SELECT user_id FROM worker WHERE worker_id = ?";

        Integer userId = null;

        try {

            userId =
                    jdbcTemplate.queryForObject(
                            userIdSql,
                            Integer.class,
                            id
                    );

        } catch (Exception e) {

            userId = null;
        }


        // ---------------------------------------------
        // Delete worker
        // ---------------------------------------------

        String workerSql =
                "DELETE FROM worker WHERE worker_id = ?";

        int result =
                jdbcTemplate.update(
                        workerSql,
                        id
                );


        // ---------------------------------------------
        // Delete linked user account
        // ---------------------------------------------

        if (result > 0 && userId != null) {

            String userSql =
                    "DELETE FROM users WHERE user_id = ?";

            jdbcTemplate.update(
                    userSql,
                    userId
            );
        }


        return result;
    }


    // =====================================================
    // ASSIGN SKILL
    // =====================================================

    public int assignSkill(
            int id,
            String skill) {

        String sql =
                "UPDATE worker " +
                "SET skill = ? " +
                "WHERE worker_id = ?";

        return jdbcTemplate.update(
                sql,
                skill,
                id
        );
    }


    // =====================================================
    // SEARCH WORKER
    // =====================================================

    public Worker searchWorker(int id) {

        String sql =
                "SELECT worker_id, user_id, name, mobile, email, skill " +
                "FROM worker " +
                "WHERE worker_id = ?";

        return jdbcTemplate.queryForObject(
                sql,
                new BeanPropertyRowMapper<>(Worker.class),
                id
        );
    }


    // =====================================================
    // COUNT WORKERS
    // =====================================================

    public int countWorker() {

        String sql =
                "SELECT COUNT(*) FROM worker";

        return jdbcTemplate.queryForObject(
                sql,
                Integer.class
        );
    }
}