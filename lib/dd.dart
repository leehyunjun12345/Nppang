import 'package:flutter/material.dart';

class DdPage extends StatelessWidget {
  const DdPage({super.key});

  @override
  Widget build(BuildContext context) {
    final requests = [
      const SettlementRequestData(
        fromName: '영',
        fromColor: Color(0xFFE6A04C),
        toName: '나',
        toColor: Color(0xFFE17772),
        description: '이영희 ->\n나(김철수)',
        amount: '28,666원',
      ),
      const SettlementRequestData(
        fromName: '민',
        fromColor: Color(0xFF5C74E6),
        toName: '나',
        toColor: Color(0xFFE17772),
        description: '박민준 ->\n나(김철수)',
        amount: '28,666원',
      ),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 22, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SettlementTopBar(
            onInviteTap: () => showInviteCodeSheet(context),
          ),
          const SizedBox(height: 22),
          const Text(
            '정산하기',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: Color(0xFF666666),
            ),
          ),
          const SizedBox(height: 34),
          const BalanceStatusCard(),
          const SizedBox(height: 24),
          const Text(
            '정산 내역',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Color(0xFF7B7B7B),
            ),
          ),
          const SizedBox(height: 10),
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFFF9F7F7),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFFE3E1E1)),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x11000000),
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: List.generate(requests.length, (index) {
                return Column(
                  children: [
                    SettlementRequestTile(data: requests[index]),
                    if (index != requests.length - 1)
                      const Divider(
                        height: 1,
                        thickness: 1,
                        color: Color(0xFFE3E1E1),
                      ),
                  ],
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}

class SettlementTopBar extends StatelessWidget {
  final VoidCallback onInviteTap;

  const SettlementTopBar({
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

class BalanceStatusCard extends StatelessWidget {
  const BalanceStatusCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 18),
      decoration: BoxDecoration(
        color: const Color(0xFFF9F7F7),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE1DEDE)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 10,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '순잔액 현황',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Color(0xFF8C8C8C),
            ),
          ),
          SizedBox(height: 18),
          BalancePersonRow(
            name: '나(김철수)',
            circleText: '나',
            circleColor: Color(0xFFE17772),
            amount: '+493,223원',
            amountColor: Color(0xFF61A9D8),
          ),
          SizedBox(height: 18),
          BalancePersonRow(
            name: '이영희',
            circleText: '영',
            circleColor: Color(0xFFE6A04C),
            amount: '-493,223원',
            amountColor: Color(0xFFD64D45),
          ),
        ],
      ),
    );
  }
}

class BalancePersonRow extends StatelessWidget {
  final String name;
  final String circleText;
  final Color circleColor;
  final String amount;
  final Color amountColor;

  const BalancePersonRow({
    super.key,
    required this.name,
    required this.circleText,
    required this.circleColor,
    required this.amount,
    required this.amountColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 14,
          backgroundColor: circleColor,
          child: Text(
            circleText,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            name,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Color(0xFF6E6E6E),
            ),
          ),
        ),
        Text(
          amount,
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w800,
            color: amountColor,
          ),
        ),
      ],
    );
  }
}

class SettlementRequestTile extends StatelessWidget {
  final SettlementRequestData data;

  const SettlementRequestTile({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 16, 14, 16),
      child: Row(
        children: [
          CircleAvatar(
            radius: 14,
            backgroundColor: data.fromColor,
            child: Text(
              data.fromName,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 8),
          const Icon(
            Icons.arrow_forward_ios_rounded,
            size: 14,
            color: Color(0xFFB0B0B0),
          ),
          const SizedBox(width: 8),
          CircleAvatar(
            radius: 14,
            backgroundColor: data.toColor,
            child: Text(
              data.toName,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              data.description,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Color(0xFFA2A2A2),
                height: 1.2,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Text(
            data.amount,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: Color(0xFF111111),
            ),
          ),
          const SizedBox(width: 10),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF8ED3F2),
              foregroundColor: Colors.white,
              elevation: 2,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text(
              '요청보내기',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SettlementRequestData {
  final String fromName;
  final Color fromColor;
  final String toName;
  final Color toColor;
  final String description;
  final String amount;

  const SettlementRequestData({
    required this.fromName,
    required this.fromColor,
    required this.toName,
    required this.toColor,
    required this.description,
    required this.amount,
  });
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

void showInviteCodeSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: false,
    builder: (context) {
      return const InviteCodeBottomSheet();
    },
  );
}