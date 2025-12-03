import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:sacco_admin/core/presentation/widgets/custom_table.dart';
import 'package:sacco_admin/core/utilities/colors.dart';
import 'package:sizer/sizer.dart';

class Membership extends StatefulWidget {
  const Membership({super.key});

  @override
  State<Membership> createState() => _MembershipState();
}

class _MembershipState extends State<Membership> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
    
      body:
      NestedScrollView(
        dragStartBehavior: DragStartBehavior.down,
       // physics: NeverScrollableScrollPhysics(),
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return <Widget>[
            SliverAppBar(
              expandedHeight: 34.h,
              floating: false,
              toolbarHeight: 60,
              pinned: true,
              leadingWidth: 30.w,
              leading:Padding(
                padding: const EdgeInsets.all(20.0),
                child: Text("Good Morning, John Doe",style: TextStyle(color: Colors.green),),
              ) ,
              actions: [
                
               CircleAvatar(
                   backgroundColor: Colors.white,
                   radius: 17,
                  child: Icon(Icons.person_outlined,size: 22,color: Colors.grey,),
                  
                  ),
              // Spacer(),
               Padding(
                 padding: const EdgeInsets.all(8.0),
                 child: Icon(Icons.notifications_outlined),
               )
                
              ],
              backgroundColor: AppColors.background,
              flexibleSpace: FlexibleSpaceBar(
                  centerTitle: false,
                  collapseMode: CollapseMode.parallax,
                  
                  // title: Text("Overview",
                  //     style: TextStyle(
                  //       color: Colors.white,
                  //       fontSize: 16.0,
                  //     )),
                  background: 
                  Column(
         children: [
           Padding(
             padding: const EdgeInsets.only(right: 8.0, left: 8.0, top:30),
             child: Container(
               height: 26.h,
                 decoration: BoxDecoration(
                         borderRadius: BorderRadius.all(Radius.circular(20)),
                         color: AppColors.background,
                         ),
                      
               child: Row(
                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                 children: [
                   Padding(
                     padding: const EdgeInsets.all(10.0),
                     child: Column(
                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                       crossAxisAlignment: CrossAxisAlignment.start,
                       children: [
                       Text("Active Members",style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey),),
                               
                        Text("900",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),
                       
                        Text("2% increase from last week",style: TextStyle(fontSize: 12,color: Colors.green),),
                     
                       ],
                     ),
                   ),
                   VerticalDivider(color: Colors.white,),
                 Padding(
                     padding: const EdgeInsets.all(10.0),
                     child: Column(
                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                       crossAxisAlignment: CrossAxisAlignment.start,
                       children: [
                       Text("Members Pending Approval",style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey),),
                               
                        Text("62",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),
                       
                        Text("3% increase from last week",style: TextStyle(fontSize: 12,color: Colors.green),),
                     
                       ],
                     ),
                   ),
               VerticalDivider(color: Colors.white,),

                    
                    Padding(
                     padding: const EdgeInsets.all(10.0),
                     child: Column(
                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                       crossAxisAlignment: CrossAxisAlignment.start,
                       children: [
                       Text("New applications",style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey),),
                               
                        Text("64",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),
                       
                        Text("3% increase from last week",style: TextStyle(fontSize: 12,color: Colors.green),),
                     
                       ],
                     ),
                   ),
                 ],
               ),
             ),
           )
         ],
       )
                  ),
            ),
          ];
        },
        body:  Container(
          width: 100.w,
          color: Colors.white,
         
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
                    children: [ 
                      //add import menbers
              Row(
               mainAxisAlignment: MainAxisAlignment.spaceBetween,  
                children: [
              Text("All Members",style: TextStyle(color: Colors.grey,fontWeight: FontWeight.bold),),
               Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ElevatedButton(
                      style: ButtonStyle(
                        backgroundColor: WidgetStatePropertyAll(Colors.white),
                        side: WidgetStatePropertyAll(BorderSide(color:    AppColors.lightGray))
                      ),
                      onPressed: (){
                        context.go("/add_member");
                      }, 
                      
                      child: 
                                  Text("Add Member",style: TextStyle(color: AppColors.primary),)
                                  ),
                  ),
            
               Padding(
                 padding: const EdgeInsets.all(8.0),
                 child: ElevatedButton(onPressed: (){}, child: 
                               Text("Import CSV",style: TextStyle(color: AppColors.primary),)
                               ),
               )
               ],)
              ],),

              //Member ;list
              Expanded(
                child: CustomTable(
                        configuration: PlutoGridConfiguration(
                            style: PlutoGridStyleConfig(activatedColor: AppColors.primary)),
                        columns: [
                          PlutoColumn(
                title: "Name",
                field: "name",
                // backgroundColor: AppColors.landGreen,
                type: PlutoColumnType.text()),
                          PlutoColumn(
                title: "ID Number", field: "id", type: PlutoColumnType.text()),
                         
                                
                          PlutoColumn(
                title: "Email", field: "email", type: PlutoColumnType.text()),
                          PlutoColumn(
                title: "Phone Number",
                field: "phone",
                type: PlutoColumnType.text()),
                          PlutoColumn(
                title: "Date Joined",
                field: "joined",
                type: PlutoColumnType.text()),
                          // PlutoColumn(
                          //     title: "Status", field: "status", type: PlutoColumnType.text()),
                          PlutoColumn(
                            title: "Status",
                            field: "approval",
                            enableFilterMenuItem: false,
                            enableColumnDrag: false,
                            cellPadding: const EdgeInsets.all(4),
                            backgroundColor: Colors.white,
                            type: PlutoColumnType.text(),
                            enableRowDrag: false,
                            enableContextMenu: false,
                            renderer: (rendererContext) {
                final index = rendererContext.rowIdx;
                return Container(
                  decoration: 
                  BoxDecoration(
                  border: Border.all(color: AppColors.lightGray),
                  color: index%2==0?Colors.grey.shade50: Colors.green.shade50
                  
                  ),
                  child:index%2==0? Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("pending",style: TextStyle(color:Colors.grey),),
                  ):Text("approved",style: TextStyle(color:Colors.red),),
                  )
                
                 ;
                            },
                          ),
                          // PlutoColumn(
                          //     title: "Created At",
                          //     field: "created",
                          //     type: PlutoColumnType.text()),
                        ],
                        rows: List.generate(
                            10,
                            (index) => PlutoRow(cells: {
                    "name": PlutoCell(
                      value: "${"jane doe"}",
                    ),
                    "id": PlutoCell(
                      value: "${"37287828"}",
                    ),
                
                  
                    "email": PlutoCell(
                      value: "${"eric@gmail.com"}",
                    ),
                    "phone": PlutoCell(
                      value: "${"0113686286"}",
                    ),
                    "joined": PlutoCell(
                      value: "2/3/2025",
                    ),
                    // "status": PlutoCell(
                    //   value: "${data[index].status.name}",
                    // ),
                    "approval": PlutoCell(
                      value: "",
                    ),
                    // "created": PlutoCell(
                    //   value: "_",
                    // ),
                  })),
                        pageSize: 50,
                        showColumnFilter: false,
                        onLoaded: (event) {
                          event.stateManager.setShowColumnFilter(true);
                          // event.stateManager.set
                        },
                        onChanged: (event) {
                          // Handle cell changes
                          
                        },
                      ),
              )

              ]
            ),
          ),
        
        ),
      )
      
      
    );
  }
}