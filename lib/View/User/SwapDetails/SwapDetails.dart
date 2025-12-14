import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:provider/provider.dart';
import 'package:swapbuy/Model/Address.dart';
import 'package:swapbuy/Constant/text_styles.dart';
import 'package:gap/gap.dart';
import 'package:swapbuy/Constant/colors.dart';
import 'package:swapbuy/View/User/SwapDetails/Controller/SwapDetailsController.dart';
import 'package:swapbuy/Widgets/Button/ButtonCustom.dart';
import 'package:swapbuy/Widgets/Dropdown/DropdownCustom.dart';

class SwapDetails extends StatelessWidget {
  const SwapDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SwapDetailsController>(
      builder:
          (context, controller, child) => SafeArea(
            child: Scaffold(
              appBar: AppBar(centerTitle: true, title: Text("Details")),

              body:
                  controller.incomingRequestsController == null
                      ? AcceptanceCaseWidget(controller)
                      : IncomingRequestsWidget(controller),
            ),
          ),
    );
  }
}

class AcceptanceCaseWidget extends StatelessWidget {
  SwapDetailsController controller;
  AcceptanceCaseWidget(this.controller);

  @override
  Widget build(BuildContext context) {
    return Form(
      key: controller.keyform,
      child: ListView(
        padding: EdgeInsets.all(16),
        shrinkWrap: true,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: SizedBox(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Color(0x1A000000),
                          borderRadius: BorderRadius.circular(13),
                        ),
                        height: 150,
                        width: double.infinity,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(13),
                          child: FadeInImage.assetNetwork(
                            placeholder: "assets/PNG/Logo.png",
                            image:
                                "${controller.productrequest?.product!.image}",
                            fit: BoxFit.cover,
                            imageErrorBuilder:
                                (context, error, stackTrace) =>
                                    Image.asset("assets/PNG/Logo.png"),
                            placeholderErrorBuilder:
                                (context, error, stackTrace) =>
                                    Image.asset("assets/PNG/Logo.png"),
                          ),
                        ),
                      ),
                      Gap(10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Product: ${controller.productrequest?.product?.name! ?? ""}",
                            style: TextStyles.pramed.copyWith(
                              color: AppColors.black,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            "Owner: Unkown",
                            style: TextStyles.smallpra.copyWith(
                              color: AppColors.black,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Gap(10),
              Icon(Icons.swap_horiz_outlined, size: 32, color: AppColors.black),
              Gap(10),

              Expanded(
                child: SizedBox(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Color(0x1A000000),
                          borderRadius: BorderRadius.circular(13),
                        ),
                        height: 150,
                        width: double.infinity,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(13),
                          child: FadeInImage.assetNetwork(
                            placeholder: "assets/PNG/Logo.png",
                            image:
                                "${controller.productoffered?.product!.image}",
                            fit: BoxFit.cover,
                            imageErrorBuilder:
                                (context, error, stackTrace) =>
                                    Image.asset("assets/PNG/Logo.png"),
                            placeholderErrorBuilder:
                                (context, error, stackTrace) =>
                                    Image.asset("assets/PNG/Logo.png"),
                          ),
                        ),
                      ),
                      Gap(10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Product: ${controller.productoffered?.product!.name! ?? ""}",
                            style: TextStyles.pramed.copyWith(
                              color: AppColors.black,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            "Owner: You",

                            style: TextStyles.smallpra.copyWith(
                              color: AppColors.black,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Gap(28),
          Text(
            "Delivery Location",
            style: TextStyles.header.copyWith(color: AppColors.black),
          ),
          Gap(10),
          Container(
            decoration: BoxDecoration(
              color: Color(0x0D000000),
              borderRadius: BorderRadius.circular(15),

              border: Border.all(color: Color(0x1A000000), width: .5),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Select Address",
                    style: TextStyles.pramed.copyWith(color: Color(0x80000000)),
                  ),
                  Gap(10),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        color: AppColors.black,
                        size: 35,
                      ),
                      Gap(10),
                      Expanded(
                        child: DropdownCustom<Address>(
                          hint: "Address",
                          isrequierd: true,

                          fillcolor: Color(0xff000000),
                          bordercolor: Color(0x1A000000),
                          value: controller.address,
                          items:
                              controller.adresses
                                  .map(
                                    (e) => DropdownMenuItem(
                                      value: e,
                                      child: Text(
                                        "${e.buildingNumber!}${e.buildingNumber != "" ? ',' : ""}${e.street!}${e.street != "" ? ',' : ""}${e.neighborhood!}${e.neighborhood != "" ? ',' : ""}${e.city}${e.city != "" ? ',' : ""}${e.postalCode}${e.postalCode != "" ? ',' : ""}${e.country}",

                                        style: TextStyles.paraghraph.copyWith(
                                          color: Color(0xff000000),
                                        ),
                                      ),
                                    ),
                                  )
                                  .toList(),
                          onChanged: (p0) {
                            controller.Selectaddress(p0!);
                          },
                        ),
                      ),
                    ],
                  ),
                  Gap(15),
                  Text(
                    "Delivery Method",
                    style: TextStyles.pramed.copyWith(color: Color(0x80000000)),
                  ),
                  Gap(10),
                  Row(
                    children: [
                      Icon(
                        Icons.delivery_dining_outlined,
                        color: AppColors.black,
                        size: 35,
                      ),
                      Gap(10),
                      Expanded(
                        child: DropdownCustom<String>(
                          isrequierd: true,
                          hint: "Method",

                          fillcolor: Color(0xff000000),
                          bordercolor: Color(0x1A000000),
                          value: controller.deliverymethod,
                          items:
                              controller.deliverymethods
                                  .map(
                                    (e) => DropdownMenuItem(
                                      value: e,
                                      child: Text(
                                        e,
                                        style: TextStyles.paraghraph.copyWith(
                                          color: Color(0xff000000),
                                        ),
                                      ),
                                    ),
                                  )
                                  .toList(),
                          onChanged: (p0) {
                            controller.Selectdeliverymethod(p0!);
                          },
                        ),
                      ),
                    ],
                  ),
                  Gap(15),
                  Text(
                    "Payment Method",
                    style: TextStyles.pramed.copyWith(color: Color(0x80000000)),
                  ),
                  Gap(10),
                  Row(
                    children: [
                      Icon(Icons.payment, color: AppColors.black, size: 35),
                      Gap(10),
                      Expanded(
                        child: DropdownCustom<String>(
                          isrequierd: true,
                          hint: "Method",

                          fillcolor: Color(0xff000000),
                          bordercolor: Color(0x1A000000),
                          value: controller.paymentmethod,
                          items:
                              controller.paymentmethods
                                  .map(
                                    (e) => DropdownMenuItem(
                                      value: e,
                                      child: Text(
                                        e,
                                        style: TextStyles.paraghraph.copyWith(
                                          color: Color(0xff000000),
                                        ),
                                      ),
                                    ),
                                  )
                                  .toList(),
                          onChanged: (p0) {
                            controller.Selectpaymentmethod(p0!);
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Gap(20),
          Container(
            decoration: BoxDecoration(
              color: Color(0x0D000000),
              borderRadius: BorderRadius.circular(15),

              border: Border.all(color: Color(0x1A000000), width: .5),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    "Payment Status",
                    style: TextStyles.pramed.copyWith(color: Color(0x80000000)),
                  ),
                  Text(
                    controller.swapmodel?.swapRequest?.paymentStatus ??
                        "Unkown",
                    style: TextStyles.smallpra.copyWith(
                      color: Color(0xff000000),
                    ),
                  ),
                  Gap(10),
                  Text(
                    "Request Status",
                    style: TextStyles.pramed.copyWith(color: Color(0x80000000)),
                  ),
                  Text(
                    controller.swapmodel?.swapRequest?.status ?? "Unkown",
                    style: TextStyles.smallpra.copyWith(
                      color: Color(0xff000000),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Gap(30),
          ButtonCustom(
            fullWidth: false,
            fullheight: false,
            // width: 63.5,
            // height: 31.6,
            color: AppColors.thirdy,
            onTap: () async {
              if (controller.keyform.currentState!.validate()) {
                EasyLoading.show();
                try {
                  final res = await controller.UpdateSwap(context);

                  res.fold(
                    (l) {
                      EasyLoading.showError(l.message);
                      EasyLoading.dismiss();
                    },
                    (r) {
                      EasyLoading.dismiss();
                    },
                  );
                } catch (e) {
                  EasyLoading.dismiss();
                }
              }
            },
            child: Text("Update Swap", style: TextStyles.button),
          ),
          Gap(20),
          ButtonCustom(
            fullWidth: false,
            fullheight: false,
            // width: 63.5,
            // height: 31.6,
            color: AppColors.red,
            onTap: () async {
              if (controller.keyform.currentState!.validate()) {
                EasyLoading.show();
                try {
                  final res = await controller.CanceleSwap(context);

                  res.fold(
                    (l) {
                      EasyLoading.showError(l.message);
                      EasyLoading.dismiss();
                    },
                    (r) {
                      EasyLoading.dismiss();
                    },
                  );
                } catch (e) {
                  EasyLoading.dismiss();
                }
              }
            },
            child: Text("Cancle Swap", style: TextStyles.button),
          ),
        ],
      ),
    );
  }
}

class IncomingRequestsWidget extends StatelessWidget {
  SwapDetailsController controller;
  IncomingRequestsWidget(this.controller);

  @override
  Widget build(BuildContext context) {
    return Form(
      key: controller.keyform,
      child: ListView(
        padding: EdgeInsets.all(16),
        shrinkWrap: true,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: SizedBox(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Color(0x1A000000),
                          borderRadius: BorderRadius.circular(13),
                        ),
                        height: 150,
                        width: double.infinity,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(13),
                          child: FadeInImage.assetNetwork(
                            placeholder: "assets/PNG/Logo.png",
                            image:
                                "${controller.productoffered?.product!.image}",
                            fit: BoxFit.cover,
                            imageErrorBuilder:
                                (context, error, stackTrace) =>
                                    Image.asset("assets/PNG/Logo.png"),
                            placeholderErrorBuilder:
                                (context, error, stackTrace) =>
                                    Image.asset("assets/PNG/Logo.png"),
                          ),
                        ),
                      ),
                      Gap(10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Product: ${controller.productoffered?.product!.name! ?? ""}",
                            style: TextStyles.pramed.copyWith(
                              color: AppColors.black,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            "Owner: ${controller.swapmodel?.requester?.user?.name! ?? ""}",

                            style: TextStyles.smallpra.copyWith(
                              color: AppColors.black,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Gap(10),
              Icon(Icons.swap_horiz_outlined, size: 32, color: AppColors.black),
              Gap(10),
              Expanded(
                child: SizedBox(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Color(0x1A000000),
                          borderRadius: BorderRadius.circular(13),
                        ),
                        height: 150,
                        width: double.infinity,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(13),
                          child: FadeInImage.assetNetwork(
                            placeholder: "assets/PNG/Logo.png",
                            image:
                                "${controller.productrequest?.product!.image}",
                            fit: BoxFit.cover,
                            imageErrorBuilder:
                                (context, error, stackTrace) =>
                                    Image.asset("assets/PNG/Logo.png"),
                            placeholderErrorBuilder:
                                (context, error, stackTrace) =>
                                    Image.asset("assets/PNG/Logo.png"),
                          ),
                        ),
                      ),
                      Gap(10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Product: ${controller.productrequest?.product?.name! ?? ""}",
                            style: TextStyles.pramed.copyWith(
                              color: AppColors.black,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            "Owner: You",
                            style: TextStyles.smallpra.copyWith(
                              color: AppColors.black,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Gap(28),
          Text(
            "Delivery Location",
            style: TextStyles.header.copyWith(color: AppColors.black),
          ),
          Gap(10),
          Container(
            decoration: BoxDecoration(
              color: Color(0x0D000000),
              borderRadius: BorderRadius.circular(15),

              border: Border.all(color: Color(0x1A000000), width: .5),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Address",
                    style: TextStyles.pramed.copyWith(color: Color(0x80000000)),
                  ),
                  Gap(10),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        color: AppColors.black,
                        size: 35,
                      ),
                      Gap(10),
                      // TextInputCustom(
                      //   controller: TextEditingController(text: controller.buymodel.),
                      // ),
                      Expanded(
                        child: Text(
                          "${controller.swapmodel!.selectedAddress!.buildingNumber!}${controller.swapmodel!.selectedAddress!.buildingNumber != "" ? ',' : ""}${controller.swapmodel!.selectedAddress!.street!}${controller.swapmodel!.selectedAddress!.street != "" ? ',' : ""}${controller.swapmodel!.selectedAddress!.neighborhood!}${controller.swapmodel!.selectedAddress!.neighborhood != "" ? ',' : ""}${controller.swapmodel!.selectedAddress!.city}${controller.swapmodel!.selectedAddress!.city != "" ? ',' : ""}${controller.swapmodel!.selectedAddress!.postalCode}${controller.swapmodel!.selectedAddress!.postalCode != "" ? ',' : ""}${controller.swapmodel!.selectedAddress!.country}",

                          style: TextStyles.paraghraph.copyWith(
                            color: Color(0xff000000),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Gap(15),
                  Text(
                    "Delivery Method",
                    style: TextStyles.pramed.copyWith(color: Color(0x80000000)),
                  ),
                  Gap(10),
                  Row(
                    children: [
                      Icon(
                        Icons.delivery_dining_outlined,
                        color: AppColors.black,
                        size: 35,
                      ),
                      Gap(10),
                      Expanded(
                        child: Text(
                          controller.swapmodel!.swapRequest!.deliveryType!,
                          style: TextStyles.paraghraph.copyWith(
                            color: Color(0xff000000),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Gap(15),
                  Text(
                    "Payment Method",
                    style: TextStyles.pramed.copyWith(color: Color(0x80000000)),
                  ),
                  Gap(10),
                  Row(
                    children: [
                      Icon(Icons.payment, color: AppColors.black, size: 35),
                      Gap(10),
                      Expanded(
                        child: Text(
                          controller.swapmodel!.swapRequest!.paymentMethod!,
                          style: TextStyles.paraghraph.copyWith(
                            color: Color(0xff000000),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Gap(15),

                  Text(
                    "Payment Status",
                    style: TextStyles.pramed.copyWith(color: Color(0x80000000)),
                  ),
                  Gap(10),

                  Row(
                    children: [
                      Icon(
                        Icons.payments_outlined,
                        color: AppColors.black,
                        size: 35,
                      ),
                      Gap(10),

                      Text(
                        controller.swapmodel?.swapRequest?.paymentStatus ??
                            "Unkown",
                        style: TextStyles.smallpra.copyWith(
                          color: Color(0xff000000),
                        ),
                      ),
                    ],
                  ),
                  Gap(15),

                  Text(
                    "Request Status",
                    style: TextStyles.pramed.copyWith(color: Color(0x80000000)),
                  ),
                  Gap(10),

                  Row(
                    children: [
                      Icon(
                        Icons.shield_outlined,
                        color: AppColors.black,
                        size: 35,
                      ),
                      Gap(10),

                      Text(
                        controller.swapmodel?.swapRequest?.status ?? "Unkown",
                        style: TextStyles.smallpra.copyWith(
                          color: Color(0xff000000),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Container(
          //   decoration: BoxDecoration(
          //     color: Color(0x0D000000),
          //     borderRadius: BorderRadius.circular(15),

          //     border: Border.all(color: Color(0x1A000000), width: .5),
          //   ),
          //   child: Padding(
          //     padding: const EdgeInsets.all(8.0),
          //     child: Column(
          //       crossAxisAlignment: CrossAxisAlignment.start,

          //       children: [
          //         Text(
          //           "Payment Status",
          //           style: TextStyles.pramed.copyWith(color: Color(0x80000000)),
          //         ),
          //         Text(
          //           controller.swapmodel?.swapRequest?.paymentStatus ??
          //               "Unkown",
          //           style: TextStyles.smallpra.copyWith(
          //             color: Color(0xff000000),
          //           ),
          //         ),
          //         Gap(10),
          //         Text(
          //           "Request Status",
          //           style: TextStyles.pramed.copyWith(color: Color(0x80000000)),
          //         ),
          //         Text(
          //           controller.swapmodel?.swapRequest?.status ?? "Unkown",
          //           style: TextStyles.smallpra.copyWith(
          //             color: Color(0xff000000),
          //           ),
          //         ),
          //       ],
          //     ),
          //   ),
          // ),
          // Gap(30),
          // ButtonCustom(
          //   fullWidth: false,
          //   fullheight: false,
          //   // width: 63.5,
          //   // height: 31.6,
          //   color: AppColors.thirdy,
          //   onTap: () async {
          //     if (controller.keyform.currentState!.validate()) {
          //       EasyLoading.show();
          //       try {
          //         final res = await controller.UpdateSwap(context);

          //         res.fold(
          //           (l) {
          //             EasyLoading.showError(l.message);
          //             EasyLoading.dismiss();
          //           },
          //           (r) {
          //             EasyLoading.dismiss();
          //           },
          //         );
          //       } catch (e) {
          //         EasyLoading.dismiss();
          //       }
          //     }
          //   },
          //   child: Text("Update Swap", style: TextStyles.button),
          // ),
          // Gap(20),
          // ButtonCustom(
          //   fullWidth: false,
          //   fullheight: false,
          //   // width: 63.5,
          //   // height: 31.6,
          //   color: AppColors.red,
          //   onTap: () async {
          //     if (controller.keyform.currentState!.validate()) {
          //       EasyLoading.show();
          //       try {
          //         final res = await controller.CanceleSwap(context);

          //         res.fold(
          //           (l) {
          //             EasyLoading.showError(l.message);
          //             EasyLoading.dismiss();
          //           },
          //           (r) {
          //             EasyLoading.dismiss();
          //           },
          //         );
          //       } catch (e) {
          //         EasyLoading.dismiss();
          //       }
          //     }
          //   },
          //   child: Text("Cancle Swap", style: TextStyles.button),
          // ),
        ],
      ),
    );
  }
}
