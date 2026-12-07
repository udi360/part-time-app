# Part Time

An Android app (built with Flutter) that connects **campaign managers** in Sri Lanka with **part-time workers**.

- **Managers** post vacancies: budget, headcount, pay per hour or per job, location, date and time. They see who applied, with star ratings and a *New* or *Experienced* label, filter, and select workers.
- **Part-timers** set up a profile with preferred areas and job types, browse jobs and tap **Bid** to apply at the posted pay.
- Selected workers join a **group chat** for the campaign, and both sides get **push notifications**.
- Payments are **not** in phase 1. Companies pay workers directly for now.

> **Status: step 1 of phase 1.** The app opens, you choose a role, and you can click around both sides using sample data. Sign-in, saving data, bidding, chat and notifications come in the next steps (see the roadmap at the bottom).

---

## How the code is organised

```
lib/
  main.dart                 Starts the app and tries to connect to Firebase
  app.dart                  App name, colours, first screen
  firebase_options.dart     Placeholder, replaced by `flutterfire configure`
  core/                     Shared helpers (theme, rupee and date formatting)
  models/                   The shapes of our data: Campaign, WorkerProfile, JobApplication, UserRole
  data/sample_data.dart     Pretend data until Firestore is connected
  features/
    welcome/                "I am hiring" or "I want work" screen
    manager/                Manager home and applicant list (with filters)
    worker/                 Worker home: find jobs, my bids
    shared/                 Pieces both sides use (campaign card, "coming soon")
test/                       Automatic checks (run with `flutter test`)
docs/data-model.md          How data will be stored in Firebase
```

Each *feature* folder holds the screens for one part of the app. When we add sign-in, it gets its own `features/auth/` folder, and so on.

---

## Setting up your computer (one time)

You need about 10 GB of free disk space and a good internet connection. These steps are for **Windows**. Mac is similar; the links show both.

### 1. Install Git
Download from <https://git-scm.com/downloads> and install with the default options. Git keeps the history of your code and talks to GitHub.

### 2. Install Android Studio
Download from <https://developer.android.com/studio> and install it. On first launch, let the setup wizard download the **Android SDK** (choose *Standard*).

Then, in Android Studio:
1. Go to **Settings → Plugins**, search **Flutter**, click **Install** (this also installs Dart). Restart.
2. Go to **Settings → Languages & Frameworks → Android SDK → SDK Tools**, tick **Android SDK Command-line Tools**, click **Apply**.

### 3. Install Flutter
Follow the official guide: <https://docs.flutter.dev/get-started/install> (pick *Windows → Android*). In short: download the Flutter zip, unzip it to `C:\src\flutter`, and add `C:\src\flutter\bin` to your **Path**.

Open a new terminal (Command Prompt or PowerShell) and run:

```
flutter doctor
flutter doctor --android-licenses
```

Answer `y` to the licences. Run `flutter doctor` again until **Flutter** and **Android toolchain** show green ticks. (A missing Chrome or Visual Studio is fine; we don't need them.)

### 4. Get this project and run it
```
git clone https://github.com/udi360/part-time-app.git
cd part-time-app
flutter pub get
```

Then either:
- **Use your Android phone:** turn on *Developer options* (tap *Build number* 7 times in *Settings → About phone*), turn on *USB debugging*, and plug it in with a USB cable. **Or**
- **Use an emulator:** in Android Studio open **Device Manager**, click **+ → Create virtual device**, pick a Pixel phone, and start it.

Now run:
```
flutter run
```

The app opens with a red "Firebase not connected yet" banner. That's expected until step 5. Tip: while it's running, change some text in the code, save, and press `r` in the terminal (*hot reload*) to see the change instantly.

To run the automatic checks: `flutter test`.

---

## 5. Connect Firebase

Firebase is Google's backend service. We will use it for sign-in (**Auth**), the database (**Firestore**), file uploads like profile photos (**Storage**) and push notifications (**Cloud Messaging**). You create the Firebase project with **your own Google account**. Never paste passwords or keys into a chat.

### 5a. Create the Firebase project
1. Go to <https://console.firebase.google.com> and sign in with your Google account.
2. Click **Create a project**. Name it `part-time-app`. You can turn Google Analytics off for now.
3. Wait for it to finish and click **Continue**.

### 5b. Turn on the services we need
In the Firebase console, from the left menu:
1. **Build → Authentication → Get started.** Enable **Email/Password** for now. Phone-number sign-in (handy in Sri Lanka) sends real SMS messages, which Firebase only allows on the paid *Blaze* plan, so we'll decide on that in step 2.
2. **Build → Firestore Database → Create database.** Choose location **asia-south1 (Mumbai)**, the closest to Sri Lanka, and start in **test mode**. (Test mode is open to anyone for 30 days; we lock it down with proper security rules in a later step.)
3. **Build → Storage → Get started.** If it asks you to upgrade to the *Blaze* plan, skip Storage for now; we'll come back to it when we add profile photos.

### 5c. Link the app to Firebase
Install two command-line tools (Node.js is needed for the first one: <https://nodejs.org>, choose LTS):

```
npm install -g firebase-tools
dart pub global activate flutterfire_cli
```

If `flutterfire` isn't found afterwards, add `%LOCALAPPDATA%\Pub\Cache\bin` to your Path and open a new terminal.

Then, inside the project folder:

```
firebase login
flutterfire configure
```

- `firebase login` opens your browser to sign in with your Google account.
- `flutterfire configure` asks which project to use (pick `part-time-app`) and which platforms (choose **android**; add ios later if needed). It replaces `lib/firebase_options.dart` and adds `android/app/google-services.json`.

Run `flutter run` again. The red banner is gone, which means Firebase is connected. 🎉

Commit the new files:
```
git add .
git commit -m "Connect Firebase"
git push
```

(These Firebase settings identify your project but are not passwords. Keep this repository **private** anyway, and never commit service-account keys, `.env` files or anything you were told to keep secret.)

---

## Roadmap for phase 1

1. ✅ **Project setup:** Flutter skeleton, two roles, sample screens, this guide
2. Sign-in (phone/email) and profiles for managers and workers
3. Managers post and edit vacancies (saved in Firestore)
4. Workers browse and filter jobs, tap Bid; managers filter and select applicants; jobs show as *Filled*
5. Group chat per campaign
6. Push notifications (new applicant, you were selected, new chat message)
7. Ratings after a job, then test with real users and publish to Google Play

Phase 2: in-app payments to workers' bank accounts.
