import 'package:bloc/bloc.dart';
import 'package:my_ecommerce/features/home/server_manager/home_server_manager.dart';
import '../models/get_categories_response_model.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  HomeServerManager homeServerManager = HomeServerManager();

  void getCategories() async {
    emit(GetCategoriesLoading());
    try {
      GetCategoriesResponseModel x = await homeServerManager.getCategories();
      emit(GetCategoriesSuccess(getCategoriesResponseModel: x));
    } catch (e) {
      emit(GetCategoriesError(errorMsg: e.toString()));
    }
  }
}
