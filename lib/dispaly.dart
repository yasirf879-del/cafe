import 'package:flutter/material.dart';
class CategoryItem extends StatelessWidget {
  final String title;
  final bool isSelected;

  const CategoryItem({
    super.key,
    required this.title,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 20),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: isSelected ? const Color(0xFFE57734) : Colors.grey,
        ),
      ),
    );
  }
}

class Display extends StatefulWidget {
  @override
 State<Display> createState(){ return _Display();}
  
}
class _Display extends State<Display>{
  @override
  
  Widget _buildIcon(IconData icon) {
  return Container(
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      color: const Color(0xFF1C2431),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Icon(icon, color: Colors.white),
  );
}

  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: const Color(0xFF0C111D),
       body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// Top Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                   _buildIcon(Icons.menu),
                    _buildIcon(Icons.location_on),
                ],
              ),

              const SizedBox(height: 30),

              /// Title
              const Text(
                      "Find the best\ncoffee for you",
                       style: TextStyle(
                       fontSize: 32,
                       fontWeight: FontWeight.bold,
                            color: Colors.white,
                          height: 1.2,
                     ),
                   ),
const SizedBox(height: 20),

              /// Search Bar
              Container(
                         height: 55,
  padding: const EdgeInsets.symmetric(horizontal: 15),
  decoration: BoxDecoration(
    color: const Color(0xFF1C2431),
    borderRadius: BorderRadius.circular(15),
  ),
  child: const Row(
    children: [
      Icon(Icons.search, color: Colors.grey),
      SizedBox(width: 10),
      Text(
        "Find your coffee...",
        style: TextStyle(color: Colors.grey),
      ),
    ],
  ),
),


              const SizedBox(height: 20),

              /// Categories
              SizedBox(
  height: 100,
  
  child: ListView(
    scrollDirection: Axis.horizontal,
    children: [
      CategoryItem(title: "Cappuccino", isSelected: true),
      CategoryItem(title: "Espresso", isSelected: true),
      CategoryItem(title: "Latte", isSelected: false),
      CategoryItem(title: "Flat White", isSelected: false),
      CategoryItem(title: "lalo podina ", isSelected: false),
       CategoryItem(title: "ganay ka juice", isSelected: false),
    ],
  ),
  
),


              const SizedBox(height: 20),

              /// Coffee Grid
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  children: List.generate(
                    4,
                    (index) => Container(
                      decoration: BoxDecoration(
                        border: Border.all(),
                        borderRadius: BorderRadius.circular(15),
                        color: const Color(0xFF1C2431),
                      ),
                       child: Column(
    children: [
      ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: Image.asset(
          "assets/images/images.webp",
          height: 100,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
      ),

      const SizedBox(height: 10),

      const Text(
        "Cappuccino",
        style: TextStyle(color: Colors.white),
      ),

      const Text(
        "\$4.20",
        style: TextStyle(color: Colors.orange),
      ),
    ],
  ),
),
                    ),
                  ),
                ),
              
            ],
          ),
        ),
      ),
      
    );
  }
  
}