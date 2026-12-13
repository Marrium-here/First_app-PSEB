import 'package:material_ui/material_ui.dart';

class InstaLogin extends StatefulWidget {
  const InstaLogin({super.key});

  @override
  State<InstaLogin> createState() => _InstaLoginState();
}

class _InstaLoginState extends State<InstaLogin> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF5c52d2), Color(0xFFcb2b83), Color(0xFFf7742c)],
        ),
      ),
      child: Column(
        children: [
          Spacer(),

          Padding(
            padding: const EdgeInsets.all(42.0),
            child: Column(
              children: [
                Image.asset("assets/insta.png", color: Colors.white),
                Container(
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                SizedBox(height: 10),
                Container(
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        "Forgotten password?",
                        textAlign: TextAlign.right,
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ],
                ),
                Container(
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          "Sign in",
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                ),
                // FilledButton(
                // onPressed: () => print("filled"),
                // style: FilledButton.styleFrom(
                // backgroundColor: Colors.blue,
                // fixedSize: const Size(600, 40), // Width, Height
                // ),
                // child: const Text('Sign in'),
                // ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Divider(thickness: 1.5, color: Colors.white),
                    ),
                    SizedBox(width: 15),
                    Text(
                      "OR",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        decoration: TextDecoration.none,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 20),
                    Expanded(
                      child: Divider(thickness: 1.5, color: Colors.white),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      "assets/fb.png",
                      width: 15,
                      color: Colors.white,
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        "Log in with Facebook",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Spacer(),
          Divider(thickness: 1, color: Colors.white),

          TextButton(
            onPressed: () {},
            child: Text(
              "Don't have an account? Sign in",
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}
