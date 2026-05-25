import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_application_1/product_model.dart';
import 'product_model.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key, required this.item});

  final ProductModel item;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  Widget build(BuildContext context) {
    final item = widget.item;

    return Scaffold(
      appBar: AppBar(title: Text(item.title)),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Column(
          children: [
            _buildSlideshow(item.images),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Card(
                child: ListTile(
                  leading: FaIcon(FontAwesomeIcons.cartShopping),
                  title: Text(item.title),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Card(
                child: ListTile(
                  // leading: FaIcon(FontAwesomeIcons.cartShopping),
                  title: Text(item.description),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Card(
                child: ListTile(
                  leading: FaIcon(FontAwesomeIcons.dollarSign),
                  title: Text("USD ${item.price.toStringAsFixed(2)}"),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Card(
                child: ListTile(
                  leading: Icon(Icons.text_fields),
                  title: Text("In ${item.category.name}Category"),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSlideshow(List<String> images) {
    return CarouselSlider.builder(
      itemCount: images.length,
      options: CarouselOptions(aspectRatio: 4 / 3, viewportFraction: 0.8),
      itemBuilder: (context, index, viewIndex) {
        final item = images[index];
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),

            child: CachedNetworkImage(
              imageUrl: item,
              placeholder: (_, _) => Container(color: Colors.grey),
              errorWidget: (_, _, _) => Container(color: Colors.grey.shade800),
              width: double.maxFinite,
              fit: BoxFit.cover,
            ),
          ),
        );
      },
    );
  }
}