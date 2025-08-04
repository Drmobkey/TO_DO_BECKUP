import 'package:flutter/material.dart';
import '../models/todo.dart';
import '../widgets/todo_card.dart';
import '../widgets/empty_state.dart';
import '../widgets/stats_card.dart';

class TodoListScreen extends StatefulWidget {
  const TodoListScreen({super.key});

  @override
  State<TodoListScreen> createState() => _TodoListScreenState();
}

class _TodoListScreenState extends State<TodoListScreen> {
  List<Todo> todos = [];
  String selectedFilter = 'All';

  @override
  void initState() {
    super.initState();
    _loadSampleData();
  }

  void _loadSampleData() {
    todos = [
      Todo(
        id: '1',
        title: 'Belajar Flutter',
        description: 'Menyelesaikan tutorial Flutter dasar',
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
        priority: 'High',
      ),
      Todo(
        id: '2',
        title: 'Olahraga Pagi',
        description: 'Jogging selama 30 menit di taman',
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
        priority: 'Medium',
        isCompleted: true,
      ),
    ];
  }

  void _addTodo(Todo todo) {
    setState(() {
      todos.add(todo);
    });
  }

  void _toggleTodo(String id) {
    setState(() {
      final index = todos.indexWhere((todo) => todo.id == id);
      if (index != -1) {
        todos[index] = todos[index].copyWith(
          isCompleted: !todos[index].isCompleted,
        );
      }
    });
  }

  void _deleteTodo(String id) {
    setState(() {
      todos.removeWhere((todo) => todo.id == id);
    });
  }

  List<Todo> get filteredTodos {
    switch (selectedFilter) {
      case 'Active':
        return todos.where((todo) => !todo.isCompleted).toList();
      case 'Completed':
        return todos.where((todo) => todo.isCompleted).toList();
      default:
        return todos;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'My Tasks',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        backgroundColor: Colors.transparent,
        foregroundColor: Theme.of(context).colorScheme.onSurface,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: constraints.maxWidth > 600 ? 32 : 16,
              vertical: 16,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Stats Cards
                StatsCard(todos: todos),
                const SizedBox(height: 24),
                
                // Filter Chips
                _buildFilterChips(),
                const SizedBox(height: 16),
                
                // Todo List
                filteredTodos.isEmpty
                    ? const EmptyState()
                    : _buildTodoList(constraints),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final result = await Navigator.pushNamed(context, '/add-todo');
          if (result != null && result is Todo) {
            _addTodo(result);
          }
        },
        icon: const Icon(Icons.add),
        label: const Text('Add Task'),
      ),
    );
  }

  Widget _buildFilterChips() {
    final filters = ['All', 'Active', 'Completed'];
    
    return Wrap(
      spacing: 8,
      children: filters.map((filter) {
        final isSelected = selectedFilter == filter;
        return FilterChip(
          label: Text(filter),
          selected: isSelected,
          onSelected: (selected) {
            setState(() {
              selectedFilter = filter;
            });
          },
          backgroundColor: Colors.white,
          selectedColor: Theme.of(context).colorScheme.primaryContainer,
        );
      }).toList(),
    );
  }

  Widget _buildTodoList(BoxConstraints constraints) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: filteredTodos.length,
      itemBuilder: (context, index) {
        final todo = filteredTodos[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: TodoCard(
            todo: todo,
            onToggle: () => _toggleTodo(todo.id),
            onDelete: () => _deleteTodo(todo.id),
          ),
        );
      },
    );
  }
}