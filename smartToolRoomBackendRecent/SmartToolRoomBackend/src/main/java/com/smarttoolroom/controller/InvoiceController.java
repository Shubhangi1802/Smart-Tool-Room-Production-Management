
package com.smarttoolroom.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.smarttoolroom.model.Invoice;
import com.smarttoolroom.service.InvoiceService;

@RestController
@CrossOrigin(origins = "http://localhost:8080")
@RequestMapping("/invoice")
public class InvoiceController {

    @Autowired
    private InvoiceService invoiceService;

    // Generate Invoice
    @PostMapping("/generate")
    public int generateInvoice(@RequestBody Invoice invoice) {
        return invoiceService.generateInvoice(invoice);
    }

    // View All Invoices - Existing API
    @GetMapping("/view")
    public List<Invoice> viewInvoices() {
        return invoiceService.getAllInvoices();
    }

    // View All Invoices - For Payment Dropdown
    @GetMapping("/all")
    public List<Invoice> getAllInvoices() {
        return invoiceService.getAllInvoices();
    }

    // View Customer Invoices
    @GetMapping("/customer/{customerId}")
    public List<Invoice> getCustomerInvoices(
            @PathVariable int customerId) {
        return invoiceService.getCustomerInvoices(customerId);
    }

    // View Single Invoice
    @GetMapping("/{invoiceId}")
    public Invoice getInvoiceById(
            @PathVariable int invoiceId) {
        return invoiceService.getInvoiceById(invoiceId);
    }
}
