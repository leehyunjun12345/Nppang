import 'package:flutter/material.dart';

class SpendingPage extends StatelessWidget {
  const SpendingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = List.generate(
      5,
          (index) => const SpendingItemData(
        title: '마트 장보기',
        dateText: '2026-03-15',
        payerText: '나(김철수) 결제',
        myShare: '12,500원',
        totalAmount: '37,500원',
        memberCountText: '3명 분담',
      ),
    );

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 22, 24, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SpendingTopBar(
                onInviteTap: () => _showInviteCodeSheet(context),
              ),
              const SizedBox(height: 18),
              const Text(
                '지출 내역',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF5F6368),
                ),
              ),
              const SizedBox(height: 32),
              Container(
                width: 128,
                height: 36,
                decoration: BoxDecoration(
                  color: const Color(0xFF9BD9F7),
                  borderRadius: BorderRadius.circular(6),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x14000000),
                      blurRadius: 3,
                      offset: Offset(0, 1),
                    ),
                  ],
                ),
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: const Row(
                  children: [
                    Expanded(
                      child: Text(
                        '2026년 3월',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: Colors.white,
                      size: 20,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.zero,
            itemCount: items.length,
            separatorBuilder: (context, index) {
              return const Divider(
                height: 1,
                thickness: 1,
                color: Color(0xFFE3E3E3),
              );
            },
            itemBuilder: (context, index) {
              return SpendingListItem(data: items[index]);
            },
          ),
        ),
      ],
    );
  }

  void _showInviteCodeSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: false,
      builder: (context) {
        return const InviteCodeBottomSheet();
      },
    );
  }
}

class SpendingTopBar extends StatelessWidget {
  final VoidCallback onInviteTap;

  const SpendingTopBar({
    super.key,
    required this.onInviteTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Spacer(),
        InkWell(
          onTap: onInviteTap,
          borderRadius: BorderRadius.circular(6),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF8ED3F2),
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Text(
              '초대하기',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        const Icon(
          Icons.notifications_none_rounded,
          size: 22,
          color: Color(0xFF666666),
        ),
      ],
    );
  }
}

class InviteCodeBottomSheet extends StatelessWidget {
  const InviteCodeBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    const codeChars = ['A', 'B', '7', 'K', '2', 'X'];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 26),
      decoration: const BoxDecoration(
        color: Color(0xFFFDFDFD),
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 48,
              height: 5,
              decoration: BoxDecoration(
                color: const Color(0xFFD8D8D8),
                borderRadius: BorderRadius.circular(999),
              ),
            ),
            const SizedBox(height: 34),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '초대 코드 공유',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF111111),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '아래 코드를 룸메이트에게 공유하세요. 24시간 후 만료됩니다.',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF666666),
                ),
              ),
            ),
            const SizedBox(height: 28),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(codeChars.length, (index) {
                return Padding(
                  padding: EdgeInsets.only(right: index == codeChars.length - 1 ? 0 : 6),
                  child: InviteCodeBox(text: codeChars[index]),
                );
              }),
            ),
            const SizedBox(height: 26),
            const Text(
              '만료: 2026.09.09 15:30',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: Color(0xFFB0B0B0),
              ),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  gradient: const LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      Color(0xFF7DC7E8),
                      Color(0xFFA8E2B0),
                    ],
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x22000000),
                      blurRadius: 8,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    '코드 복사하기',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class InviteCodeBox extends StatelessWidget {
  final String text;

  const InviteCodeBox({
    super.key,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 58,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: const Color(0xFFEFF8FD),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: const Color(0xFF65B8E1),
        ),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.w500,
          color: Color(0xFF66B5E0),
        ),
      ),
    );
  }
}

class SpendingListItem extends StatelessWidget {
  final SpendingItemData data;

  const SpendingListItem({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(32, 20, 32, 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF111111),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      data.dateText,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFFA1A1A1),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        data.payerText,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFFA1A1A1),
                          fontWeight: FontWeight.w500,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  '내 분담: ${data.myShare}',
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF7CCAF2),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                data.totalAmount,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF111111),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                data.memberCountText,
                style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xFF9F9F9F),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class SpendingItemData {
  final String title;
  final String dateText;
  final String payerText;
  final String myShare;
  final String totalAmount;
  final String memberCountText;

  const SpendingItemData({
    required this.title,
    required this.dateText,
    required this.payerText,
    required this.myShare,
    required this.totalAmount,
    required this.memberCountText,
  });
}