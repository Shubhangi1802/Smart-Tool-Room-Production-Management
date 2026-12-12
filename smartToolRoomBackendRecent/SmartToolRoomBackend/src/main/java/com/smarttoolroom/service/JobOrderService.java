
package com.smarttoolroom.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.smarttoolroom.dao.JobOrderDAO;
import com.smarttoolroom.model.JobOrder;

@Service
public class JobOrderService {

    @Autowired
    private JobOrderDAO jobOrderDAO;

    // ==========================================
    // ADD JOB ORDER
    // ==========================================
    public int addJobOrder(JobOrder jobOrder) {
        return jobOrderDAO.addJobOrder(jobOrder);
    }

    // ==========================================
    // VIEW ALL JOB ORDERS
    // ==========================================
    public List<JobOrder> viewJobOrder() {
        return jobOrderDAO.viewJobOrder();
    }

    // ==========================================
    // VIEW JOB ORDERS BY CUSTOMER ID
    // ==========================================
    public List<JobOrder> viewJobOrderByCustomer(int customerId) {
        return jobOrderDAO.viewJobOrderByCustomer(customerId);
    }

    // ==========================================
    // UPDATE JOB STATUS
    // ==========================================
    public int updateJobStatus(int jobId, String status) {
        return jobOrderDAO.updateJobStatus(jobId, status);
    }

    // ==========================================
    // VIEW JOB ORDERS BY WORKER ID
    // ==========================================
    public List<JobOrder> viewJobOrderByWorker(int workerId) {
        return jobOrderDAO.viewJobOrderByWorker(workerId);
    }
}
