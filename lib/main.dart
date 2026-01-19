import 'package:flutter/material.dart';

void main() {
  runApp(const BudgetManagerApp());
}

class BudgetManagerApp extends StatelessWidget {
  const BudgetManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF5B5FEF),
      surface: const Color(0xFFF7F8FC),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: colorScheme,
        useMaterial3: true,
        textTheme: const TextTheme(
          headlineMedium: TextStyle(fontWeight: FontWeight.w700),
          titleLarge: TextStyle(fontWeight: FontWeight.w600),
          titleMedium: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      home: const BudgetHomeScreen(),
    );
  }
}

class BudgetHomeScreen extends StatefulWidget {
  const BudgetHomeScreen({super.key});

  @override
  State<BudgetHomeScreen> createState() => _BudgetHomeScreenState();
}

class _BudgetHomeScreenState extends State<BudgetHomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    OverviewPage(),
    TransactionsPage(),
    BudgetsPage(),
    InsightsPage(),
    SettingsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Smart Budget Manager'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none_rounded),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: CircleAvatar(
              radius: 18,
              backgroundColor: Theme.of(context).colorScheme.primary,
              child: const Text('AM', style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
      body: SafeArea(child: _pages[_currentIndex]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (value) {
          setState(() {
            _currentIndex = value;
          });
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.dashboard_outlined), label: 'Overview'),
          NavigationDestination(icon: Icon(Icons.receipt_long_outlined), label: 'Transactions'),
          NavigationDestination(icon: Icon(Icons.pie_chart_outline), label: 'Budgets'),
          NavigationDestination(icon: Icon(Icons.insights_outlined), label: 'Insights'),
          NavigationDestination(icon: Icon(Icons.settings_outlined), label: 'Settings'),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        icon: const Icon(Icons.add),
        label: const Text('Add transaction'),
      ),
    );
  }
}

class OverviewPage extends StatelessWidget {
  const OverviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      children: [
        const _HeroBanner(),
        const SizedBox(height: 20),
        const _SectionHeader(title: 'Your month at a glance', actionLabel: 'View report'),
        const SizedBox(height: 12),
        const _SummaryGrid(),
        const SizedBox(height: 20),
        const _SectionHeader(title: 'Spending by category', actionLabel: 'Adjust budgets'),
        const SizedBox(height: 12),
        const _CategoryBreakdown(),
        const SizedBox(height: 20),
        const _SectionHeader(title: 'Upcoming bills', actionLabel: 'Manage'),
        const SizedBox(height: 12),
        const _UpcomingBills(),
        const SizedBox(height: 20),
        const _SectionHeader(title: 'Savings goals', actionLabel: 'Add goal'),
        const SizedBox(height: 12),
        const _GoalsCarousel(),
        const SizedBox(height: 32),
      ],
    );
  }
}

class TransactionsPage extends StatelessWidget {
  const TransactionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      children: [
        const _SectionHeader(title: 'Recent transactions', actionLabel: 'Export'),
        const SizedBox(height: 12),
        const _TransactionFilters(),
        const SizedBox(height: 12),
        ...mockTransactions.map((transaction) => _TransactionTile(transaction: transaction)),
      ],
    );
  }
}

class BudgetsPage extends StatelessWidget {
  const BudgetsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      children: [
        const _SectionHeader(title: 'Budget health', actionLabel: 'Create budget'),
        const SizedBox(height: 12),
        const _BudgetHealthCard(),
        const SizedBox(height: 20),
        const _SectionHeader(title: 'Category budgets', actionLabel: 'Edit categories'),
        const SizedBox(height: 12),
        ...mockBudgets.map((budget) => _BudgetProgressCard(budget: budget)),
      ],
    );
  }
}

class InsightsPage extends StatelessWidget {
  const InsightsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      children: [
        const _SectionHeader(title: 'Insights & trends', actionLabel: 'Customize'),
        const SizedBox(height: 12),
        const _InsightHighlights(),
        const SizedBox(height: 20),
        const _SectionHeader(title: 'Cashflow forecast', actionLabel: 'Next 30 days'),
        const SizedBox(height: 12),
        const _ForecastChart(),
        const SizedBox(height: 20),
        const _SectionHeader(title: 'Recommendations', actionLabel: 'See all'),
        const SizedBox(height: 12),
        ...mockRecommendations.map((item) => _RecommendationCard(item: item)),
      ],
    );
  }
}

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      children: const [
        _SectionHeader(title: 'Profile', actionLabel: 'Edit'),
        SizedBox(height: 12),
        _ProfileCard(),
        SizedBox(height: 20),
        _SectionHeader(title: 'Preferences', actionLabel: 'Manage'),
        SizedBox(height: 12),
        _PreferencesCard(),
        SizedBox(height: 20),
        _SectionHeader(title: 'Security', actionLabel: 'Configure'),
        SizedBox(height: 12),
        _SecurityCard(),
      ],
    );
  }
}

