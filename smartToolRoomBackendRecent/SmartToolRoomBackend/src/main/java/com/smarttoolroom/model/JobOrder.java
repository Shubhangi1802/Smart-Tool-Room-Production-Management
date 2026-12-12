package com.smarttoolroom.model;

import java.sql.Date;

public class JobOrder {

    private int job_id;

    private int customer_id;

    private Integer machine_id;

    private Integer worker_id;

    private String job_name;

    private int quantity;

    private String design_file;

    private Date order_date;

    private Date start_date;

    private Date complete_date;

    private String status;


    // ==========================================
    // JOB ID
    // ==========================================

    public int getJob_id() {
        return job_id;
    }

    public void setJob_id(int job_id) {
        this.job_id = job_id;
    }


    // ==========================================
    // CUSTOMER ID
    // ==========================================

    public int getCustomer_id() {
        return customer_id;
    }

    public void setCustomer_id(int customer_id) {
        this.customer_id = customer_id;
    }


    // ==========================================
    // MACHINE ID
    // ==========================================

    public Integer getMachine_id() {
        return machine_id;
    }

    public void setMachine_id(Integer machine_id) {
        this.machine_id = machine_id;
    }


    // ==========================================
    // WORKER ID
    // ==========================================

    public Integer getWorker_id() {
        return worker_id;
    }

    public void setWorker_id(Integer worker_id) {
        this.worker_id = worker_id;
    }


    // ==========================================
    // JOB NAME
    // ==========================================

    public String getJob_name() {
        return job_name;
    }

    public void setJob_name(String job_name) {
        this.job_name = job_name;
    }


    // ==========================================
    // QUANTITY
    // ==========================================

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }


    // ==========================================
    // DESIGN FILE
    // ==========================================

    public String getDesign_file() {
        return design_file;
    }

    public void setDesign_file(String design_file) {
        this.design_file = design_file;
    }


    // ==========================================
    // ORDER DATE
    // ==========================================

    public Date getOrder_date() {
        return order_date;
    }

    public void setOrder_date(Date order_date) {
        this.order_date = order_date;
    }


    // ==========================================
    // START DATE
    // ==========================================

    public Date getStart_date() {
        return start_date;
    }

    public void setStart_date(Date start_date) {
        this.start_date = start_date;
    }


    // ==========================================
    // COMPLETE DATE
    // ==========================================

    public Date getComplete_date() {
        return complete_date;
    }

    public void setComplete_date(Date complete_date) {
        this.complete_date = complete_date;
    }


    // ==========================================
    // STATUS
    // ==========================================

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

}