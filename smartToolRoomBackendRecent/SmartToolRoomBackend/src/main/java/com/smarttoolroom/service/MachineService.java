
package com.smarttoolroom.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.smarttoolroom.dao.MachineDAO;
import com.smarttoolroom.model.Machine;

@Service
public class MachineService {

    @Autowired
    private MachineDAO machineDAO;

    // Add Machine
    public int addMachine(Machine machine) {
        return machineDAO.addMachine(machine);
    }

    // View All Machines
    public List<Machine> viewMachine() {
        return machineDAO.viewMachine();
    }

    // Search Machine By ID
    public Machine searchMachine(int id) {
        return machineDAO.searchMachine(id);
    }

    // Update Machine
    public int updateMachine(Machine machine) {
        return machineDAO.updateMachine(machine);
    }

    // Delete Machine
    public int deleteMachine(int id) {
        return machineDAO.deleteMachine(id);
    }

    // Track Machine Status
    public List<Machine> trackStatus(String status) {
        return machineDAO.trackStatus(status);
    }

    // Count Machines
    public int countMachine() {
        return machineDAO.countMachine();
    }
}