class _HeroBanner extends StatelessWidget {
  const _HeroBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          colors: [Color(0xFF5B5FEF), Color(0xFF7B8BFF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 16,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Good afternoon, Amina',
            style: Theme.of(context)
                .textTheme
                .headlineSmall
                ?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 8),
          Text(
            'You saved 18% more than last month — keep it up!',
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(color: Colors.white.withOpacity(0.85)),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 8,
            children: const [
              _QuickChip(label: 'Set new goal'),
              _QuickChip(label: 'View insights'),
              _QuickChip(label: 'Invite partner'),
            ],
          ),
        ],
      ),
    );
  }
}

class _QuickChip extends StatelessWidget {
  const _QuickChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        label,
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
      ),
    );
  }
}

class _SummaryGrid extends StatelessWidget {
  const _SummaryGrid();

  @override
  Widget build(BuildContext context) {
    final items = [
      const _SummaryMetric(
        title: 'Available balance',
        value: '₹ 42,480',
        delta: '+4.2%',
        icon: Icons.account_balance_wallet_outlined,
        color: Color(0xFF3DD598),
      ),
      const _SummaryMetric(
        title: 'Income',
        value: '₹ 78,920',
        delta: '+9.1%',
        icon: Icons.arrow_downward,
        color: Color(0xFF6C7CFF),
      ),
      const _SummaryMetric(
        title: 'Expenses',
        value: '₹ 36,440',
        delta: '-2.4%',
        icon: Icons.arrow_upward,
        color: Color(0xFFFF9F43),
      ),
      const _SummaryMetric(
        title: 'Savings',
        value: '₹ 12,300',
        delta: '+12%',
        icon: Icons.savings_outlined,
        color: Color(0xFF45B2FF),
      ),
    ];

    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.3,
      children: items,
    );
  }
}

class _SummaryMetric extends StatelessWidget {
  const _SummaryMetric({
    required this.title,
    required this.value,
    required this.delta,
    required this.icon,
    required this.color,
  });

