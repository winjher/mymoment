echo "# Lepvision-Go-Marinduque" >> README.md
git init
git add README.md
git commit -m "first commit"
git branch -M main
git remote add origin https://github.com/winjher/Lepvision-Go-Marinduque.git
git push -u origin main  git remote add origin https://github.com/winjher/Lepvision-Go-Marinduque.git
git branch -M main
git push -u origin main


The fastest route is **Capacitor**. It's a Node.js tool that wraps your existing `index.html` into a real Android/iOS app, so you reuse everything you've built.

**Step 1: Install tools**

- Node.js 20+ and Git
- Android Studio (for Android). iOS needs a Mac with Xcode.

**Step 2: Get your project**

```bash
git clone https://github.com/winjher/Lepvision-Go-Marinduque.git
cd Lepvision-Go-Marinduque
```

**Step 3: Put the web files in a `www` folder**

```bash
mkdir www
mv index.html www/
```

If you have other files (images, CSS), move them into `www` too.

**Step 4: Initialize Node and install Capacitor**

```bash
npm init -y

{
  "name": "lepvision-go-marinduque",
  "version": "1.0.0",
  "description": "echo \"# Lepvision-Go-Marinduque\" >> README.md\r git init\r git add README.md\r git commit -m \"first commit\"\r git branch -M main\r git remote add origin https://github.com/winjher/Lepvision-Go-Marinduque.git\r git push -u origin main  git remote add origin https://github.com/winjher/Lepvision-Go-Marinduque.git\r git branch -M main\r git push -u origin main",
  "main": "index.js",
  "scripts": {
    "test": "echo \"Error: no test specified\" && exit 1"
  },
  "repository": {
    "type": "git",
    "url": "git+https://github.com/winjher/Lepvision-Go-Marinduque.git"
  },
  "keywords": [],
  "author": "",
  "license": "ISC",
  "type": "commonjs",
  "bugs": {
    "url": "https://github.com/winjher/Lepvision-Go-Marinduque/issues"
  },
  "homepage": "https://github.com/winjher/Lepvision-Go-Marinduque#readme"
}
npm install @capacitor/core @capacitor/android
{
  "name": "lepvision-go-marinduque",
  "version": "1.0.0",
  "description": "echo \"# Lepvision-Go-Marinduque\" >> README.md\r git init\r git add README.md\r git commit -m \"first commit\"\r git branch -M main\r git remote add origin https://github.com/winjher/Lepvision-Go-Marinduque.git\r git push -u origin main  git remote add origin https://github.com/winjher/Lepvision-Go-Marinduque.git\r git branch -M main\r git push -u origin main",
  "main": "index.js",
  "scripts": {
    "test": "echo \"Error: no test specified\" && exit 1"
  },
  "repository": {
    "type": "git",
    "url": "git+https://github.com/winjher/Lepvision-Go-Marinduque.git"
  },
  "keywords": [],
  "author": "",
  "license": "ISC",
  "type": "commonjs",
  "bugs": {
    "url": "https://github.com/winjher/Lepvision-Go-Marinduque/issues"
  },
  "homepage": "https://github.com/winjher/Lepvision-Go-Marinduque#readme"
}




added 3 packages, and audited 4 packages in 9s
npm install -D @capacitor/cli
{
  "name": "lepvision-go-marinduque",
  "version": "1.0.0",
  "description": "echo \"# Lepvision-Go-Marinduque\" >> README.md\r git init\r git add README.md\r git commit -m \"first commit\"\r git branch -M main\r git remote add origin https://github.com/winjher/Lepvision-Go-Marinduque.git\r git push -u origin main  git remote add origin https://github.com/winjher/Lepvision-Go-Marinduque.git\r git branch -M main\r git push -u origin main",
  "main": "index.js",
  "scripts": {
    "test": "echo \"Error: no test specified\" && exit 1"
  },
  "repository": {
    "type": "git",
    "url": "git+https://github.com/winjher/Lepvision-Go-Marinduque.git"
  },
  "keywords": [],
  "author": "",
  "license": "ISC",
  "type": "commonjs",
  "bugs": {
    "url": "https://github.com/winjher/Lepvision-Go-Marinduque/issues"
  },
  "homepage": "https://github.com/winjher/Lepvision-Go-Marinduque#readme"
}




added 3 packages, and audited 4 packages in 9s

found 0 vulnerabilities


added 96 packages, and audited 100 packages in 41s

11 packages are looking for funding
  run `npm fund` for details

1 high severity vulnerability

To address all issues, run:
  npm audit fix

Run `npm audit` for details.
```
Wrote to C:\Users\Legal_Office\Documents\GitHub\Lepvision-Go-Marinduque\package.json:

