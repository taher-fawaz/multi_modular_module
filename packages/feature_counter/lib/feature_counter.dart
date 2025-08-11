library feature_counter;

// Domain
export 'src/domain/entities/counter.dart';
export 'src/domain/repositories/counter_repository.dart';
export 'src/domain/usecases/get_counter.dart';
export 'src/domain/usecases/increment_counter.dart';
export 'src/domain/usecases/decrement_counter.dart';

// Data
export 'src/data/repositories/counter_repository_impl.dart';
export 'src/data/datasources/counter_local_data_source.dart';

// Presentation
export 'src/presentation/bloc/counter_bloc.dart';
export 'src/presentation/pages/counter_page.dart';
export 'src/presentation/widgets/counter_display.dart';
export 'src/presentation/widgets/counter_controls.dart';

// Module
export 'src/counter_module.dart';
