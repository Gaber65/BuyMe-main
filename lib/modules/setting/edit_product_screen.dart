import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:shop_app/shared/cubits/home_cubit/home_cubit.dart';
import 'package:shop_app/shared/cubits/home_cubit/home_states.dart';
import 'package:shop_app/shared/network/styles/colors.dart';

import '../../shared/components/components.dart';

class EditOrUpdateProdScreen extends StatelessWidget {
  EditOrUpdateProdScreen({Key? key}) : super(key: key);

  var phoneController = TextEditingController();

  var nameController = TextEditingController();

  var emailController = TextEditingController();

  var addressController = TextEditingController();

  var commentController = TextEditingController();

  var titleController = TextEditingController();

  var formKey = GlobalKey<FormState>();

  @override
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeCubit, HomeStates>(
      listener: (context, state) {
        // TODO: implement listener
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: const Text(
              'Update Product',
            ),
          ),
          body: _buildBody(context),
        );
      },
    );
  }

  Widget _buildBody(context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Stack(
            children: [
              Column(
                children: [
                  _buildProfile(context),
                  const SizedBox(height: 80),
                  _buildProfileDtl(context)
                ],
              ),
              Positioned(
                top: 100,
                width: MediaQuery.of(context).size.width * 1,
                child: _buildLoginDetail(
                  context,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String image =
      'https://img.freepik.com/free-vector/image-upload-concept-landing-page_52683-22225.jpg?size=626&ext=jpg&uid=R78903714&ga=GA1.2.798062041.1678310296&semt=ais';

  Widget _buildProfile(context,) {
    return HomeCubit.get(context).productImage == null
        ? Stack(
      alignment: Alignment.topRight,
      children: [
        Container(
          width: double.infinity,
          height: MediaQuery.of(context).size.height * 0.20,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          decoration: BoxDecoration(
            color: Colors.black,
            image: DecorationImage(
              fit: BoxFit.cover,
              image: CachedNetworkImageProvider(image),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            radius: 20,
            backgroundColor: Colors.teal,
            child: IconButton(
              onPressed: () {
                HomeCubit.get(context).getProductImage();
              },
              icon: const Icon(
                Icons.camera_enhance_outlined,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    )
        : Stack(
      children: [
        Container(
          width: double.infinity,
          height: MediaQuery.of(context).size.height * 0.20,
          padding:
          const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          decoration: BoxDecoration(
            color: Colors.black,
            image: DecorationImage(
              fit: BoxFit.contain,
              image: FileImage(HomeCubit.get(context).productImage!),
            ),
          ),
        ),
        //video:
        IconButton(
            onPressed: () {
              HomeCubit.get(context).removePostImage();
            },
            icon: const CircleAvatar(
              child: Icon(
                Icons.delete_rounded,
              ),
            ))
      ],
    );
  }
  Widget _buildLoginDetail(
    context,
  ) {
    return Center(
      child: Form(
        key: formKey,
        child: Container(
          padding: const EdgeInsets.all(24),
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 70),
          decoration: BoxDecoration(
            color: HomeCubit.get(context).isDark ? Colors.grey : Colors.white60,
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 8.0,
              ),
            ],
          ),
          child: Column(
            children: [
              MyFormField(
                controller: nameController,
                type: TextInputType.emailAddress,
                label: 'Product Name',
                validator: (value) {
                  if (value!.isEmpty) {
                    return 'Please add Product Name';
                  }
                  return null;
                },
                isUpperCase: false,
                suffix: const Icon(Icons.category),
                fillColor: Colors.white,
              ),
              SizedBox(
                height: 10,
              ),
              MyFormField(
                controller: phoneController,
                type: TextInputType.phone,
                label: 'Product Price',
                validator: (value) {
                  if (value!.isEmpty) {
                    return 'Please add Product Price';
                  }
                  return null;
                },
                isUpperCase: false,
                suffix: const Icon(Icons.monetization_on_sharp),
                fillColor: Colors.white,
              ),
              SizedBox(
                height: 10,
              ),
              SizedBox(
                height: 10,
              ),
              MyFormField(
                controller: titleController,
                type: TextInputType.phone,
                label: 'Product Description',
                validator: (value) {
                  if (value!.isEmpty) {
                    return 'Please add  Product Description';
                  }
                  return null;
                },
                isUpperCase: false,
                suffix: const Icon(Icons.title),
                fillColor: Colors.white,
              ),

              const SizedBox(height: 30),
              MyElevatedButton(
                onPressed: () {
                  if (formKey.currentState!.validate()) {}
                },
                colors: teal,
                text: 'Update',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileDtl(context) {
    return Container(
      padding: const EdgeInsets.all(24),
      height: MediaQuery.of(context).size.height * 0.45,
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [],
      ),
    );
  }
}
