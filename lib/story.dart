class Story {
  final String storyTitle;
  final String choice1;
  final String choice2;
  final int? nextStory1;
  final int? nextStory2;
  const Story({
    required this.storyTitle,
    required this.choice1,
    this.choice2 = '',
    this.nextStory1,
    this.nextStory2,
  });
  bool get isEnding => nextStory1 == null && nextStory2 == null;
}
