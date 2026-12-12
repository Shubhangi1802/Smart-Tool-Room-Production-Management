package com.smarttoolroom.dao;
import java.util.List;
import java.util.Map;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.smarttoolroom.model.Material;

@Repository
public class MaterialDAO {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    // 1. Add Material
    public int addMaterial(Material material) {

        String sql = "INSERT INTO material(material_name, quantity) VALUES (?, ?)";

        return jdbcTemplate.update(
                sql,
                material.getMaterialName(),
                material.getQuantity()
        );
    }

    // 2. View All Materials
    public List<Material> getAllMaterials() {

        String sql = "SELECT * FROM material";

        return jdbcTemplate.query(sql, (rs, rowNum) -> {

            Material material = new Material();

            material.setMaterialId(rs.getInt("material_id"));
            material.setMaterialName(rs.getString("material_name"));
            material.setQuantity(rs.getInt("quantity"));

            return material;
        });
    }

    // 3. Update Material
    public int updateMaterial(Material material) {

        String sql = "UPDATE material SET material_name = ?, quantity = ? WHERE material_id = ?";

        return jdbcTemplate.update(
                sql,
                material.getMaterialName(),
                material.getQuantity(),
                material.getMaterialId()
        );
    }

    // 4. Check Material Stock
    public Material getMaterialById(int materialId) {

        String sql = "SELECT * FROM material WHERE material_id = ?";

        return jdbcTemplate.queryForObject(sql, (rs, rowNum) -> {

            Material material = new Material();

            material.setMaterialId(rs.getInt("material_id"));
            material.setMaterialName(rs.getString("material_name"));
            material.setQuantity(rs.getInt("quantity"));

            return material;

        }, materialId);
    }

    // 5. Reduce Material Stock
    public int reduceMaterialStock(int materialId, int quantityUsed) {

        String sql = "UPDATE material SET quantity = quantity - ? " +
                     "WHERE material_id = ? AND quantity >= ?";

        return jdbcTemplate.update(
                sql,
                quantityUsed,
                materialId,
                quantityUsed
        );
    }

    // 6. Track Material Consumption
    public int addJobMaterial(int jobId, int materialId, int quantityUsed) {

        String sql = "INSERT INTO job_material(job_id, material_id, quantity_used) " +
                     "VALUES (?, ?, ?)";

        return jdbcTemplate.update(
                sql,
                jobId,
                materialId,
                quantityUsed
        );
    }
 // 7. Get Material Consumption
    public List<Map<String, Object>> getMaterialConsumption() {

        String sql = "SELECT job_id, material_id, quantity_used FROM job_material";

        return jdbcTemplate.queryForList(sql);
    }
 // Delete Material
 // Check whether material is used in a job
    public boolean isMaterialUsed(int materialId) {

        String sql =
            "SELECT COUNT(*) FROM job_material WHERE material_id = ?";

        Integer count = jdbcTemplate.queryForObject(
            sql,
            Integer.class,
            materialId
        );

        return count != null && count > 0;
    }

    // Delete material safely
    // Delete Material safely
    public int deleteMaterial(int materialId) {

        // Check whether this material is used in any job
        String checkSql =
                "SELECT COUNT(*) FROM job_material WHERE material_id = ?";

        Integer count = jdbcTemplate.queryForObject(
                checkSql,
                Integer.class,
                materialId
        );

        if (count != null && count > 0) {
            return -1; // Material is in use
        }

        // Delete only if the material exists and is not used
        String deleteSql =
                "DELETE FROM material WHERE material_id = ?";

        return jdbcTemplate.update(deleteSql, materialId);
    }
}