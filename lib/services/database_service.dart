import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:billsnap/models/bill_model.dart';

class DatabaseService {
  final _supabase = Supabase.instance.client;

  String? get currentUserId => _supabase.auth.currentUser?.id;

  // Fetch all bills for the current user
  Future<List<Bill>> fetchBills() async {
    try {
      final response = await _supabase
          .from('bills')
          .select()
          .order('due_date', ascending: true);
      
      return (response as List).map((data) => Bill.fromMap(data)).toList();
    } catch (e) {
      throw Exception('Error fetching bills: $e');
    }
  }

  // Add a new bill
  Future<Bill> addBill(Bill bill) async {
    try {
      final response = await _supabase
          .from('bills')
          .insert(bill.toMap())
          .select()
          .single();
      
      return Bill.fromMap(response);
    } catch (e) {
      throw Exception('Error adding bill: $e');
    }
  }

  // Update a bill
  Future<Bill> updateBill(Bill bill) async {
    if (bill.id == null) throw Exception('Bill ID is required for update');
    
    try {
      final response = await _supabase
          .from('bills')
          .update(bill.toMap())
          .eq('id', bill.id!)
          .select()
          .single();
      
      return Bill.fromMap(response);
    } catch (e) {
      throw Exception('Error updating bill: $e');
    }
  }

  // Delete a bill
  Future<void> deleteBill(String id) async {
    try {
      await _supabase.from('bills').delete().eq('id', id);
    } catch (e) {
      throw Exception('Error deleting bill: $e');
    }
  }

  // Mark bill as paid
  Future<Bill> markAsPaid(String id, bool isPaid) async {
    try {
      final response = await _supabase
          .from('bills')
          .update({'is_paid': isPaid})
          .eq('id', id)
          .select()
          .single();
      
      return Bill.fromMap(response);
    } catch (e) {
      throw Exception('Error marking bill as paid: $e');
    }
  }
}
