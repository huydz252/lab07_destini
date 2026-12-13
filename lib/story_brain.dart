import 'story.dart';

class StoryBrain {
  final List<Story> _storyData = const [
    Story(
      storyTitle:
          'Xe của bạn hỏng trên con đường xuyên rừng. Trời sắp tối. Một người lạ dừng xe và ngỏ ý giúp đỡ. Bạn sẽ làm gì?',
      choice1: 'Lên xe và nhờ đưa về thị trấn',
      choice2: 'Cảm ơn và ở lại chờ cứu hộ',
      nextStory1: 2,
      nextStory2: 1,
    ),
    Story(
      storyTitle:
          'Điện thoại hết pin. Bạn nhìn thấy ánh đèn của một căn nhà cách đó không xa. Người lạ vẫn đang chờ câu trả lời.',
      choice1: 'Đổi ý và lên xe',
      choice2: 'Đi bộ đến căn nhà có ánh đèn',
      nextStory1: 2,
      nextStory2: 3,
    ),
    Story(
      storyTitle:
          'Trên xe, bạn nghe thông báo cây cầu phía trước bị hỏng. Người lái đề nghị đi đường tắt qua rừng.',
      choice1: 'Nhờ quay về trạm xăng vừa đi qua',
      choice2: 'Đồng ý đi đường tắt',
      nextStory1: 4,
      nextStory2: 5,
    ),
    Story(
      storyTitle:
          'Căn nhà là trạm kiểm lâm. Bạn được sạc điện thoại và gọi cứu hộ. Chuyến đi kết thúc an toàn!',
      choice1: 'Bắt đầu lại',
    ),
    Story(
      storyTitle:
          'Tại trạm xăng, bạn gọi được xe cứu hộ. Người lạ chúc bạn may mắn rồi tiếp tục hành trình. Bạn đã về nhà an toàn!',
      choice1: 'Bắt đầu lại',
    ),
    Story(
      storyTitle:
          'Đường tắt dẫn đến một khu cắm trại. Bạn gặp nhóm du khách có dụng cụ sửa xe. Một sự cố đã trở thành cuộc phiêu lưu đáng nhớ!',
      choice1: 'Bắt đầu lại',
    ),
  ];
  int _index = 0;
  int get index => _index;
  Story get current => _storyData[_index];
  void nextStory(int choice) {
    if (choice != 1 && choice != 2) throw ArgumentError.value(choice, 'choice');
    if (current.isEnding) {
      if (choice == 1) reset();
      return;
    }
    final next = choice == 1 ? current.nextStory1 : current.nextStory2;
    if (next != null) _index = next;
  }

  void reset() => _index = 0;
}
