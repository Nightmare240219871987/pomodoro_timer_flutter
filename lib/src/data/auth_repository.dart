abstract class AuthRepository {
  Future<void> loginWithEmailAndPassword(String email, String password);
}
