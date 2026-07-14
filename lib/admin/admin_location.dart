import 'package:flutter/material.dart';
import 'package:food_app/admin_viewmodel/admin_location_viewmodel.dart';
import 'package:provider/provider.dart';

class AdminLocationPicker extends StatelessWidget {
  const AdminLocationPicker({super.key});

  @override
  Widget build(BuildContext context) {

    final vm = Provider.of<AdminLocationViewModel>(context);
    final size = MediaQuery.of(context).size;

    return GestureDetector(

      onTap: () {
        _openCityPicker(context);
      },

      child: Container(
        height: size.height * 0.07,

        padding: EdgeInsets.symmetric(
          horizontal: size.width * 0.04,
        ),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),

          border: Border.all(
            color: Colors.black12,
          ),
        ),

        child: Row(
          children: [

            const Icon(
              Icons.location_on_outlined,
              color: Colors.black54,
            ),

            SizedBox(width: size.width * 0.03),

            Expanded(
              child: Text(
                vm.selectedCity ?? "Choose Your Location",

                style: TextStyle(
                  fontSize: size.width * 0.038,
                  color: Colors.black87,
                ),
              ),
            ),

            const Icon(
              Icons.arrow_circle_down_outlined,
              color: Colors.black54,
            ),
          ],
        ),
      ),
    );
  }

  void _openCityPicker(BuildContext context) {

    final vm =
    Provider.of<AdminLocationViewModel>(context, listen: false);

    showModalBottomSheet(
      context: context,

      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(25),
        ),
      ),

      builder: (_) {

        return Consumer<AdminLocationViewModel>(
          builder: (context, vm, child) {

            return Column(
              children: [

                const SizedBox(height: 15),

                Padding(
                  padding: const EdgeInsets.all(12),

                  child: TextField(
                    onChanged: vm.searchCity,

                    decoration: InputDecoration(
                      hintText: "Search City",

                      prefixIcon:
                      const Icon(Icons.search),

                      border: OutlineInputBorder(
                        borderRadius:
                        BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),

                Expanded(
                  child: ListView.builder(

                    itemCount: vm.cities.length,

                    itemBuilder: (context, index) {

                      final city = vm.cities[index];

                      return ListTile(
                        title: Text(city),

                        onTap: () async {

                          await vm.selectCity(city);

                          if (!context.mounted) return;

                          Navigator.pop(context);
                        },
                      );
                    },
                  ),
                ),
              ],
            );
          },
        );
      },
    ).whenComplete(() {
      vm.resetSearch();
    });
  }
}
