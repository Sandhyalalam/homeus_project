import 'package:flutter/material.dart';

class OwnersScreen extends StatefulWidget {
  const OwnersScreen({super.key});

  @override
  State<OwnersScreen> createState() => _OwnersScreenState();
}

class _OwnersScreenState extends State<OwnersScreen> {
  final List<Owner> _owners = [
    Owner(
      name: 'John Smith',
      company: 'Premium Properties',
      rating: 4.8,
      propertiesCount: 25,
      imageUrl: 'https://picsum.photos/100/100?random=1',
      phone: '+91 98765 43210',
      email: 'john@premiumproperties.com',
      location: 'Hyderabad',
      verified: true,
    ),
    Owner(
      name: 'Sarah Johnson',
      company: 'Elite Homes',
      rating: 4.9,
      propertiesCount: 18,
      imageUrl: 'https://picsum.photos/100/100?random=2',
      phone: '+91 98765 43211',
      email: 'sarah@elitehomes.com',
      location: 'Bangalore',
      verified: true,
    ),
    Owner(
      name: 'Michael Brown',
      company: 'City Living',
      rating: 4.6,
      propertiesCount: 32,
      imageUrl: 'https://picsum.photos/100/100?random=3',
      phone: '+91 98765 43212',
      email: 'michael@cityliving.com',
      location: 'Mumbai',
      verified: false,
    ),
    Owner(
      name: 'Emily Davis',
      company: 'Dream Homes',
      rating: 4.7,
      propertiesCount: 15,
      imageUrl: 'https://picsum.photos/100/100?random=4',
      phone: '+91 98765 43213',
      email: 'emily@dreamhomes.com',
      location: 'Delhi',
      verified: true,
    ),
    Owner(
      name: 'David Wilson',
      company: 'Urban Spaces',
      rating: 4.5,
      propertiesCount: 28,
      imageUrl: 'https://picsum.photos/100/100?random=5',
      phone: '+91 98765 43214',
      email: 'david@urbanspaces.com',
      location: 'Chennai',
      verified: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Property Owners'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: _showFilterDialog,
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search owners by name or company...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
            ),
          ),

          // Stats Cards
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    'Total Owners',
                    '${_owners.length}',
                    Icons.business,
                    Colors.blue,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    'Verified',
                    '${_owners.where((owner) => owner.verified).length}',
                    Icons.verified,
                    Colors.green,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Owners List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _owners.length,
              itemBuilder: (context, index) {
                final owner = _owners[index];
                return _buildOwnerCard(owner);
              },
            ),
          ),
        ],
      ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOwnerCard(Owner owner) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundImage: NetworkImage(owner.imageUrl),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            owner.name,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          if (owner.verified) ...[
                            const SizedBox(width: 8),
                            const Icon(
                              Icons.verified,
                              color: Colors.blue,
                              size: 20,
                            ),
                          ],
                        ],
                      ),
                      Text(
                        owner.company,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                      Row(
                        children: [
                          const Icon(Icons.location_on, size: 16, color: Colors.grey),
                          const SizedBox(width: 4),
                          Text(
                            owner.location,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Column(
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          owner.rating.toString(),
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      '${owner.propertiesCount} properties',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _showOwnerDetails(owner),
                    icon: const Icon(Icons.info_outline),
                    label: const Text('View Details'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _contactOwner(owner),
                    icon: const Icon(Icons.message),
                    label: const Text('Contact'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Filter Owners'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.verified),
              title: const Text('Verified Only'),
              trailing: Switch(
                value: false,
                onChanged: (value) {},
              ),
            ),
            ListTile(
              leading: const Icon(Icons.star),
              title: const Text('High Rating (4.5+)'),
              trailing: Switch(
                value: false,
                onChanged: (value) {},
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Apply'),
          ),
        ],
      ),
    );
  }

  void _showOwnerDetails(Owner owner) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(owner.name),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Company: ${owner.company}'),
            Text('Location: ${owner.location}'),
            Text('Rating: ${owner.rating} ⭐'),
            Text('Properties: ${owner.propertiesCount}'),
            Text('Phone: ${owner.phone}'),
            Text('Email: ${owner.email}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _contactOwner(owner);
            },
            child: const Text('Contact'),
          ),
        ],
      ),
    );
  }

  void _contactOwner(Owner owner) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Contact ${owner.name}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.phone),
              title: const Text('Call'),
              subtitle: Text(owner.phone),
              onTap: () {
                // TODO: Implement call functionality
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Calling...')),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.email),
              title: const Text('Email'),
              subtitle: Text(owner.email),
              onTap: () {
                // TODO: Implement email functionality
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Opening email...')),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.message),
              title: const Text('Chat'),
              subtitle: const Text('Start a conversation'),
              onTap: () {
                Navigator.pop(context);
                // TODO: Navigate to chat screen
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Opening chat...')),
                );
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }
}

class Owner {
  final String name;
  final String company;
  final double rating;
  final int propertiesCount;
  final String imageUrl;
  final String phone;
  final String email;
  final String location;
  final bool verified;

  Owner({
    required this.name,
    required this.company,
    required this.rating,
    required this.propertiesCount,
    required this.imageUrl,
    required this.phone,
    required this.email,
    required this.location,
    required this.verified,
  });
}
