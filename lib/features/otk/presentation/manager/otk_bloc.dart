import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:makalatura/core/services/logger_service.dart';
import 'package:makalatura/core/ui/dialog_utils.dart';
import 'package:makalatura/features/otk/data/models/from_model.dart';
import 'package:makalatura/features/otk/data/models/waste_paper_model.dart';
import 'package:makalatura/features/otk/data/models/cassa_model.dart';
import 'package:makalatura/features/otk/data/models/cassa_category_model.dart';
import 'package:makalatura/features/otk/data/models/waste_paper_full_model.dart';
import 'package:makalatura/features/otk/domain/use_cases/otk_use_case.dart';

part 'otk_event.dart';
part 'otk_state.dart';

/// A BLoC (Business Logic Component) for handling OTK waste paper operations.
///
/// This BLoC manages the state for waste paper data fetching operations.
/// It handles the [GetWastePaperListEvent] and emits appropriate states.
class OtkBloc extends Bloc<OtkEvent, OtkState> {
  final OtkUseCase _otkUseCase;

  OtkBloc({required OtkUseCase otkUseCase})
    : _otkUseCase = otkUseCase,
      super(OtkInitial()) {
    // Register event handlers
    on<GetWastePaperListEvent>(_onGetWastePaperList);
    on<CreateWastePaperEvent>(_onCreateWastePaper);
    on<UpdateWastePaperEvent>(_onUpdateWastePaper);
    on<GetCassaListEvent>(_onGetCassaList);
    on<CreateCassaEvent>(_onCreateCassa);
    on<GetCassaCategoryListEvent>(_onGetCassaCategoryList);
    on<GetWastePaperFullListEvent>(_onGetWastePaperFullList);
    on<GetFromModelListEvent>(_onGetFromModelList);
  }

  Future<void> _onGetFromModelList(
    GetFromModelListEvent event,
    Emitter<OtkState> emit,
  ) async {
    try {
      LoggerService.i('Fetching from model list');

      final result = await _otkUseCase.getFromModelList();

      result.fold(
        (failure) {
          LoggerService.e('From model list fetch failed: ${failure.message}');
        },
        (fromModelList) {
          LoggerService.i(
            'From model list fetched successfully: ${fromModelList.length} items',
          );
          event.onSuccess?.call(fromModelList);
        },
      );
    } catch (e, stackTrace) {
      LoggerService.e(
        'Exception during from model list fetch: $e\n$stackTrace',
      );
    }
  }

  Future<void> _onGetWastePaperList(
    GetWastePaperListEvent event,
    Emitter<OtkState> emit,
  ) async {
    emit(OtkLoading());
    try {
      LoggerService.i('Fetching waste paper list');

      final result = await _otkUseCase.getWastePaperList();

      result.fold(
        (failure) {
          LoggerService.e('Waste paper list fetch failed: ${failure.message}');
          emit(OtkFailure(failure.message));
        },
        (wastePaperList) {
          LoggerService.i(
            'Waste paper list fetched successfully: ${wastePaperList.results.length} items',
          );
          emit(OtkWastePaperListSuccess(wastePaperList: wastePaperList));
        },
      );
    } catch (e, stackTrace) {
      LoggerService.e(
        'Exception during waste paper list fetch: $e\n$stackTrace',
      );
      emit(OtkFailure(e.toString()));
    }
  }

  Future<void> _onCreateWastePaper(
    CreateWastePaperEvent event,
    Emitter<OtkState> emit,
  ) async {
    try {
      DialogUtils.showLoading();
      LoggerService.i('Creating waste paper');

      final result = await _otkUseCase.createWastePaper(
        carNumber: event.carNumber,
        driverName: event.driverName,
        weightIn: event.weightIn,
      );

      result.fold(
        (failure) {
          DialogUtils.dismissLoading();
          LoggerService.e('Waste paper creation failed: ${failure.message}');
          DialogUtils.showErrorToast(failure.message);
        },
        (success) {
          DialogUtils.dismissLoading();
          DialogUtils.showSuccessToast('Waste paper created successfully');
          emit(const OtkWastePaperCreateSuccess());
          event.onSuccess?.call();
        },
      );
    } catch (e, stackTrace) {
      DialogUtils.dismissLoading();
      LoggerService.e('Exception during waste paper creation: $e\n$stackTrace');
      DialogUtils.showErrorToast(e.toString());
    }
  }

  Future<void> _onUpdateWastePaper(
    UpdateWastePaperEvent event,
    Emitter<OtkState> emit,
  ) async {
    try {
      DialogUtils.showLoading();
      LoggerService.i('Updating waste paper');

      final result = await _otkUseCase.updateWastePaper(
        id: event.id,
        weightOut: event.weightOut,
        discountPercent: event.discountPercent,
        discountWeight: event.discountWeight,
        pricePerKg: event.pricePerKg,
        paymentType: event.paymentType,
        comment: event.comment,
        isPaid: event.isPaid,
      );

      result.fold(
        (failure) {
          DialogUtils.dismissLoading();
          LoggerService.e('Waste paper update failed: ${failure.message}');
          DialogUtils.showErrorToast(failure.message);
        },
        (success) {
          DialogUtils.dismissLoading();
          DialogUtils.showSuccessToast('Waste paper updated successfully');
          event.onSuccess?.call();
        },
      );
    } catch (e, stackTrace) {
      DialogUtils.dismissLoading();
      LoggerService.e('Exception during waste paper update: $e\n$stackTrace');
      DialogUtils.showErrorToast(e.toString());
    }
  }

