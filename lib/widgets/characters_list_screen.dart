import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:rick_and_morty/blocs/character_event.dart';
import 'package:rick_and_morty/blocs/character_state.dart';
import 'package:rick_and_morty/generated/l10n.dart';
import 'package:rick_and_morty/theme/theme.dart';
import 'package:rick_and_morty/widgets/character_card_widget.dart';

import '../blocs/character_bloc.dart';

class CharactersListScreen extends StatefulWidget {
  const CharactersListScreen({super.key});

  @override
  State<CharactersListScreen> createState() => _CharactersListScreenState();
}

class _CharactersListScreenState extends State<CharactersListScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final bloc = context.read<CharactersBloc>();
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      bloc.loadNextPage();
    }
  }

  Future<void> _onRefresh() async {
    context.read<CharactersBloc>().add(RefreshCharacters());
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocBuilder<CharactersBloc, CharactersState>(
        builder: (context, state) {
          if (state is CharactersLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is CharactersError) {
            return SingleChildScrollView(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      child: Lottie.asset(
                        'assets/json/rick.json',
                        width: 300,
                        height: 300,
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      state.message,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 24,
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        backgroundColor: AppColors.darkColor,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () => context.read<CharactersBloc>().add(
                        const LoadCharacters(1),
                      ),
                      style: ButtonStyle(
                        backgroundColor: WidgetStateProperty.all(
                          AppColors.darkColor,
                        ),
                      ),
                      child: Text(
                        S.of(context).retry,
                        style: const TextStyle(color: AppColors.brightGreen),
                      ),
                    ),
                  ],
                ),
              ),
            );
          } else if (state is CharactersLoaded) {
            return RefreshIndicator(
              backgroundColor: AppColors.darkColor,
              color: AppColors.brightGreen,
              onRefresh: _onRefresh,
              child: ListView.builder(
                controller: _scrollController,
                itemCount: state.characters.length + (state.hasMore ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index < state.characters.length) {
                    return CharacterCardWidget(
                      character: state.characters[index],
                    );
                  } else {
                    return const Padding(
                      padding: EdgeInsets.symmetric(vertical: 24),
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }
                },
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}
