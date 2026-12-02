import 'package:flutter/material.dart';

import '../models/todo.dart';
import '../widgets/add_todo_sheet.dart';
import '../widgets/empty_state.dart';
import '../widgets/todo_tile.dart';

class HomeScreen extends StatefulWidget {
  final ThemeMode themeMode;
  final VoidCallback onThemeToggle;

  const HomeScreen({
    super.key,
    required this.themeMode,
    required this.onThemeToggle,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Todo> _todos = [];

  Future<void> _addTodo(String title) async {
    final todo = Todo(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
    );

    setState(() {
      _todos.insert(0, todo);
    });
  }

  Future<void> _toggleTodo(Todo todo) async {
    final index = _todos.indexWhere(
          (item) => item.id == todo.id,
    );

    if (index == -1) {
      return;
    }

    final updatedTodo = todo.copyWith(
      isCompleted: !todo.isCompleted,
    );

    setState(() {
      _todos[index] = updatedTodo;
    });
  }

  Future<void> _deleteTodo(Todo todo) async {
    setState(() {
      _todos.removeWhere(
            (item) => item.id == todo.id,
      );
    });
  }

  void _showAddTodoSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) {
        return AddTodoSheet(
          onAdd: _addTodo,
        );
      },
    );
  }

  int get _completedCount {
    return _todos.where((todo) => todo.isCompleted).length;
  }

  double get _progress {
    if (_todos.isEmpty) {
      return 0;
    }

    return _completedCount / _todos.length;
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final width = mediaQuery.size.width;
    final height = mediaQuery.size.height;

    final horizontalPadding = width * 0.045;

    final appBarTitleSize = (width * 0.065).clamp(
      15.0,
      20.0,
    );

    final badgeHorizontalPadding = width * 0.03;
    final badgeVerticalPadding = width * 0.018;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'My Tasks',
          style: TextStyle(
            fontSize: appBarTitleSize,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
          ),
        ),

        actions: [
          if (_todos.isNotEmpty)
            Container(
              margin: EdgeInsets.only(
                right: width * 0.02,
              ),
              padding: EdgeInsets.symmetric(
                horizontal: badgeHorizontalPadding,
                vertical: badgeVerticalPadding,
              ),
              decoration: BoxDecoration(
                color: Theme.of(context)
                    .colorScheme
                    .primaryContainer,
                borderRadius: BorderRadius.circular(
                  width * 0.05,
                ),
              ),
              child: Text(
                '$_completedCount/${_todos.length}',
                style: TextStyle(
                  fontSize: (width * 0.035).clamp(
                    13.0,
                    16.0,
                  ),
                  color: Theme.of(context)
                      .colorScheme
                      .onPrimaryContainer,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),

          IconButton(
            onPressed: widget.onThemeToggle,
            tooltip: widget.themeMode == ThemeMode.light
                ? 'Dark mode'
                : 'Light mode',
            icon: AnimatedSwitcher(
              duration: Duration(
                milliseconds: (width * 0.6).clamp(
                  200.0,
                  300.0,
                ).round(),
              ),
              transitionBuilder: (child, animation) {
                return RotationTransition(
                  turns: animation,
                  child: FadeTransition(
                    opacity: animation,
                    child: child,
                  ),
                );
              },
              child: Icon(
                widget.themeMode == ThemeMode.light
                    ? Icons.dark_mode_rounded
                    : Icons.light_mode_rounded,
                key: ValueKey(widget.themeMode),
                size: (width * 0.06).clamp(
                  22.0,
                  28.0,
                ),
              ),
            ),
          ),

          SizedBox(
            width: width * 0.02,
          ),
        ],
      ),

      body: Column(
        children: [
          if (_todos.isNotEmpty)
            _buildProgressCard(
              width: width,
              height: height,
              horizontalPadding: horizontalPadding,
            ),

          Expanded(
            child: AnimatedSwitcher(
              duration: Duration(
                milliseconds: (width * 1.0).clamp(
                  300.0,
                  450.0,
                ).round(),
              ),
              switchInCurve: Curves.easeOut,
              switchOutCurve: Curves.easeIn,
              child: _todos.isEmpty
                  ? const EmptyState(
                key: ValueKey('empty'),
              )
                  : _buildTodoList(
                key: const ValueKey('list'),
                width: width,
                horizontalPadding: horizontalPadding,
              ),
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.blueGrey,
        onPressed: _showAddTodoSheet,
        icon: Icon(
          Icons.add_rounded,
          size: (width * 0.06).clamp(
            22.0,
            28.0,
          ),
        ),
        label: Text(
          'Add Task',
          style: TextStyle(
            fontSize: (width * 0.035).clamp(
              13.0,
              16.0,
            ),
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }

  Widget _buildProgressCard({
    required double width,
    required double height,
    required double horizontalPadding,
  }) {
    final colorScheme = Theme.of(context).colorScheme;

    final cardPadding = (width * 0.05).clamp(
      16.0,
      24.0,
    );

    final cardRadius = (width * 0.06).clamp(
      18.0,
      28.0,
    );

    final goalTitleSize = (width * 0.043).clamp(
      15.0,
      18.0,
    );

    final percentageSize = (width * 0.05).clamp(
      18.0,
      22.0,
    );

    final descriptionSize = (width * 0.033).clamp(
      12.0,
      15.0,
    );

    final bottomTextSize = (width * 0.03).clamp(
      11.0,
      13.0,
    );

    return Padding(
      padding: EdgeInsets.fromLTRB(
        horizontalPadding,
        height * 0.005,
        horizontalPadding,
        height * 0.018,
      ),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(cardPadding),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              colorScheme.primary,
              colorScheme.primary.withOpacity(0.75),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(
            cardRadius,
          ),
          boxShadow: [
            BoxShadow(
              color: colorScheme.primary.withOpacity(0.18),
              blurRadius: width * 0.05,
              offset: Offset(
                0,
                height * 0.01,
              ),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Today’s Goal',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: goalTitleSize,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),

                TweenAnimationBuilder<double>(
                  tween: Tween(
                    begin: 0,
                    end: _progress,
                  ),
                  duration: const Duration(
                    milliseconds: 600,
                  ),
                  curve: Curves.easeOutCubic,
                  builder: (
                      context,
                      value,
                      child,
                      ) {
                    return Text(
                      '${(value * 100).round()}%',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: percentageSize,
                        fontWeight: FontWeight.w800,
                      ),
                    );
                  },
                ),
              ],
            ),

            SizedBox(
              height: height * 0.008,
            ),

            Text(
              _completedCount == _todos.length
                  ? 'Great job! All tasks completed 🎉'
                  : 'Keep going, you’re doing great!',
              style: TextStyle(
                color: Colors.white.withOpacity(0.8),
                fontSize: descriptionSize,
              ),
            ),

            SizedBox(
              height: height * 0.022,
            ),

            ClipRRect(
              borderRadius: BorderRadius.circular(
                width * 0.025,
              ),
              child: TweenAnimationBuilder<double>(
                tween: Tween(
                  begin: 0,
                  end: _progress,
                ),
                duration: const Duration(
                  milliseconds: 700,
                ),
                curve: Curves.easeOutCubic,
                builder: (
                    context,
                    value,
                    child,
                    ) {
                  return LinearProgressIndicator(
                    value: value,
                    minHeight: (height * 0.011).clamp(
                      7.0,
                      10.0,
                    ),
                    backgroundColor:
                    Colors.white.withOpacity(0.22),
                    valueColor:
                    const AlwaysStoppedAnimation<Color>(
                      Colors.white,
                    ),
                  );
                },
              ),
            ),

            SizedBox(
              height: height * 0.012,
            ),

            Text(
              '$_completedCount of ${_todos.length} tasks completed',
              style: TextStyle(
                color: Colors.white.withOpacity(0.75),
                fontSize: bottomTextSize,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTodoList({
    required Key key,
    required double width,
    required double horizontalPadding,
  }) {
    final bottomPadding = (width * 0.25).clamp(
      80.0,
      120.0,
    );

    return ListView.builder(
      key: key,
      padding: EdgeInsets.fromLTRB(
        horizontalPadding,
        width * 0.01,
        horizontalPadding,
        bottomPadding,
      ),
      itemCount: _todos.length,
      itemBuilder: (context, index) {
        final todo = _todos[index];

        return TweenAnimationBuilder<double>(
          key: ValueKey(todo.id),
          tween: Tween(
            begin: 0,
            end: 1,
          ),
          duration: Duration(
            milliseconds: (300 + (index * 70))
                .clamp(300, 800),
          ),
          curve: Curves.easeOutCubic,
          builder: (
              context,
              value,
              child,
              ) {
            return Opacity(
              opacity: value,
              child: Transform.translate(
                offset: Offset(
                  0,
                  width * 0.05 * (1 - value),
                ),
                child: child,
              ),
            );
          },
          child: TodoTile(
            todo: todo,
            onToggle: () => _toggleTodo(todo),
            onDelete: () => _deleteTodo(todo),
          ),
        );
      },
    );
  }
}