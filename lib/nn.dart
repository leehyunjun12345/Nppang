import 'package:abcd/pp.dart';
import 'package:flutter/material.dart';
import 'Spending.dart';
import 'dd.dart';
import 'pp.dart';

class NnPage extends StatefulWidget {
  const NnPage({super.key});

  @override
  State<NnPage> createState() => _NnPageState();
}

class _NnPageState extends State<NnPage> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      const DashboardPage(),
      const SpendingPage(),
      const DdPage(),
      const PpPage(),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF3F7FA),
      body: SafeArea(
        child: IndexedStack(
          index: currentIndex,
          children: pages,
        ),
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final expenseItems = List.generate(
      5,
          (index) => const ExpenseHistoryItem(
        title: '마트 장보기',
        subtitle: '2026-03-15 나(김철수) 결제',
        amount: '37,500원',
      ),
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DashboardTopBar(
            onInviteTap: () => showInviteCodeSheet(context),
          ),
          const SizedBox(height: 18),
          const BalanceCard(),
          const SizedBox(height: 14),
          Row(
            children: const [
              Expanded(
                child: SummaryCard(
                  title: '내 분담금',
                  value: '9,999원',
                  subtitle: '이번 달',
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: SummaryCard(
                  title: '받을 돈',
                  value: '9,999원',
                  subtitle: '미정산',
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: const [
              Expanded(
                child: SummaryCard(
                  title: '보낸 돈',
                  value: '0원',
                  subtitle: '미정산',
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: SummaryCard(
                  title: '멤버',
                  value: '3명',
                  subtitle: '철수 영희 민준',
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const SectionLabel(text: '카테고리별 지출'),
          const SizedBox(height: 8),
          const CategoryChartCard(),
          const SizedBox(height: 14),
          const SectionLabel(text: '월별 지출 추이'),
          const SizedBox(height: 8),
          const MonthlyChartCard(),
          const SizedBox(height: 14),
          const SectionLabel(text: '최근 지출'),
          const SizedBox(height: 8),
          RecentExpenseCard(items: expenseItems),
        ],
      ),
    );
  }
}

class DashboardTopBar extends StatelessWidget {
  final VoidCallback onInviteTap;

  const DashboardTopBar({
    super.key,
    required this.onInviteTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Text(
          '대시보드',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: Color(0xFF6C727A),
          ),
        ),
        const Spacer(),
        InkWell(
          onTap: onInviteTap,
          borderRadius: BorderRadius.circular(5),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: const Color(0xFF94D5F2),
              borderRadius: BorderRadius.circular(5),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x14000000),
                  blurRadius: 4,
                  offset: Offset(0, 1),
                ),
              ],
            ),
            child: const Text(
              '초대하기',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        const Icon(
          Icons.notifications_none_rounded,
          size: 21,
          color: Color(0xFF777777),
        ),
      ],
    );
  }
}

class BalanceCard extends StatelessWidget {
  const BalanceCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            Color(0xFF7FC4E6),
            Color(0xFFA8DDB7),
          ],
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '우리집',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 28),
          Text(
            '999,999원',
            style: TextStyle(
              fontSize: 28,
              height: 1,
              fontWeight: FontWeight.w900,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 14),
          Text(
            '이번달 총 지출',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }
}

class SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;

  const SummaryCard({
    super.key,
    required this.title,
    required this.value,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 112,
      padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF9F9F9),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE1E1E1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: Color(0xFFA0A4AA),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: Color(0xFF1D1D1D),
            ),
          ),
          const Spacer(),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w600,
              color: Color(0xFF9FA4AA),
            ),
          ),
        ],
      ),
    );
  }
}

class SectionLabel extends StatelessWidget {
  final String text;

  const SectionLabel({
    super.key,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.w700,
        color: Color(0xFF7C8187),
      ),
    );
  }
}

