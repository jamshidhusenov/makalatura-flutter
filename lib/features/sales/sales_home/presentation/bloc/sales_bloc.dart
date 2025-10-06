import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:makalatura/features/sales/sales_home/data/remote/models/cilient_model.dart';
import 'package:makalatura/features/sales/sales_home/domain/usecases/sales_usecase.dart';
import 'sales_event.dart';
import 'sales_state.dart';

class SalesBloc extends Bloc<SalesEvent, SalesState> {
  final SalesUseCase salesUseCase;

  SalesBloc({required this.salesUseCase}) : super(SalesInitial()) {
    on<GetSalesEvent>(_onGetSales);
    on<CreateSaleEvent>(_onCreateSale);
    on<UpdateSaleEvent>(_onUpdateSale);
    on<DeleteSaleEvent>(_onDeleteSale);
    on<GetUserTypesEvent>(_onGetUserTypes);
    on<SelectUserTypeEvent>(_onSelectUserType);
    on<GetSaleByIdEvent>(_onGetSaleById);
    on<GetClientsEvent>(_onGetClients);
    on<GetSaleProductEvent>(_onGetSaleProduct);
    on<CreateOrderItemEvent>(_onCreateOrderItem);
    on<CompleteSaleEvent>(_onCompleteSale);
  }

  Future<void> _onGetSales(
    GetSalesEvent event,
    Emitter<SalesState> emit,
  ) async {
    emit(SalesLoading());
    final result = await salesUseCase.getSales(status: event.status);
    result.fold(
      (failure) => emit(SalesError(failure.message)),
      (sales) => emit(SalesLoaded(sales)),
    );
  }

  Future<void> _onGetSaleProduct(
    GetSaleProductEvent event,
    Emitter<SalesState> emit,
  ) async {
    emit(SalesLoading());
    final result = await salesUseCase.getSaleProduct(
      event.uniqueCode,
      event.barcode,
    );
    result.fold(
      (failure) => emit(SalesError(failure.message)),
      (product) => emit(SaleProductState(product)),
    );
  }

  Future<void> _onCreateSale(
    CreateSaleEvent event,
    Emitter<SalesState> emit,
  ) async {
    emit(SalesLoading());
    final result = await salesUseCase.createSale(
      event.clientId,
      event.userTypeId,
    );
    result.fold(
      (failure) => emit(SalesError(failure.message)),
      (sale) => emit(SaleCreated(sale)),
    );
  }

  Future<void> _onUpdateSale(
    UpdateSaleEvent event,
    Emitter<SalesState> emit,
  ) async {
    emit(SalesLoading());
    final result = await salesUseCase.updateSale(event.sale);
    result.fold(
      (failure) => emit(SalesError(failure.message)),
      (sale) => emit(SaleUpdated(sale)),
    );
  }

  Future<void> _onDeleteSale(
    DeleteSaleEvent event,
    Emitter<SalesState> emit,
  ) async {
    emit(SalesLoading());
    final result = await salesUseCase.deleteSale(event.id);
    result.fold(
      (failure) => emit(SalesError(failure.message)),
      (success) => emit(SaleDeleted()),
    );
  }

  Future<void> _onGetSaleById(
    GetSaleByIdEvent event,
    Emitter<SalesState> emit,
  ) async {
    emit(SalesLoading());
    final result = await salesUseCase.getSaleById(event.id);
    result.fold(
      (failure) => emit(SalesError(failure.message)),
      (sale) => emit(SingleSaleLoaded(sale)),
    );
  }

  Future<void> _onGetUserTypes(
    GetUserTypesEvent event,
    Emitter<SalesState> emit,
  ) async {
    emit(SalesLoading());
    final result = await salesUseCase.getUserTypes();
    result.fold(
      (failure) => emit(SalesError(failure.message)),
      (userTypes) => emit(UserTypesLoaded(userTypes)),
    );
  }

  void _onSelectUserType(SelectUserTypeEvent event, Emitter<SalesState> emit) {
    try {
      emit(
        UserTypeSelected(
          selectedId: event.selectedId,
          selectedTitle: event.selectedTitle,
        ),
      );
    } catch (e) {
      emit(SalesError(e.toString()));
    }
  }

  Future<void> _onGetClients(
    GetClientsEvent event,
    Emitter<SalesState> emit,
  ) async {
    try {
      if (event.page == 1) {
        emit(SalesLoading());
      } else if (state is ClientsLoaded) {
        emit((state as ClientsLoaded).copyWith(isLoadingMore: true));
      }

      final result = await salesUseCase.getClients(
        phone: event.phone,
        page: event.page,
      );
      result.fold((failure) => emit(SalesError(failure.message)), (clients) {
        if (state is ClientsLoaded && event.page > 1) {
          final currentState = state as ClientsLoaded;
          List<Result> updatedResults = List.of(
            currentState.client.results ?? [],
          )..addAll(clients.results ?? []);

          emit(
            ClientsLoaded(
              clients.copyWith(results: updatedResults),
              isLoadingMore: false,
              currentPage: event.page,
            ),
          );
        } else {
          emit(ClientsLoaded(clients, isLoadingMore: false, currentPage: 1));
        }
      });
    } catch (e) {
      emit(SalesError(e.toString()));
    }
  }

  Future<void> _onCreateOrderItem(
    CreateOrderItemEvent event,
    Emitter<SalesState> emit,
  ) async {
    emit(SalesLoading());
    final result = await salesUseCase.createOrderItem(
      event.productId,
      event.storageItemId,
      event.quantity,
      event.orderId,
    );
    result.fold(
      (failure) => emit(SalesError(failure.message)),
      (success) => emit(CreateOrderItem()),
    );
  }

  Future<void> _onCompleteSale(
    CompleteSaleEvent event,
    Emitter<SalesState> emit,
  ) async {
    emit(SalesLoading());
    final result = await salesUseCase.completeSales(event.id);
    result.fold(
      (failure) => emit(SalesError(failure.message)),
      (sale) => emit(CompleteSaleState(sale)),
    );
  }
}
