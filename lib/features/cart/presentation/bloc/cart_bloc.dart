import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/repositories/cart_repository.dart';
import '../../domain/entities/cart_item.dart';

// Events
abstract class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object?> get props => [];
}

class LoadCart extends CartEvent {}

class AddToCart extends CartEvent {
  final CartItem item;

  const AddToCart(this.item);

  @override
  List<Object?> get props => [item];
}

class RemoveFromCart extends CartEvent {
  final int productId;

  const RemoveFromCart(this.productId);

  @override
  List<Object?> get props => [productId];
}

class UpdateQuantity extends CartEvent {
  final int productId;
  final int quantity;

  const UpdateQuantity(this.productId, this.quantity);

  @override
  List<Object?> get props => [productId, quantity];
}

class ClearCart extends CartEvent {}

// States
abstract class CartState extends Equatable {
  const CartState();

  @override
  List<Object?> get props => [];
}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartLoaded extends CartState {
  final List<CartItem> items;

  const CartLoaded(this.items);

  double get totalPrice => items.fold(0, (sum, item) => sum + item.totalPrice);
  int get totalItems => items.fold(0, (sum, item) => sum + item.quantity);

  @override
  List<Object?> get props => [items];
}

class CartError extends CartState {
  final String message;

  const CartError(this.message);

  @override
  List<Object?> get props => [message];
}

// Bloc
class CartBloc extends Bloc<CartEvent, CartState> {
  final CartRepository repository;

  CartBloc({required this.repository}) : super(CartInitial()) {
    on<LoadCart>(_onLoadCart);
    on<AddToCart>(_onAddToCart);
    on<RemoveFromCart>(_onRemoveFromCart);
    on<UpdateQuantity>(_onUpdateQuantity);
    on<ClearCart>(_onClearCart);
  }

  Future<void> _onLoadCart(LoadCart event, Emitter<CartState> emit) async {
    emit(CartLoading());
    
    try {
      final items = await repository.getCartItems();
      emit(CartLoaded(items));
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  Future<void> _onAddToCart(AddToCart event, Emitter<CartState> emit) async {
    try {
      final currentItems = await repository.getCartItems();
      final existingIndex = currentItems.indexWhere((item) => item.product.id == event.item.product.id);
      
      List<CartItem> newItems;
      if (existingIndex != -1) {
        newItems = List<CartItem>.from(currentItems);
        newItems[existingIndex] = newItems[existingIndex].copyWith(
          quantity: newItems[existingIndex].quantity + event.item.quantity,
        );
      } else {
        newItems = [...currentItems, event.item];
      }
      
      await repository.saveCartItems(newItems);
      emit(CartLoaded(newItems));
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  Future<void> _onRemoveFromCart(RemoveFromCart event, Emitter<CartState> emit) async {
    try {
      final currentItems = await repository.getCartItems();
      final newItems = currentItems.where((item) => item.product.id != event.productId).toList();
      
      await repository.saveCartItems(newItems);
      emit(CartLoaded(newItems));
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  Future<void> _onUpdateQuantity(UpdateQuantity event, Emitter<CartState> emit) async {
    try {
      final currentItems = await repository.getCartItems();
      final itemIndex = currentItems.indexWhere((item) => item.product.id == event.productId);
      
      if (itemIndex != -1) {
        final newItems = List<CartItem>.from(currentItems);
        if (event.quantity <= 0) {
          newItems.removeAt(itemIndex);
        } else {
          newItems[itemIndex] = newItems[itemIndex].copyWith(quantity: event.quantity);
        }
        
        await repository.saveCartItems(newItems);
        emit(CartLoaded(newItems));
      }
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  Future<void> _onClearCart(ClearCart event, Emitter<CartState> emit) async {
    try {
      await repository.clearCart();
      emit(const CartLoaded([]));
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }
} 