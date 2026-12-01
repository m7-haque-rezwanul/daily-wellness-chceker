
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/notification_service.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() =>
      _NotificationScreenState();
}

class _NotificationScreenState
    extends State<NotificationScreen> {

  final service = NotificationService.instance;

  bool _enabled = false;
  bool _scheduled = false;
  bool _busy = true;

  TimeOfDay _reminderTime =
  const TimeOfDay(hour: 9, minute: 0);

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final scheduled =
      await service.isDailyReminderScheduled();

      if (!mounted) return;

      setState(() {
        _enabled = prefs.getBool('notifications_enabled')
            ?? false;

        _scheduled = scheduled;

        _reminderTime = TimeOfDay(
          hour: prefs.getInt('reminder_hour') ?? 9,
          minute: prefs.getInt('reminder_minute') ?? 0,
        );

        _busy = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      _message('Could not load settings: $e');
    }
  }

  Future<void> _saveSettings() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool(
      'notifications_enabled',
      _enabled,
    );

    await prefs.setBool(
      'daily_reminder',
      _scheduled,
    );

    await prefs.setInt(
      'reminder_hour',
      _reminderTime.hour,
    );

    await prefs.setInt(
      'reminder_minute',
      _reminderTime.minute,
    );
  }

  void _message(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> _toggleNotifications(bool value) async {
    try {
      if (value) {
        final granted = await service.requestPermission();

        if (!granted) {
          _message('Please allow notification permission.');
          return;
        }
      } else {
        await service.cancelDailyReminder();
      }

      if (!mounted) return;

      setState(() {
        _enabled = value;
        if (!value) _scheduled = false;
      });

      await _saveSettings();
    } catch (e) {
      _message('Notification error: $e');
    }
  }

  Future<void> _pickTime() async {
    final selected = await showTimePicker(
      context: context,
      initialTime: _reminderTime,
    );

    if (selected == null || !mounted) return;

    try {
      if (_scheduled) {
        await service.cancelDailyReminder();
        if (!mounted) return;
      }

      setState(() {
        _reminderTime = selected;
        _scheduled = false;
      });

      await _saveSettings();

      _message('Time saved. Press Schedule Daily Reminder.');
    } catch (e) {
      _message('Could not save time: $e');
    }
  }

  Future<void> _scheduleReminder() async {
    setState(() => _busy = true);

    try {
      await service.scheduleDailyReminder(_reminderTime);

      if (!mounted) return;

      setState(() {
        _enabled = true;
        _scheduled = true;
      });

      await _saveSettings();

      if (!mounted) return;

      _message(
        'Daily reminder scheduled for '
            '${_reminderTime.format(context)}',
      );
    } catch (e) {
      _message('Scheduling failed: $e');
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  Future<void> _testNotification() async {
    try {
      await service.showTestNotification();
      _message('Test notification sent!');
    } catch (e) {
      _message('Notification failed: $e');
    }
  }

  Future<void> _cancelReminder() async {
    try {
      await service.cancelDailyReminder();

      if (!mounted) return;

      setState(() => _scheduled = false);

      await _saveSettings();

      _message('Daily reminder cancelled.');
    } catch (e) {
      _message('Cancellation failed: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
      ),
      body: !service.isSupported
          ? const Center(
        child: Text(
          'Notifications are available on Android.',
        ),
      )
          : _busy
          ? const Center(
        child: CircularProgressIndicator(),
      )
          : ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Icon(
            Icons.notifications_active,
            size: 75,
            color: Color(0xFF2E7D32),
          ),

          const SizedBox(height: 16),

          const Text(
            'Wellness Reminders',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Stay consistent with your daily '
                'healthy habits.',
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 24),

          Card(
            child: SwitchListTile(
              secondary:
              const Icon(Icons.notifications),
              title:
              const Text('Enable Notifications'),
              subtitle:
              const Text('Allow wellness alerts'),
              value: _enabled,
              onChanged: _toggleNotifications,
            ),
          ),

          Card(
            child: ListTile(
              leading:
              const Icon(Icons.access_time),
              title:
              const Text('Daily Reminder Time'),
              subtitle: Text(
                _reminderTime.format(context),
              ),
              trailing:
              const Icon(Icons.edit),
              onTap: _enabled ? _pickTime : null,
            ),
          ),

          const SizedBox(height: 20),

          ElevatedButton.icon(
            onPressed:
            _enabled ? _scheduleReminder : null,
            icon: const Icon(Icons.alarm),
            label: const Text(
              'Schedule Daily Reminder',
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor:
              const Color(0xFF2E7D32),
              foregroundColor: Colors.white,
              minimumSize:
              const Size(double.infinity, 50),
            ),
          ),

          const SizedBox(height: 12),

          OutlinedButton.icon(
            onPressed:
            _enabled ? _testNotification : null,
            icon: const Icon(
              Icons.notifications_active,
            ),
            label: const Text(
              'Send Test Notification',
            ),
          ),

          const SizedBox(height: 12),

          OutlinedButton.icon(
            onPressed:
            _scheduled ? _cancelReminder : null,
            icon: const Icon(Icons.cancel_outlined),
            label: const Text('Cancel Reminder'),
          ),

          const SizedBox(height: 20),

          Card(
            child: ListTile(
              leading: Icon(
                _scheduled
                    ? Icons.check_circle
                    : Icons.info_outline,
                color: _scheduled
                    ? Colors.green
                    : Colors.grey,
              ),
              title: Text(
                _scheduled
                    ? 'Daily Reminder Scheduled'
                    : 'No Daily Reminder Scheduled',
              ),
              subtitle: Text(
                _scheduled
                    ? 'Every day around '
                    '${_reminderTime.format(context)}'
                    : 'Select a time and schedule.',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
