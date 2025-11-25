import 'package:flutter/material.dart';
import '../../widgets/action_button.dart';
import '../../widgets/transaction_item.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.blue.shade500,
                        ),
                        child: const Padding(
                          padding: EdgeInsets.all(12.0),
                          child: Text(
                            'KT',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Welcome back,',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          Text(
                            'Kazi Toushia',
                            style: Theme.of(context).textTheme.headlineSmall
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Stack(
                    children: [
                      Icon(
                        Icons.notifications_outlined,
                        color: Colors.grey.shade600,
                      ),
                      Positioned(
                        right: 0,
                        top: 0,
                        child: Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.red.shade400,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    colors: [Colors.indigo.shade500, Colors.indigo.shade700],
                  ),
                ),
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Total Balance',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(color: Colors.white70),
                        ),
                        Icon(Icons.content_copy, color: Colors.white70),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '\$8,945.32',
                      style: Theme.of(context).textTheme.headlineMedium
                          ?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Savings: \$5,500',
                          style: Theme.of(
                            context,
                          ).textTheme.bodySmall?.copyWith(color: Colors.white),
                        ),
                        Text(
                          'Last 30 days: +\$300 →',
                          style: Theme.of(
                            context,
                          ).textTheme.bodySmall?.copyWith(color: Colors.white),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ActionButton(
                    icon: Icons.swap_horiz,
                    label: 'Transfer',
                    onTap: () {},
                  ),
                  ActionButton(
                    icon: Icons.receipt,
                    label: 'Pay Bills',
                    onTap: () {},
                  ),
                  ActionButton(icon: Icons.link, label: 'Invest', onTap: () {}),
                ],
              ),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Recent Transactions',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextButton(onPressed: () {}, child: const Text('View All')),
                ],
              ),
              const SizedBox(height: 12),
              TransactionItem(
                icon: Icons.shopping_bag,
                title: 'Netflix Subscripti...',
                category: 'Entertainment • Today',
                amount: '-\$19.99',
                amountColor: Colors.red,
              ),
              TransactionItem(
                icon: Icons.local_cafe,
                title: 'Coffee Shop',
                category: 'Food & Drink • Today',
                amount: '-\$4.50',
                amountColor: Colors.red,
              ),
              TransactionItem(
                icon: Icons.attach_money,
                title: 'Salary Deposit',
                category: 'Income • Yesterday',
                amount: '+\$3500.00',
                amountColor: Colors.green,
              ),
              TransactionItem(
                icon: Icons.shopping_cart,
                title: 'Grocery Store',
                category: 'Shopping • Yesterday',
                amount: '-\$55.80',
                amountColor: Colors.red,
              ),
              TransactionItem(
                icon: Icons.shopping_cart,
                title: 'Amazon Purchase',
                category: 'Shopping • 2 days ago',
                amount: '-\$120.45',
                amountColor: Colors.red,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
