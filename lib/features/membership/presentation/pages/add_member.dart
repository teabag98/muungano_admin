import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sacco_admin/core/presentation/widgets/inputs/app_phone_textfield.dart';
import 'package:sacco_admin/core/presentation/widgets/inputs/app_textfield_with_border.dart';
import 'package:sacco_admin/core/presentation/widgets/inputs/app_textfield_with_title.dart';
import 'package:sacco_admin/core/utilities/colors.dart';
import 'package:sizer/sizer.dart';

class AddMember extends StatefulWidget {
  const AddMember({super.key});

  @override
  State<AddMember> createState() => _AddMemberState();
}

class _AddMemberState extends State<AddMember> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: Text("Add New Member",
        style: TextStyle(color: AppColors.primary),),
        centerTitle: true,
       leading: Padding(
         padding: const EdgeInsets.all(8.0),
         child: InkWell(
          onTap: ()=>context.go("/membership"),
          child: Icon(Icons.arrow_back,color: AppColors.primary,)),
       ),
        automaticallyImplyLeading: true,
        ),
      body: Container(
       
        padding: EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                          AppTextFieldWithTitle(
                            width: 20.w,
                            hasTitle: true,
                            isRequired: true,
                            filled: true,
                            fillColor: Colors.white,
                            controller: TextEditingController(),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                color: AppColors.lightGray,
                                width: 0.6,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                color: Colors.green,
                                width: 1.4,
                              ),
                            ),
                          
                    
                            title: 'First Name',
                            hintText: 'Enter First Name',
                        
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 1.w,
                              vertical: 2.h,
                            ),
                            hasPrefixIcon: false,
                            validator: (v) {
                              if (v == null || v.isEmpty) {
                                return 'Please Enter First Name ';
                              }
                              return null;
                            },
                          ),
                          AppTextFieldWithTitle(
                            width: 20.w,
                            hasTitle: true,
                            isRequired: true,
                            filled: true,
                            fillColor: Colors.white,
                            controller: TextEditingController(),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                color: AppColors.lightGray,
                                width: 0.6,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                color: Colors.green,
                                width: 1.4,
                              ),
                            ),
                          
                    
                            title: 'Second Name',
                            hintText: 'Enter Second Name',
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 1.w,
                              vertical: 2.h,
                            ),
                            hasPrefixIcon: false,
                            validator: (v) {
                              if (v == null || v.isEmpty) {
                                return 'Please Enter Second Name ';
                              }
                              return null;
                            },
                          ),
                          AppTextFieldWithTitle(
                            width: 20.w,
                            hasTitle: true,
                            isRequired: true,
                            filled: true,
                            fillColor: Colors.white,
                            controller: TextEditingController(),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                color: AppColors.lightGray,
                                width: 0.6,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                color: Colors.green,
                                width: 1.4,
                              ),
                            ),
                          
                    
                            title: 'Email',
                            hintText: 'Enter Email',
                        
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 1.w,
                              vertical: 2.h,
                            ),
                            hasPrefixIcon: false,
                            validator: (v) {
                              if (v == null || v.isEmpty) {
                                return 'Please Enter Email';
                              }
                              return null;
                            },
                          ),
                       
              ],
            ),
            SizedBox(height: 5.h,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            
                                  children: [
                                 Container(
                                  width: 20.w,
                                   child: AppNumberTextField(
                                    
                                                                                onCountrySelected: (value) {
                                                                                  // widget.countryCode!(
                                                                                  //     value);
                                                                                 print(value);
                                                                                },
                                                                                padding: const EdgeInsets.all(10),
                                                                                decoration: BoxDecoration(
                                                                                  borderRadius: const BorderRadius.all(Radius.circular(10)),
                                                                                  border: Border.all(color: Colors.grey.shade300),
                                                                                  color: Colors.white,
                                                                                ),
                                                                                title: "Phone number",
                                                                                titleStyle: const TextStyle(fontWeight: FontWeight.bold),
                                                                                hintText: " 7 22 XXX 272",
                                                                                hintTextStyle:  TextStyle(color: AppColors.lightGray),
                                                                                validator: null,
                                                                                hasTitle: true,
                                                                                numberController: TextEditingController(),
                                                                              ),
                                 )                                                        
                                 ,

                                    AppTextFieldWithTitle(
                            width: 20.w,
                            hasTitle: true,
                            isRequired: true,
                            filled: true,
                            fillColor: Colors.white,
                            controller: TextEditingController(),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                color: AppColors.lightGray,
                                width: 0.6,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                color: Colors.green,
                                width: 1.4,
                              ),
                            ),
                          
                    
                            title: 'ID Number',
                            hintText: 'Enter ID NUmber',
                        
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 1.w,
                              vertical: 2.h,
                            ),
                            hasPrefixIcon: false,
                            validator: (v) {
                              if (v == null || v.isEmpty) {
                                return 'Please Enter ID Number';
                              }
                              return null;
                            },
                          )
                                 ,
                                  Container(width: 20.w,)
                                  
                                  ],
                                ),
         
           
          ],
        ),
      ),
   
      floatingActionButton: ElevatedButton(
          onPressed: (){}, 
          style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(AppColors.primary)),
          child: Text("Submit",style: TextStyle(color: Colors.white),)
          ),
     );
  }
}