{
  "name": "lepvision-go-marinduque",
  "version": "1.0.0",
  "description": "echo \"# Lepvision-Go-Marinduque\" >> README.md\r git init\r git add README.md\r git commit -m \"first commit\"\r git branch -M main\r git remote add origin https://github.com/winjher/Lepvision-Go-Marinduque.git\r git push -u origin main  git remote add origin https://github.com/winjher/Lepvision-Go-Marinduque.git\r git branch -M main\r git push -u origin main",
  "main": "index.js",
  "scripts": {
    "test": "echo \"Error: no test specified\" && exit 1"
  },
  "repository": {
    "type": "git",
    "url": "git+https://github.com/winjher/Lepvision-Go-Marinduque.git"
  },
  "keywords": [],
  "author": "",
  "license": "ISC",
  "type": "commonjs",
  "bugs": {
    "url": "https://github.com/winjher/Lepvision-Go-Marinduque/issues"
  },
  "homepage": "https://github.com/winjher/Lepvision-Go-Marinduque#readme"
}




added 3 packages, and audited 4 packages in 9s

found 0 vulnerabilities


added 96 packages, and audited 100 packages in 41s

11 packages are looking for funding
  run `npm fund` for details

1 high severity vulnerability

To address all issues, run:
  npm audit fix

Run `npm audit` for details.

# npm audit report
\
tar  <=8.0.1
Severity: high
node-tar UnpackSync never completes sync-stream extraction after any failing entry (PEND/UNPEND imbalance) - https://github.com/advisories/GHSA-25mm-r35j-6hgm
node-tar: Symlink containment bypass via nested symlink + '..' (lexical linkpath check) - https://github.com/advisories/GHSA-mhqm-9wj8-w7r4
node-tar: Symlink linkpath containment bypass via entry paths ending in '/.' - https://github.com/advisories/GHSA-jmj2-9c5q-vw73
node-tar: SymbolicLink extraction escapes the extraction directory on non-Windows hosts via a backslash separator differential - https://github.com/advisories/GHSA-hqgx-p3r3-2cfg
node-tar: Symlink linkpath escape check is lexical: '..' after an in-archive symlink creates symlinks outside the extraction directory - https://github.com/advisories/GHSA-gvrf-jx37-rjv5
node-tar: Nested symlink target can escape node-tar extraction root - https://github.com/advisories/GHSA-6wwr-g865-f46r
node-tar: Symlink target escapes the extraction directory through an in-archive symlink chain - https://github.com/advisories/GHSA-4pf9-5fpx-xmr6
node-tar: Symlink containment bypass via chained symlinks lets tar.x() create links that resolve outside the extraction directory (regression since 7.5.5) - https://github.com/advisories/GHSA-3wwj-8j6r-q339
node-tar async extraction deadlocks permanently when an entry's linkpath is a hierarchical relative of its own path - https://github.com/advisories/GHSA-98v3-7xjr-fg83
node-tar: Incomplete NUL-byte truncation in ustar, GNU, and PAX names causes name differentials and async crashes - https://github.com/advisories/GHSA-wpwg-r92p-fjjh
node-tar parses PAX extended headers by newline-splitting instead of length-delimiting, causing record dropping and forged-field injection - https://github.com/advisories/GHSA-rgjp-p5j7-w36x
node-tar: Archive framing differential from PAX size still being applied to GNU/PAX meta entries via ReadEntry and related size/precedence inconsistencies - https://github.com/advisories/GHSA-qv2w-fc3h-pm27
node-tar: ReadEntry pending PAX size reapplication permits metadata-body file smuggling  - https://github.com/advisories/GHSA-p96f-8xj2-g85p
node-tar: Newline injection in PAX extended-header records enables entry-attribute forgery (path overwrite → npm postinstall RCE on Windows) - https://github.com/advisories/GHSA-mpg7-vg3p-wc3m
node-tar: Global PAX extended header injects attacker-controlled linkpath into tar.Parser entries, bypassing strict-mode validation - https://github.com/advisories/GHSA-ffhw-4r4q-5cwv
node-tar: A small archive exhausts memory or CPU through path-reservation bookkeeping - https://github.com/advisories/GHSA-7c32-79xj-j3jp
node-tar crashes the process with an uncaught exception on a 4-byte zstd magic header when the Node runtime lacks native zstd - https://github.com/advisories/GHSA-72fp-85cc-g945
node-tar PathReservations.getDirs() quadratic memory amplification via unbounded symlink linkpath depth — uncatchable OOM process kill - https://github.com/advisories/GHSA-xm6h-2993-3ch9
node-tar: Decompression within the ratio limit is buffered in memory without backpressure, and zero-size entries queue without bound - https://github.com/advisories/GHSA-9hmx-4f52-v64x
node-tar: Denial of service via unbounded memory allocation bypassing maxDecompressionRatio - https://github.com/advisories/GHSA-9239-v992-p74f
node-tar async extract: deep symlink linkpath reaches quadratic getDirs, causing uncatchable heap-exhaustion DoS - https://github.com/advisories/GHSA-5qxq-cgm8-6j7r
node-tar: Uncapped linkpath drives quadratic getDirs in async path reservation causing uncatchable OOM DoS - https://github.com/advisories/GHSA-343g-5v7x-x325
fix available via `npm audit fix`
node_modules/tar

