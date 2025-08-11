import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:core/core.dart';
import '../bloc/user_list_bloc.dart';
import '../widgets/user_list_item.dart';

class UserListPage extends StatelessWidget {
  const UserListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => Modular.get<UserListBloc>()..add(UserListStarted()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Users'),
          actions: [
            Builder(
              builder: (context) => IconButton(
                icon: const Icon(Icons.refresh),
                onPressed: () {
                  BlocProvider.of<UserListBloc>(context).add(UserListRefreshed());
                },
              ),
            ),
          ],
        ),
        body: BlocBuilder<UserListBloc, UserListState>(
          builder: (context, state) {
            if (state is UserListLoading) {
              return const LoadingWidget(message: 'Loading users...');
            } else if (state is UserListError) {
              return Builder(
                builder: (context) => AppErrorWidget(
                  message: state.message,
                  onRetry: () {
                    BlocProvider.of<UserListBloc>(context).add(UserListRefreshed());
                  },
                ),
              );
            } else if (state is UserListLoaded) {
              if (state.users.isEmpty) {
                return const Center(
                  child: Text(
                    'No users found',
                    style: TextStyle(fontSize: 16),
                  ),
                );
              }
              return Builder(
                builder: (context) => RefreshIndicator(
                  onRefresh: () async {
                    BlocProvider.of<UserListBloc>(context).add(UserListRefreshed());
                  },
                child: ListView.builder(
                  itemCount: state.users.length,
                    itemBuilder: (context, index) {
                      return UserListItem(user: state.users[index]);
                    },
                  ),
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Modular.to.pushNamed('/counter/');
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}