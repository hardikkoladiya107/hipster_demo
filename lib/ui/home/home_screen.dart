import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:hipster_demo/ui/home/user/home_cubit.dart';
import 'package:hipster_demo/ui/home/user/home_state.dart';
import '../video_call/video_call_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeCubit, HomeState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Team Members'),
            actions: [
              IconButton(icon: const Icon(Icons.logout), onPressed: () {}),
            ],
          ),
          body: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: state.userList.length,
            itemBuilder: (context, index) {
              final user = state.userList[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: CircleAvatar(
                    radius: 25,
                    backgroundImage: CachedNetworkImageProvider(user.avatar),
                  ),
                  title: Text(
                    '${user.firstName} ${user.lastName}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(user.email),
                  trailing: IconButton(
                    icon: const Icon(
                      Icons.video_call,
                      color: Colors.deepPurple,
                    ),
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => VideoCallScreen(
                            meetingId: 'meeting-${user.id}',
                            remoteUserName: user.firstName,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const VideoCallScreen(
                    meetingId: 'general-meeting',
                    remoteUserName: 'Team',
                  ),
                ),
              );
            },
            icon: const Icon(Icons.video_call),
            label: const Text('Join General Meeting'),
            backgroundColor: Colors.deepPurple,
            foregroundColor: Colors.white,
          ),
        );
      },
      listener: (context, state) {},
    );
  }
}
