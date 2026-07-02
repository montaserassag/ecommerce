import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/deal_card.dart';
import '../widgets/trending_tile.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final deals    = kProducts.where((p) => p.isDeals).toList();
    final trending = kProducts.where((p) => !p.isDeals).toList();

    return Scaffold(
      backgroundColor: kBgColor,
      body: CustomScrollView(
        slivers: [
          // App Bar
          SliverAppBar(
            floating: true,
            backgroundColor: kBgColor,
            elevation: 0,
            title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('Today Deals ',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Colors.white)),
              const Text('Fresh picks curated for today only',
                style: TextStyle(fontSize: 11, color: kTextSecond, fontWeight: FontWeight.normal)),
            ]),
            actions: [
              IconButton(
                icon: const Icon(Icons.notifications_outlined, color: kTextSecond),
                onPressed: () {},
              ),
            ],
          ),

          // Search Bar
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              child: Container(
                decoration: BoxDecoration(
                  color: kCardColor,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: kBorderColor),
                ),
                child: const TextField(
                  style: TextStyle(color: Colors.white, fontSize: 13),
                  decoration: InputDecoration(
                    hintText: 'Search products...',
                    hintStyle: TextStyle(color: kTextSecond, fontSize: 13),
                    prefixIcon: Icon(Icons.search_rounded, color: kTextSecond, size: 20),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 13),
                  ),
                ),
              ),
            ),
          ),

          // Today Deals - horizontal scroll
          SliverToBoxAdapter(
            child: SizedBox(
              height: 270,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                itemCount: deals.length,
                itemBuilder: (_, i) => DealCard(p: deals[i]),
              ),
            ),
          ),

          // Trending Header
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 18, 14, 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Trending ',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
                  Text('See all',
                    style: const TextStyle(fontSize: 12, color: kAccent, fontWeight: FontWeight.w700)),
                ],
              ),
            ),
          ),

          // Trending List
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (_, i) => TrendingTile(p: trending[i]),
              childCount: trending.length,
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 16)),
        ],
      ),
    );
  }
}
