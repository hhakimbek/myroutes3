import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Simple User Flow',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const LoginPage(),
    );
  }
}

class DemoAuth {
  static const String validUsername = 'admin';
  static const String validPassword = '1234';
  static const String validEmail = 'admin@mail.com';
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _login() {
    final username = _usernameController.text.trim();
    final password = _passwordController.text.trim();
    final isValid = username == DemoAuth.validUsername &&
        password == DemoAuth.validPassword;

    if (isValid) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const AccountsPage()),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RetryLoginPage(failedAttempts: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FlowScaffold(
      title: 'Login Page',
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const PlaceholderBox(label: 'Logo'),
          const SizedBox(height: 16),
          TextField(
            controller: _usernameController,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Username',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _passwordController,
            obscureText: true,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Password',
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: _login, child: const Text('Go')),
        ],
      ),
    );
  }
}

class RetryLoginPage extends StatefulWidget {
  final int failedAttempts;

  const RetryLoginPage({super.key, required this.failedAttempts});

  @override
  State<RetryLoginPage> createState() => _RetryLoginPageState();
}

class _RetryLoginPageState extends State<RetryLoginPage> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _retryLogin() {
    final username = _usernameController.text.trim();
    final password = _passwordController.text.trim();
    final isValid = username == DemoAuth.validUsername &&
        password == DemoAuth.validPassword;

    if (isValid) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const AccountsPage()),
        (route) => false,
      );
      return;
    }

    final nextFailCount = widget.failedAttempts + 1;
    if (nextFailCount >= 3) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const PasswordResetPage()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => RetryLoginPage(failedAttempts: nextFailCount),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return FlowScaffold(
      title: 'Retry Login (${widget.failedAttempts}/3)',
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const PlaceholderBox(label: 'Logo'),
          const SizedBox(height: 16),
          TextField(
            controller: _usernameController,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Username',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _passwordController,
            obscureText: true,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Password',
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: _retryLogin, child: const Text('Go')),
        ],
      ),
    );
  }
}

class AccountsPage extends StatelessWidget {
  const AccountsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return FlowScaffold(
      title: 'View Accounts',
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const PlaceholderBox(label: 'Banner/Logo'),
          const SizedBox(height: 16),
          const Text('Accounts'),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {},
            child: const Text('Checking Account'),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {},
            child: const Text('Savings Account'),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const CreditCardBalancePage(),
                ),
              );
            },
            child: const Text('Credit Card Balance'),
          ),
          const SizedBox(height: 16),
          OutlinedButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
                (route) => false,
              );
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}

class CreditCardBalancePage extends StatelessWidget {
  const CreditCardBalancePage({super.key});

  @override
  Widget build(BuildContext context) {
    return FlowScaffold(
      title: 'Credit Card Balance',
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const PlaceholderBox(label: 'Banner/Logo'),
          const SizedBox(height: 12),
          const Text('Your balance: 1,250,000 UZS'),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Go Back'),
          ),
        ],
      ),
    );
  }
}

class PasswordResetPage extends StatefulWidget {
  const PasswordResetPage({super.key});

  @override
  State<PasswordResetPage> createState() => _PasswordResetPageState();
}

class _PasswordResetPageState extends State<PasswordResetPage> {
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _submitEmail() {
    final email = _emailController.text.trim();
    final isMatch = email == DemoAuth.validEmail;

    if (isMatch) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const ResetSentPage()),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const ReEnterEmailPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return FlowScaffold(
      title: 'Password Reset',
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const PlaceholderBox(label: 'Banner/Logo'),
          const SizedBox(height: 16),
          TextField(
            controller: _emailController,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Email',
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _submitEmail,
            child: const Text('Send recovery password'),
          ),
        ],
      ),
    );
  }
}

class ReEnterEmailPage extends StatefulWidget {
  const ReEnterEmailPage({super.key});

  @override
  State<ReEnterEmailPage> createState() => _ReEnterEmailPageState();
}

class _ReEnterEmailPageState extends State<ReEnterEmailPage> {
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _checkAgain() {
    final email = _emailController.text.trim();
    final isMatch = email == DemoAuth.validEmail;

    if (isMatch) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const ResetSentPage()),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const RegisterPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return FlowScaffold(
      title: 'Re-enter Email',
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const PlaceholderBox(label: 'Banner/Logo'),
          const SizedBox(height: 16),
          TextField(
            controller: _emailController,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Email',
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: _checkAgain, child: const Text('Submit')),
        ],
      ),
    );
  }
}

class ResetSentPage extends StatelessWidget {
  const ResetSentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return FlowScaffold(
      title: 'Reset Email Sent',
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const PlaceholderBox(label: 'Banner/Logo'),
          const SizedBox(height: 12),
          const Icon(Icons.check_circle_outline, color: Colors.green, size: 56),
          const SizedBox(height: 8),
          const Text('Success! Password reset email sent.'),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
                (route) => false,
              );
            },
            child: const Text('Login'),
          ),
        ],
      ),
    );
  }
}

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return FlowScaffold(
      title: 'Registration Process',
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const PlaceholderBox(label: 'Banner/Logo'),
          const SizedBox(height: 12),
          const TextField(
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Username',
            ),
          ),
          const SizedBox(height: 10),
          const TextField(
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Password',
            ),
          ),
          const SizedBox(height: 10),
          const TextField(
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Email',
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
                (route) => false,
              );
            },
            child: const Text('Register'),
          ),
        ],
      ),
    );
  }
}

class FlowScaffold extends StatelessWidget {
  final String title;
  final Widget child;

  const FlowScaffold({super.key, required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 380),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

class PlaceholderBox extends StatelessWidget {
  final String label;

  const PlaceholderBox({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      width: double.infinity,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        border: Border.all(color: Colors.grey.shade400),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(label),
    );
  }
}
