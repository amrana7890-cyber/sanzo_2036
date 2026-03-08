import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/constants/app_constants.dart';
import '../../data/services/local_storage_service.dart';
import '../../data/models/user_model.dart';

class AuthController extends GetxController {
  static AuthController get to => Get.find();

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Rx<User?> firebaseUser = Rx<User?>(null);
  Rx<UserModel?> currentUser = Rx<UserModel?>(null);
  RxBool isLoading = false.obs;
  RxBool isOwner = false.obs;
  RxBool isProgrammer = false.obs;

  @override
  void onInit() {
    super.onInit();
    _auth.authStateChanges().listen(_onAuthStateChanged);
  }

  Future<void> _onAuthStateChanged(User? user) async {
    isLoading.value = true;
    if (user != null) {
      // التحقق من أن المستخدم هو Adham أو Ahmed Tarek فقط
      if (user.uid != AppConstants.ownerUid && user.uid != AppConstants.programmerUid) {
        // مستخدم غير مصرح به - تسجيل خروج تلقائي
        await _auth.signOut();
        Get.snackbar('رفض الوصول', 'ليس لديك صلاحية لدخول هذا النظام');
        isLoading.value = false;
        return;
      }

      firebaseUser.value = user;
      await _loadUserData(user.uid);
      
      // تحديد الصلاحية
      isOwner.value = (user.uid == AppConstants.ownerUid);
      isProgrammer.value = (user.uid == AppConstants.programmerUid);
      
      await LocalStorageService.saveUser(currentUser.value!);
    } else {
      firebaseUser.value = null;
      currentUser.value = null;
      isOwner.value = false;
      isProgrammer.value = false;
      await LocalStorageService.clearUser();
    }
    isLoading.value = false;
  }

  Future<void> _loadUserData(String uid) async {
    // محاولة من المحلي أولاً
    UserModel? localUser = await LocalStorageService.getUser();
    if (localUser != null && localUser.uid == uid) {
      currentUser.value = localUser;
    }

    // ثم من Firebase
    try {
      DocumentSnapshot doc = await _firestore.collection(AppConstants.usersCollection).doc(uid).get();
      if (doc.exists) {
        UserModel user = UserModel.fromMap(doc.data() as Map<String, dynamic>);
        currentUser.value = user;
        await LocalStorageService.saveUser(user);
      } else {
        // إذا لم يكن المستخدم موجودًا في Firestore، نقوم بإنشائه تلقائياً
        final newUser = UserModel(
          uid: uid,
          email: uid == AppConstants.ownerUid ? AppConstants.ownerEmail : AppConstants.programmerEmail,
          displayName: uid == AppConstants.ownerUid ? 'Adham' : 'Ahmed Tarek',
          roles: {
            'isOwner': uid == AppConstants.ownerUid,
            'isProgrammer': uid == AppConstants.programmerUid,
          },
          assignedBy: uid,
          createdAt: Timestamp.now(),
        );
        await _firestore.collection(AppConstants.usersCollection).doc(uid).set(newUser.toMap());
        currentUser.value = newUser;
        await LocalStorageService.saveUser(newUser);
      }
    } catch (e) {
      print('Error loading user: $e');
    }
  }

  Future<bool> signInWithEmail(String email, String password) async {
    try {
      isLoading.value = true;
      UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return true;
    } catch (e) {
      Get.snackbar('خطأ', e.toString());
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  void signOut() async {
    await _auth.signOut();
  }

  // منع إنشاء مستخدمين جدد (لأنه لا أحد مسموح له)
  Future<void> createUser(String email, String password, String role) async {
    Get.snackbar('غير مسموح', 'لا يمكن إضافة مستخدمين جدد');
  }
}
