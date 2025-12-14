import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:provider/provider.dart';
import 'package:swapbuy/Model/Address.dart';
import 'package:swapbuy/Constant/text_styles.dart';
import 'package:gap/gap.dart';
import 'package:swapbuy/Constant/colors.dart';
import 'package:swapbuy/View/User/BuyDetails/Controller/BuyDetailsController.dart';
import 'package:swapbuy/Widgets/Button/ButtonCustom.dart';
import 'package:swapbuy/Widgets/Dropdown/DropdownCustom.dart';

class BuyDetails extends StatelessWidget {
  const BuyDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<BuyDetailsController>(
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
  BuyDetailsController controller;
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
              SizedBox(
                width: 180,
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
                          image: "${controller.productrequest?.product!.image}",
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
                    controller.buymodel?.buyRequest?.paymentStatus ?? "Unkown",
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
                    controller.buymodel?.buyRequest?.status ?? "Unkown",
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
                  final res = await controller.UpdateBuy(context);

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
            child: Text("Update Buy", style: TextStyles.button),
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
                  final res = await controller.CanceleBuy(context);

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
            child: Text("Cancle Buy", style: TextStyles.button),
          ),
        ],
      ),
    );
  }
}

class IncomingRequestsWidget extends StatelessWidget {
  BuyDetailsController controller;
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
              SizedBox(
                width: 180,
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
                          image: "${controller.productrequest?.product!.image}",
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
                          "Buyer: ${controller.buymodel!.requester!.user!.name!}",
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
                          "${controller.buymodel!.selectedAddress!.buildingNumber!}${controller.buymodel!.selectedAddress!.buildingNumber != "" ? ',' : ""}${controller.buymodel!.selectedAddress!.street!}${controller.buymodel!.selectedAddress!.street != "" ? ',' : ""}${controller.buymodel!.selectedAddress!.neighborhood!}${controller.buymodel!.selectedAddress!.neighborhood != "" ? ',' : ""}${controller.buymodel!.selectedAddress!.city}${controller.buymodel!.selectedAddress!.city != "" ? ',' : ""}${controller.buymodel!.selectedAddress!.postalCode}${controller.buymodel!.selectedAddress!.postalCode != "" ? ',' : ""}${controller.buymodel!.selectedAddress!.country}",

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
                          controller.buymodel!.buyRequest!.deliveryType!,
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
                          controller.buymodel!.buyRequest!.paymentMethod!,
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
                        controller.buymodel?.buyRequest?.paymentStatus ??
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
                        controller.buymodel?.buyRequest?.status ?? "Unkown",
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
        ],
      ),
    );
  }
}
