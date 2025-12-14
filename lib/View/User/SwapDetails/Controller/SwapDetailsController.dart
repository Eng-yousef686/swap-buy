import 'dart:convert';
import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:swapbuy/Constant/url.dart';
import 'package:swapbuy/Model/Address.dart';
import 'package:swapbuy/Model/ProductFull.dart';
import 'package:swapbuy/Model/SwapModel.dart';
import 'package:swapbuy/Services/CustomDialog.dart';
import 'package:swapbuy/Services/Failure.dart';
import 'package:swapbuy/Services/NetworkClient.dart';
import 'package:swapbuy/Services/ServicesProvider.dart';
import 'package:swapbuy/View/User/AcceptanceCase/Controller/AcceptanceCaseController.dart';
import 'package:swapbuy/View/User/IncomingRequests/Controller/IncomingRequestsController.dart';

class SwapDetailsController with ChangeNotifier {
  ProductOffered? productrequest;
  ProductOffered? productoffered;
  int? idswap;
  SwapModel? swapmodel;
  AcceptanceCaseController? caseController;
  IncomingRequestsController? incomingRequestsController;

  initstate(
    BuildContext context,
    SwapModel swapmodel, {
    AcceptanceCaseController? caseController,
    IncomingRequestsController? incomingRequestsController,
  }) async {
    await AllAddress(context);
    this.swapmodel = swapmodel;
    this.caseController = caseController;
    this.incomingRequestsController = incomingRequestsController;
    idswap = swapmodel.swapRequest!.id!;
    productrequest = swapmodel.productRequested;
    productoffered = swapmodel.productOffered;
    if (incomingRequestsController == null) {
      address =
          adresses
              .where((element) => element.id == swapmodel.selectedAddress!.id!)
              .first;
    }
    deliverymethod = swapmodel.swapRequest!.deliveryType!;
    paymentmethod = swapmodel.swapRequest!.paymentMethod!;
    notifyListeners();
  }

  List<Address> adresses = [];
  List<String> deliverymethods = ["Hand Delivery", "Home Delivery"];
  List<String> paymentmethods = ["Cash", "Wallet"];

  Address? address;
  String? deliverymethod;
  String? paymentmethod;

  Selectaddress(value) {
    address = value;
    notifyListeners();
  }

  Selectdeliverymethod(value) {
    deliverymethod = value;
    notifyListeners();
  }

  Selectpaymentmethod(value) {
    paymentmethod = value;
    notifyListeners();
  }

  Future<Either<Failure, bool>> AllAddress(BuildContext context) async {
    adresses.clear();
    final client = Provider.of<NetworkClient>(context, listen: false);
    try {
      var response = await client.request(
        path: AppApi.Address(
          Provider.of<ServicesProvider>(context, listen: false).userid,
        ),
        requestType: RequestType.GET,
      );

      log(response.statusCode.toString());
      log(response.body);
      var json = jsonDecode(response.body);

      if (response.statusCode == 200) {
        json.forEach((v) {
          adresses.add(new Address.fromJson(v));
        });
        notifyListeners();
        return Right(true);
      } else if (response.statusCode == 404) {
        if (json.containsKey('error')) {
          CustomDialog.DialogError(context, title: json['error']);
        }

        return Right(false);
      } else if (response.statusCode == 401) {
        if (json.containsKey('error')) {
          CustomDialog.DialogError(context, title: json['error']);
        }

        return Right(false);
      } else {
        CustomDialog.DialogError(context, title: json['error']);
        return Right(false);
      }
    } catch (e) {
      log(e.toString());
      return Left(GlobalFailure());
    }
  }

  GlobalKey<FormState> keyform = GlobalKey<FormState>();
  List<ProductFull> products = [];
  String? next;
  bool isLoadingMore = false;
  bool isLoadingInitial = false;

  Future<void> RefreshData(BuildContext context) async {
    products.clear();
    next = null;

    MyProducts(context);
  }

