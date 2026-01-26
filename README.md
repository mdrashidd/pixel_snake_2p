<!DOCTYPE html>
<html lang="en">
<body>

<h1>🐍 Pixel Snake 2P</h1>
<p><strong>A Turn-Based Strategic Snake Battle Game built with Flutter</strong></p>
<h2>🎮 About the Project</h2>
<p>
Pixel Snake 2P is a two-player turn-based strategy game inspired by the classic Snake game,
but with a competitive twist.
Instead of continuous movement, players take turns, roll for steps, collect power-ups,
and strategically capture grid tiles. The goal is not just survival—but outsmarting your opponent.
This project focuses heavily on game logic, state management, grid manipulation,
and performance optimization using Flutter.
</p>
<h2>📥 Download the App</h2>
<p>
Get the latest release of <strong>Pixel Snake 2P</strong> here:
</p>
<p>
<a href="[https://github.com/mdrashidd/pixel_snake_2p/releases/download/v1.0.0/PixelSnake2P_v1.0.0.apk](https://release-assets.githubusercontent.com/github-production-release-asset/1118255741/05610c83-c90a-4de2-a509-459c4c485592?sp=r&sv=2018-11-09&sr=b&spr=https&se=2026-01-26T17%3A32%3A37Z&rscd=attachment%3B+filename%3DPixel_Snake_2P.apk&rsct=application%2Fvnd.android.package-archive&skoid=96c2d410-5711-43a1-aedd-ab1947aa7ab0&sktid=398a6654-997b-47e9-b12b-9515b896b4de&skt=2026-01-26T16%3A32%3A08Z&ske=2026-01-26T17%3A32%3A37Z&sks=b&skv=2018-11-09&sig=p2AifQBwusIWByXjTIslxBjJEGUsPboTO8HndCXL%2F4M%3D&jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmVsZWFzZS1hc3NldHMuZ2l0aHVidXNlcmNvbnRlbnQuY29tIiwia2V5Ijoia2V5MSIsImV4cCI6MTc2OTQ0NjkyOCwibmJmIjoxNzY5NDQ1MTI4LCJwYXRoIjoicmVsZWFzZWFzc2V0cHJvZHVjdGlvbi5ibG9iLmNvcmUud2luZG93cy5uZXQifQ.L3rbMqkQaKBV1iShFpMW1XM_iSzzi1EGSaP_FpvS_rY&response-content-disposition=attachment%3B%20filename%3DPixel_Snake_2P.apk&response-content-type=application%2Fvnd.android.package-archive)" 
   download 
   style="padding:10px 20px; background-color:#4CAF50; color:white; text-decoration:none; border-radius:5px;">
   Download APK
</a>

</p>
<p>Make sure to allow installation from unknown sources on your Android device to install the APK.</p>



<h2>✨ Key Features</h2>
<ul>
  <li><strong>🎯 Turn-Based Gameplay</strong><br>Players alternate turns with dynamically generated steps.</li>
  <li><strong>🧠 Strategic Movement</strong><br>Each move affects the grid, player stack, and opponent territory.</li>
  <li><strong>⚡ Power System</strong><br>Collect power tiles to gain advantages and escape deadly situations.</li>
  <li><strong>🟥🟦 Territory Coloring System</strong><br>Grid tiles change color based on player movement and battles.</li>
  <li><strong>🐍 Smart Snake Collision Handling</strong><br>Self-bite and opponent-bite logic handled without breaking gameplay.</li>
  <li><strong>🏆 Win Condition Detection</strong><br>Automatic win detection with restart and navigation options.</li>
  <li><strong>🎨 Dynamic UI Feedback</strong><br>Background color changes instantly based on whose turn it is.</li>
</ul>

<h2>🧩 Game Mechanics Overview</h2>
<h3>🔄 Turn System</h3>
<ul>
  <li>Only the active player can move.</li>
  <li>Turns automatically switch when steps reach zero.</li>
  <li>UI updates immediately on turn change.</li>
</ul>
<h3>🧱 Grid System</h3>
<ul>
  <li>12 × 12 grid (144 tiles)</li>
  <li>Each tile tracks:
    <ul>
      <li>Owner</li>
      <li>Color</li>
      <li>Power status</li>
    </ul>
  </li>
</ul>

<h3>🐍 Stack-Based Snake Logic</h3>
<ul>
  <li>Each player maintains a stack of visited tiles.</li>
  <li>Collisions trigger stack trimming instead of game freeze.</li>
  <li>Power determines how much damage a player can absorb.</li>
</ul>

<h3>⚡ Power Tiles</h3>
<ul>
  <li>Randomly generated on the grid.</li>
  <li>Increase player power when collected.</li>
  <li>Power affects collision outcomes.</li>
</ul>

<h2>🛠 Tech Stack</h2>
<ul>
  <li><strong>Framework:</strong> Flutter</li>
  <li><strong>Language:</strong> Dart</li>
  <li><strong>State Management:</strong> Stateful Widgets + GlobalKeys</li>
  <li><strong>Architecture:</strong> Widget-driven game logic</li>
</ul>

<h2>📂 Project Structure</h2>
<pre>
lib/
├── pages/
│   ├── home_page.dart
│   ├── setting_page.dart
│   └── splash_page.dart
├── states/
│   ├── player.dart
│   └── stack.dart
├── theme/
│   ├── colors.dart
│   ├── fonts.dart
│   └── textStyle.dart
├── widgets/
│   ├── grid_builder.dart
│   ├── buttons.dart
│   ├── power.dart
│   ├── steps.dart
│   └── field.dart
├── keys.dart
└── main.dart
</pre>

<h2>🚀 How to Run the Project</h2>

<h3>Prerequisites</h3>
<ul>
  <li>Flutter SDK installed</li>
  <li>Android Emulator or Physical Device</li>
</ul>

<h3>Steps</h3>
<pre>
flutter pub get
flutter run
</pre>

<h3>Build Release APK</h3>
<pre>
flutter clean
flutter build apk --release
</pre>

<h2>📸 Screenshots</h2>
<p><img width="720" height="1600" alt="image" src="https://github.com/user-attachments/assets/972b335e-7db2-4fbf-a857-5e6425ecb4cd" />
<img width="720" height="1600" alt="image" src="https://github.com/user-attachments/assets/4d41ac34-887f-49e6-a22f-35a63209cb46" />
<img width="720" height="1600" alt="image" src="https://github.com/user-attachments/assets/7829d735-4a0d-476f-b9e0-a6dacddc2a5c" />


</p>

<h2>🎓 What I Learned</h2>
<ul>
  <li>Managing complex game state in Flutter</li>
  <li>Avoiding UI freezes caused by heavy setState logic</li>
  <li>Stack-based movement and collision handling</li>
  <li>Optimizing grid updates for smooth gameplay</li>
</ul>

<h2>🔮 Future Improvements</h2>
<ul>
  <li>🔊 Sound effects and animations</li>
  <li>🤖 Single-player mode with AI</li>
  <li>🌐 Online multiplayer</li>
  <li>🎨 Theme customization</li>
  <li>📊 Match statistics</li>
</ul>

<h2>👨‍💻 Author</h2>
<p>
<strong>Mohammad Rashid</strong><br>
Flutter Developer | Problem Solver | Student 
</p>

<p><em>“Games are just algorithms with personality.”</em></p>

</body>
</html>
