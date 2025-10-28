import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/repo.dart';
import 'states.dart';

class ProfileCubit extends Cubit<ProfileState>{
  final ProfileRepository _repository;

  ProfileCubit(this._repository) : super(ProfileInitial());

  Future<void> loadProfile(String url) async{
    emit(ProfileLoading());
    try{
      final profile = await _repository.getProfile(url);
      emit(ProfileLoaded(profile));
    }catch(e){
      emit(ProfileError("Filed to load profile"));
      print (e);
    }
  }

}