abstract class Usecase<Params, Output> {
  Future<Output> call(Params params);
}
