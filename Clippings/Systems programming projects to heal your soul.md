---
title: "Systems programming projects to heal your soul"
source: "https://www.youtube.com/watch?v=PE8nJxZq2qI"
author:
  - "[[bigboxSWE]]"
published: 2026-11-13
created: 2026-11-13
description: "Click this link https://boot.dev/?promo=BIGBOXSWE and use my code BIGBOXSWE to get 25% off your first payment for boot.dev.Music is being gatekept per usual.ReferencesTwitter (for AI chuds): http"
tags:
  - "clippings"
---
![](https://www.youtube.com/watch?v=PE8nJxZq2qI)

Click this link https://boot.dev/?promo=BIGBOXSWE and use my code BIGBOXSWE to get 25% off your first payment for boot.dev.  
  
Music is being gatekept per usual.  
  
References  
Twitter (for AI chuds): https://twitter.com  
Duckduckgo No AI: https://noai.duckduckgo.com/  
C language reference: https://cppreference.com/c  
Write a shell in C: https://brennan.io/2015/01/16/write-a-shell-in-c/  
Build your own text editor: https://viewsourcecode.org/snaptoken/kilo/01.setup.html  
Kilo text editor: https://github.com/snaptoken/kilo-tutorial  
Write your own memory allocator: https://arjunsreedharan.org/post/148675821737/memory-allocators-101-write-a-simple-memory  
Don't take the black pill: https://www.youtube.com/watch?v=zLZwpH5lCD4

## Transcript

**0:00** · these three projects. That's it. You can end the video right now. It seems like you guys really, really like systems programming. So, today I'm going to show you three small system programming projects. These will hopefully teach you something new about systems programming, let you understand when someone's being dumb online, or just revive your soul and help you use that brain that you've turned to mush. I will be using C for most of the examples in this video.

**0:22** · That's only because I have a bias for C.

**0:24** · You can do these projects in any low-level language you want, and they're small enough to be written by hand, not prompted. If that triggers your inner AI chud, Twitter is that way. I've provided guides for each of these projects. But if you're still stuck, don't just run to your daddy claude. Try to use the documentation or a reference book for this language. And if you must look something up, Duck.Go has a no AI version, which doesn't force feed you solutions and gives you access to the holy grail of programming resources, blogs from millennials. With that out of the way, let's look at our first project, build your own shell. The shell has become one of the most important pieces of software as of late.

**0:55** · It simply used to be a tool to delete your node modules directory and run the start script for your project. Nowadays, if you use it right, you can get a lot more out of your agents and tokens. And if you use it incorrectly, you can mistakenly brute force a dro. The shell itself is a relatively simple program on the surface. It reads your command and asks the operating system to do it. But building one teaches you how processes work, how programs receive arguments, and how to handle input and memory in low-level languages. To get started, all you have to do is write a loop that prints a prompt and read what the user does.

**1:25** · Then you take that user input and split it into a command and its arguments. So if someone writes the canonical ls-l, ls is the command and -l is the argument. From there, you can create a child process and launch the requested program inside it, your shell waits for the program to finish and then it displays a prompt again. Commands like ls, cat, gp, and mkdur already exist on your computer. Is it make dur or mkder? Anyway, the only exception are commands like cd and exit. These change the shell itself, so you'll need to handle those directly. This guide by Steven Brennan is a great resource to get started.

**1:56** · It comes with a GitHub repo as well. Now, while building your shell can be very fun, it's a very deep iceberg. It's very similar to the next project. Build your own text editor.

**2:05** · Now, before you flip at me, Big Box, how the heck is building a text editor a small beginner project? Look up the word scope. A gingerbread house and this are both houses. You don't need to build the next Neoim. You don't need to build the next Emacs. Why anyone would do that is beyond me. You don't even need that much code to build a text editor. This text editor called Kilo is written under 1,000 lines of code. It's an excellent resource to learn how to do it on itself and a fun project to use. This guide covers how Kilo was made and how you can make a super similar one. It's less than 200 steps and goes over everything in detail.

**2:35** · Text editors are a great way to learn how to leverage an input device, how you can read and write files, manage text in memory. Let's face it, saying you wrote a text editor is a pretty cool flex. Building your own memory allocator. Now, while this is more technical, you'll thank your local garbageman after seeing this one. You see, when you call Malik, something has to find space for your data. And when you call free, something has to track that space so it can be reused. You are building that something. Building your own memory allocator teaches you about pointers, memory layout, and how to manage memory. All that freaky stuff you see anime profile pictures do on GitHub.

**3:07** · This is that thing. To get started, give your allocator a chunk of memory to manage. Keep a list of blocks and track how large each one is and whether it's available. When someone requests memory, find a block large enough to hold it.

**3:18** · Store that block size and availability in a header. Then return a pointer to the usable space after it. When the block gets freed again, find its header and mark it available. Freeing it doesn't necessarily return the memory to the operating system. Your allocator can keep it for another request. And that's basically your MVP. Now, while this looks cool with fast edits and shiny graphics, this took me a really long time to understand, but this guide by Arjgin is an excellent resource to wrap your head around it in one go.

**3:41** · Fundamentally, you don't have to do all of these projects. The idea is for you to do one and let your instincts guide you. The best thing you can do from this video is gain exposure to the systems world and start developing the urge to build your own tools. I never really understood why different shells existed until I did the shell project. I always thought it was stupid. What's the difference between all these shells? I just need these five different commands and I can go do my thing. And that's exactly the point. In a world where you're being encouraged to learn less, learning more and learning deeply makes you so much more powerful.

**4:09** · And if you're looking for a platform to deeply learn back-end development, boy am I stoked to be talking about the sponsor of today's video, Boot.dev, where learning to code meets gaming. I am so jealous this didn't come out when I was learning to code. It uses modern and up-to-date tech. It also uses a hands-on approach to learning, getting you to build projects from day one. And doing a course on boot.dev feels more like playing an RPG rather than grinding out a boring video. They have amazing curated road maps to learn backend, \[music\] DevOps, and even analytics. This isn't to say boot.dev Dev is only for newcomers to programming.

**4:39** · It has some amazing courses that programmers of any experience can learn from. I've gone through this Git course multiple times which finally taught me rebase. It's also taught by a friendly face in case you missed it. There are even courses on newer trending \[music\] topics like learning rag or building your own AI agent. Boot.dev is fundamentally a platform that was built by a developer for developers and it really shows with how deep they go into each course. It's very rare that you find a platform that's not only rich in content but super fun to learn from.

**5:04** · To get started, head on over to boot.dev dev and use my promo code bigboxuite to get 25% off an entire year if you choose the annual subscription. And thank you to Lane and Boot.dev