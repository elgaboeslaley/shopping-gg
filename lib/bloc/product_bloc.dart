import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../data/db_helper.dart'; // Ruta relativa corregida hacia la carpeta data
import '../models/product_model.dart';

// --- EVENTOS ---
abstract class ProductEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadProducts extends ProductEvent {}

class AddProduct extends ProductEvent {
  final Product product;
  AddProduct(this.product);

  @override
  List<Object?> get props => [product];
}

class DeleteProduct extends ProductEvent {
  final int id;
  DeleteProduct(this.id);

  @override
  List<Object?> get props => [id];
}

// --- ESTADOS ---
abstract class ProductState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ProductInitial extends ProductState {}
class ProductLoading extends ProductState {}
class ProductLoaded extends ProductState {
  final List<Product> products;
  ProductLoaded(this.products);

  @override
  List<Object?> get props => [products];
}
class ProductError extends ProductState {
  final String message;
  ProductError(this.message);

  @override
  List<Object?> get props => [message];
}

// --- BLoC ---
class ProductBloc extends Bloc<ProductEvent, ProductState> {
  ProductBloc() : super(ProductInitial()) {
    on<LoadProducts>(_onLoadProducts);
    on<AddProduct>(_onAddProduct);
    on<DeleteProduct>(_onDeleteProduct);
  }

  Future<void> _onLoadProducts(LoadProducts event, Emitter<ProductState> emit) async {
    emit(ProductLoading());
    try {
      final data = await DatabaseHelper.instance.queryAllRows('products');
      final products = data.map((e) => Product.fromMap(e)).toList();
      emit(ProductLoaded(products));
    } catch (e) {
      emit(ProductError("Error al cargar productos: $e"));
    }
  }

  Future<void> _onAddProduct(AddProduct event, Emitter<ProductState> emit) async {
    try {
      await DatabaseHelper.instance.insertData('products', event.product.toMap());
      add(LoadProducts()); // Recargar lista
    } catch (e) {
      emit(ProductError("Error al agregar producto: $e"));
    }
  }

  Future<void> _onDeleteProduct(DeleteProduct event, Emitter<ProductState> emit) async {
    try {
      await DatabaseHelper.instance.deleteData('products', event.id);
      add(LoadProducts()); // Recargar lista
    } catch (e) {
      emit(ProductError("Error al eliminar producto: $e"));
    }
  }
}