1 high severity vulnerability

To address all issues, run:
  npm audit fix

**Step 5: Configure the app**

```bash
npx cap init "LepVision Marinduque" com.lepvision.marinduque --web-dir=www
```
Wrote to C:\Users\Legal_Office\Documents\GitHub\Lepvision-Go-Marinduque\package.json:

{
  "name": "lepvision-go-marinduque",
  "version": "1.0.0",
  "description": "echo \"# Lepvision-Go-Marinduque\" >> README.md\r git init\r git add README.md\r git commit -m \"first commit\"\r git branch -M main\r git remote add origin https://github.com/winjher/Lepvision-Go-Marinduque.git\r git push -u origin main  git remote add origin https://github.com/winjher/Lepvision-Go-Marinduque.git\r git branch -M main\r git push -u origin main",
  "main": "index.js",
  "scripts": {
    "test": "echo \"Error: no test specified\" && exit 1"
  },
  "repository": {
    "type": "git",
    "url": "git+https://github.com/winjher/Lepvision-Go-Marinduque.git"
  },
  "keywords": [],
  "author": "",
  "license": "ISC",
  "type": "commonjs",
  "bugs": {
    "url": "https://github.com/winjher/Lepvision-Go-Marinduque/issues"
  },
  "homepage": "https://github.com/winjher/Lepvision-Go-Marinduque#readme"
}




added 3 packages, and audited 4 packages in 9s

found 0 vulnerabilities


added 96 packages, and audited 100 packages in 41s

11 packages are looking for funding
  run `npm fund` for details

1 high severity vulnerability

To address all issues, run:
  npm audit fix

Run `npm audit` for details.

