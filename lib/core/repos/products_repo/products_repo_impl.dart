import 'package:dartz/dartz.dart';
import 'package:myapp/core/entities/product_entity.dart';
import 'package:myapp/core/errors/failures.dart';
import 'package:myapp/core/models/product_model.dart';
import 'package:myapp/core/repos/products_repo/products_repo.dart';
import 'package:myapp/core/services/data_service.dart';
import 'package:myapp/core/utils/backend_endpoint.dart';

class ProductsRepoImpl implements ProductsRepo {
  final DatabaseService databaseService;

  ProductsRepoImpl(this.databaseService);

  // @override
  // Future<Either<Failure, List<ProductEntity>>> getBestSellingProducts() async {
  //   try {
  //     var data =
  //         await databaseService.getData(
  //               path: BackendEndpoint.getProducts,
  //               query: {
  //                 'limit': 10,
  //                 'orderBy': 'sellingCount',
  //                 'descending': true,
  //               },
  //             )
  //             as List<Map<String, dynamic>>;
  //     List<ProductEntity> products = data
  //         .map((e) => ProductModel.fromjson(e).toEntity())
  //         .toList();

  //     return Right(products);
  //   } catch (e) {
  //     return left(ServerFailure('Faield to get products'));
  //   }
  // }

  // @override
  // Future<Either<Failure, List<ProductEntity>>> getProducts() async {
  //   try {
  //     var data = await databaseService.getData(
  //       path: BackendEndpoint.getProducts,
  //     );
  //     print("Data fetched from getProducts: $data");
  //     // as List<Map<String, dynamic>>;
  //     List<ProductEntity> products = data
  //         .map((e) => ProductModel.fromjson(e).toEntity())
  //         .toList();

  //     return Right(products);
  //   } catch (e) {
  //     return left(ServerFailure('Faield to get products'));
  //   }
  // }
  @override
  Future<Either<Failure, List<ProductEntity>>> getBestSellingProducts() async {
    try {
      var data = await databaseService.getData(
        path: BackendEndpoint.getProducts,
        query: {'limit': 10, 'orderBy': 'sellingCount', 'descending': true},
      );
      print("Data fetched from getBestSellingProducts: $data"); // <-- هنا

      List<ProductEntity> products = (data as List<Map<String, dynamic>>)
          .map((e) => ProductModel.fromjson(e).toEntity())
          .toList();

      return Right(products);
    } catch (e) {
      print("Error in getBestSellingProducts: $e"); // <-- اطبع الخطأ الحقيقي
      return left(ServerFailure('Failed to get products: $e'));
    }
  }

  @override
  Future<Either<Failure, List<ProductEntity>>> getProducts() async {
    try {
      var data = await databaseService.getData(
        path: BackendEndpoint.getProducts,
      );
      print("Data fetched from getProducts: $data"); // <-- هنا

      // تحويل البيانات
      List<ProductEntity> products = (data as List<Map<String, dynamic>>)
          .map((e) => ProductModel.fromjson(e).toEntity())
          .toList();

      return Right(products);
    } catch (e) {
      print("Error in getProducts: $e"); // <-- اطبع الخطأ الحقيقي
      return left(ServerFailure('Failed to get products: $e'));
    }
  }
}
