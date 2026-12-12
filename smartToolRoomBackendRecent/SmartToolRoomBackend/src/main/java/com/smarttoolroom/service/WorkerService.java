package com.smarttoolroom.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.smarttoolroom.dao.WorkerDAO;
import com.smarttoolroom.model.Worker;

@Service
public class WorkerService {

    @Autowired
    private WorkerDAO workerDAO;


    // =====================================================
    // ADD WORKER
    // =====================================================

    public int addWorker(
            Worker worker,
            String username,
            String password) {

        return workerDAO.addWorker(
                worker,
                username,
                password
        );
    }


    // =====================================================
    // VIEW WORKERS
    // =====================================================

    public List<Worker> viewWorker() {

        return workerDAO.viewWorker();
    }


    // =====================================================
    // GET WORKER BY ID
    // =====================================================

    public Worker getWorkerById(int workerId) {

        return workerDAO.getWorkerById(workerId);
    }


    // =====================================================
    // EDIT WORKER
    // =====================================================

    public int editWorker(Worker worker) {

        return workerDAO.editWorker(worker);
    }


    // =====================================================
    // DELETE WORKER
    // =====================================================

    public int deleteWorker(int id) {

        return workerDAO.deleteWorker(id);
    }


    // =====================================================
    // ASSIGN SKILL
    // =====================================================

    public int assignSkill(
            int id,
            String skill) {

        return workerDAO.assignSkill(
                id,
                skill
        );
    }


    // =====================================================
    // SEARCH WORKER
    // =====================================================

    public Worker searchWorker(int id) {

        return workerDAO.searchWorker(id);
    }


    // =====================================================
    // COUNT WORKER
    // =====================================================

    public int countWorker() {

        return workerDAO.countWorker();
    }
}