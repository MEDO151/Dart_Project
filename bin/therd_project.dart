abstract class Task with Timestamped implements Comparable<Task> {
  String title;
  int priority;

  Task({required this.title, required this.priority});

  String describe();
  int getWeight();

  @override
  int compareTo(Task other) {
    return other.getWeight().compareTo(getWeight());
  }
}

class BugFix extends Task with Timestamped {
  int bugLevel;

  BugFix({
    required super.title,
    required super.priority,
    required this.bugLevel,
  });

  @override
  int getWeight() {
    return priority * bugLevel;
  }

  @override
  String describe() {
    return 'BugFix: $title, Priority: $priority, Bug Level: $bugLevel';
  }
}

class FeatureRequest extends Task with Timestamped {
  int estimatedDays;

  FeatureRequest({
    required super.title,
    required super.priority,
    required this.estimatedDays,
  });

  @override
  int getWeight() {
    return priority * estimatedDays;
  }

  @override
  String describe() {
    return 'FeatureRequest: $title, Priority: $priority, Est. Days: $estimatedDays';
  }
}

mixin Timestamped {
  DateTime createdAt = DateTime.now();

  void showTimestamp() {
    print("Created at: $createdAt");
  }
}

void main(List<String> args) {
  List<Task> tasks = [
    BugFix(title: 'Fix login crash', priority: 3, bugLevel: 5),
    FeatureRequest(title: 'Add dark mode', priority: 2, estimatedDays: 4),
    BugFix(title: 'Resolve payment issue', priority: 5, bugLevel: 2),
    FeatureRequest(
      title: 'Implement chat feature',
      priority: 4,
      estimatedDays: 7,
    ),
  ];

  print("--- Before Sorting ---");
  for (var task in tasks) {
    print('${task.describe()} | Weight: ${task.getWeight()}');
    task.showTimestamp();
    print('------------');
  }

  print('===============================================');
  tasks.sort();

  print('--- After Sorting ---');
  for (var task in tasks) {
    print('${task.describe()} | Weight: ${task.getWeight()}');
    task.showTimestamp();
    print('------------');
  }
}