  Future<Either<Failure, bool>> MyProducts(BuildContext context) async {
    final client = Provider.of<NetworkClient>(context, listen: false);
    try {
      var response = await client.request(
        path:
            next ??
            AppApi.Products(
              Provider.of<ServicesProvider>(context, listen: false).userid,
            ),
        pageination: next != null,
        requestType: RequestType.GET,
      );

      log(response.statusCode.toString());
      log(response.body);
      var json = jsonDecode(response.body);

      if (response.statusCode == 200) {
        next = json["next"];
        for (var element in json['results']) {
          products.add(ProductFull.fromJson(element));
        }
        // var productjosn = json['results'];
        // productjosn.forEach((v) {
        //   products.add(new Product.fromJson(v));
        // });
        notifyListeners();
        log(products.length.toString());
        // CustomDialog.DialogSuccess(context, title: json['message']);
        return Right(true);
      } else if (response.statusCode == 404) {
        if (json.containsKey('error')) {
          CustomDialog.DialogError(context, title: json['error']);
        }

        return Right(false);
      } else if (response.statusCode == 401) {
        if (json.containsKey('error')) {
          CustomDialog.DialogError(context, title: json['error']);
        }

        return Right(false);
      } else {
        CustomDialog.DialogError(context, title: json['error']);
        return Right(false);
      }
    } catch (e) {
      log(e.toString());
      return Left(GlobalFailure());
    }
  }

  Future<Either<Failure, bool>> UpdateSwap(BuildContext context) async {
    final client = Provider.of<NetworkClient>(context, listen: false);
    try {
      var response = await client.request(
        path: AppApi.UpdateSwap(idswap!),
        requestType: RequestType.PUT,
        body: jsonEncode({
          "product_offered": productoffered!.product!.id!,
          "payment_method": paymentmethod,
          "delivery_type": deliverymethod,
          "id_address": address!.id!,
        }),
      );
      var responseBody = response.body;

      log(response.statusCode.toString());
      log(responseBody);
      var json = jsonDecode(responseBody);

      if (response.statusCode == 200) {
        CustomDialog.DialogSuccess(context, title: json['message']);
        caseController!.ListSentSwap(context);

        return Right(true);
      } else if (response.statusCode == 400) {
        if (json.containsKey('error')) {
          CustomDialog.DialogError(context, title: json['error']);
        }
        return Right(false);
      } else if (response.statusCode == 401) {
        if (json.containsKey('error')) {
          CustomDialog.DialogError(context, title: json['error']);
        }

        return Right(false);
      } else {
        CustomDialog.DialogError(context, title: json['error']);
        return Right(false);
      }
    } catch (e) {
      log(e.toString());
      return Left(GlobalFailure());
    }
  }

  Future<Either<Failure, bool>> CanceleSwap(BuildContext context) async {
    final client = Provider.of<NetworkClient>(context, listen: false);
    try {
      var response = await client.request(
        path: AppApi.CanceleSwap(idswap!),
        requestType: RequestType.PUT,
      );
      var responseBody = response.body;

      log(response.statusCode.toString());
      log(responseBody);
      var json = jsonDecode(responseBody);

      if (response.statusCode == 200) {
        CustomDialog.DialogSuccess(context, title: json['message']);
        caseController!.ListSentSwap(context);

        return Right(true);
      } else if (response.statusCode == 400) {
        if (json.containsKey('error')) {
          CustomDialog.DialogError(context, title: json['error']);
        }
        return Right(false);
      } else if (response.statusCode == 401) {
        if (json.containsKey('error')) {
          CustomDialog.DialogError(context, title: json['error']);
        }

        return Right(false);
      } else {
        CustomDialog.DialogError(context, title: json['error']);
        return Right(false);
      }
    } catch (e) {
      log(e.toString());
      return Left(GlobalFailure());
    }
  }
}
