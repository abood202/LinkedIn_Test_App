class ProfileModel {
  final String fullName;
  final String about;
  final String headline;
  final String company;
  final String country;
  final String city;
  final String profileImageUrl;
  final String backgroundPictureUrl;
  final String linkedinUrl;
  final String followerCount;
  final String connectionCount;
  final List<Experience> experiences;
  final List<Education> education;

  ProfileModel({
    required this.fullName,
    required this.headline,
    required this.about,
    required this.company,
    required this.country,
    required this.city,
    required this.profileImageUrl,
    required this.linkedinUrl,
    required this.backgroundPictureUrl,
    required this.followerCount,
    required this.connectionCount,
    required this.experiences,
    required this.education,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'];
    final basicInfo = data['basic_info'];
    final experiences = data['experience'];
    final education = data['education'];
    return ProfileModel(
      experiences: (experiences as List<dynamic>?)?.map((exp) => Experience.fromJson(exp)).toList() ?? [],
      education: (education as List<dynamic>?)?.map((exp) => Education.fromJson(exp)).toList() ?? [],
      fullName: basicInfo['fullname'] ?? '',
      followerCount: basicInfo['follower_count'].toString() ,
      connectionCount: basicInfo['connection_count'].toString() ,
      headline: basicInfo['headline'],
      about: basicInfo['about']  ?? '',
      company: basicInfo['current_company']  ?? '',
      country: basicInfo['location']['country']  ?? '',
      city: basicInfo['location']['city']  ?? '',
      profileImageUrl: basicInfo['profile_picture_url']  ?? '',
      backgroundPictureUrl: basicInfo['background_picture_url'],
      linkedinUrl: basicInfo['profile_url']  ?? '',
    );
  }
}


class Experience {
   final String experienceTile;
   final String experienceLocation;
   final String experienceDuration;
   final String companyName;
   final String companyLogo;
   final String companyLinkedinUrl;
   final String employmentType;
   final String locationType;

   Experience({
     required this.experienceTile,
     required this.experienceLocation,
     required this.experienceDuration,
     required this.companyName,
     required this.companyLogo,
     required this.companyLinkedinUrl,
     required this.employmentType,
     required this.locationType,
  });

   factory Experience.fromJson(Map<String, dynamic> json) {
     return Experience(
       experienceTile: json['title'] ?? "",
       experienceLocation: json['location'] ?? "",
       experienceDuration: json['duration'] ?? "",
       companyName: json['company'] ?? "",
       companyLogo: json['company_logo_url'] ?? "",
       companyLinkedinUrl: json['company_linkedin_url'] ?? "",
       employmentType: json['employment_type'] ?? "",
       locationType: json['location_type'] ?? "",
     );
   }
}

class Education {
  final String schoolName;
  final String schoolLinkedinUrl;
  final String schoolLogoUrl;
  final String degree;
  final String degreeName;
  final String fieldOfStudy;
  final String duration;


  Education({
    required this.schoolName,
    required this.schoolLinkedinUrl,
    required this.schoolLogoUrl,
    required this.degree,
    required this.degreeName,
    required this.fieldOfStudy,
    required this.duration,
  });

  factory Education.fromJson(Map<String, dynamic> json) {
    return Education(
      schoolName: json['school'] ?? '',
      schoolLogoUrl: json['school_logo_url'] ?? '',
      schoolLinkedinUrl: json['school_linkedin_url'] ?? '',
      degree: json['degree'] ?? '',
      degreeName: json['degree_name'] ?? '',
      fieldOfStudy: json['field_of_study'] ?? '',
      duration: json['duration'] ?? '',
    );
  }

}

