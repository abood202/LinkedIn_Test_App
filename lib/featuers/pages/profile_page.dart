import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:linked_in_test/featuers/cubit/cubit.dart';
import 'package:linked_in_test/featuers/cubit/states.dart';
import 'package:linked_in_test/featuers/custom/custom_appbar.dart';
import '../custom/custom_card.dart';
import '../custom/custom_text.dart';

class ProfilePageView extends StatefulWidget {
  const ProfilePageView({super.key});

  @override
  State<ProfilePageView> createState() => _ProfilePageViewState();
}

class _ProfilePageViewState extends State<ProfilePageView> {
  String urlProfileLinkedin = 'https://www.linkedin.com/in/richsonic/';
  bool isExpanded = false;

  @override
  void initState() {
    context.read<ProfileCubit>().loadProfile(
      urlProfileLinkedin,
    );
    super.initState();
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  final TextEditingController _textController = TextEditingController();
  Future<String?> _showCustomDialog() async {
    final result = await showDialog<String>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('إدخال النص'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _textController,
                decoration: const InputDecoration(
                  hintText: 'أكتب هنا...',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      // إرجاع النص عند الضغط على تأكيد
                      Navigator.of(context).pop(_textController.text);
                      _textController.clear();
                    },
                    child: const Text('تأكيد'),
                  ),
                  TextButton(
                    onPressed: () {
                      // إرجاع null عند الإلغاء
                      Navigator.of(context).pop();
                      _textController.clear();

                    },
                    child: const Text('إلغاء'),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );

    return result;
  }


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: CustomAppbar(
          onPressed: () async{
            final link = await _showCustomDialog();
            if(link != null && link.trim().isNotEmpty){
              setState(() {
                urlProfileLinkedin = link;
                context.read<ProfileCubit>().loadProfile(
                  urlProfileLinkedin,
                );
              });
            }
          },
        ),
        backgroundColor: Colors.white,
      ),

      body: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          if (state is ProfileLoading) {
            return Center(child: CircularProgressIndicator());
          } else if (state is ProfileLoaded) {
            final profile = state.profile;
            final education = profile.education;
            final experiences = profile.experiences;

            final int connections = int.tryParse(profile.connectionCount) ?? 0;
            final String connectionsText = connections > 500 ? "500+ connections" : "$connections+ connections";

            return SingleChildScrollView(
              child: Column(
                children: [
                  /// logo and name
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 5),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.symmetric(
                        horizontal: BorderSide(width:0.5,color: Colors.grey.shade400),
                      ),
                    ),

                    child: Column(
                      children: [
                        //Profile Image and Background
                        SizedBox(
                          height: 135,
                          width: double.infinity,
                          child: Stack(
                            children: [
                              // ImageBackground
                              Positioned(
                                top: 0,
                                right: 0,
                                left: 0,
                                child: Image.network(
                                  profile.backgroundPictureUrl,
                                  fit: BoxFit.contain,
                                ),
                              ),
                              //ProfileImage
                              Positioned(
                                right: 10,
                                top: 25,
                                child: CircleAvatar(
                                  backgroundImage: NetworkImage(
                                    profile.profileImageUrl,
                                  ),
                                  radius: 50,
                                ),
                              ),
                            ],
                          ),
                        ),
                        //Info Profile
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10.0,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomText(text: profile.fullName,
                                fontSize: 25,
                                fontWeight: FontWeight.w600,
                              ),
                              SizedBox(height: 3),
                              CustomText(
                                text: profile.headline,
                                fontSize: 17,
                                fontWeight: FontWeight.w400,
                              ),
                              SizedBox(height: 5),
                              if(education.isNotEmpty)
                                CustomText(
                                  text: education[0].schoolName,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.black54,
                                ),
                              SizedBox(height: 7),
                              CustomText(
                                text: "${profile.country} , ${profile.city}",
                                color: Colors.black54,
                              ),
                              SizedBox(height: 10),
                              CustomText(
                                text: "${profile.followerCount} followers · $connectionsText",
                                color: Colors.black54,
                              ),
                              SizedBox(height: 10),
                              TextButton(
                                onPressed: () {},
                                style: TextButton.styleFrom(
                                  backgroundColor: Colors.blueAccent,
                                ),
                                child:
                                CustomText(
                                    text: "LinkedIn",
                                    color: Colors.white
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),

                  /// About
                  if(profile.about.isNotEmpty)
                    InkWell(
                      onTap: () {
                        setState(() {
                          isExpanded = !isExpanded;
                        });
                      },
                      child: CustomCard(
                      title: "About",
                      listItem: [0],
                      itemBuilder: (context, item, index) {
                        return Column(
                          children: [
                            ListTile(
                              title : CustomText(
                                text: profile.about.trim(),
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                                maxLine: isExpanded ? null : 3,
                                textOverflow: isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                setState(() {
                                  isExpanded = !isExpanded;
                                });
                              },
                              child: CustomText(
                                text: isExpanded ?  "Show Less" : "Show More",
                                color: Colors.black54,
                              ),
                            ),
                          ],
                        );
                      },
                                        ),
                    ),


                  ///expressions
                  CustomCard(
                    title: "Experience",
                    listItem: experiences,
                    itemBuilder: (context, exp, index) {
                      return ListTile(
                        leading: Image.network(
                          (exp.companyLogo).isEmpty
                              ? 'https://pub.dev/packages/flutter_bloc/versions/9.1.1/gen-res/gen/190x190/logo.webp'
                              : exp.companyLogo,
                          ),
                        title: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(text: exp.experienceTile, fontSize: 18, fontWeight: FontWeight.w700),
                            CustomText(text: exp.companyName, color: Colors.black87),
                            CustomText(text: exp.experienceDuration, color: Colors.grey[600]),
                            CustomText(text: exp.experienceLocation, color: Colors.grey[600]),
                            CustomText(text: exp.locationType, color: Colors.grey[600]),
                          ],
                        ),
                      );
                    },
                  ),
                  ///education
                  CustomCard(
                    title: "Education",
                    listItem: education,
                    itemBuilder: (context, edu, index) {
                      return ListTile(
                        leading: Image.network(
                          (edu.schoolLogoUrl).isEmpty
                              ? 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTFKMRNHKU1Pkd1eyhN2afzNZbog55BzZawww&s'
                              : edu.schoolLogoUrl,
                        ),
                        title: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if(edu.schoolName.isNotEmpty)
                              CustomText(
                                text: edu.schoolName.toString(),
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            if(edu.degreeName.isNotEmpty)
                              CustomText(
                                text: edu.degreeName.toString(),
                                color: Colors.black87,
                              ),
                            if(edu.fieldOfStudy.isNotEmpty)
                              CustomText(
                                text: edu.fieldOfStudy.toString(),
                                color: Colors.grey[600],
                              ),
                            if(edu.duration.isNotEmpty)
                              CustomText(
                                text: edu.duration
                                    .toString(),
                                color: Colors.grey[600],
                              ),
                          ],
                        ),
                      );
                    },
                  ),

                  SizedBox(height: 100),
                ],
              ),
            );
          } else if (state is ProfileError) {
            return Center(child: Text(state.message));
          }
          return Center(child: Text("Press button to load profile"));
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<ProfileCubit>().loadProfile(
            urlProfileLinkedin,
          );
        },
        child: Icon(Icons.refresh),
      ),
    );
  }
}