  final String title;
  final String value;
  final String delta;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: color.withOpacity(0.12),
            child: Icon(icon, color: color),
          ),
          const Spacer(),
          Text(title, style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 4),
          Text(value, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 4),
          Text(
            delta,
            style: TextStyle(color: color, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _CategoryBreakdown extends StatelessWidget {
  const _CategoryBreakdown();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: mockCategoryBreakdown
            .map(
              (category) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 18,
                      backgroundColor: category.color.withOpacity(0.15),
                      child: Icon(category.icon, color: category.color),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(category.name, style: Theme.of(context).textTheme.titleMedium),
                          const SizedBox(height: 6),
                          LinearProgressIndicator(
                            value: category.ratio,
                            minHeight: 6,
                            backgroundColor: category.color.withOpacity(0.15),
                            valueColor: AlwaysStoppedAnimation(category.color),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '₹${category.amount}',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

class _UpcomingBills extends StatelessWidget {
  const _UpcomingBills();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: mockBills
          .map(
            (bill) => Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 10,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: bill.color.withOpacity(0.15),
                    child: Icon(bill.icon, color: bill.color),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(bill.title, style: Theme.of(context).textTheme.titleMedium),
                        const SizedBox(height: 4),
                        Text('Due ${bill.dueDate}', style: Theme.of(context).textTheme.bodySmall),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text('₹${bill.amount}', style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: bill.statusColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          bill.status,
                          style: TextStyle(color: bill.statusColor, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}

class _GoalsCarousel extends StatelessWidget {
  const _GoalsCarousel();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: mockGoals.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final goal = mockGoals[index];
          return Container(
            width: 220,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 12,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(goal.title, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                Text(goal.subtitle, style: Theme.of(context).textTheme.bodySmall),
                const Spacer(),
                LinearProgressIndicator(
                  value: goal.progress,
                  minHeight: 6,
                  backgroundColor: goal.color.withOpacity(0.2),
                  valueColor: AlwaysStoppedAnimation(goal.color),
                ),
                const SizedBox(height: 8),
                Text('${(goal.progress * 100).toStringAsFixed(0)}% of ₹${goal.target}'),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _TransactionFilters extends StatelessWidget {
  const _TransactionFilters();

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 8,
      children: const [
        _FilterChip(label: 'All'),
        _FilterChip(label: 'Income'),
        _FilterChip(label: 'Expenses'),
        _FilterChip(label: 'Recurring'),
        _FilterChip(label: 'Needs review'),
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(label),
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: Colors.grey.shade200),
      ),
    );
  }
}

class _TransactionTile extends StatelessWidget {
  const _TransactionTile({required this.transaction});

  final TransactionItem transaction;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: transaction.color.withOpacity(0.15),
            child: Icon(transaction.icon, color: transaction.color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(transaction.title, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 6),
                Text('${transaction.date} • ${transaction.subtitle}'),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                transaction.amount,
                style: TextStyle(
                  color: transaction.isIncome
                      ? const Color(0xFF3DD598)
                      : const Color(0xFFFF7A7A),
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(transaction.tag, style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ],
      ),
    );
  }
}

class _BudgetHealthCard extends StatelessWidget {
  const _BudgetHealthCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1F2A63), Color(0xFF3949AB)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 16,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Budget utilization',
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(color: Colors.white70),
          ),
          const SizedBox(height: 12),
          Text(
            '₹ 36,440 / ₹ 52,000',
            style: Theme.of(context)
                .textTheme
                .headlineSmall
                ?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: 0.7,
            minHeight: 8,
            backgroundColor: Colors.white24,
            valueColor: const AlwaysStoppedAnimation(Colors.white),
          ),
          const SizedBox(height: 12),
          Text(
            'You can still spend ₹ 15,560 safely this month.',
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}

class _BudgetProgressCard extends StatelessWidget {
  const _BudgetProgressCard({required this.budget});

  final BudgetItem budget;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: budget.color.withOpacity(0.15),
                child: Icon(budget.icon, color: budget.color),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(budget.title, style: Theme.of(context).textTheme.titleMedium),
              ),
              Text('₹${budget.spent} / ₹${budget.limit}'),
            ],
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: budget.progress,
            minHeight: 6,
            backgroundColor: budget.color.withOpacity(0.12),
            valueColor: AlwaysStoppedAnimation(budget.color),
          ),
          const SizedBox(height: 8),
          Text(
            budget.helperText,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

class _InsightHighlights extends StatelessWidget {
  const _InsightHighlights();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Expanded(
          child: _InsightCard(
            title: 'Top category',
            value: 'Dining • 23%',
            icon: Icons.restaurant_outlined,
            color: Color(0xFFFF9F43),
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: _InsightCard(
            title: 'Highest income',
            value: 'Salary • ₹ 55k',
            icon: Icons.trending_up,
            color: Color(0xFF3DD598),
          ),
        ),
      ],
    );
  }
}

class _InsightCard extends StatelessWidget {
  const _InsightCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String title;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: color.withOpacity(0.15),
            child: Icon(icon, color: color),
          ),
          const SizedBox(height: 16),
          Text(title, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 6),
          Text(value, style: Theme.of(context).textTheme.titleMedium),
        ],
      ),
    );
  }
}

class _ForecastChart extends StatelessWidget {
  const _ForecastChart();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Projected balance', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 6),
          Text('₹ 53,800 by next month', style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 20),
          SizedBox(
            height: 160,
            child: CustomPaint(
              painter: _ForecastPainter(color: Theme.of(context).colorScheme.primary),
            ),
          ),
        ],
      ),
    );
  }
}

class _ForecastPainter extends CustomPainter {
  _ForecastPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    final path = Path();
    path.moveTo(0, size.height * 0.7);
    path.cubicTo(
      size.width * 0.25,
      size.height * 0.55,
      size.width * 0.55,
      size.height * 0.65,
      size.width * 0.8,
      size.height * 0.35,
    );
    path.quadraticBezierTo(
      size.width * 0.9,
      size.height * 0.2,
      size.width,
      size.height * 0.25,
    );

