import 'package:flutter_riverpod/legacy.dart';

enum SortTipe { none, byNameAsc, byNameDesc }

final sortProvider = StateProvider<SortTipe>((ref) => SortTipe.none);
