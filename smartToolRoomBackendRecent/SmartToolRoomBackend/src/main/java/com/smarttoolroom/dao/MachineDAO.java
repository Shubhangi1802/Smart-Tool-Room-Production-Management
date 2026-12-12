
package com.smarttoolroom.dao;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.smarttoolroom.model.Machine;

@Repository
public class MachineDAO {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    // Common row mapper
    private Machine mapMachine(
            java.sql.ResultSet rs, int rowNum)
            throws java.sql.SQLException {

        Machine machine = new Machine();
        machine.setMachineId(rs.getInt("machine_id"));
        machine.setMachineName(rs.getString("machine_name"));
        machine.setMachineType(rs.getString("machine_type"));
        machine.setStatus(rs.getString("status"));

        return machine;
    }

    // Add Machine
    public int addMachine(Machine machine) {

        String sql = "INSERT INTO machine "
                + "(machine_name, machine_type, status) "
                + "VALUES (?, ?, ?)";

        return jdbcTemplate.update(
                sql,
                machine.getMachineName(),
                machine.getMachineType(),
                machine.getStatus()
        );
    }

    // View All Machines
    public List<Machine> viewMachine() {

        String sql = "SELECT * FROM machine ORDER BY machine_id";

        return jdbcTemplate.query(sql, this::mapMachine);
    }

    // Search Machine By ID
    public Machine searchMachine(int id) {

        String sql = "SELECT * FROM machine WHERE machine_id = ?";

        List<Machine> machines =
                jdbcTemplate.query(sql, this::mapMachine, id);

        return machines.isEmpty() ? null : machines.get(0);
    }

    // Update Machine
    public int updateMachine(Machine machine) {

        String sql = "UPDATE machine "
                + "SET machine_name = ?, machine_type = ?, status = ? "
                + "WHERE machine_id = ?";

        return jdbcTemplate.update(
                sql,
                machine.getMachineName(),
                machine.getMachineType(),
                machine.getStatus(),
                machine.getMachineId()
        );
    }

    // Delete Machine
    public int deleteMachine(int id) {

        String sql = "DELETE FROM machine WHERE machine_id = ?";

        return jdbcTemplate.update(sql, id);
    }

    // Track Machine Status
    public List<Machine> trackStatus(String status) {

        String sql = "SELECT * FROM machine "
                + "WHERE LOWER(status) = LOWER(?) "
                + "ORDER BY machine_id";

        return jdbcTemplate.query(sql, this::mapMachine, status);
    }

    // Count Machines
    public int countMachine() {

        String sql = "SELECT COUNT(*) FROM machine";

        Integer count = jdbcTemplate.queryForObject(
                sql, Integer.class);

        return count == null ? 0 : count;
    }
}