  Future<void> _onGetCassaList(
    GetCassaListEvent event,
    Emitter<OtkState> emit,
  ) async {
    emit(OtkLoading());
    try {
      LoggerService.i('Fetching cassa list');

      final result = await _otkUseCase.getCassaList();

      result.fold(
        (failure) {
          LoggerService.e('Cassa list fetch failed: ${failure.message}');
          emit(OtkFailure(failure.message));
        },
        (cassaList) {
          LoggerService.i(
            'Cassa list fetched successfully: ${cassaList.length} items',
          );
          emit(OtkCassaListSuccess(cassaList: cassaList));
        },
      );
    } catch (e, stackTrace) {
      LoggerService.e('Exception during cassa list fetch: $e\n$stackTrace');
      emit(OtkFailure(e.toString()));
    }
  }

  Future<void> _onCreateCassa(
    CreateCassaEvent event,
    Emitter<OtkState> emit,
  ) async {
    try {
      DialogUtils.showLoading();
      LoggerService.i('Creating cassa');

      final result = await _otkUseCase.createCassa(
        cashType: event.cashType,
        amount: event.amount,
        category: event.category,
        comment: event.comment,
      );

      result.fold(
        (failure) {
          DialogUtils.dismissLoading();
          LoggerService.e('Cassa creation failed: ${failure.message}');
          DialogUtils.showErrorToast(failure.message);
        },
        (success) {
          DialogUtils.dismissLoading();
          DialogUtils.showSuccessToast('Cassa created successfully');
          emit(const OtkCassaCreateSuccess());
          event.onSuccess?.call();
        },
      );
    } catch (e, stackTrace) {
      DialogUtils.dismissLoading();
      LoggerService.e('Exception during cassa creation: $e\n$stackTrace');
      DialogUtils.showErrorToast(e.toString());
    }
  }

  Future<void> _onGetCassaCategoryList(
    GetCassaCategoryListEvent event,
    Emitter<OtkState> emit,
  ) async {
    try {
      LoggerService.i('Fetching cassa category list');

      final result = await _otkUseCase.getCassaCategoryList();

      result.fold(
        (failure) {
          LoggerService.e(
            'Cassa category list fetch failed: ${failure.message}',
          );
          emit(OtkFailure(failure.message));
        },
        (categoryList) {
          LoggerService.i(
            'Cassa category list fetched successfully: ${categoryList.length} items',
          );
          emit(OtkCassaCategoryListSuccess(categoryList: categoryList));
        },
      );
    } catch (e, stackTrace) {
      LoggerService.e(
        'Exception during cassa category list fetch: $e\n$stackTrace',
      );
      emit(OtkFailure(e.toString()));
    }
  }

  Future<void> _onGetWastePaperFullList(
    GetWastePaperFullListEvent event,
    Emitter<OtkState> emit,
  ) async {
    try {
      final currentState = state;
      
      // Only show loading for initial page load
      if (event.page == 1) {
        emit(OtkLoading());
      } else if (currentState is OtkWastePaperFullListSuccess) {
        // Show loading more indicator for subsequent pages
        emit(currentState.copyWith(isLoadingMore: true));
      }

      LoggerService.i('Fetching waste paper full list - Page: ${event.page}, Limit: ${event.limit}');

      final result = await _otkUseCase.getWastePaperFullList(
        page: event.page,
        limit: event.limit,
      );

      result.fold(
        (failure) {
          LoggerService.e('Waste paper full list fetch failed: ${failure.message}');
          if (currentState is OtkWastePaperFullListSuccess && event.page > 1) {
            // If pagination fails, keep current data but stop loading
            emit(currentState.copyWith(isLoadingMore: false));
          } else {
            emit(OtkFailure(failure.message));
          }
        },
        (wastePaperFullResponse) {
          LoggerService.i(
            'Waste paper full list fetched successfully: ${wastePaperFullResponse.results.length} items on page ${wastePaperFullResponse.page}/${wastePaperFullResponse.totalPages}',
          );

          if (event.page == 1) {
            // First page - replace data
            emit(
              OtkWastePaperFullListSuccess(
                wastePaperFullList: wastePaperFullResponse,
                isLoadingMore: false,
                hasMoreData: wastePaperFullResponse.page < wastePaperFullResponse.totalPages,
              ),
            );
          } else if (currentState is OtkWastePaperFullListSuccess) {
            // Subsequent pages - append data
            final currentResults = currentState.wastePaperFullList.results;
            final newResults = [...currentResults, ...wastePaperFullResponse.results];
            
            final updatedResponse = WastePaperFullResponseModel(
              page: wastePaperFullResponse.page,
              count: wastePaperFullResponse.count,
              totalPages: wastePaperFullResponse.totalPages,
              next: wastePaperFullResponse.next,
              previous: wastePaperFullResponse.previous,
              results: newResults,
            );

            emit(
              OtkWastePaperFullListSuccess(
                wastePaperFullList: updatedResponse,
                isLoadingMore: false,
                hasMoreData: wastePaperFullResponse.page < wastePaperFullResponse.totalPages,
              ),
            );
          }
        },
      );
    } catch (e, stackTrace) {
      LoggerService.e(
        'Exception during waste paper full list fetch: $e\n$stackTrace',
      );
      
      final currentState = state;
      if (currentState is OtkWastePaperFullListSuccess && event.page > 1) {
        // If pagination fails, keep current data but stop loading
        emit(currentState.copyWith(isLoadingMore: false));
      } else {
        emit(OtkFailure(e.toString()));
      }
    }
  }
}
