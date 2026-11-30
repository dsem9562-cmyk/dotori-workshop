import '../../models/order.dart';

abstract class OrderRepository {
  Order? findOrder(String id);
  List<Order> get orders;
  void saveOrder(Order order);
}
