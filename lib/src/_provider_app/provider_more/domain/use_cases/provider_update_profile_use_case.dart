import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../../../core/core.dart';
import '../../../../common/domain/entity/users/provider_entity.dart';
import '../repository/provider_more_repository.dart';

@Injectable()
class ProviderUpdateProfileUseCase extends IUseCase<ProviderEntity, ProviderUpdateProfileParams> {
  final ProviderMoreRepository _repository;

  ProviderUpdateProfileUseCase(this._repository);
  @override
  Future<Either<Failure, ProviderEntity>> call(ProviderUpdateProfileParams params) async {
    return await _repository.updateUserData(params);
  }
}

class ProviderUpdateProfileParams extends Equatable {
  final AttachmentEntity? image;
  final String name;

  const ProviderUpdateProfileParams({required this.image, required this.name});

  Map<String, dynamic> get toMap {
    final MultipartFile? file = image?.path.toMultipartFile;
    return {if (file != null) 'avatar': file, 'name': name, "_method": "put"};
  }

  @override
  List<Object?> get props => [image, name];
}
