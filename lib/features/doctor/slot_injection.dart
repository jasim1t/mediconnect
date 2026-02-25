import 'package:cloud_firestore/cloud_firestore.dart';

import 'data/datasources/slot_remote_data_source.dart';
import 'data/repositories/slot_repository_impl.dart';
import 'domain/usecases/add_slot_usecase.dart';
import 'domain/usecases/delete_slot_usecase.dart';
import 'domain/usecases/get_slots_usecase.dart';
import 'presentation/bloc/slot_bloc.dart';

SlotBloc createSlotBloc() {
  final SlotRemoteDataSource remoteDataSource = SlotRemoteDataSourceImpl(
    firestore: FirebaseFirestore.instance,
  );
  final SlotRepositoryImpl repository = SlotRepositoryImpl(remoteDataSource);

  return SlotBloc(
    getSlotsUseCase: GetSlotsUseCase(repository),
    addSlotUseCase: AddSlotUseCase(repository),
    deleteSlotUseCase: DeleteSlotUseCase(repository),
  );
}
