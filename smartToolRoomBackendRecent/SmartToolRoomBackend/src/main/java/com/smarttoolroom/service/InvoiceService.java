package com.smarttoolroom.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.smarttoolroom.dao.InvoiceDAO;
import com.smarttoolroom.model.Invoice;

@Service
public class InvoiceService {

    @Autowired
    private InvoiceDAO invoiceDAO;


    // Generate Invoice
    public int generateInvoice(Invoice invoice) {

        return invoiceDAO.generateInvoice(invoice);
    }


    // Get Invoice By ID
    public Invoice getInvoiceById(int invoiceId) {

        return invoiceDAO.getInvoiceById(invoiceId);
    }


    // Get All Invoices
    public List<Invoice> getAllInvoices() {

        return invoiceDAO.getAllInvoices();
    }


    // Get Customer Invoices
    public List<Invoice> getCustomerInvoices(int customerId) {

        return invoiceDAO.getCustomerInvoices(customerId);
    }
}