    canvas.drawPath(path, paint);

    final fillPaint = Paint()
      ..color = color.withOpacity(0.12)
      ..style = PaintingStyle.fill;

    final fillPath = Path.from(path)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(fillPath, fillPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _RecommendationCard extends StatelessWidget {
  const _RecommendationCard({required this.item});

  final RecommendationItem item;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: item.color.withOpacity(0.15),
            child: Icon(item.icon, color: item.color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.title, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(item.subtitle, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
          TextButton(onPressed: () {}, child: const Text('Review')),
        ],
      ),
    );
  }
}

class _ProfileCard extends StatelessWidget {
  const _ProfileCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          const CircleAvatar(radius: 28, child: Text('AM')),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Amina Hassan', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 4),
                Text('amina@budgetmail.com', style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
          OutlinedButton(onPressed: () {}, child: const Text('Edit')),
        ],
      ),
    );
  }
}

class _PreferencesCard extends StatelessWidget {
  const _PreferencesCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: const [
          _PreferenceTile(
            title: 'Currency',
            value: 'INR (₹)'
          ),
          Divider(height: 24),
          _PreferenceTile(
            title: 'Theme',
            value: 'Soft Light',
          ),
          Divider(height: 24),
          _PreferenceTile(
            title: 'Alerts',
            value: 'Bills, budgets, goals',
          ),
        ],
      ),
    );
  }
}

class _PreferenceTile extends StatelessWidget {
  const _PreferenceTile({required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium),
        Text(value, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}

class _SecurityCard extends StatelessWidget {
  const _SecurityCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.lock_outline),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Security status', style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 4),
                    Text('Multi-factor authentication is on', style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              ),
              Switch(value: true, onChanged: (_) {}),
            ],
          ),
          const Divider(height: 24),
          Row(
            children: [
              const Icon(Icons.shield_outlined),
              const SizedBox(width: 12),
              Expanded(
                child: Text('Weekly security summary enabled', style: Theme.of(context).textTheme.bodySmall),
              ),
              TextButton(onPressed: () {}, child: const Text('Manage')),
            ],
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.actionLabel});

  final String title;
  final String actionLabel;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleLarge),
        TextButton(onPressed: () {}, child: Text(actionLabel)),
      ],
    );
  }
}

class CategoryBreakdownItem {
  const CategoryBreakdownItem({
    required this.name,
    required this.amount,
    required this.ratio,
    required this.icon,
    required this.color,
  });

  final String name;
  final String amount;
  final double ratio;
  final IconData icon;
  final Color color;
}

class TransactionItem {
  const TransactionItem({
    required this.title,
    required this.subtitle,
    required this.date,
    required this.amount,
    required this.tag,
    required this.isIncome,
    required this.icon,
    required this.color,
  });

  final String title;
  final String subtitle;
  final String date;
  final String amount;
  final String tag;
  final bool isIncome;
  final IconData icon;
  final Color color;
}

class BudgetItem {
  const BudgetItem({
    required this.title,
    required this.spent,
    required this.limit,
    required this.progress,
    required this.helperText,
    required this.icon,
    required this.color,
  });

  final String title;
  final String spent;
  final String limit;
  final double progress;
  final String helperText;
  final IconData icon;
  final Color color;
}

class BillItem {
  const BillItem({
    required this.title,
    required this.dueDate,
    required this.amount,
    required this.status,
    required this.icon,
    required this.color,
    required this.statusColor,
  });

  final String title;
  final String dueDate;
  final String amount;
  final String status;
  final IconData icon;
  final Color color;
  final Color statusColor;
}

class GoalItem {
  const GoalItem({
    required this.title,
    required this.subtitle,
    required this.progress,
    required this.target,
    required this.color,
  });

  final String title;
  final String subtitle;
  final double progress;
  final String target;
  final Color color;
}

class RecommendationItem {
  const RecommendationItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
}

const mockCategoryBreakdown = [
  CategoryBreakdownItem(
    name: 'Dining & cafes',
    amount: '8,420',
    ratio: 0.62,
    icon: Icons.restaurant_outlined,
    color: Color(0xFFFF9F43),
  ),
  CategoryBreakdownItem(
    name: 'Groceries',
    amount: '5,200',
    ratio: 0.4,
    icon: Icons.shopping_bag_outlined,
    color: Color(0xFF3DD598),
  ),
  CategoryBreakdownItem(
    name: 'Transport',
    amount: '3,480',
    ratio: 0.32,
    icon: Icons.directions_car_outlined,
    color: Color(0xFF6C7CFF),
  ),
];