# npm audit report
\
tar  <=8.0.1
Severity: high
node-tar UnpackSync never completes sync-stream extraction after any failing entry (PEND/UNPEND imbalance) - https://github.com/advisories/GHSA-25mm-r35j-6hgm
node-tar: Symlink containment bypass via nested symlink + '..' (lexical linkpath check) - https://github.com/advisories/GHSA-mhqm-9wj8-w7r4
node-tar: Symlink linkpath containment bypass via entry paths ending in '/.' - https://github.com/advisories/GHSA-jmj2-9c5q-vw73
node-tar: SymbolicLink extraction escapes the extraction directory on non-Windows hosts via a backslash separator differential - https://github.com/advisories/GHSA-hqgx-p3r3-2cfg
node-tar: Symlink linkpath escape check is lexical: '..' after an in-archive symlink creates symlinks outside the extraction directory - https://github.com/advisories/GHSA-gvrf-jx37-rjv5
node-tar: Nested symlink target can escape node-tar extraction root - https://github.com/advisories/GHSA-6wwr-g865-f46r
node-tar: Symlink target escapes the extraction directory through an in-archive symlink chain - https://github.com/advisories/GHSA-4pf9-5fpx-xmr6
node-tar: Symlink containment bypass via chained symlinks lets tar.x() create links that resolve outside the extraction directory (regression since 7.5.5) - https://github.com/advisories/GHSA-3wwj-8j6r-q339
node-tar async extraction deadlocks permanently when an entry's linkpath is a hierarchical relative of its own path - https://github.com/advisories/GHSA-98v3-7xjr-fg83
node-tar: Incomplete NUL-byte truncation in ustar, GNU, and PAX names causes name differentials and async crashes - https://github.com/advisories/GHSA-wpwg-r92p-fjjh
node-tar parses PAX extended headers by newline-splitting instead of length-delimiting, causing record dropping and forged-field injection - https://github.com/advisories/GHSA-rgjp-p5j7-w36x
node-tar: Archive framing differential from PAX size still being applied to GNU/PAX meta entries via ReadEntry and related size/precedence inconsistencies - https://github.com/advisories/GHSA-qv2w-fc3h-pm27
node-tar: ReadEntry pending PAX size reapplication permits metadata-body file smuggling  - https://github.com/advisories/GHSA-p96f-8xj2-g85p
node-tar: Newline injection in PAX extended-header records enables entry-attribute forgery (path overwrite → npm postinstall RCE on Windows) - https://github.com/advisories/GHSA-mpg7-vg3p-wc3m
node-tar: Global PAX extended header injects attacker-controlled linkpath into tar.Parser entries, bypassing strict-mode validation - https://github.com/advisories/GHSA-ffhw-4r4q-5cwv
node-tar: A small archive exhausts memory or CPU through path-reservation bookkeeping - https://github.com/advisories/GHSA-7c32-79xj-j3jp
node-tar crashes the process with an uncaught exception on a 4-byte zstd magic header when the Node runtime lacks native zstd - https://github.com/advisories/GHSA-72fp-85cc-g945
node-tar PathReservations.getDirs() quadratic memory amplification via unbounded symlink linkpath depth — uncatchable OOM process kill - https://github.com/advisories/GHSA-xm6h-2993-3ch9
node-tar: Decompression within the ratio limit is buffered in memory without backpressure, and zero-size entries queue without bound - https://github.com/advisories/GHSA-9hmx-4f52-v64x
node-tar: Denial of service via unbounded memory allocation bypassing maxDecompressionRatio - https://github.com/advisories/GHSA-9239-v992-p74f
node-tar async extract: deep symlink linkpath reaches quadratic getDirs, causing uncatchable heap-exhaustion DoS - https://github.com/advisories/GHSA-5qxq-cgm8-6j7r
node-tar: Uncapped linkpath drives quadratic getDirs in async path reservation causing uncatchable OOM DoS - https://github.com/advisories/GHSA-343g-5v7x-x325
fix available via `npm audit fix`
node_modules/tar

1 high severity vulnerability

To address all issues, run:
  npm audit fix

\ Creating capacitor.config.json in C:\Users\Legal_Office\Documents\GitHub\Lepvision-Go-Marind√ Creating capacitor.config.json in C:\Users\Legal_Office\Documents\GitHub\Lepvision-Go-Marinduque in 10.06ms
[success] capacitor.config.json created!

Next steps:
https://capacitorjs.com/docs/getting-started#where-to-go-next
[?] Join the Ionic Community! 💙
    Connect with millions of developers on the Ionic Forum and get access to live events, news
    updates, and more.
? Create free Ionic account? » (Y/n)

**Step 6: Add Android**

```bash
npx cap add android
```

**Step 7: Set your real endpoint**

In `www/index.html`, set `CFG.ENDPOINT` to your Apps Script web app URL. Also replace the placeholder phone and email. Without the endpoint, bookings and seller forms won't be saved.

**Step 8: Sync and open**

```bash
npx cap sync
npx cap open android
```

**Step 9: Run it**

In Android Studio, pick an emulator or a USB-connected phone (with USB debugging on) and press ▶ Run.

**Step 10: Build the release**

In Android Studio: **Build → Generate Signed Bundle / APK**. Create a keystore and keep it safe. Use **AAB** for Google Play, or **APK** to share directly.

**After editing the HTML later**, run:

```bash
npx cap sync
```

then rebuild.

**Things to check:**

- The Google Maps iframe and Apps Script calls need internet, which Capacitor enables by default.
- Set the app icon and splash screen with `npm i -D @capacitor/assets`, then `npx capacitor-assets generate`.
- Google Play needs a privacy policy URL. 