class CategoryChartCard extends StatelessWidget {
  const CategoryChartCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF9F9F9),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE1E1E1)),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 92,
            height: 92,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 76,
                  height: 76,
                  child: CircularProgressIndicator(
                    value: 1,
                    strokeWidth: 9,
                    backgroundColor: Colors.transparent,
                    valueColor: const AlwaysStoppedAnimation(Color(0xFFEAEAEA)),
                  ),
                ),
                SizedBox(
                  width: 120,
                  height: 120,
                  child: CustomPaint(
                    painter: DonutPainter(),
                  ),
                ),
                const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '128K',
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF222222),
                      ),
                    ),
                    Text(
                      '원',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFA0A0A0),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CategoryLegendRow(
                  color: Color(0xFFB16EF1),
                  label: '식비',
                  percent: '38%',
                ),
                SizedBox(height: 8),
                CategoryLegendRow(
                  color: Color(0xFF8DDB77),
                  label: '공과금',
                  percent: '33%',
                ),
                SizedBox(height: 8),
                CategoryLegendRow(
                  color: Color(0xFF6FC8E8),
                  label: '생활용품',
                  percent: '29%',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CategoryLegendRow extends StatelessWidget {
  final Color color;
  final String label;
  final String percent;

  const CategoryLegendRow({
    super.key,
    required this.color,
    required this.label,
    required this.percent,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 9,
          height: 9,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: Color(0xFF777777),
            ),
          ),
        ),
        Text(
          percent,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: Color(0xFF333333),
          ),
        ),
      ],
    );
  }
}

class MonthlyChartCard extends StatelessWidget {
  const MonthlyChartCard({super.key});

  @override
  Widget build(BuildContext context) {
    const bars = [40.0, 58.0, 26.0, 40.0, 58.0, 22.0];
    const labels = ['11월', '12월', '1월', '2월', '3월', '4월'];

    return Container(
      height: 140,
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF9F9F9),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE1E1E1)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(labels.length, (index) {
          return Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  width: 22,
                  height: bars[index],
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(2),
                    gradient: const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0xFF7EC6E8),
                        Color(0xFFA7E0AF),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  labels[index],
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF8F8F8F),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}

class RecentExpenseCard extends StatelessWidget {
  final List<ExpenseHistoryItem> items;

  const RecentExpenseCard({
    super.key,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF9F9F9),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE1E1E1)),
      ),
      child: Column(
        children: List.generate(items.length, (index) {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 12, 10, 12),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            items[index].title,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF1F1F1F),
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            items[index].subtitle,
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFFAAAAAA),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      items[index].amount,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF1F1F1F),
                      ),
                    ),
                  ],
                ),
              ),
              if (index != items.length - 1)
                const Divider(
                  height: 1,
                  thickness: 1,
                  color: Color(0xFFE2E2E2),
                ),
            ],
          );
        }),
      ),
    );
  }
}

class ExpenseHistoryItem {
  final String title;
  final String subtitle;
  final String amount;

  const ExpenseHistoryItem({
    required this.title,
    required this.subtitle,
    required this.amount,
  });
}

class DonutPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const strokeWidth = 9.0;
    final rect = Offset.zero & size;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.butt;

    double startAngle = -1.5708;

    final segments = [
      const _DonutSegment(Color(0xFFB16EF1), 0.38),
      const _DonutSegment(Color(0xFF8DDB77), 0.33),
      const _DonutSegment(Color(0xFF6FC8E8), 0.29),
    ];

    for (final segment in segments) {
      final sweep = 6.28318 * segment.value;
      paint.color = segment.color;
      canvas.drawArc(
        rect.deflate(strokeWidth / 2),
        startAngle,
        sweep,
        false,
        paint,
      );
      startAngle += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}

class _DonutSegment {
  final Color color;
  final double value;

  const _DonutSegment(this.color, this.value);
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

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const selectedColor = Color(0xFF62C1EA);
    const unselectedColor = Color(0xFFAAAAAA);

    final items = <_BottomItemData>[
      const _BottomItemData(Icons.grid_view_rounded, '대시보드'),
      const _BottomItemData(Icons.attach_money_rounded, '지출'),
      const _BottomItemData(Icons.calculate_outlined, '정산'),
      const _BottomItemData(Icons.edit_outlined, '가계부'),
    ];

    return Container(
      height: 78,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(
            color: Color(0xFFE3E7EA),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: List.generate(items.length, (index) {
          final selected = currentIndex == index;
          final item = items[index];

          return Expanded(
            child: InkWell(
              onTap: () => onTap(index),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    item.icon,
                    size: 24,
                    color: selected ? selectedColor : unselectedColor,
                  ),
                  const SizedBox(height: 5),
                  Text(
                    item.label,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: selected ? selectedColor : unselectedColor,

                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _BottomItemData {
  final IconData icon;
  final String label;

  const _BottomItemData(this.icon, this.label);
}