const mockTransactions = [
  TransactionItem(
    title: 'Salary',
    subtitle: 'Transfer from Acme Corp',
    date: 'Aug 04',
    amount: '+ ₹ 55,000',
    tag: 'Income',
    isIncome: true,
    icon: Icons.south_west,
    color: Color(0xFF3DD598),
  ),
  TransactionItem(
    title: 'Rent',
    subtitle: 'Home & utilities',
    date: 'Aug 02',
    amount: '- ₹ 18,000',
    tag: 'Recurring',
    isIncome: false,
    icon: Icons.home_outlined,
    color: Color(0xFFFF7A7A),
  ),
  TransactionItem(
    title: 'Metro commute',
    subtitle: 'Transport',
    date: 'Aug 01',
    amount: '- ₹ 1,200',
    tag: 'Daily',
    isIncome: false,
    icon: Icons.train_outlined,
    color: Color(0xFFFFB74D),
  ),
  TransactionItem(
    title: 'Freelance payout',
    subtitle: 'Design project',
    date: 'Jul 30',
    amount: '+ ₹ 12,000',
    tag: 'Income',
    isIncome: true,
    icon: Icons.south_west,
    color: Color(0xFF3DD598),
  ),
];

const mockBudgets = [
  BudgetItem(
    title: 'Household',
    spent: '14,200',
    limit: '20,000',
    progress: 0.71,
    helperText: '₹5,800 remaining',
    icon: Icons.home_outlined,
    color: Color(0xFF6C7CFF),
  ),
  BudgetItem(
    title: 'Food & dining',
    spent: '8,420',
    limit: '12,000',
    progress: 0.7,
    helperText: 'On track this week',
    icon: Icons.restaurant_outlined,
    color: Color(0xFFFF9F43),
  ),
  BudgetItem(
    title: 'Transport',
    spent: '3,480',
    limit: '6,000',
    progress: 0.58,
    helperText: '₹2,520 remaining',
    icon: Icons.directions_car_outlined,
    color: Color(0xFF45B2FF),
  ),
];

const mockBills = [
  BillItem(
    title: 'Internet bill',
    dueDate: 'Aug 08',
    amount: '1,200',
    status: 'Auto-pay',
    icon: Icons.wifi,
    color: Color(0xFF45B2FF),
    statusColor: Color(0xFF6C7CFF),
  ),
  BillItem(
    title: 'Credit card',
    dueDate: 'Aug 12',
    amount: '6,400',
    status: 'Due soon',
    icon: Icons.credit_card,
    color: Color(0xFFFF7A7A),
    statusColor: Color(0xFFFF7A7A),
  ),
  BillItem(
    title: 'Subscription',
    dueDate: 'Aug 15',
    amount: '799',
    status: 'Upcoming',
    icon: Icons.subscriptions_outlined,
    color: Color(0xFF3DD598),
    statusColor: Color(0xFF3DD598),
  ),
];

const mockGoals = [
  GoalItem(
    title: 'Emergency fund',
    subtitle: 'Target by Dec 2024',
    progress: 0.62,
    target: '1,00,000',
    color: Color(0xFF3DD598),
  ),
  GoalItem(
    title: 'Travel to Japan',
    subtitle: 'Plan for Spring',
    progress: 0.38,
    target: '2,20,000',
    color: Color(0xFF6C7CFF),
  ),
  GoalItem(
    title: 'New laptop',
    subtitle: 'Upgrade work setup',
    progress: 0.74,
    target: '95,000',
    color: Color(0xFFFF9F43),
  ),
];

const mockRecommendations = [
  RecommendationItem(
    title: 'Reduce dining costs by 8%',
    subtitle: 'You spent more on cafes this month. Adjust the dining budget.',
    icon: Icons.local_cafe_outlined,
    color: Color(0xFFFF9F43),
  ),
  RecommendationItem(
    title: 'Set aside ₹4,000 for savings',
    subtitle: 'Projected surplus could boost your emergency fund.',
    icon: Icons.savings_outlined,
    color: Color(0xFF3DD598),
  ),
];
