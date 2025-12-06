package com.hospital.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

import com.hospital.model.Appointment;

import util.DBUtil;

public class AppointmentDAO {
	
	    // Save a new appointment
	    public boolean bookAppointment(Appointment appointment) {
	        String sql = "INSERT INTO appointments (patient_id, doctor_id, appointment_date, reason) VALUES (?, ?, ?, ?)";

	        try (Connection conn = DBUtil.getConnection();
	             PreparedStatement ps = conn.prepareStatement(sql)) {

	            ps.setInt(1, appointment.getPatientId());
	            ps.setInt(2, appointment.getDoctorId());

	            // Convert LocalDate to java.sql.Date
	            LocalDate localDate = appointment.getAppointmentDate();
	            ps.setDate(3, java.sql.Date.valueOf(localDate));

	            ps.setString(4, appointment.getReason());

	            return ps.executeUpdate() > 0;

	        } catch (SQLException e) {
	            e.printStackTrace();
	        }
	        return false;
	    }

	    // Fetch all appointments
	    public List<Appointment> getAllAppointments() {
	        List<Appointment> list = new ArrayList<>();
	        String sql = "SELECT * FROM appointments";

	        try (Connection conn = DBUtil.getConnection();
	             Statement stmt = conn.createStatement();
	             ResultSet rs = stmt.executeQuery(sql)) {

	            while (rs.next()) {
	                // Get java.sql.Date and convert it to LocalDate
	                java.sql.Date sqlDate = rs.getDate("appointment_date");
	                LocalDate localDate = sqlDate.toLocalDate();  // Correct conversion to LocalDate

	                Appointment a = new Appointment(
	                        rs.getInt("id"),
	                        rs.getInt("patient_id"),
	                        rs.getInt("doctor_id"),
	                        localDate,  // Pass converted LocalDate
	                        rs.getString("reason")
	                );
	                list.add(a);
	            }

	        } catch (SQLException e) {
	            e.printStackTrace();
	        }
	        return list;
	    }

	    // Delete appointment by ID
	    public boolean deleteAppointment(int id) {
	        String sql = "DELETE FROM appointments WHERE id = ?";

	        try (Connection conn = DBUtil.getConnection();
	             PreparedStatement ps = conn.prepareStatement(sql)) {

	            ps.setInt(1, id);
	            return ps.executeUpdate() > 0;

	        } catch (SQLException e) {
	            e.printStackTrace();
	        }
	        return false;
}
}