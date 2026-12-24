---
title: "7 Linux Automation Tricks I WISH I Knew Sooner"
source: "https://www.youtube.com/watch?v=7btB5pkhGHE"
author:
  - "[[StackMonsters]]"
published: 2026-11-24
created: 2026-11-25
description: "🐧 Try Linux free, right in your browser (nothing to install):https://stackmonsters.com/play/say-hello-lab?utm_source=youtube&utm_medium=description&utm_campaign=linux-automation-building-blocks💬"
tags:
  - "clippings"
---
![](https://www.youtube.com/watch?v=7btB5pkhGHE)

🐧 Try Linux free, right in your browser (nothing to install):  
https://stackmonsters.com/play/say-hello-lab?utm\_source=youtube&utm\_medium=description&utm\_campaign=linux-automation-building-blocks  
  
💬 Join the StackMonsters Discord:  
https://discord.com/invite/mZnttX7p7r  
  
7 Linux building blocks to automate anything on your server: cron jobs (crontab -e, reading 0 2 \* \* \*, \*/5 and 1-5, full paths, logging output, time zones, crontab.guru, journalctl -u cron), the at command for one-off jobs (at now + 1 hour, atq, at -c, atrm), phone notifications with ntfy and curl (&& and ||, Priority: high), logrotate (daily, rotate 7, compress, missingok, copytruncate, su root adm, logrotate -d and -f), systemd services that restart your app when it crashes (ExecStart, User, PYTHONUNBUFFERED, Restart=on-failure, RestartSec, WantedBy, systemctl enable --now, kill -9), flock to stop a job from running twice, and systemd timers, the modern replacement for cron (Type=oneshot, OnCalendar, Persistent=true, systemd-analyze calendar, systemctl list-timers).  
  
⏱️ Chapters  
0:00 7 building blocks to automate anything on Linux  
0:14 1. cron: run commands on a schedule  
0:43 Reading a cron schedule: 0 2 \* \* \*, \*/5 and 1-5  
1:21 3 cron gotchas: full paths, lost output, time zones  
2:18 crontab -l, crontab.guru and journalctl -u cron  
2:41 2. at: run a command once, later  
3:25 atq, at -c and atrm  
4:02 3. Phone notifications with ntfy  
4:38 Testing ntfy with curl  
4:50 && and ||: alerts for success and failure  
5:38 4. logrotate: keep logs from filling your disk  
6:11 Writing a logrotate config  
7:36 Testing with logrotate -d and -f  
8:12 What if your app crashes at night?  
8:58 5. systemd services: restart your app automatically  
10:12 Testing auto-restart with kill -9  
10:58 RestartSec and crash loops  
11:22 journalctl -u and daemon-reload  
11:40 6. flock: never run the same job twice  
12:44 Testing flock  
13:05 7. systemd timers: the modern replacement for cron  
14:11 Persistent=true and overlapping runs  
14:32 systemd-analyze calendar, enable and list-timers  
15:37 Automate it  
  
#linux #automation #cron #systemd #bash #sysadmin #homelab #linuxserver

## Transcript

### 7 building blocks to automate anything on Linux

**0:00** · If you're like me, you love automating repetitive tasks on your computer. By the end of this video, you'll learn seven of the most useful building blocks to automate anything you can think of on Linux. Let's get into it. Starting from the basics, say you run a backup script by hand every evening, but some days you forget. Craw is a background service that fixes that problem. It runs commands on a schedule and it's already installed on almost every Linux server.

### 1\. cron: run commands on a schedule

**0:29** · Run cron tab-e to open your own list of scheduled jobs. Each line is a schedule, then a command. The schedule is five fields. Minute, hour, day of the month, month, and day of the week. For example, let's try this line 0 2 star star. Then the full path to your script like /home/ubuntu/backup.sh.

### Reading a cron schedule: 0 2 \* \* \*, \*/5 and 1-5

**0:56** · This runs at minute zero of hour 2, which is 2:00 a.m. A star means every.

**1:03** · So this happens at 2:00 a.m. every day of every month. You can get really specific with those five fields. For example, star5 in the minute field means every 5 minutes and 1-5 in the last field means Monday to Friday only. There are three important details that trip up most people using cron though. First, cron doesn't load your normal shell setup, so always use full paths and make sure your script is executable by running chmod plus x on it.

### 3 cron gotchas: full paths, lost output, time zones

**1:34** · Second, cron tries to email anything your job prints.

**1:41** · And since most servers don't have email setup, that output just gets thrown away. So at the end of the line add two greater than signs and a log file path.

**1:51** · Then two greater than amperand 1. The two greater than signs add the output to the end of the log and two greater than ampersand 1 sends errors to the same log as well. Third cron uses the server's time zone and most cloud servers run on UTC. run time date ctl to check or your 2 a.m. backup might run at a completely different hour than you expect. If you want to see the jobs you have set up with cron, run cronab-l.

### crontab -l, crontab.guru and journalctl -u cron

**2:23** · And if you're ever not sure what a schedule means, paste it into cronab.guru to see it in plain English. Finally, to check that a job actually ran, run journalctl.

**2:37** · You'll see a line every time cron starts one of your commands. Moving on at number two is at for scheduling a one-off command for later. Craw is for jobs that repeat. But sometimes you want something to happen one time like closing a firewall port you only opened for testing. If at isn't installed, run pseudoapp install at.

### 2\. at: run a command once, later

**2:58** · Then we can run echo ufwde delete allow 5000/tcp in quotes and pipe that into pseudo at now + 1 hour at saves that command and runs it as root 1 hour from now even if you've logged out and closed your laptop at understands plane times 2 like at 300 p.m. tomorrow at midnight or now plus 30 minutes. Run pseudoatq to see the jobs waiting to run.

### atq, at -c and atrm

**3:28** · Each line shows a job number and the time it will run. To see exactly what a job will do, run pseudo at- c then the job number. Your command is at the very bottom of that output. To cancel a job, run pseudoatrm followed by the job number. like cron at tries to email you what your command printed. So on most servers that output is gone. Send it to a log file in the same way if you need to see what happened.

**3:59** · Now we can rest easy knowing the port will close itself. Number three is getting a notification on your phone when a job finishes. Say you start a backup that takes an hour and you keep going back to the terminal to see if it's done. Instead, just install the free NTFY app on your phone and subscribe to a topic with a long random name that only you know. Anyone who knows your topic name can read your messages and send you fake ones, which is why the name should be long and random, like a UYU ID, for example.

### 3\. Phone notifications with ntfy

**4:30** · Just to be safe, I'd recommend not sending sensitive data either, and sticking to simple alerts. To test it, run curl-ash dello in quotes, then ntfy.sh/ and your topic name. Your phone should buzz within a second or two. Now run your real command followed by two amperands. Then the same curl but with backup done.

### Testing ntfy with curl

### and ||: alerts for success and failure

**4:57** · Two amperands mean run the next command only if the first one succeeded. So when the backup finishes, your phone buzzes. To hear about failures too, add two pipe characters at the end, followed by another curl that sends backup failed. Two pipes mean run the next command if anything before it failed. You can also make failures stand out.

**5:20** · Add dash capital H then priority high in quotes to the failure curl and your phone vibrates longer and shows it as a popup. This isn't just for commands you type. Put the same line at the end of a cron job and every scheduled run reports back to your phone. Number four is log rotate. Say your app writes to a log file in /var/log and after a few months that one file is so big it fills your disk.

### 4\. logrotate: keep logs from filling your disk

**5:49** · Log rotate is already on most Linux servers and it renames, compresses, and deletes old log files on a schedule. It already handles your systems own logs. Run ls/etc/log rotate.d and you'll see a config file for things like apt and ufw. Let's create one more file in that folder called my app. Inside, put the path to your log file.

### Writing a logrotate config

**6:17** · Then these settings inside curly braces daily rotate 7 compress missing. Okay. copy, truncate and su root adm daily means rotate once a day and rotate seven keeps the last seven old logs and deletes anything older. Compress shrinks the old logs with gzip and missing okay means don't throw an error if the log doesn't exist yet.

**6:44** · Copy truncate copies the log then empties the original so your app can keep writing to the same file without a restart. The catch is that a few lines written between the copy and the empty can get lost. For a small app, that's fine. But software like EngineX uses a postrotate script instead, which tells the program to reopen its log file. The last line su ADM tells log rotate which user and group to rotate the logs as.

**7:13** · On Ubuntu, the SIS log group can write to the var log folder. So log rotate refuses to touch it unless you set this.

**7:25** · Ubuntu's main log rotate config already has that line. But when you test your file on its own, the main config doesn't load. So without it, your test just fails with an error. Test your config with pseudo log rotate-d then the path to your config. - d is a dry run that shows what it would do without touching anything. When that looks right, run it for real with -ashf instead, which forces a rotation.

### Testing with logrotate -d and -f

**7:51** · List your log folder and you'll see my app.log, which is now empty, next to myapp.log.1.gz, which is the old log compressed. You don't need to schedule anything yourself because log rotate already runs once a day and picks up your new config. But all of this assumes your app is still running. What if it crashes in the middle of the night?

### What if your app crashes at night?

**8:17** · Right now, it stays down until you notice, and that could be hours later, but the next trick fixes that by making it come back on its own.

**8:27** · Now, if you're serious about a career in tech, stackmonsters.com has structured career paths that take you from Linux to Kubernetes, the cloud, and beyond. Every path starts with our Linux course, and you can try the first chapter for free. You run real commands in labs right in your browser. You get instant feedback and nothing you break is real. To try your first lab, scan the QR code or click the first link in the description.

### 5\. systemd services: restart your app automatically

**8:59** · So, back to how to make sure your app doesn't stay down all night long. Here comes number five. Systemdervices.

**9:07** · To create one, make a file called myapp.service service in /c/systemd/system.

**9:15** · Under a service section, set exec start to the full command like the one on the screen. Set user to Ubuntu so the app doesn't run as root. Then set environment to Python unbuffered equals 1. Without it, Python holds what your app prints in memory instead of sending it to the logs right away. And if the app crashes, those lines are lost. Then set restart to on-ash failure and restart SEC to five.

**9:42** · Restart on failure means if the app exits with an error or crashes, systemd waits 5 seconds and starts it again. Under an install section, set wanted by to multi--user.target, which means start it every time the server boots. Turn it on with pseudo systemctl enable- app. enable makes it start on boot and d- Now starts it right away. Now let's test it.

### Testing auto-restart with kill -9

**10:13** · Run systemctl status my app and find the line that says main p ID. That's your app's process ID. Run pseudo killill-9.

**10:25** · Then that number 9 kills the process instantly the same way a hard crash would. Make sure you use -ash9 here. A plain kill asks the app to shut down normally and systemd counts that as a clean exit so it won't restart it. Run the status command again right away and it says activating auto restart. 5 seconds later it's active again with a new process ID. If you stop it yourself with systemctl stop, it stays stopped because that isn't a failure.

**10:56** · Restart sec also protects you from a crash loop.

### RestartSec and crash loops

**11:02** · By default, systemd only waits a tenth of a second between restarts. So, an app that crashes on startup restarts five times in under a second, and systemd gives up on it. With 5 seconds between tries, it keeps trying until whatever it depends on, like a database, comes back.

**11:21** · To find out why it crashed, run journal ctl- my app to see everything the app printed, including the error right before it died. If you edit the service file later, run pseudo systemctl damon-reload first, so systemd sees the change.

### journalctl -u and daemon-reload

### 6\. flock: never run the same job twice

**11:41** · Number six is flock for stopping a job from running twice at the same time. Say you change your backup to run every hour, but one night there's a lot more data and it takes an hour and a half.

**11:54** · Craw doesn't check if the last run finished, so it starts a second copy on top of the first one. Now two backups are writing the same files at the same time and you can end up with a broken backup. Flock fixes this with a lock and it's already installed on almost every Linux server. In your cron tab line, put slash usr/bin/flock-n then a lock file path like slashtmp/backup.lock right before the path to your script.

**12:26** · Flock grabs the lock then runs your script. If another copy is still holding the lock, dash n means give up right away instead of waiting in line. The lock is released the moment your script exits, even if it crashes. So, one failed run can't block every run after it. To test it, run that same flock command in one terminal. And while the backup is still running, run it again in a second terminal. The second one exits right away without starting anything.

### Testing flock

**12:57** · Run echo dollar sign question mark right after and it prints one, which means flock refused to start a second copy.

### 7\. systemd timers: the modern replacement for cron

**13:05** · Number seven is systemd timers, the modern replacement for cron. Say your home server is off at 2 a.m. when your nightly backup is supposed to run. Cron just skips it and you don't find out until you need that backup. A systemd timer is two small files in /c/systemd/system.

**13:27** · The first is backup.service which says what to run. Under a service section, set exec start to the path of your script and type to oneshot. Oneshot tells systemd this is a job that runs and finishes, not an app that stays running like the one in trick 5. The second is backup.

**13:49** · Which says when to run it. Under a timer section, set on calendar to 02 col 0 0 which means 2 a.m. every day and set persistent to true. Then add an install section with wanted by set to timers.target.

**14:07** · So enable knows to start the timer every time the server boots. Persistent true is the part cron doesn't have. If the machine was off when the job was due, the job runs as soon as it starts back up. Timers also handle the problem from trick 6 on their own. If the backup is still running when the timer goes off again, systemd won't start a second copy. So you don't need flock here.

### Persistent=true and overlapping runs

### systemd-analyze calendar, enable and list-timers

**14:32** · Before you trust the schedule, run systemdanalyze calendar, then the schedule in quotes.

**14:39** · It prints the next time it will run. And if your server isn't on UTC, it shows the UTC time, too. Timers still use the server's time zone, just like cron, but now you can see exactly when it'll run before it surprises you. Turn the timer on with pseudo systemctl enable d-now backup timer. You don't have to wait until 2:00 a.m. to test it.

**15:05** · Run pseudo systemctl start backup.service and the backup runs right now. Run systemctl list-timers to see every timer on the server and when it runs next. You'll see yours plus a few that came with the server like the two apt timers that run unattended upgrades and the log rotate timer from trick 4. Every run also gets logged. So journalctlu backup.service shows you all the output.

**15:35** · Now that your automation skills have leveled up, if you ever catch yourself typing the same command three times, it's time to automate it. And if you want a structured way to learn Linux, networking, the cloud, and more, stackmonsters.com gives you real labs right in your browser, and it's free to get started.

### Automate it

**15:56** · Thanks for watching. Subscribe for more, and I'll see you in the next one.