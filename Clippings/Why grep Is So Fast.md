---
title: "Why grep Is So Fast"
source: "https://www.youtube.com/watch?v=sTVdTrb5Sno"
author:
  - "[[HeapSmith]]"
published: 2026-12-09
created: 2026-12-10
description: "On a two gigabyte log, GNU grep finds a thirty-eight character error message in a little over a third of a second, while just the word quota takes one point four. The reason is that grep never reads m"
tags:
  - "clippings"
---
![](https://www.youtube.com/watch?v=sTVdTrb5Sno)

On a two gigabyte log, GNU grep finds a thirty-eight character error message in a little over a third of a second, while just the word quota takes one point four. The reason is that grep never reads most of the file: Boyer-Moore's table lets one byte rule out up to thirty-eight placements, memchr checks sixteen bytes at a time, and lines only get cut out around a match. We count the bytes it reads, time it against BSD grep, ripgrep and a Python loop, and read Mike Haertel's 2010 post on why GNU grep is fast.  
  
\*Related Videos\*  
▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬  
Adding Eight Numbers With One Instruction (SIMD): https://youtu.be/eGYWBReM20M  
Rabin-Karp Algorithm - Explained: https://youtu.be/UZ6Nch2qEAM  
How Profilers Work: https://youtu.be/7HU1zCh\_E3U  
System calls: Following printf Into the Kernel: https://youtu.be/DUGAxqxnE40  
How Unix Pipes Work: https://youtu.be/Vy8FQFyMod8  
How CPU Caches Work: https://youtu.be/nLbfMO7OIvQ  
How Virtual Memory Works: https://youtu.be/3jW1I0dqshs  
Same Sum, 20x Slower | The CPU Cache: https://youtu.be/dbmM0m9-6GU  
  
\*Contents\*  
▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬  
00:00 - A Longer Pattern, a Faster Search  
00:32 - Checking Each Position  
01:28 - Last Letter First  
02:37 - One Table, Built Once  
03:33 - Counting What It Reads  
04:50 - Sixteen Bytes at Once  
05:57 - The Rarest Letter  
07:04 - No Lines Until a Match  
08:22 - Reading Without Copying  
09:31 - A Literal Inside the Regex  
  
#grep #programming #computerscience

## Transcript

### A Longer Pattern, a Faster Search

**0:00** · When I searched this two gigabyte log for its one disk quota error, GNU grep is faster with the whole 38 character message than with just the word quota, a little over a third of a second against 1.4.

**0:14** · How can more letters to match mean less work?

**0:17** · A Python loop that checks each position takes almost four minutes, so grep must be skipping something.

**0:24** · By the end, you'll know which bytes it never reads and why your pattern's last letter decides how fast it goes.

### Checking Each Position

**0:32** · The obvious search puts the pattern at the start of the file and compares letters from left to right until one differs. Then it shifts the pattern over by one and tries again. Most positions fail on the very first letter, so it reads about one byte of the file per position. And when I counted, my C version made a little over two billion and 40 million reads in a file of two billion bytes. My Python loop does the same work, but each comparison goes through the interpreter, so it needs over 100 nanoseconds per byte.

**1:03** · In C, the whole log takes under two seconds.

**1:09** · That's about 130 times faster than Python, yet still almost five times slower than grep on the same message because the C loop runs about 15 instructions per byte of the file. You can shave that number down, but if a search visits each byte, it still pays for two billion visits.

### Last Letter First

**1:28** · In 1977, Robert Boyer and J. Strother Moore published a search that starts somewhere else, at the pattern's last letter.

**1:36** · Put quota over the part of our line that reads job equals settle-batch.

**1:42** · Its last letter, the A, sits above an S, which appears nowhere in quota. If the pattern has no S in it, no placement that covers this S can match, and five placements cover it, this one and the four after it. So the pattern jumps five characters at once without the four it passed. The next four letters to land under the A aren't in quota either, so five reads have carried the pattern across 25 characters. Then it lands on an O.

**2:11** · Since quota has an O two letters before the end, this O could be part of a match, so the pattern slides by just two, which lines the two O's up. Now there's an A under the A and only then does the search compare backwards letter by letter until all four agree and we've found the line. That took 11 reads to cross 32 characters where the obvious search reads all 32.

### One Table, Built Once

**2:37** · Those slide distances come from a table that's filled in once before the search starts with one entry for each of the 256 possible byte values. For quota, a Q under the last letter lets the pattern slide four, a T only one, and a byte that isn't in quota lets it slide the full five. So the pattern's length is the longest jump it can make. With the 38 character message, a character that doesn't appear in it skips 38 placements at once and even a space which does appear slides it 15.

**3:09** · That's the answer to the puzzle. The long message was faster because each of its reads could rule out up to 38 placements while quotas could rule out five at most.

**3:22** · Boyer and Moore noticed this in the paper writing that their algorithm actually speeds up on longer patterns and I think that's still the strangest property of the whole algorithm.

### Counting What It Reads

**3:33** · I wanted to see the skipping directly, so I put a counter on each byte my own version of this search reads. It uses only the last letter table like the inner loop of GNU grep. For the full message, it read 78 million bytes of the two billion, one in 26 while quota needed a read for about one byte in four and a half. It isn't one in 38 because some bytes only allow short jumps. The message ends in ledger, so an E lets the pattern slide by just one. And in this log, about one byte in 22 is an E.

**4:05** · Then I counted instructions. With the long message, GNU Grep executes about seven instructions for every 10 bytes of the file. And about a quarter of those are the operating system copying the file into Grep's memory. Mike Haertel, who wrote the original GNU Grep, named both of these in a mailing list post in 2010.

**4:28** · It avoids looking at every input byte, and it executes very few instructions for each byte it does look at. His loop makes several jumps back-to-back and checks only now and then whether it's stopped. That works because the table gives the last letter a jump of zero. So once the pattern lands on a possible match, the jumps that follow go nowhere.

### Sixteen Bytes at Once

**4:50** · Jumping only pays when the jumps are long. So Grep keeps an eye on that with a rule of thumb from its source. If 10 jumps in a row moved it fewer than 128 bytes, it switches from the table to memchr, the C library's function for finding one particular byte and uses that to look for the pattern's last letter.

**5:09** · On this Mac, memchr loads 16 bytes into a register, a 16 byte slot inside the processor, subtracts the letter from all 16 with one instruction, and checks whether any of them came out zero with the next. So its whole inner loop is seven instructions per 16 bytes.

**5:28** · My video on SIMD covers how one instruction can work on 16 values. To see what that's worth here, I searched the log for a capital Q, which never appears in it. Once with a plain loop that reads a byte per step, and once with memchr. The plain loop ran three and a half instructions per byte, while memchr ran under half of one, close to its seven for 16. And the time spent searching dropped from about 6/10 of a second to 4/100.

### The Rarest Letter

**5:57** · That's also what slows quota down. Its last letter is A, about one byte in 24 of this log. So with jumps of five at most, grep falls back to memchr almost right away, and memchr keeps stopping on an A. Each time, grep checks the letters before it, finds they don't spell quota, and goes back to jumping. Ripgrep, a newer search tool written in Rust, doesn't anchor on the last letter.

**6:22** · Its substring search comes from a Rust library its author also wrote, confusingly also called memchr, which picks the pattern's rarest bytes from a fixed table of how common each byte usually is. For quota, those are the Q and the U. So, it checks 16 positions at a time for a Q with a U right after it.

**6:44** · In this log, a Q turns up once in 1,200 bytes, and ripgrep found the line in about a fifth of a second, whichever of the three patterns I gave it. So, with GNU grep, a common letter at the end of your pattern slows the search down, while for ripgrep, what counts is the rarest letter anywhere in the pattern.

### No Lines Until a Match

**7:04** · So far, grep has treated the file as one long string, but it prints lines, so it has to find where they start and end.

**7:12** · The natural way is to read a line, search it, and print it if it matches.

**7:17** · The grep that ships with macOS is BSD grep, and its source works that way. It finds each new line, copies the line into a buffer of its own, then hands it to a regular expression matcher 12 and a half million times for this log. For this quota exceeded, it took about 14 seconds, and quota, the shortest pattern, was its fastest search. Finding each new line means reading each byte, which is what Boyer-Moore was built to avoid.

**7:44** · GNU grep searches its whole buffer as one long string, and only after a match does it look backwards and forwards for the new lines around it. To price the line cutting on its own, I ran the C library's substring search twice in my own program, once on each line and once on whole buffers, and the lines cost about seven and a half billion extra around 600 per line.

**8:07** · Hertel's post warns that some options switch this off, like dash N, because numbering lines means counting new lines, and with it the same long search executed almost twice as many instructions.

### Reading Without Copying

**8:22** · Once the search is this cheap, getting the bytes into memory becomes the next cost. A program of mine that only reads the two gigabytes using read, the call that asks the kernel, the core of the operating system, to copy the next chunk of a file into your memory, took under a fifth of a second. That's about 40% of grep's time on the long message.

**8:45** · GNU grep reads 96 kilobytes at a time into one buffer and searches the bytes right where they land. Hertel described it as using raw Unix input system calls and avoiding copying data after reading it. The usual Python loop does the opposite. For each line in the file, if the pattern is in the line, count it.

**9:05** · The in test is fast C code, but each of the 12 and a half million lines first becomes a new object with its own copy of the bytes, so that loop took about four seconds. Back when Hertel maintained grep, it used Mmap, which maps the file straight into the program's memory, so the kernel doesn't copy it either. And when he tested it again in 2010, that still saved about a fifth of the time.

### A Literal Inside the Regex

**9:31** · Most real searches use a regular expression, and the regex matcher considers each byte it's given, which would throw the skipping away. GNU grep gets around that by first pulling out a piece of fixed text that any match must contain. Take disk, then one or more lowercase letters, then exceeded. A line that matches has to contain the word exceeded with a space in front of it.

**9:54** · So grep runs its skipping search for that, and only when it finds one does it cut out that single line and give it to the full regex matcher, which in this log happens once. GNU grep took just under a second for the regex, the same as for that fixed text on its own, against about 16 seconds for BSD grep, which runs its matcher on each line. Ripgrep pulls out fixed text the same way and took about a quarter of a second.

**10:21** · Hertel ended his post with a line I'd put above all of this. The key to making programs fast is to make them do practically nothing. If you know a pattern that makes grep crawl, put it in the comments. I'd like to run it on this log. See you next time. Bye-bye.