import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter_iot_cake_fast_app/models/cake_shop.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';

class CakeShopDetailUi extends StatefulWidget {
  //สร้างตัวแปรเพื่อรับข้อมูลร้านเค้กที่ส่งมาจากหน้า cake_shop_list_ui.dart
  CakeShop? cakeShopdetail;
  //สร้างตัวแปรเพื่อรับข้อมูลร้านเค้กที่ส่งมาจากหน้า cake_shop_list_ui.dart
  CakeShopDetailUi({super.key, this.cakeShopdetail});

  @override
  State<CakeShopDetailUi> createState() => _CakeShopDetailUiState();
}

class _CakeShopDetailUiState extends State<CakeShopDetailUi> {
  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    await launchUrl(launchUri);
  }

  Future<void> _launchInBrowserView(Uri url) async {
    if (!await launchUrl(url, mode: LaunchMode.inAppBrowserView)) {
      throw Exception('Could not launch $url');
    }
  }

  MapController? mapController;

  @override
  void initState() {
    super.initState();
    mapController = MapController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 241, 139, 236),
        title: Text(
          widget.cakeShopdetail!
              .name!, //แสดงชื่อร้านเค้กที่ส่งมาจากหน้า cake_shop_list_ui.dart
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context); //ย้อนกลับไปหน้า cake_shop_list_ui.dart
          },
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: Colors.white,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(30.0),
          child: Center(
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10.0),
                  child: Image.asset(
                    //'assets/images/'+ widget.cakeShopdetail.image1!,
                    'assets/images/${widget.cakeShopdetail!.image1!}',
                    width: 120.0,
                    height: 80.0,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(
                  height: 14,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10.0),
                      child: Image.asset(
                        //'assets/images/'+ widget.cakeShopdetail.image2!,
                        'assets/images/${widget.cakeShopdetail!.image2!}',
                        width: 120.0,
                        height: 80.0,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(
                      width: 14.0,
                    ),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10.0),
                      child: Image.asset(
                        //'assets/images/'+ widget.cakeShopdetail.image3!,
                        'assets/images/${widget.cakeShopdetail!.image3!}',
                        width: 120.0,
                        height: 80.0,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 10.0,
                ),
                Card(
                  child: Padding(
                    padding: EdgeInsets.all(15.0),
                    child: Column(
                      children: [
                        ListTile(
                          leading: Icon(
                            FontAwesomeIcons.shop,
                          ),
                          title: Text(
                            widget.cakeShopdetail!.name!,
                          ),
                        ),
                        ListTile(
                          leading: Icon(
                            FontAwesomeIcons.locationPin,
                          ),
                          title: Text(
                            widget.cakeShopdetail!.address!,
                          ),
                        ),
                        ListTile(
                          onTap: () {
                            _makePhoneCall(widget.cakeShopdetail!.phone!);
                          },
                          leading: Icon(
                            FontAwesomeIcons.phone,
                          ),
                          title: Text(
                            widget.cakeShopdetail!.phone!,
                            style: TextStyle(),
                          ),
                        ),
                        ListTile(
                          onTap: () {
                            _launchInBrowserView(
                                Uri.parse(widget.cakeShopdetail!.website!));
                          },
                          leading: Icon(
                            FontAwesomeIcons.globe,
                          ),
                          title: Text(
                            widget.cakeShopdetail!.website!,
                          ),
                        ),
                        ListTile(
                          onTap: () {
                            _launchInBrowserView(
                                Uri.parse(widget.cakeShopdetail!.facebook!));
                          },
                          leading: Icon(
                            FontAwesomeIcons.facebook,
                          ),
                          title: Text(
                            widget.cakeShopdetail!.facebook!,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 300.0,
                  child: FlutterMap(
                    mapController: MapController(),
                    options: MapOptions(
                      initialCenter: LatLng(
                        double.parse(widget.cakeShopdetail!.latitude!),
                        double.parse(widget.cakeShopdetail!.longitude!),
                      ),
                      initialZoom: 15.0,
                    ),
                    children: [
                      //แสดงแผนที่
                      TileLayer(
                        urlTemplate:
                            "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                        userAgentPackageName: 'com.example.app',
                      ),
                      RichAttributionWidget(
                        attributions: [
                          TextSourceAttribution(
                            'OpenStreetMap contributors',
                            onTap: () => _launchInBrowserView(Uri.parse(
                                'https://www.openstreetmap.org/copyright')),
                          )
                        ],
                      ),
                      MarkerLayer(
                        markers: [
                          Marker(
                            point: LatLng(
                              double.parse(widget.cakeShopdetail!.latitude!),
                              double.parse(widget.cakeShopdetail!.longitude!),
                            ),
                            child: InkWell(
                              onTap: () {
                                String googleMapUrl =
                                    'https://www.google.com/maps/search/?api=1&query=${widget.cakeShopdetail!.latitude},${widget.cakeShopdetail!.longitude}';
                                _launchInBrowserView(Uri.parse(googleMapUrl));
                              },
                              child: Icon(
                                FontAwesomeIcons.locationArrow,
                                color: Colors.green,
                                size: 40,
                              ),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
