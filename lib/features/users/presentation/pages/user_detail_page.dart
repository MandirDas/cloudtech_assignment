import 'package:flutter/material.dart';
import '../../data/models/user_model.dart';

class UserDetailPage extends StatelessWidget {
  final User user;

  const UserDetailPage({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 250.0,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                user.name,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.surface,
                ),
              ),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Theme.of(context).colorScheme.primary,
                      Theme.of(context).colorScheme.tertiary,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Center(
                  child: Hero(
                    tag: 'avatar_${user.id}',
                    child: Material(
                      type: MaterialType.transparency,
                      child: CircleAvatar(
                        radius: 50,
                        backgroundColor: Colors.white.withValues(alpha: 0.2),
                        child: Text(
                          user.name.isNotEmpty ? user.name[0].toUpperCase() : '?',
                          style: TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.surface,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionHeader(context, 'Contact Information'),
                  _buildInfoCard(
                    context,
                    children: [
                      _buildInfoRow(
                        context,
                        Icons.email_outlined,
                        'Email',
                        user.email,
                      ),
                      const Divider(),
                      _buildInfoRow(
                        context,
                        Icons.phone_outlined,
                        'Phone',
                        user.phone,
                      ),
                      const Divider(),
                      _buildInfoRow(
                        context,
                        Icons.language_outlined,
                        'Website',
                        user.website,
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  _buildSectionHeader(context, 'Company Details'),
                  _buildInfoCard(
                    context,
                    children: [
                      _buildInfoRow(
                        context,
                        Icons.business_outlined,
                        'Name',
                        user.company.name,
                      ),
                      const Divider(),
                      _buildInfoRow(
                        context,
                        Icons.lightbulb_outline,
                        'Catchphrase',
                        user.company.catchPhrase,
                      ),
                      const Divider(),
                      _buildInfoRow(
                        context,
                        Icons.track_changes_outlined,
                        'BS',
                        user.company.bs,
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  _buildSectionHeader(context, 'Address'),
                  _buildInfoCard(
                    context,
                    children: [
                      _buildInfoRow(
                        context,
                        Icons.home_outlined,
                        'Street',
                        user.address.street,
                      ),
                      const Divider(),
                      _buildInfoRow(
                        context,
                        Icons.apartment_outlined,
                        'Suite',
                        user.address.suite,
                      ),
                      const Divider(),
                      _buildInfoRow(
                        context,
                        Icons.location_city_outlined,
                        'City',
                        user.address.city,
                      ),
                      const Divider(),
                      _buildInfoRow(
                        context,
                        Icons.map_outlined,
                        'Zipcode',
                        user.address.zipcode,
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0, left: 8.0),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.bold,
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }

  Widget _buildInfoCard(
    BuildContext context, {
    required List<Widget> children,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(children: children),
      ),
    );
  }

  Widget _buildInfoRow(
    BuildContext context,
    IconData icon,
    String title,
    String val,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Theme.of(context).colorScheme.secondary, size: 24),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  val,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w400),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
