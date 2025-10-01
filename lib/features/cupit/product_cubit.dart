import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/product_model.dart';
import '../data/product_repo.dart';
part 'product_state.dart';
class ProductCubit extends Cubit<ProductState> {
  ProductCubit() : super(ProductInitial());
  final ProductRepo productRepo = ProProductRepo();
  void getProducts() async {
    emit(ProductLoading());
    final result = await productRepo.getProducts();
    result.fold(
          (errormessage) => emit(ProductFailure(errormessage: errormessage)),
          (products) => emit(ProductSuccess(products: products)),
    );
  }

}
