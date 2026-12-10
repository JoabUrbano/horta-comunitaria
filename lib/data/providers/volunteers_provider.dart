import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'active_garden_provider.dart';
import 'supabase_provider.dart';

part 'volunteers_provider.g.dart';

class VolunteerBadge {
  final String label;
  final String icon;
  final Color backgroundColor;
  final Color textColor;

  const VolunteerBadge({
    required this.label,
    required this.icon,
    required this.backgroundColor,
    required this.textColor,
  });
}

class VolunteerActivity {
  final String date;
  final String action;

  const VolunteerActivity({required this.date, required this.action});
}

class Volunteer {
  final String id;
  final String name;
  final String role;
  final String email;
  final String phone;
  final int totalHours;
  final int monthHours;
  final int monthTarget;
  final String lastPresence;
  final int events;
  final int tasks;
  final String joinDate;
  final List<VolunteerBadge> badges;
  final List<VolunteerActivity> recentActivity;

  const Volunteer({
    required this.id,
    required this.name,
    required this.role,
    required this.email,
    required this.phone,
    required this.totalHours,
    required this.monthHours,
    required this.monthTarget,
    required this.lastPresence,
    required this.events,
    required this.tasks,
    required this.joinDate,
    this.badges = const [],
    this.recentActivity = const [],
  });

  Volunteer copyWith({
    String? id,
    String? name,
    String? role,
    String? email,
    String? phone,
    int? totalHours,
    int? monthHours,
    int? monthTarget,
    String? lastPresence,
    int? events,
    int? tasks,
    String? joinDate,
    List<VolunteerBadge>? badges,
    List<VolunteerActivity>? recentActivity,
  }) {
    return Volunteer(
      id: id ?? this.id,
      name: name ?? this.name,
      role: role ?? this.role,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      totalHours: totalHours ?? this.totalHours,
      monthHours: monthHours ?? this.monthHours,
      monthTarget: monthTarget ?? this.monthTarget,
      lastPresence: lastPresence ?? this.lastPresence,
      events: events ?? this.events,
      tasks: tasks ?? this.tasks,
      joinDate: joinDate ?? this.joinDate,
      badges: badges ?? this.badges,
      recentActivity: recentActivity ?? this.recentActivity,
    );
  }

  factory Volunteer.fromSupabaseJoin(Map<String, dynamic> json) {
    final user = json['users'] as Map<String, dynamic>? ?? {};

    final joinDateRaw = json['join_date'] as String?;
    final joinDate = joinDateRaw != null
        ? joinDateRaw.split('T').first
        : 'Desconhecido';

    final lastAccessRaw = user['last_access'] as String?;
    final lastPresence = lastAccessRaw != null
        ? lastAccessRaw.split('T').first
        : '—';

    return Volunteer(
      id: user['id'] as String? ?? '',
      name: user['name'] as String? ?? 'Desconhecido',
      role: json['role'] as String? ?? 'volunteer',
      email: user['email'] as String? ?? '',
      phone: user['phone'] as String? ?? '',
      totalHours: 0,
      monthHours: 0,
      monthTarget: 20,
      lastPresence: lastPresence,
      events: 0,
      tasks: 0,
      joinDate: joinDate,
      badges: const [],
      recentActivity: const [],
    );
  }
}

@riverpod
class Volunteers extends _$Volunteers {
  @override
  Future<List<Volunteer>> build() async {
    final gardenId = ref.watch(activeGardenProvider);
    if (gardenId == null) return [];

    final supabase = ref.watch(supabaseClientProvider);

    // We fetch from garden_members joined with users
    final response = await supabase
        .from('garden_members')
        .select(
          'role, join_date, users!inner (id, name, email, phone, last_access)',
        )
        .eq('garden_id', gardenId);

    return (response as List<dynamic>).map((row) {
      return Volunteer.fromSupabaseJoin(row as Map<String, dynamic>);
    }).toList();
  }

  Future<void> addVolunteer(Volunteer v) async {
    // In a real app, users sign up via Auth and then are invited to gardens.
    // For this mock/demo UI, we'll throw unimplemented if they try to create a volunteer directly.
    throw UnimplementedError(
      'Cannot create users directly without Supabase Auth.',
    );
  }

  Future<void> updateVolunteer(Volunteer v) async {
    final gardenId = ref.read(activeGardenProvider);
    if (gardenId == null) return;

    final supabase = ref.read(supabaseClientProvider);

    // Update role in garden_members
    await supabase.from('garden_members').update({'role': v.role}).match({
      'garden_id': gardenId,
      'user_id': v.id,
    });

    // Optionally update user profile details if they belong to users table
    // But typically they can only update their own profile.

    ref.invalidateSelf();
  }

  Future<void> deleteVolunteer(String id) async {
    final gardenId = ref.read(activeGardenProvider);
    if (gardenId == null) return;

    final supabase = ref.read(supabaseClientProvider);
    await supabase.from('garden_members').delete().match({
      'garden_id': gardenId,
      'user_id': id,
    });

    ref.invalidateSelf();
  }
}
