package com.smarttoolroom.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import com.smarttoolroom.model.Machine;
import com.smarttoolroom.service.MachineService;

@RestController
@CrossOrigin(origins = "http://localhost:8080")
public class MachineController {

    @Autowired
    private MachineService machineService;

    // Add Machine
    @PostMapping("/machine/add")
    public String addMachine(@RequestBody Machine machine) {

        int result = machineService.addMachine(machine);

        if (result > 0) {
            return "Machine Added Successfully";
        } else {
            return "Machine Not Added";
        }
    }

    // View All Machines
    @GetMapping("/machine/view")
    public List<Machine> viewMachine() {

        return machineService.viewMachine();
    }

    // Search Machine
    @GetMapping("/machine/search/{id}")
    public Machine searchMachine(@PathVariable int id) {

        return machineService.searchMachine(id);
    }

    // Update Machine
    @PutMapping("/machine/update")
    public String updateMachine(@RequestBody Machine machine) {

        int result = machineService.updateMachine(machine);

        if (result > 0) {
            return "Machine Updated Successfully";
        } else {
            return "Machine Not Updated";
        }
    }

    // Delete Machine
    @DeleteMapping("/machine/delete/{id}")
    public String deleteMachine(@PathVariable int id) {

        int result = machineService.deleteMachine(id);

        if (result > 0) {
            return "Machine Deleted Successfully";
        } else {
            return "Machine Not Deleted";
        }
    }

    // Track Machine Status
    @GetMapping("/machine/status/{status}")
    public List<Machine> trackStatus(@PathVariable String status) {

        return machineService.trackStatus(status);
    }
    @GetMapping("/machine/count")
    public int countMachine() {
        return machineService.countMachine();
    }
    
}