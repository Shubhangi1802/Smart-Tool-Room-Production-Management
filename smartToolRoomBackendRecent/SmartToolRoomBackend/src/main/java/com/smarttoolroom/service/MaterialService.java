
package com.smarttoolroom.service;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.smarttoolroom.dao.MaterialDAO;
import com.smarttoolroom.model.Material;

@Service
public class MaterialService {

    @Autowired
    private MaterialDAO materialDAO;

    // 1. Add Material
    public int addMaterial(Material material) {
        return materialDAO.addMaterial(material);
    }

    // 2. View All Materials
    public List<Material> getAllMaterials() {
        return materialDAO.getAllMaterials();
    }

    // 3. Update Material
    public int updateMaterial(Material material) {
        return materialDAO.updateMaterial(material);
    }

    // 4. Check Material Stock
    public Material getMaterialById(int materialId) {
        return materialDAO.getMaterialById(materialId);
    }

    // 5. Reduce Material Stock
    public int reduceMaterialStock(int materialId, int quantityUsed) {
        return materialDAO.reduceMaterialStock(materialId, quantityUsed);
    }

    // 6. Add Job Material
    public int addJobMaterial(
            int jobId,
            int materialId,
            int quantityUsed) {

        return materialDAO.addJobMaterial(
                jobId,
                materialId,
                quantityUsed
        );
    }

    // 7. Get Material Consumption
    public List<Map<String, Object>> getMaterialConsumption() {
        return materialDAO.getMaterialConsumption();
    }

    // 8. Delete Material
    // Returns -1 if the material is already used in a job.
    // Returns 1 or more if deletion succeeds.
    // Returns 0 if the material ID does not exist.
    public int deleteMaterial(int materialId) {
        return materialDAO.deleteMaterial(materialId);
    }
}
