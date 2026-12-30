import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/app_theme.dart';
import 'injection_container.dart' as di;
import 'presentation/bloc/post_bloc.dart';
import 'presentation/pages/post_list_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const CloudFeedApp());
}

class CloudFeedApp extends StatelessWidget {
  const CloudFeedApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider(create: (_) => di.sl<PostBloc>())],
      child: MaterialApp(
        title: 'Cloud Feed',
        theme: AppTheme.lightTheme,
        debugShowCheckedModeBanner: false,
        darkTheme: AppTheme.darkTheme,
        themeMode:
            ThemeMode.system, // Dynamically switches based on system settings
        home: const PostListPage(),
      ),
    );
  }
}
