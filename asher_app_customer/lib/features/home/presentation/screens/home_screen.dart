import 'package:asher_app_customer/core/helpers/navigator_helper.dart';
import 'package:asher_app_customer/features/home/data/models/PageViewPhotosModel.dart';
import 'package:asher_app_customer/features/home/presentation/blocs/home_cubit.dart';
import 'package:asher_app_customer/features/home/presentation/widgets/app_bar_widget.dart';
import 'package:asher_app_customer/features/home/presentation/widgets/header_silders_widget.dart';
import 'package:asher_app_customer/features/home/presentation/widgets/home_loader_widegt.dart';
import 'package:asher_app_customer/features/home/presentation/widgets/middle_carousel_view_widget.dart';
import 'package:asher_app_customer/features/restaurants_discover/presentation/screens/restaurants_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final PageController _pageController;

  @override
  void initState() {
    context.read<HomeCubit>().loadHomeData();
    _pageController = PageController(viewportFraction: 0.8, initialPage: 200);
    _pageController.addListener(() {
      final currentPage = _pageController.page!;
      context.read<HomeCubit>().scrollSlideOffers(currentPage);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    List<PageViewPhotosModel> underPhotos = List.generate(
      200,
      (index) => PageViewPhotosModel(
        imageText: "عروض",
        imageUrl:
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTBLy4NwEU9tssek1hEyljRmo3Efz6nmJ9t5w&s",
      ),
    );
    return Scaffold(
      appBar: AppBarWidget(),
      body: SingleChildScrollView(
        child: BlocConsumer<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state is HomeLoaded) {
              return Column(
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 13),
                    height: 200,
                    child: Directionality(
                      textDirection: TextDirection.ltr,
                      child: PageView.builder(
                        controller: _pageController,
                        //  itemCount: state.pageViewPhotosModel.length,
                        itemBuilder: (context, index) {
                          double scale = (state.currentPage - index)
                              .abs()
                              .clamp(0.0, 1.0);
                          double opcity = (state.currentPage - index)
                              .abs()
                              .clamp(0.0, 1.0);

                          return HeaderSlidersWidget(
                            image: state
                                .pageViewPhotosModel[index %
                                    state.pageViewPhotosModel.length]
                                .imageUrl,
                            nameCity: state
                                .pageViewPhotosModel[index %
                                    state.pageViewPhotosModel.length]
                                .imageText,
                            scale: scale,
                            opcity: opcity,
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  Container(
                    height: 50,
                    margin: const EdgeInsets.only(right: 20, left: 20, top: 10),
                    padding: const EdgeInsets.only(right: 10),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 242, 242, 242),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: TextFormField(
                      //  enabled: false,
                      onTap: () {
                        showModalBottomSheet(
                          isScrollControlled: true,
                          backgroundColor: Colors.white,
                          context: context,
                          builder: (BuildContext context) {
                            return SizedBox(
                              height: MediaQuery.sizeOf(context).height - 110,
                              child: Column(
                                children: [
                                  const SizedBox(height: 20),
                                  Container(
                                    width:
                                        MediaQuery.sizeOf(context).width - 50,
                                    alignment: Alignment.center,
                                    decoration: const BoxDecoration(
                                      border: Border(
                                        bottom: BorderSide(
                                          color: Color.fromARGB(
                                            255,
                                            193,
                                            193,
                                            193,
                                          ),
                                        ),
                                      ),
                                    ),
                                    child: const Text(
                                      "بحث",
                                      style: TextStyle(
                                        fontSize: 25,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  Container(
                                    height: 50,
                                    margin: const EdgeInsets.only(
                                      right: 20,
                                      left: 20,
                                      top: 10,
                                    ),
                                    padding: const EdgeInsets.only(right: 10),
                                    decoration: BoxDecoration(
                                      color: const Color.fromARGB(
                                        255,
                                        242,
                                        242,
                                        242,
                                      ),
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                    child: Directionality(
                                      textDirection: TextDirection.rtl,
                                      child: TextFormField(
                                        //   enabled: false,
                                        decoration: InputDecoration(
                                          suffixIcon: Icon(
                                            Icons.restaurant,
                                            color: const Color.fromARGB(
                                              255,
                                              112,
                                              112,
                                              112,
                                            ).withOpacity(0.6),
                                          ),
                                          border: InputBorder.none,
                                          hintTextDirection: TextDirection.rtl,
                                          labelText: "أبحث عن المطاعم والوجبات",
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 25),
                                  SizedBox(
                                    width:
                                        MediaQuery.sizeOf(context).width - 50,
                                    child: ListView(
                                      shrinkWrap: true,
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            NavigatorHelper.push(
                                              RestaurantsListScreen(),
                                            );
                                          },
                                          child: Container(
                                            margin: const EdgeInsets.only(
                                              bottom: 20,
                                            ),
                                            decoration: const BoxDecoration(
                                              border: Border(
                                                bottom: BorderSide(
                                                  color: Color.fromARGB(
                                                    255,
                                                    183,
                                                    183,
                                                    183,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            child: Column(
                                              children: [
                                                Row(
                                                  textDirection:
                                                      TextDirection.rtl,
                                                  children: [
                                                    Container(
                                                      width: 50,
                                                      height: 50,
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              10,
                                                            ),
                                                        color: Colors.grey[200],
                                                      ),
                                                      child: Container(
                                                        // Placeholder in case the image fails to load
                                                        decoration: BoxDecoration(
                                                          // Placeholder color
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                10,
                                                              ),

                                                          image: const DecorationImage(
                                                            image: AssetImage(
                                                              '/Users/mohammedasiri/Desktop/delivery_project/delivery_moblie_app/assets/images/Unknown-2.png',
                                                            ), // Update to the correct path
                                                            fit: BoxFit.cover,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    const SizedBox(width: 10),
                                                    Row(
                                                      textDirection:
                                                          TextDirection.rtl,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Column(
                                                          textDirection:
                                                              TextDirection.rtl,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            const Text(
                                                              "هرفي",
                                                              style: TextStyle(
                                                                fontSize: 21,
                                                              ),
                                                            ),
                                                            const Row(
                                                              children: [
                                                                Icon(
                                                                  Icons.star,
                                                                  color: Colors
                                                                      .orange,
                                                                  size: 17,
                                                                ),
                                                                Icon(
                                                                  Icons.star,
                                                                  color: Colors
                                                                      .orange,
                                                                  size: 17,
                                                                ),
                                                                Icon(
                                                                  Icons.star,
                                                                  color: Colors
                                                                      .orange,
                                                                  size: 17,
                                                                ),
                                                                Icon(
                                                                  Icons.star,
                                                                  color: Colors
                                                                      .orange,
                                                                  size: 17,
                                                                ),
                                                              ],
                                                            ),
                                                            SizedBox(
                                                              // color: Colors.red,
                                                              width:
                                                                  MediaQuery.sizeOf(
                                                                    context,
                                                                  ).width -
                                                                  120,
                                                              child: const Row(
                                                                textDirection:
                                                                    TextDirection
                                                                        .rtl,
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceBetween,
                                                                children: [
                                                                  Text(
                                                                    "وجبات سريعة",
                                                                    style: TextStyle(
                                                                      fontSize:
                                                                          15,
                                                                      color:
                                                                          Color.fromARGB(
                                                                            255,
                                                                            164,
                                                                            164,
                                                                            164,
                                                                          ),
                                                                    ),
                                                                  ),
                                                                  Row(
                                                                    textDirection:
                                                                        TextDirection
                                                                            .rtl,
                                                                    children: [
                                                                      Icon(
                                                                        Icons
                                                                            .location_pin,
                                                                        color: Color.fromARGB(
                                                                          255,
                                                                          204,
                                                                          204,
                                                                          204,
                                                                        ),
                                                                      ),
                                                                      Text(
                                                                        "1 كم",
                                                                        textDirection:
                                                                            TextDirection.rtl,
                                                                        style: TextStyle(
                                                                          fontSize:
                                                                              15,
                                                                          color: Color.fromARGB(
                                                                            255,
                                                                            164,
                                                                            164,
                                                                            164,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Container(
                                          margin: const EdgeInsets.only(
                                            bottom: 20,
                                          ),
                                          decoration: const BoxDecoration(
                                            border: Border(
                                              bottom: BorderSide(
                                                color: Color.fromARGB(
                                                  255,
                                                  183,
                                                  183,
                                                  183,
                                                ),
                                              ),
                                            ),
                                          ),
                                          child: Column(
                                            children: [
                                              Row(
                                                textDirection:
                                                    TextDirection.rtl,
                                                children: [
                                                  Container(
                                                    width: 50,
                                                    height: 50,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            10,
                                                          ),
                                                      color: Colors.grey[200],
                                                    ),
                                                    child: Container(
                                                      // Placeholder in case the image fails to load
                                                      decoration: BoxDecoration(
                                                        // Placeholder color
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              10,
                                                            ),

                                                        image: const DecorationImage(
                                                          image: AssetImage(
                                                            '/Users/mohammedasiri/Desktop/asher_app_customer/assest/download.jpeg',
                                                          ), // Update to the correct path
                                                          fit: BoxFit.cover,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  const SizedBox(width: 10),
                                                  Row(
                                                    textDirection:
                                                        TextDirection.rtl,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Column(
                                                        textDirection:
                                                            TextDirection.rtl,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          const Text(
                                                            "ماكدونالدز",
                                                            style: TextStyle(
                                                              fontSize: 21,
                                                            ),
                                                          ),
                                                          const Row(
                                                            children: [
                                                              Icon(
                                                                Icons.star,
                                                                color: Colors
                                                                    .orange,
                                                                size: 17,
                                                              ),
                                                              Icon(
                                                                Icons.star,
                                                                color: Colors
                                                                    .orange,
                                                                size: 17,
                                                              ),
                                                              Icon(
                                                                Icons.star,
                                                                color: Colors
                                                                    .orange,
                                                                size: 17,
                                                              ),
                                                              Icon(
                                                                Icons.star,
                                                                color: Colors
                                                                    .orange,
                                                                size: 17,
                                                              ),
                                                            ],
                                                          ),
                                                          SizedBox(
                                                            // color: Colors.red,
                                                            width:
                                                                MediaQuery.sizeOf(
                                                                  context,
                                                                ).width -
                                                                120,
                                                            child: const Row(
                                                              textDirection:
                                                                  TextDirection
                                                                      .rtl,
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              children: [
                                                                Text(
                                                                  "وجبات سريعة",
                                                                  style: TextStyle(
                                                                    fontSize:
                                                                        15,
                                                                    color:
                                                                        Color.fromARGB(
                                                                          255,
                                                                          164,
                                                                          164,
                                                                          164,
                                                                        ),
                                                                  ),
                                                                ),
                                                                Row(
                                                                  textDirection:
                                                                      TextDirection
                                                                          .rtl,
                                                                  children: [
                                                                    Icon(
                                                                      Icons
                                                                          .location_pin,
                                                                      color:
                                                                          Color.fromARGB(
                                                                            255,
                                                                            204,
                                                                            204,
                                                                            204,
                                                                          ),
                                                                    ),
                                                                    Text(
                                                                      "4 كم",
                                                                      textDirection:
                                                                          TextDirection
                                                                              .rtl,
                                                                      style: TextStyle(
                                                                        fontSize:
                                                                            15,
                                                                        color: Color.fromARGB(
                                                                          255,
                                                                          164,
                                                                          164,
                                                                          164,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                        Container(
                                          decoration: const BoxDecoration(
                                            border: Border(
                                              bottom: BorderSide(
                                                color: Color.fromARGB(
                                                  255,
                                                  183,
                                                  183,
                                                  183,
                                                ),
                                              ),
                                            ),
                                          ),
                                          child: Column(
                                            children: [
                                              Row(
                                                textDirection:
                                                    TextDirection.rtl,
                                                children: [
                                                  Container(
                                                    width: 50,
                                                    height: 50,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            10,
                                                          ),
                                                      color: Colors.grey[200],
                                                    ),
                                                    child: Container(
                                                      // Placeholder in case the image fails to load
                                                      decoration: BoxDecoration(
                                                        // Placeholder color
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              10,
                                                            ),

                                                        image: const DecorationImage(
                                                          image: AssetImage(
                                                            '/Users/mohammedasiri/Desktop/asher_app_customer/assest/frsh.jpeg',
                                                          ), // Update to the correct path
                                                          fit: BoxFit.cover,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  const SizedBox(width: 10),
                                                  Row(
                                                    textDirection:
                                                        TextDirection.rtl,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Column(
                                                        textDirection:
                                                            TextDirection.rtl,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          const Text(
                                                            "الطازج",
                                                            style: TextStyle(
                                                              fontSize: 21,
                                                            ),
                                                          ),
                                                          const Row(
                                                            children: [
                                                              Icon(
                                                                Icons.star,
                                                                color: Colors
                                                                    .orange,
                                                                size: 17,
                                                              ),
                                                              Icon(
                                                                Icons.star,
                                                                color: Colors
                                                                    .orange,
                                                                size: 17,
                                                              ),
                                                              Icon(
                                                                Icons.star,
                                                                color: Colors
                                                                    .orange,
                                                                size: 17,
                                                              ),
                                                              Icon(
                                                                Icons.star,
                                                                color: Colors
                                                                    .orange,
                                                                size: 17,
                                                              ),
                                                            ],
                                                          ),
                                                          SizedBox(
                                                            // color: Colors.red,
                                                            width:
                                                                MediaQuery.sizeOf(
                                                                  context,
                                                                ).width -
                                                                120,
                                                            child: const Row(
                                                              textDirection:
                                                                  TextDirection
                                                                      .rtl,
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              children: [
                                                                Text(
                                                                  "وجبات سريعة",
                                                                  style: TextStyle(
                                                                    fontSize:
                                                                        15,
                                                                    color:
                                                                        Color.fromARGB(
                                                                          255,
                                                                          164,
                                                                          164,
                                                                          164,
                                                                        ),
                                                                  ),
                                                                ),
                                                                Row(
                                                                  textDirection:
                                                                      TextDirection
                                                                          .rtl,
                                                                  children: [
                                                                    Icon(
                                                                      Icons
                                                                          .location_pin,
                                                                      color:
                                                                          Color.fromARGB(
                                                                            255,
                                                                            204,
                                                                            204,
                                                                            204,
                                                                          ),
                                                                    ),
                                                                    Text(
                                                                      "2 كم",
                                                                      textDirection:
                                                                          TextDirection
                                                                              .rtl,
                                                                      style: TextStyle(
                                                                        fontSize:
                                                                            15,
                                                                        color: Color.fromARGB(
                                                                          255,
                                                                          164,
                                                                          164,
                                                                          164,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                      decoration: InputDecoration(
                        suffixIcon: Icon(
                          Icons.restaurant,
                          color: const Color.fromARGB(
                            255,
                            112,
                            112,
                            112,
                          ).withOpacity(0.6),
                        ),
                        border: InputBorder.none,
                        hintTextDirection: TextDirection.rtl,
                        labelText: "ابحث عن المطاعم والوجبات",
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'ابحث عن المطاعم والوجبات';
                        }
                        return null;
                      },
                      onChanged: (value) {},
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: const EdgeInsets.only(
                      right: 10,
                      top: 10,
                      bottom: 20,
                    ),
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      textDirection: TextDirection.rtl,
                      children: [
                        const Text("اخترنا لك", style: TextStyle(fontSize: 20)),
                        const SizedBox(height: 5),
                        SizedBox(
                          height: 250,
                          child: CarouselView(
                            scrollDirection: Axis.horizontal,
                            itemExtent: 220,
                            shrinkExtent: 100,
                            children: List<Widget>.generate(
                              underPhotos.length,
                              (index) {
                                return MiddleCarouselViewWidget(
                                  image: underPhotos[index].imageUrl,
                                  nameCity: underPhotos[index].imageText,
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            } else {
              return const HomeLoadingWidget();
            }
          },
          listener: (context, state) {},
        ),
      ),
    );
  }
}
