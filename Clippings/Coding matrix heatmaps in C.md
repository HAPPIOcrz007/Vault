---
title: "Coding matrix heatmaps in C"
source: "https://www.youtube.com/watch?v=J7SSItVq3VI"
author:
  - "[[Richard van der Oost]]"
published: 2026-12-04
created: 2026-12-09
description: "Code: https://github.com/vanderoost/plt.cWork with me (consulting & 1:1 calls): https://vanderoost.com/workIn this video I'm exploring how matrices can be visualised in the terminal. This can behe"
tags:
  - "clippings"
---
![](https://www.youtube.com/watch?v=J7SSItVq3VI)

Code: https://github.com/vanderoost/plt.c  
Work with me (consulting & 1:1 calls): https://vanderoost.com/work  
  
In this video I'm exploring how matrices can be visualised in the terminal. This can be  
helpful for checking out the internals of neural networks.  
  
We end up using unicode block elements and custom colors to create the concept of pixels. I thought it would be cool to have custom gradients, so I go down a rabbit hole implementing HSL to RGB from scratch.  
  
00:00:00 - What we're gonna do  
00:00:56 - Why visualize a matrix  
00:03:05 - Starting from scratch  
00:04:19 - Note on background music  
00:05:45 - Printing the values of a matrix  
00:12:12 - Unicode blocks  
00:14:02 - Terminal colors with ANSI escape codes  
00:17:33 - Finding the min and max  
00:19:57 - Looping over half the rows  
00:22:13 - Hot compile loop using the Makefile  
00:23:28 - Foreground and background rows  
00:32:52 - Building the escape strings  
00:41:17 - First result  
00:43:34 - Generating a matrix from a formula  
00:49:06 - Handling an odd number of rows  
00:52:52 - Replace sprintf with simpler printf  
00:55:43 - Scaling by the max absolute value  
01:02:37 - Red / blue colors  
01:10:53 - Moving into the plt library  
01:12:31 - Making plt\_hist\_mat  
01:23:17 - Writing plt\_mat\_heat  
01:31:16 - A calc\_gradient helper  
01:36:25 - Coding HSL to RGB conversion  
01:58:33 - Figuring out what modff actually does  
02:02:18 - Writing a float modulo  
02:07:17 - Playing with HSL values  
02:23:21 - Trying to get a heat map look  
02:27:36 - Testing with a math pattern  
02:32:32 - What's next  
  
#programming #clanguage #terminal #coding #neuralnetworks

## Transcript

### What we're gonna do

**0:06** · In this video, I want to try to visualize a matrix in C in the terminal.

**0:14** · It almost looks like an image.

**0:15** · Yeah.

**0:15** · So this should work then, right?

**0:18** · Oh, nice.

**0:20** · rand\_float.

**0:22** · Okay.

**0:23** · Okay.

**0:23** · We need that for this function.

**0:27** · Oh, there we go.

**0:28** · Awesome!

**0:29** · If the math is doable for HSL, I want that.

**0:32** · Bro, this is pretty dense.

**0:34** · I'm completely retarded.

**0:39** · What?

**0:40** · Whoa.

**0:41** · I still set the matrix equal to rand.

**0:43** · Oh, wow!

**0:44** · Cool.

**0:45** · Yes.

**0:46** · This is it.

**0:48** · Looks pretty ugly.

**0:50** · Whoa.

**0:51** · Is this pretty close actually?

**0:53** · This looks pretty decent.

### Why visualize a matrix

**0:56** · So why, why would you want to do that?

**1:01** · Well, if you have seen the previous videos on this channel, you know that I've created a little matrix library, and then I've used that library to implement a neural network.

**1:17** · But so far we've done really boring stuff with this neural network.

**1:22** · We've only done the XOR example.

**1:28** · We try to make a neural network that models the behavior of the XOR operator.

**1:34** · And that was useful to make sure that everything works and it's able to learn.

**1:39** · And we implement forward, the forward pass back propagation, all that good stuff.

**1:46** · But it's pretty boring.

**1:47** · And so I want to do something bigger with this neural network implementation.

**1:55** · But before I do that, I thought it would be useful to visualize the components of a neural network, which are mostly made up of matrices.

**2:10** · So for example, the entire activation of a certain layer in the network is just a matrix and the weights between two layers is just a matrix.

**2:23** · And the XOR example has matrices of the order of like three by three.

**2:29** · And those tiny matrices, you can just print them in the terminal.

**2:34** · But if you have bigger matrices, that becomes a bit unwieldy and you can't really make sense of that, like a wall of numbers.

**2:45** · And so I was thinking maybe we can turn a matrix into like an image or plot it as a histogram, for example, I have done a video about plotting a histogram and or plotting histograms in a terminal.

**3:01** · And I might want to reuse that code a little bit.

**3:03** · So that's what I'm going to figure out.

### Starting from scratch

**3:05** · It's just going to be an off the cuff session where I'm going to figure out something and to make it nice for anyone who hasn't seen any previous of my previous videos, just going to start off in the terminal with nothing.

**3:23** · So I'm in the home directory.

**3:27** · And I'm going to just.

**3:30** · Well, I don't have anything I'm going to make a directory, temporary directory and say c-matrix-visualisation.

**3:40** · And then I'm going to cd into that with this variable.

**3:46** · And then I'm just going to make a main.c file and start a main.

**3:53** · Do I have a snippet for that?

**3:55** · Yeah.

**4:03** · And create something and it's not going to work because we need to import.

**4:08** · Include stdio.h.

**4:18** · And it works.

### Note on background music

**4:19** · Oh, and by the way, I'm experimenting with something on YouTube where I, I think it's nice, in my opinion, it's nice to have some soft piano music in the background of my videos because it's kind of like a chill vibe and it's long form content.

**4:38** · It's like the opposite of TikTok short form.

**4:43** · Brain rot.

**4:44** · So I think it's nice to have some piano music, but there are people that hate the sound of a piano.

**4:53** · So I want to give you the option to turn it on and off.

**4:58** · So if you go into the settings, there should be a way to change the audio track.

**5:05** · And this is meant for different languages, but I'm just going to use it for music or music. So I'll probably put the music on English original, but then I'll make a separate one, English US, for example.

**5:23** · And then I'll have one without music.

**5:27** · So let me know if this is working and if this is useful.

**5:31** · I'm experimenting with it.

**5:33** · So if this turns out to work well, then I'll probably keep doing it.

**5:37** · But this is something.

**5:39** · Yeah.

**5:39** · I wanted to try out anyway, back to the terminal.

### Printing the values of a matrix

**5:45** · So a matrix, like I could pull in my matrix library.

**5:50** · It's it's on GitHub here.

**5:55** · Oh, I should definitely update the readme, by the way.

**5:59** · But yeah, I could pull this in and I might do that later.

**6:04** · But for now, let's just keep it super simple.

**6:06** · I'm going to say I'm going to just come up with a 2D array because that's what a matrix is.

**6:13** · Right. So I am going to say I'm going to define rows as I don't know, something.

**6:23** · Let's do four by four or something.

**6:26** · Rows and cols.

**6:27** · And then.

**6:30** · What am I going to do?

**6:31** · Yeah, I'll probably.

**6:35** · I typically work with floats.

**6:36** · So yeah, let's do like I was thinking maybe I can do integers to keep it more simple.

**6:41** · But yeah, I'm going to float.

**6:46** · Float. Matrix.

**6:49** · And I'm going to do a one dimensional array.

**6:55** · You could do.

**6:57** · You could do this.

**7:01** · So now, actually, I never use this, but let's actually see what this gives us.

**7:14** · So if I do this and I print it out, what does that.

**7:21** · If I say the size of matrix is the size of.

**7:31** · matrix.

**7:33** · That should be the size of a pointer, right?

**7:38** · I just want to see this for a bit.

**7:44** · make main and then run main.

**7:49** · 64.

**7:56** · That is.

**8:01** · 16.

**8:09** · Wait.

**8:11** · If I say two by two.

**8:15** · It's 16. Two by three.

**8:19** · Oh, it does take the second one into account.

**8:23** · Interesting.

**8:28** · Actually, I should do more research on this, but what I want is just model this thing as one dimension.

**8:37** · So.

**8:39** · Because that's how it is in memory, right?

**8:42** · Memory is one dimensional.

**8:44** · So I have a matrix.

**8:48** · And I could already set it equal to stuff.

**8:55** · Like this.

**8:58** · Thinking, what can I do?

**9:01** · I can just do like.

**9:04** · This and copy that.

**9:11** · See, clang-format off.

**9:16** · If I don't do this, it will mess up my.

**9:20** · My beautiful matrix format.

**9:24** · OK, so let me just print it out.

**9:27** · I don't know.

**9:28** · I haven't prepared anything for this session.

**9:31** · It's just going to be an experimental session for me figuring out what I want to be doing with visualizing a matrix.

**9:40** · So I'm going to loop over the rows.

**9:44** · And then I'm going to loop over the columns with j.

**9:51** · And I'm going to print my number.

**9:55** · And.

**9:57** · Yeah, it's f.

**10:00** · That's a .2f because I don't like a lot of that stuff.

**10:04** · So then we're going to take matrix.

**10:08** · And what is the index, is i times the columns plus j.

**10:14** · That is how you get back to.

**10:17** · 2D to 1D.

**10:20** · Kind of flatten it out, and we print.

**10:23** · We print a new line here.

**10:28** · And.

**10:31** · Then we need space, maybe.

**10:34** · Maybe in the before.

**10:37** · OK, so this is a way to visualize, I guess, a matrix.

**10:42** · But I want to do it more in a graphical way.

**10:47** · So a histogram could be nice.

**10:52** · But implementing that histogram from scratch, I'm not going to do.

**10:56** · I'll rather pull in the histogram code.

**10:58** · So that's, I put that in plt.c.

**11:02** · And this is probably the repository that I want to put the code in.

**11:06** · If we make something useful.

**11:09** · I'll probably put it in this repository.

**11:13** · You could also say, put it in.

**11:15** · mat.c.

**11:18** · Because it has to do with matrix.

**11:20** · But if you just need matrix functionality and you don't care about visual, is visualization, then it's nicer to keep this one.

**11:29** · Lean.

**11:31** · And put all the visualization and plotting in plt.c.

**11:39** · Yeah.

**11:40** · Another option could be making entirely new repository, new code base.

**11:47** · But no, I think it fits well with plt.c and then plt.c becomes dependent on mat.c.

**11:55** · That's the only downside.

**11:57** · But I don't think it's too bad.

**12:01** · So, okay.

**12:03** · Definitely histogram could be interesting.

**12:06** · But for that, I'm just going to pull in the code and kind of tweak that a little bit.

### Unicode blocks

**12:12** · But another thing I was thinking of is kind of turning the matrix into an image.

**12:19** · And I want to use Unicode blocks for that.

**12:26** · So.

**12:33** · Sorry for the flash bang.

**12:42** · Oh, there's a GitHub for that.

**12:44** · Interesting.

**12:48** · No, this one.

**12:50** · Yeah.

**12:52** · Yeah, I guess we can keep it super simple.

**12:56** · There's a thing.

**12:57** · The thing with the terminal is like you see this size of this character.

**13:03** · It's, I think it's exactly one by two.

**13:09** · So if we can draw the lower half block of this independently from the upper half block, then we have like a square pixel we can do.

**13:23** · And what's my size?

**13:26** · I think this one.

**13:28** · So that's what I want.

**13:32** · So I guess this character is all we need.

**13:35** · The upper half block.

**13:37** · So if we want to change the upper half color, we change the foreground color.

**13:45** · And if we change the background color, we change the lower half.

**13:48** · And I think you can then control the entire terminal as like two pixels per character kind of.

**13:58** · So let's get to U+2580.

### Terminal colors with ANSI escape codes

**14:02** · So how would you do that?

**14:05** · I guess we need to have a.

**14:09** · We need to be able to control the foreground and background color of the terminal.

**14:17** · So that is terminal.

**14:21** · ANSI escape codes, I think.

**14:29** · Oh, there's also a GitHub.

**14:39** · Did I see colors?

**14:40** · Yeah.

**14:44** · It would be cool if you can just do 256 levels of brightness.

**14:52** · And then we can use that.

**14:58** · Um.

**15:20** · Yeah, I think the Wikipedia might be better.

**15:22** · Okay, so here's basic colors.

**15:36** · Yeah, this is three and four bit colors.

**15:38** · That's cute.

**15:40** · These are just the standard terminal colors, but you can also do.

**15:45** · Yeah, you can do this kind of stuff.

**15:46** · 256 colors.

**15:50** · But you can also do 256 levels.

**15:56** · Yeah, here, RGB 24 bit.

**15:58** · Wow.

**16:01** · That's probably what we need.

**16:07** · And I'm in Ghostty and I'm 99.9% sure Ghostty just supports this.

**16:17** · So, okay.

**16:19** · I need this kind of stuff.

**16:22** · Let's put it here.

**16:29** · I should turn that off when I when I enter a new line after a comment, it automatically enters comment mode, which is really nice, but 9 out of 10 times, I don't want that.

**16:39** · So I should probably turn that off in my Neovim config.

**16:46** · Um, okay.

**16:47** · Anyway, I'm thinking I need a bigger matrix.

**17:02** · That's maybe I should pull in my random number generator to generate some random matrix.

**17:17** · Or we can use a function that does something interesting.

**17:25** · Yeah, I have to think I have to think of making some interesting matrix data for us to test with.

**17:32** · Okay.

### Finding the min and max

**17:33** · But let's say this is my matrix.

**17:36** · And maybe the first pass, the first thing is probably a matrix can be any range of values, right?

**17:52** · So maybe the first step is to figure out the range.

**18:21** · So the min and the max value.

**18:24** · So I'm going to create float min.

**18:29** · Uh, should I say mat min?

**18:34** · Nah, it's fine.

**18:35** · Min and max.

**18:37** · And I can already initialize them with like the first element.

**18:44** · Both.

**18:46** · And then we can loop over the entire matrix.

**18:51** · As like rows, cols and if min value is matrix.

**19:16** · If the value is smaller than min.

**19:21** · Then min is the value.

**19:25** · And is the value if the value is bigger than max, then max is the value.

**19:32** · That correct?

**19:33** · Okay.

**19:33** · So now we, uh, get, get the range.

**19:42** · And then we can map that range to 256 brightness levels of brightness.

**19:48** · Maybe.

**19:55** · And then print that out.

### Looping over half the rows

**19:57** · So the trick here is that if you want to print out pixels in the terminal with this block thing, you're going to have to like, you're going to print.

**20:12** · Let's say you're going to print pixels of a matrix and you want them to be square.

**20:24** · Your, your, um, your characters are this size.

**20:33** · And so you can either print this thing or the lower part.

**20:38** · But if you're looping over that, it means you're looping over half the rows.

**20:45** · Because you're printing one character at a time.

**20:49** · So you're looping at the first character.

**20:52** · You have to look at the first column of the matrix, but the first two rows.

**21:00** · So the loop will look like we're looping over rows divided by two.

**21:08** · And if this is an uneven number, we should probably round up.

**21:18** · But I'm, I'm not going to worry about that right now, because I'm just going to assume that my rows are, um, an even number.

**21:31** · And then so we are at i, j.

**21:33** · So this is like, um, zero one, but in matrix index, it's zero one, two, three.

**21:45** · And so I want to print out the block.

**21:53** · So that is Unicode U+2580, I believe.

**21:56** · Right.

**21:58** · Was it U+2580?

**22:04** · So if you just print those out, then.

**22:11** · Yeah, we got that.

**22:12** · We get the upper half.

### Hot compile loop using the Makefile

**22:13** · Wait, I want to make a Makefile where I just have a hot reloading loop.

**22:19** · So all is main, run is main.

**22:24** · Hot is, going to be let's do ls.

**22:34** · Oh, run is of course this.

**22:39** · Anything .c, pipe it into entr, clear the screen and make run.

**22:47** · If you're wondering how to make Makefiles, I have an entire video where I create this Makefile from scratch line by line.

**23:01** · Um, it's, yeah, it's this video.

**23:08** · So if you want that, I'm not going to explain too much about Makefiles in this video.

**23:13** · It's out of scope.

**23:14** · Uh, I need to remap that.

**23:19** · That hotkey.

**23:21** · So anyway, now I can just change the code and it will automatically rerun everything.

### Foreground and background rows

**23:28** · Okay.

**23:30** · So we print these things, but then we want to control the foreground and background.

**23:37** · So we need those escape codes.

**23:40** · Okay.

**23:41** · We need escape.

**23:42** · Okay.

**23:44** · Let's define escape as a string.

**23:51** · I think it was this and then RGB.

**23:59** · Let's keep it grayscale for now.

**24:05** · Okay.

**24:05** · So this is the foreground.

**24:09** · Okay.

**24:09** · Okay.

**24:13** · This thing for the foreground.

**24:18** · Hmm.

**24:22** · Should we make a string foreground is this thing.

**24:37** · And then it's RGB.

**24:42** · So we need maybe a, an integer of foreground level, which is my sort of foreground is the top.

**25:03** · So we, um, foreground value.

**25:08** · My foreground value is the matrix.

**25:15** · At i divided by two.

**25:21** · No, times two.

**25:26** · i times two.

**25:35** · Okay.

**25:50** · i times two, I think.

**25:54** · And then the background is the same, but then plus one and then times the number of columns.

**26:02** · Because this is just the, maybe you should break it down even more like size\_t mat\_row is i times two.

**26:14** · Um, foreground and mat\_row background.

**26:22** · Is this plus one, right?

**26:25** · Plus zero to keep it symmetrical.

**26:28** · Okay.

**26:28** · So we, we got the row.

**26:31** · We are in character.

**26:34** · We are looping over the characters.

**26:38** · So when we are at index zero of the character.

**26:43** · Uh, now let's, let's do zero times.

**26:46** · Anything is zero.

**26:46** · So that doesn't really help.

**26:48** · Uh, let's say we are here.

**26:50** · We are at character row one, that's j.

**26:55** · So j, j is one, but then the matrix for, this is the foreground and this is the background.

**27:04** · So the foreground is supposed to be index two.

**27:08** · So that's i times two.

**27:11** · So foreground is i times two, background is i times two plus one, because that's just the next one.

**27:24** · Row, this is the row.

**27:30** · So that's what we're doing here.

**27:33** · And then the foreground value is, we grab the mat\_row\_fg.

**27:41** · Should we, I'm here prepending foreground and here appending it.

**27:50** · Value foreground is mat row foreground times that plus the column.

**27:58** · The column is not changing, the column maps directly.

**28:01** · This is zero, one, two, three.

**28:03** · But the matrix is also zero, one, two, three.

**28:06** · So then we don't have to worry about the column.

**28:10** · So the value in the foreground is this thing.

**28:17** · Yeah.

**28:18** · And the value in the background is the background row. Code almost writes itself now.

**28:25** · Okay.

**28:26** · Now the foreground level is we map the value.

**28:31** · Is level the right term, or maybe brightness, bright, bright.

**28:39** · How do you call it in color science, value, right?

**28:45** · HSV is hue, saturation, value.

**28:48** · Oh, we already use value.

**28:51** · Luminance.

**28:57** · I don't know.

**28:58** · It's not, I don't know.

**28:59** · It's not technically the same as value, but that, that luminance gives me the, the idea of like, this has to do with brightness.

**29:12** · Luminance foreground is kind of like my value foreground, but I want to subtract my min, which we created here, right?

**29:25** · Oh, and we probably want to loop from one because we already use zero here.

**29:30** · It's going to be my min and then I'm going to divide that by my max. Is that correct?

**29:44** · No, I need to divide by the max minus the min.

**29:52** · Maybe I should print out the, these intermediate values that I'm making here.

**30:00** · Yeah.

**30:00** · Let's actually do that.

**30:02** · We can just ignore this for now.

**30:04** · I'm just going to print out my printf debugging o'clock.

**30:13** · It's, yeah, it's time for, for printf debugging.

**30:18** · I don't even know if you have bugs, so it's not necessarily called debugging, but so I'm going to say, I'm going to put this in a nice thing and then give it two spaces and then say, %zu, %zu.

**30:39** · It reminds me of the Avatar.

**30:43** · So this is going to be mat\_row\_fg, mat\_row\_bg.

**30:52** · Oh yes.

**30:52** · I want to delete that.

**30:54** · Oh, we do a new line.

**30:56** · Let's do a new line there instead.

**30:58** · Yeah.

**31:00** · Okay.

**31:00** · So what are we printing here?

**31:02** · This is zero comma one.

**31:04** · Oh no, that's only the row.

**31:05** · Yeah.

**31:05** · So the foreground is zero one, zero, one, zero, one.

**31:09** · Yeah, that's correct.

**31:10** · And then two, three.

**31:11** · Yeah.

**31:12** · That, that is looking good.

**31:16** · Okay.

**31:17** · So now we have a value for the foreground and a value for the background.

**31:23** · Do I have to really? No.

**31:24** · I believe that that is correct.

**31:26** · As long as this stuff works.

**31:30** · Okay.

**31:31** · I'm just gonna, maybe I should just do it first.

**31:37** · Okay.

**31:38** · So the luminance is going to be, this is my normalized value because now I subtract the min, that means the lowest value is now sitting at zero and then I scale it by the total range.

**32:04** · Yeah, that's correct.

**32:05** · Okay.

**32:09** · And then I want to multiply that by 255, right?

**32:22** · No, probably 256.

**32:29** · Because this should, I mean, let's just play it safe and do 255.

**32:36** · Technically we could reach.

**32:41** · Yeah.

**32:43** · Okay.

**32:43** · It's fine.

**32:45** · So that should be my luminance.

**32:48** · And then this is my luminance for the background.

### Building the escape strings

**32:52** · And then we make a character for the foreground.

**32:55** · So that's my, I can keep it.

**33:02** · I can call it fg.

**33:03** · Okay.

**33:07** · So that's, so then the red, green and blue, oh, we have to generate a string based on.

**33:17** · We have to generate a string.

**33:25** · Do we need sprintf for that or something?

**33:30** · It's kind of like printf, but instead of printing it, you're just.

**33:33** · Storing it in a string, right?

**33:40** · fprintf is going to a stream, sprintf is going to a string.

**33:50** · Yeah.

**33:57** · Yeah.

**33:57** · I think sprintf is what we need here.

**34:04** · So I'm just going to specify those char fg it's going to be like.

**34:15** · Just, I don't know, a number.

**34:18** · Is that the way you do that?

**34:20** · I haven't worked with strings much.

**34:24** · Background 16, something like that.

**34:28** · And now we can do sprintf and give it foreground and then this string.

**34:40** · And then RGB.

**34:44** · Hmm.

**34:45** · Is there a quick way to do it?

**34:46** · Give it all the same value.

**34:49** · Maybe there's a grayscale version of that as well.

**34:52** · Right.

**34:54** · Or.

**34:57** · Hmm.

**34:58** · Maybe not.

**35:04** · Okay.

**35:04** · Whatever.

**35:05** · We might want to use color at some stage, so it could be interesting.

**35:09** · So this is going to be an i or d, I think i and d are the same.

**35:15** · So d for decimal.

**35:19** · And that's going to be my lum foreground three times.

**35:30** · I don't know if there's a quicker way to do that.

**35:32** · This feels a bit retarded, but okay.

**35:35** · So now I have my foreground set in theory.

**35:44** · And now I have my background set.

**35:46** · Oh no.

**35:47** · Background is 48, right?

**35:51** · Background is 48.

**35:54** · Yeah.

**35:58** · Okay.

**36:08** · Okay.

**36:09** · So close that window.

**36:14** · Now let's print this.

**36:16** · So we print the foregrounds.

**36:20** · Now we cannot do that.

**36:22** · We print a foreground.

**36:23** · We print a string and another string, which is the foreground and the background.

**36:33** · I mean, there are probably better ways to do this maybe, but.

**36:37** · And then we probably want to reset.

**36:45** · Or just reset after the fact.

**36:51** · Or maybe make a macro for that reset.

**36:57** · What is reset?

**37:00** · Reset is escape and then something else.

**37:06** · But I forgot what.

**37:12** · Reset all attributes.

**37:23** · Classic.

**37:24** · We got an error.

**37:25** · Trace.

**37:27** · What do you mean, man?

**37:31** · I mean, do I have to give it, yeah, it has to be a pointer of course.

**37:44** · So I need to give it the address.

**37:47** · So that's going to be this, right?

**37:58** · Oh, it's already a pointer.

**38:10** · Do we have to set it equal to nothing?

**38:24** · I need to practice more with my C strings.

**38:27** · Or I mean, I need to make a C string library because this is annoying.

**38:39** · Okay.

**38:40** · Okay.

**38:57** · Let's go to the Makefile at CFLAGS.

**39:10** · -g for debug, I think.

**39:16** · Unused variable.

**39:47** · Oh, I don't need that.

**39:52** · Oh, that's dumb.

**39:56** · Copy and paste error, but that's not going to solve my problem.

**40:01** · Okay.

**40:01** · Make hot.

**40:14** · Does that help?

**40:18** · Oh, it's the first time since I installed my Mac that I run LLDB.

**40:23** · LLDB is like GDB, but it works better on Mac or I even forgot.

**40:29** · Does GDB work at all on Mac?

**40:33** · I don't have it.

**40:34** · Okay.

**40:36** · Mmm.

**40:55** · Okay.

**40:55** · Overflow. Is 16 too small?

**41:02** · Oh my God.

**41:04** · Okay.

**41:06** · 16 was too small.

**41:08** · I thought this is not that much.

**41:16** · Okay.

### First result

**41:17** · Okay.

**41:18** · We got a little image.

**41:20** · How cool is that?

**41:23** · But it doesn't look good, right?

**41:26** · It doesn't look, it's supposed to be the same brightness.

**41:33** · So we're getting a different foreground and background shading.

**41:38** · And I think I know why this is.

**41:40** · I think it has to do with my Ghostty setup and I can change that.

**41:48** · I was going to the Ghostty config.

**41:51** · So I have, I have my dotfiles Ghostty.

**41:58** · And then I have, you might think what the heck are shaders for Ghostty?

**42:04** · Well, that's, that's the way I do it.

**42:14** · My, yeah, background-opacity-cells.

**42:21** · I think that's it.

**42:24** · So if we disable that or I can set it to false, but let's do that.

**42:31** · And then control shift.

**42:33** · Shift comma.

**42:37** · I didn't see anything change, but yeah.

**42:39** · Okay.

**42:41** · Now I can visualize.

**42:43** · So I probably, if I'm going to do this more often, I probably want to get rid of that and just say, yeah, I don't want that.

**42:53** · Yeah.

**42:53** · Okay.

**42:53** · Anyway, cool.

**42:56** · We have a little image that is, this is what the matrix represents, but it, it's a super compact way to visualize the matrix.

**43:06** · Right.

**43:07** · And yeah, we can, we don't even use the color capabilities of this approach.

**43:16** · We only use grayscale right now, but we could, for example, distinguish between negative numbers and positive numbers.

**43:28** · In a more fancy way.

**43:31** · And yeah, so, okay.

### Generating a matrix from a formula

**43:34** · Let's try a bigger matrix and maybe I'm just going to set this equal to zero.

**43:43** · And I want to do a little bit of, yeah, so now it's black.

**43:50** · That makes sense.

**43:53** · Nice.

**43:58** · I want to maybe instead of, uh, yeah, we get the range.

**44:04** · Okay.

**44:07** · We don't need this anymore.

**44:10** · What are we going to do here?

**44:11** · We, we set the matrix values.

**44:15** · So what I want to do is.

**44:19** · Mm, loop over i and j, maybe call it x and y or y and x. y is my rows.

**44:34** · Or should I map it to x and y?

**44:37** · Yeah.

**44:38** · Okay.

**44:39** · Wait, I'm going to do a for loop over i and j.

**44:55** · And then I'm going to do float x is equal to j.

**45:07** · Minus columns divided by two.

**45:21** · Oh, wait.

**45:22** · j maybe divided by columns.

**45:27** · Yeah.

**45:43** · I want to have some maybe a minus one to one range for x.

**45:48** · So I do j divided by columns.

**45:50** · Then it's going from zero to one.

**45:55** · Then I just subtract, I can just subtract 0.5 maybe that is going from 0.5 to.

**46:10** · Yeah.

**46:10** · Okay.

**46:11** · Do the same for y.

**46:16** · And then my matrix at i times COLS plus j is equal to some math formula.

**46:27** · That looks interesting.

**46:28** · I don't know.

**46:29** · I have no idea, X times X plus Y.

**46:40** · Okay.

**46:40** · We got something random now.

**46:41** · And now we can just scale up the matrix without having to worry about filling in all the numbers by hand.

**46:49** · So now this, this thing will just take care of it.

**46:53** · So let's do, I don't know, 64 by 64.

**46:59** · Okay.

**47:01** · It almost looks like an image.

**47:02** · Just, yeah, but this is useful.

**47:08** · If you have like a neural network with some numbers and you want to just peek inside, printing out those numbers is not going to help much, right?

**47:19** · But if you can, if you can do this, that's pretty cool.

**47:30** · So, okay.

**47:32** · What do I want to do more?

**47:37** · I might want to, might want to look at making, maybe making this more interesting.

**47:51** · So let's do this x times x plus maybe sine of y.

**48:00** · We have to import math.h and maybe Y times like three or something.

**48:07** · Do I see anything happening there?

**48:11** · Not much.

**48:22** · Ah, yeah.

**48:23** · I want to get some kind of like wavy pattern.

**48:26** · Maybe, maybe you have to do sinf and cosf.

**48:32** · I have no idea what could be interesting.

**48:35** · cosf of X times X.

**48:41** · Okay.

**48:54** · Yeah, just, we need, just need something to, to test with, I guess.

**49:01** · Okay.

**49:04** · Fair enough.

### Handling an odd number of rows

**49:06** · Yeah, so what, what is still on the, what, what do I want to still get done?

**49:17** · Maybe use color for positive and negative.

**49:22** · I want to be able to support if my rows are uneven.

**49:28** · And because right now if we have uneven rows, like if this is 69, it still works, but I think it will, it will miss the last row.

**49:41** · Which is not a huge problem.

**49:43** · If you have big matrices, one row more or less is not going to be the end of the world, but it's just a little bit sloppy.

**49:51** · So how would you do that?

**49:55** · Um, that means that if you are at that last row that only has the top, then you just want to, want to ignore the background.

**50:17** · Yeah.

**50:17** · So let's do an uneven number.

**50:19** · That's like a bit less.

**50:24** · Um, we should be able to count it, like five.

**50:33** · Yeah.

**50:33** · So, okay.

**50:33** · Now we only have four rows, so we were skipping a row.

**50:36** · That's not good.

**50:39** · Let's do that first.

**50:40** · So how would you do that?

**50:41** · That means that the rows divided by two is, we should add one.

**50:50** · So does that mean we can just add one to rows and then divide by two?

**50:56** · Because then when you're an even number, when you're at 64, it becomes 65.

**51:01** · You divide by two and you're back at 32, which is exactly the right one.

**51:08** · I think that's, that might be it.

**51:10** · Yeah.

**51:12** · And then, what are we doing for the background?

**51:17** · Oh, we're printing.

**51:18** · Oh, that's bad.

**51:19** · Okay.

**51:19** · We have the extra row, but we're printing an extra row of garbage now.

**51:25** · Yeah, that makes sense.

**51:27** · So if we are, let's see.

**51:33** · I mean, we're calculating all this stuff, which we shouldn't do probably.

**51:38** · Okay.

**51:39** · We're here.

**51:39** · We're trying to grab something out of the matrix, but if the, um, yeah, if the mat\_row\_bg is too big, then we shouldn't do that.

**52:00** · Um, so what we could do, I don't know.

**52:12** · It looks kind of nice now, but okay.

**52:15** · We calculate these guys, but then only if mat\_row\_bg is smaller than ROWS, then we're allowed to do this.

**52:32** · So the background should only be done when we're inside of there.

**52:39** · And this one as well.

**52:43** · And then we add a little printf inside of here for that background.

### Replace sprintf with simpler printf

**52:52** · Um, then I guess we don't need sprintf.

**52:58** · We can probably get rid of this whole thing actually.

**53:01** · Now that I think of it.

**53:04** · Okay.

**53:05** · Yeah, let's do that.

**53:06** · Okay.

**53:07** · This is, this is good.

**53:09** · We can just do printf and we don't have to do this.

**53:12** · Right.

**53:15** · Yeah.

**53:17** · Damn, that's way better.

**53:22** · Um, yeah, yeah, yeah, yeah.

**53:26** · Then we only also clean up this because now these two s's are taken care of.

**53:31** · And then we just print the character, the block character, and we don't need to worry about this.

**53:38** · Yeah.

**53:40** · Nice.

**53:41** · So, okay.

**53:41** · This is the, this is the background.

**53:45** · I mean, maybe we should do the foreground first.

**53:50** · Yeah.

**53:50** · Foreground because that's the top foreground, top half.

**53:57** · And this is the background is bottom half.

**54:03** · Um, yeah, we only set that.

**54:10** · So, and then every, um, oh, then, but then we should reset it.

**54:16** · So we could, we could either reset after every character, but that's kind of unnecessary because we're, we're resetting it anyway.

**54:27** · So maybe only reset if, or we just reset after every row.

**54:37** · That's also fine.

**54:39** · Yeah, that's fine.

**54:40** · Let's do this.

**54:41** · Let's reset there.

**54:46** · Um, like this.

**54:50** · Okay.

**54:50** · Nice.

**54:51** · So now we have one, two, three, four, five rows.

**54:56** · And then here it becomes kind of that semi-transparent color again.

**55:01** · That's perfect.

**55:02** · Okay.

**55:02** · So now we handling, we're handling this thing properly.

**55:06** · We don't have to set these temporary string buffers that I tripped over before.

**55:14** · And we just print it directly.

**55:16** · If we know what we want to print, we just dump it directly into the standard out instead of these stupid strings in between.

**55:29** · Okay.

**55:29** · Yeah.

**55:29** · And now we can just make this bigger again.

**55:31** · And for 32, it works. For 31, We should see an extra line.

**55:36** · Yes.

**55:38** · 31.

**55:39** · Yeah.

**55:39** · I think this is pretty solid right now.

### Scaling by the max absolute value

**55:43** · Do we want to add color or should I start putting this into the plot library?

**55:52** · Um, let's try to add color.

**56:04** · Yeah.

**56:09** · So maybe I should come up with some formulas or look up some good formulas that create a nice RGB value based on maybe a color gradient, like, uh, those heat map colors, right.

**56:28** · Um, heat map color gradient HSV RGB.

**56:43** · Yeah.

**56:49** · This kind of stuff.

**56:52** · I mean, we can do that, but we can come up with something ourselves.

**56:56** · Maybe, maybe if it becomes positive, it's blue and negative red or something.

**57:16** · Okay.

**57:16** · So how, how do we want to deal with that?

**57:19** · Because, um, if you have like a number line and this is zero, this is one, this is negative one, and you have your matrix numbers, like you have a bunch of numbers and you have a bunch of negative numbers.

**57:40** · You, what we do now is we, we grab the min and the max.

**57:46** · We shift it to go between this range.

**57:53** · But if we want to plot negative and positive, then I might want to find this range and this and we can either say, we scale them down both such that the biggest of the two is between zero and one or zero and minus one.

**58:23** · But if this range of negative numbers is smaller, we could either say this maps to negative one and zero, or it could be smaller than that.

**58:36** · So it becomes, um, if this is zero, negative one, one, if it's something like this, then the mapped results will be something like this so that the proportions stay the same.

**58:59** · And then you get not very extreme red, but you get the max Blue.

**59:08** · If, if we want to do some blue here and some red here, and then maybe here, it's slightly less extreme red and here it's slightly something like that.

**59:20** · And here, maybe white or gray.

**59:27** · Then, then you can see that the negative numbers are not as extreme as the positive numbers.

**59:33** · I think that's what I want.

**59:37** · So then we need to come up with a scaling factor, which is just based on the absolute of every number we have.

**59:48** · And if we grab the maximum absolute number and we divide the entire matrix by that, then I think we're there.

**1:00:00** · So instead of the min and the max, I could just say, I can keep that, but I can say max absolute is just, is the negative min bigger than the max?

**1:00:27** · Then the absolute is the negative min.

**1:00:33** · Otherwise it's the max.

**1:00:37** · I don't know if that works if both numbers are negative, by the way, I can also just keep it simple and use fabsf.

**1:00:49** · Oh, fabsf.

**1:00:52** · Max.

**1:00:56** · Max.

**1:01:10** · I'm thinking if this works for both max and min are negative, both are positive or what or whether they're around zero.

**1:01:21** · I mean, there should be a simpler way.

**1:01:23** · I don't want to do that.

**1:01:23** · There should be a simpler way. I don't want to use math functions for this.

**1:01:25** · This is too, too simple.

**1:01:26** · It should be.

**1:01:30** · I have done a whole video about floating point numbers and we could just force them to be positive.

**1:01:45** · Do I need an abs function for this or can I do it without?

**1:01:48** · I don't want to use an abs function.

**1:01:53** · Okay, I'll keep it simple.

**1:01:57** · I'm going to use, I'm just going to use it.

**1:01:59** · So we're going to do min and if this is bigger than fabsf, we have to do it for max as well because max can be negative.

**1:02:12** · Yeah, it can be.

**1:02:14** · Then this is so ugly, but.

**1:02:20** · This, this is at least.

**1:02:24** · It's robust, I guess.

### Red / blue colors

**1:02:37** · Okay, so now the max abs.

**1:02:39** · So this is like, grayscale.

**1:02:48** · We can print both actually.

**1:02:51** · Yeah, we can just print both.

**1:02:55** · Colors.

**1:02:57** · So.

**1:03:01** · For the colors, we need this thing.

**1:03:04** · So maybe just calculate it there.

**1:03:07** · It's going to copy the whole thing.

**1:03:09** · And now we're printing two of them.

**1:03:15** · Okay.

**1:03:16** · But instead.

**1:03:22** · Mm.

**1:03:25** · So where are we normalizing the value?

**1:03:28** · Okay, here.

**1:03:32** · Now, instead of luminance, it should be.

**1:03:47** · Okay.

**1:03:47** · We're mapping.

**1:03:51** · The mapping for foregrounds and backgrounds should now be the same.

**1:04:03** · It's not really luminance anymore.

**1:04:05** · It's like normalized.

**1:04:12** · Oh, no, no, no, no, no.

**1:04:15** · Yeah.

**1:04:15** · I first want to normalize it as a float.

**1:04:18** · Actually.

**1:04:19** · Maybe I can just do that directly in here.

**1:04:21** · We were grabbing the matrix value, but I'm going to divide it by max\_abs.

**1:04:29** · And.

**1:04:32** · Yeah.

**1:04:37** · And I can put this in a function because this is a lot of duplication.

**1:04:42** · But okay.

**1:04:45** · max\_abs is.

**1:04:48** · So now it is this value becomes between negative one and positive one.

**1:04:56** · So.

**1:04:58** · If.

**1:04:59** · And we're going to give it.

**1:05:02** · Um.

**1:05:05** · Yeah, I need some kind of function that maps between.

**1:05:09** · That maps from negative one to positive one to an RGB.

**1:05:13** · Color.

**1:05:14** · Maybe it's nice to create a function for that.

**1:05:18** · Now, I'll probably test it first in the loop and then pull it out to a function.

**1:05:31** · So.

**1:05:32** · I need to do.

**1:05:37** · This should not be called luminance.

**1:05:42** · We need to just calculate RGB, right?

**1:05:54** · I need to do.

**1:05:54** · The red is.

**1:06:02** · I mean, I could also reuse them.

**1:06:06** · Yeah, I could do that.

**1:06:07** · Actually.

**1:06:09** · I could say I have an integer RGB.

**1:06:14** · And I'm going to say red is equal.

**1:06:19** · To how negative it is.

**1:06:24** · You would also say red is warm, so it should be positive is red and negative is blue.

**1:06:33** · But negative is also red in terms of.

**1:06:38** · Finances.

**1:06:40** · Um.

**1:06:44** · Yeah, I don't know.

**1:06:46** · Red is.

**1:06:49** · So it's going to be high if it's negative one.

**1:06:52** · So it's going to be the negative value for foreground.

**1:06:58** · And I'm going to just.

**1:07:01** · Um.

**1:07:05** · It's going to be one minus this thing.

**1:07:10** · Or two, two minus this thing.

**1:07:12** · So then it becomes between.

**1:07:17** · Zero and two.

**1:07:22** · Or one and then this thing divided by two.

**1:07:34** · Something like that.

**1:07:37** · And then that whole thing.

**1:07:40** · Times 255.

**1:07:43** · So red is just scaling.

**1:07:48** · Let's just see what it looks like.

**1:07:50** · And then G, I'm just going to set G equal to zero.

**1:07:55** · Um, is that allowed to set one of them?

**1:07:59** · Let's set all of them to zero.

**1:08:03** · Um, G, so we're not going to worry about it.

**1:08:06** · Blue is going to be the opposite of this.

**1:08:10** · Let's try.

**1:08:11** · So instead of this, it's going to be that.

**1:08:20** · Times 0.5.

**1:08:24** · Plus.

**1:08:37** · Oh, shoot.

**1:08:38** · Should this thing also be 0.5 then?

**1:08:41** · I think it, I think it should.

**1:08:43** · Yeah.

**1:08:47** · Like this.

**1:08:55** · Okay.

**1:09:03** · And I do the same here.

**1:09:05** · So I have to recalculate our G and B, or our R and B only.

**1:09:10** · R and B.

**1:09:11** · So we don't need this anymore.

**1:09:19** · Oh, wait.

**1:09:24** · This is going to be.

**1:09:28** · The same, I already did that.

**1:09:29** · Okay, cool.

**1:09:32** · Yeah.

**1:09:32** · So this should work then.

**1:09:34** · Right.

**1:09:36** · Oh, nice.

**1:09:39** · Okay, cool.

**1:09:40** · I mean, this is a very basic one.

**1:09:42** · We're just using red and blue.

**1:09:48** · We can do something more fancy at some point.

**1:09:52** · Like this.

**1:09:56** · Yeah, the heat map kind of thing.

**1:10:08** · I don't know.

**1:10:10** · Yeah.

**1:10:11** · Yeah, what is still important right now?

**1:10:17** · I think this is already pretty cool.

**1:10:20** · Like I can see.

**1:10:23** · Now you get something extra with the color because if your.

**1:10:28** · If your values are only between zero and something like 10, then you would only see blue.

**1:10:38** · Getting bright and dark.

**1:10:42** · While.

**1:10:44** · Yeah, that's pretty cool.

### Moving into the plt library

**1:10:53** · Okay.

**1:10:53** · I think it's time to maybe pull this stuff into the plt code base.

**1:11:01** · So I'm going to go.

**1:11:05** · To my git c-libs plt.c.

**1:11:11** · Yeah.

**1:11:13** · Let's see.

**1:11:24** · This is what my plt.c.

**1:11:26** · So this is what it looks like.

**1:11:31** · It's very simple.

**1:11:32** · It's just a main.c with probably some test code.

**1:11:36** · And then the actual example is plt.c and plt.h.

**1:11:40** · So let's check it out.

**1:11:44** · I could probably try to run it, see what happens.

**1:11:47** · Oh, I've got a bunch of errors.

**1:11:52** · What am I doing here?

**1:11:55** · I'm calling random.

**1:11:59** · Okay.

**1:12:02** · But we have a histogram.

**1:12:03** · That's pretty cool.

**1:12:05** · I would like to make a plt\_hist\_mat so that we can plot a histogram for a matrix and then just just give it the matrix and don't have to worry about rows, columns and all that.

**1:12:20** · And of course, the.

**1:12:23** · Where are we?

**1:12:26** · And this one?

**1:12:27** · Yeah.

**1:12:27** · So I can close this.

### Making plt\_hist\_mat

**1:12:31** · Yeah.

**1:12:32** · So how I want to do this.

**1:12:35** · There's one dependency thing we have to figure out, which is now, if I want to call like plt\_hist\_mat or something.

**1:12:46** · That's probably what I want to call it and then give it a matrix.

**1:12:51** · And we have some kind of Mat m, it needs to know about mat, about the matrix.

**1:12:59** · So I'm not sure what's the best way to do that.

**1:13:04** · Maybe just give it access to the matrix header of our matrix library.

**1:13:15** · I'm not sure.

**1:13:18** · But the thing I can do now.

**1:13:23** · It's just copy recursively.

**1:13:27** · My mat.c, src/mat.

**1:13:31** · This is my, where my mat.c code is.

**1:13:34** · And that's this, this stuff.

**1:13:39** · So here's src/mat.

**1:13:43** · There's my matrix.

**1:13:47** · I'm just going to pull that in into src/mat in this code base.

**1:13:54** · And now we have it.

**1:13:56** · So now I can do Mat.

**1:14:01** · I should be able to include mat/mat.h.

**1:14:05** · Yeah.

**1:14:07** · And now I can do Mat m.

**1:14:13** · Yeah.

**1:14:14** · Okay.

**1:14:14** · mat\_new is working.

**1:14:16** · mat\_new, I can say this is going to be a 64 by 64.

**1:14:26** · That was our, our size, right?

**1:14:28** · Oh, for a histogram, it doesn't really matter.

**1:14:32** · I guess it's fine.

**1:14:34** · 64, 64.

**1:14:35** · And we need to give it some data.

**1:14:40** · Do I want to put that on the stack?

**1:14:42** · I'll try.

**1:14:45** · Let's put it, try to put it on the stack.

**1:14:47** · So I'm going to say this is all.

**1:14:50** · It doesn't really matter.

**1:14:55** · I have to probably do it like this.

**1:14:59** · 64 times 64.

**1:15:02** · This is how I want to call this kind of function.

**1:15:05** · So we need to make this function.

**1:15:08** · Let me first see if this runs.

**1:15:12** · Oh, we don't have a hot target.

**1:15:16** · What is this?

**1:15:18** · Oh, it's called watch.

**1:15:19** · Let me rename that.

**1:15:23** · Yeah.

**1:15:31** · Main.

**1:15:33** · Let me grab that. Hmm, weird.

**1:15:45** · Interesting.

**1:15:45** · Why is this?

**1:16:04** · Okay.

**1:16:07** · It works.

**1:16:08** · And yeah, it works.

**1:16:10** · We have, we have Mat m.

**1:16:12** · I want to be able to call this plt\_hist\_mat.

**1:16:17** · And then pass in mat and it should just figure it out.

**1:16:21** · Okay.

**1:16:22** · So let's go here and let's create that.

**1:16:25** · So yeah, now this is kind of like some dependency stuff.

**1:16:31** · I guess we need to now include mat/mat.h.

**1:16:38** · Is this possible?

**1:16:41** · Not sure.

**1:16:42** · No.

**1:16:45** · So we need to do like this then.

**1:17:17** · This works. Doesn't this work? Hmm. Why wait? Wait, wait, wait.

**1:17:39** · Maybe. Yeah, I can just

**1:18:11** · see what is a long function. Okay, it compiles, but we're getting errors because my compile flags. So I'll do this. Okay, so yeah, now I can do a proper include because, uh, yeah. Okay, I guess this is acceptable. So, okay, now I just have to implement this function. So how would you do that?

**1:18:43** · Um, I'm just gonna call this one. I'm just gonna call this one.

**1:18:48** · And it's a bit ugly to do this, like, so we're gonna get m.data.

**1:18:57** · We're gonna get the function which is m.rows times m.

**1:19:06** · cols. And then we're gonna get m.rows.

**1:19:11** · We have everything. We have everything we need. So this is pretty cheap. Okay. Okay, wait, columns shouldn't be columns. No, okay.

**1:19:40** · Columns rows and columns are still something I want to show prop. Yeah, yeah, yeah.

**1:19:45** · Okay. I'm just confusing rows and columns of a matrix here. So what I want to pass is, um, rows. No, just rows and cols. Yeah. Yeah, yeah, yeah. And then here, like that. And yeah, that's better. So, okay.

**1:20:17** · So here I have to in main, I want to plot this mat at a histogram of I don't know, what is my what is my width?

**1:20:28** · You can echo out your columns here. 81.

**1:20:32** · Wait, let me resize that. Okay, 72.

**1:20:39** · Rows, I don't know, 16 or something. 72.

**1:20:44** · Okay, we got a histogram. Let me stop plotting this stuff.

**1:20:49** · Actually, I don't want to do this. Okay, this is a histogram of our matrix because we don't do anything with the matrix. But we have we have the entire matrix library now. So what we can do is do mat\_fun. And okay, so we have our mat\_gen. We give it the Mat. And what else?

**1:21:17** · We give it the Mat.

**1:21:22** · And then we give it something like random.

**1:21:33** · Well, maybe you have to create a quick wrapper around that it should return a float.

**1:21:39** · rand\_float is takes in nothing and it returns is returns random divided by RAND\_MAX.

**1:22:06** · What's going on, floats.

**1:22:16** · We have a way better random number library that I also did a video about.

**1:22:27** · rand\_float.

**1:22:29** · Okay, we have, okay, we have a matrix of random numbers and we can now plot the histogram for it, which doesn't really, it's kind of the same as a big list of numbers. But this is useful to have, I think.

**1:22:47** · Okay, so that's that's step one, we now have a matrix version of our of our histogram function.

**1:22:55** · That's useful. But then what else I want to get this kind of stuff done as well.

**1:23:05** · So let's see.

### Writing plt\_mat\_heat

**1:23:17** · What do I want to call that? I would be able to, I would like to be able to make this shorter.

**1:23:29** · Heat, maybe.

**1:23:31** · I would like to be able to say plt.

**1:23:37** · Mat.

**1:23:42** · Maybe heat map. And I'm just going to do the red and blue one. plt\_mat\_heat.

**1:23:56** · And pass in the mat, the matrix. That's what I want to want to be able to do.

**1:24:02** · So I want to be able to say this.

**1:24:14** · And then here, I will, oh, no, it's not void. It's Mat.

**1:24:19** · And Mat. And yeah, then I'm just going to grab this stuff. Well, first we need to grab the range.

**1:24:36** · Actually, no, we need to just get the max abs. And I think it's there's an easier way to do that.

**1:24:41** · So I'll grab all of this, then grab all of that and see. Okay, this is a dumb way to get it.

**1:24:53** · What I need to do is just loop over.

**1:24:58** · Yeah, I just need to loop over the matrix.

**1:25:05** · Let's see.

**1:25:09** · My what is this thing? max\_abs.

**1:25:22** · Is yeah, I guess I'm just going to use this.

**1:25:30** · So that's going to be m.data zero.

**1:25:35** · Oh, we were not even using a real matrix in the test file. That is fine. Okay, I'm gonna import that.

**1:25:44** · And if you don't rely on mat.h, you can figure this out yourself.

**1:25:54** · I mean, let's okay, let's do it. Let's say max\_abs is just m.data\[0\].

**1:26:03** · But in the case, if, if it is below zero, then it is this.

**1:26:26** · Right. Okay. Now.

**1:26:31** · Now we're going to loop over m.rows and m.

**1:26:34** · cols. The way to access an element is oh, wait.

**1:26:49** · We, we have added this stride and all of that stuff. Like, look, we have like stride and column stride. So there might be more data in memory that we want to kind of ignore with a certain matrix view. And I've covered this in my last, I guess in my last video about neural network back propagation video. So because of that, I'm probably going to be looping over rows and columns.

**1:27:24** · Right. So that's m.rows. And then j for m.cols. And then m.

**1:27:38** · The value is m.data at i times m.rstr plus j times m.cstr.

**1:28:02** · Yeah. And then we know we have to change this whole thing. So then max\_abs.

**1:28:17** · So value. Let's make it absolute by saying value is value.

**1:28:25** · Is it smaller than zero?

**1:28:27** · Then it's negative value. Otherwise it's value. And then if value is bigger than max\_abs, then max\_abs is the value. And now we have that properly done, I think.

**1:28:50** · And then we need to loop over the matrix again. So this is going to be my m.rows plus one. Yeah.

**1:29:02** · This is m.cols. And then we grab the value out of the matrix.

**1:29:10** · The way we grab a value is mat.data. Sorry, m.data.

**1:29:17** · And we grab the mat\_row\_fg. But we don't multiply by cols.

**1:29:23** · We multiply by m.rstr.

**1:29:27** · And then j times m.cstr.

**1:29:32** · Yeah, this is kind of the way you access the value. So paste that in there and then here background.

**1:29:45** · m.data, m.rows. What else? Oh, ESC. We need escape and reset as well, I think.

**1:30:00** · So okay, we need that for this function.

**1:30:04** · Oh, there we go.

**1:30:05** · Awesome. It suddenly works.

**1:30:11** · That's really cool. We can just, yeah, this is a random matrix. That's pretty cool.

**1:30:22** · We can, okay. And now we can play around with this function.

**1:30:29** · Like, this is a number between zero and one, right?

**1:30:35** · So we are getting some red, but we're not getting negative numbers. And that's because at zero, the red value is still 0.5.

**1:30:51** · Yeah. So okay, but it works. Yeah, this is really cool.

**1:30:57** · I like it. Let's turn on, turn off the histogram and maybe make this exactly fit.

**1:31:07** · 64 rows. Let's do 32.

**1:31:11** · Now, okay, we have something.

### A calc\_gradient helper

**1:31:16** · I mean, in terms of the data, it's not that interesting because, but I'm going to expect that once we run a neural network and we have a bunch of matrices that make up the neural network, this is going to be interesting. Should we try to do a nicer color gradient? I think we should try that. So I'm going to probably make a helper function or something that calculates the color.

**1:31:50** · Let's do that now. So how would that work? We want to calculate red, green and blue.

**1:32:04** · So maybe we should pass it red, green and blue pointers. So then it's going to be a void. So then we'll calculate gradient. Not to be confused by gradient descent. If I come up with a better name, I'll do that.

**1:32:33** · I'll change it later. So we're going to do a pointers to integers, R, G, B.

**1:32:47** · And then we pass it some kind of float that we're going to assume is sitting between minus one and positive one. Yeah. Okay. So where is that logic now? Right now that is here. The value, this is between zero and one.

**1:33:19** · No, between negative one and one.

**1:33:24** · So here we are doing it.

**1:33:30** · Yeah. So that's it. I think this is very simple. G is just zero. So that's the address G, we set it to zero. And this is the value.

**1:33:48** · I think that's it. And now let's try to use it. So my R, G and B, I'm going to calculate calc\_gradient, R, G, B.

**1:34:10** · But we have to pass the address.

**1:34:20** · And then the value for foreground.

**1:34:26** · And we can get rid of all this. And then we do the same here with the value background.

**1:34:36** · And it works. Awesome. So now if we want to come up with a fancy function for a gradient, we can do it here. So let's try to first just say that red, we only do red if the value is negative.

**1:34:56** · So if the value is below zero, then I'm going to do this else. Red is it's just zero. Yeah, that makes sense.

**1:35:18** · And then do the same for blue.

**1:35:20** · So now we know that there are no negative numbers in our matrix.

**1:35:24** · Pretty useful. So I'm going to do this similar thing for blue.

**1:35:31** · But instead of negative, it should be positive. So if the value is positive, then we allow blue.

**1:35:41** · Yeah. So now in my main, if I subtract 0.5 here, yeah, now we get now we get the same amount of negative as positive.

**1:36:01** · And if you don't have that, so if we add one or something, then we only get blue. Yeah.

**1:36:13** · Nice.

**1:36:17** · And if we subtract 0.1, we get only a few. Yeah. Oh, that's cool. We got only a few red ones.

### Coding HSL to RGB conversion

**1:36:25** · Okay. But I mean, this is cool. This is already cool. This plt\_mat\_heat. And we calculate the gradients here. So this is red.

**1:36:40** · Green. I should probably I should probably do some kind of HSV. Because going from a value to HSV is a lot more intuitive. And then HSV to RGB. I have no idea how to do that. But this probably you can probably find that online. That could be the final thing we can do.

**1:37:15** · Or HSL.

**1:37:26** · Yeah, I guess if we have an HSV to RGB, then we can do that.

**1:37:39** · That would really help. And then I don't have to look up gradients.

**1:37:49** · But yeah, let's just try to find that. So let's try to find that.

**1:38:06** · Good old Stack Overflow.

**1:38:09** · Don't they have a dark mode?

**1:38:14** · Okay.

**1:38:14** · Okay.

**1:38:29** · Maybe Wikipedia is better.

**1:38:37** · I think I like HSL more.

**1:38:53** · Yeah, I think I like HSL. If the math is doable for HSL, I want that.

**1:39:59** · I mean, this is calculating, I guess it's slightly more intuitive to go from RGB to HSV to calculate what's the saturation or the value of a certain RGB color pair, but...

**1:40:24** · Yes. This is what I want. Given a color with H, S and L, we first find chroma.

**1:40:47** · Okay. Bro, this is pretty dense. I could do a whole video about this maybe.

**1:43:01** · Ah. Is there a max? There's no max. We could probably do...

**1:43:19** · This should be probably a static inline. And static inline because then... Yeah, I mean, we don't really care about speed, but it just feels like the right thing to do for these kind of functions. Static inline float max. A. Float a, float b. And we're going to say... I don't need this. Return a is bigger than b.

**1:43:52** · A. Otherwise b. Okay. Do we need min as well? Yeah. I mean, you could also do this in a macro, actually. I don't know. If a is smaller than b, then we do a. Okay. So now we have L minus a times max

**1:44:55** · L. Oh, this is the min of three numbers.

**1:44:59** · So we need to compound it. Min of this or one? Why aren't we using H?

**1:45:17** · Oh, it only depends on the luminance. It doesn't depend on H and S at all. Or does k and a... Yeah, okay.

**1:45:30** · H? Oh, yeah, yeah. Okay.

**1:45:32** · So K and A depend on... Okay. So then we don't have to pass in K and A. HSL...

**1:45:47** · k. I'll call it that.

**1:45:55** · What is... How do you calculate K? It depends on H.

**1:46:01** · What is mod? I forgot what mod means.

**1:46:16** · Is this 12 or modulo? Is this right?

**1:46:23** · Okay. This depends on H.

**1:46:28** · It's... Oh, it also depends on N. Shit.

**1:46:36** · So this is like H and N.

**1:46:52** · Is this 12 or am I... I'm just going to assume this is 12. It looks really weird. Mod 12.

**1:47:06** · Now here you see the 12. Okay. N plus...

**1:47:16** · H divided by 30 degrees. Is that in radians?

**1:47:25** · Oh, I guess the hue is in degrees. Yeah. So the hue... 30. Modulo 12.

**1:47:48** · Or wait. Can you do...

**1:47:52** · Is this mod the modulo or am I being retarded right now?

**1:48:06** · Can you do mod of a float?

**1:48:14** · fmod.

**1:48:22** · fmodf.

**1:48:25** · Yeah. Okay. Then let's do that.

**1:48:40** · Oh, wait.

**1:48:45** · A pointer to a float? What?

**1:49:20** · Um, this is weird. Okay.

**1:49:28** · So K, we don't need to give it here. We calculate it. And A as well. So A.

**1:49:39** · Um, same for A. What is A?

**1:49:47** · SL. That's the saturation.

**1:49:52** · Between... What is SL? What's the difference between S and SL?

**1:50:00** · Okay. I'm just going to assume it's saturation. Times the min of L and 1 minus L. Okay.

**1:50:10** · Okay.

**1:50:29** · I can do this actually in the same function, right? I don't really need a function there.

**1:50:43** · I'm not 100% sure if this mod is the proper thing. But okay.

**1:50:52** · So what do we have now? We have f, but that doesn't give us anything yet.

**1:51:00** · Okay. I need to do this. And then this number we pass in is N.

**1:51:08** · Which is which argument? The last argument. HSL, N. Yeah. Okay.

**1:51:16** · Okay. So now we can do a, yeah, void. hsl\_to\_rgb.

**1:51:33** · And I'm going to say my floats are R, G, B.

**1:51:56** · Okay. So R equals f.

**1:52:11** · 0. So that is, I'm going to call it hsl \_f. hsl\_f of h, s, l, 0. 0, 8, 4. Okay.

**1:52:35** · So now we have, I have no idea if this is going to work. Can we do something to test it?

**1:52:57** · I mean, a random matrix could work.

**1:53:05** · Okay. So calc gradient. Instead of this, I'm going to just call HSL to RGB. And I'm going to pass in R, G, B. And what is my HSL? Hue is going to depend on my value.

**1:53:33** · Let's do float HSL. So we have this HSL.

**1:53:43** · And I'm just going to turn this off for now. So now I want to just say my hue should depend on the value. So hue is the value.

**1:53:59** · 0.5 plus 0.5 times the value. Or is the hue in, is it in degrees? Yeah, it's in degrees.

**1:54:18** · So okay, this whole thing times 360, right?

**1:54:32** · This is just for debugging, for testing.

**1:54:37** · S is the saturation. So 0.8, I don't know. And value. Also, no idea.

**1:54:53** · L, sorry.

**1:54:57** · R, G and B, can we, why is that not? int.

**1:55:09** · Oh, wait, is R, G and B, are they going from 0 to 1? I guess they are.

**1:55:20** · Oh, that's annoying.

**1:55:23** · Okay, then I'm going to say this is int.

**1:55:28** · And I'm going to say this times 255, that's it. I don't know.

**1:55:42** · Okay.

**1:55:42** · It doesn't look that good.

**1:55:51** · Hmm.

**1:56:12** · Maybe we should have a better matrix with better values.

**1:56:16** · Okay.

**1:56:18** · So I could say loop over the whole matrix.

**1:56:34** · And then say m.data.

**1:56:51** · I could say it's just a gradient from 0 to 1 from left to right. So it only depends on j.

**1:57:07** · Okay. And that's, I'm not seeing anything.

**1:57:09** · Okay.

**1:57:29** · Okay. Can I, if I just set the U to 0, then it should be red.

**1:57:47** · Interesting.

**1:57:51** · I mean, am I not supposed to multiply this?

**1:57:55** · Okay.

**1:58:13** · No, I think I'm supposed to multiply this, but it's returning all whites.

### Figuring out what modff actually does

**1:58:33** · What is this modf thing?

**1:58:35** · Okay.

**1:58:57** · Oh, wow. I completely use this wrong.

**1:59:04** · Huh.

**1:59:22** · Okay. I should probably not use this.

**1:59:27** · Okay.

**1:59:29** · Um, I'm completely retarded the way I use modf.

**1:59:40** · I don't even know if it means modulo.

**1:59:45** · Maybe I should try what it does.

**1:59:49** · So we should try modff, right? We should try this.

**1:59:53** · Let's just go.

**2:00:13** · Um, float a one, two, maybe.

**2:00:21** · b.

**2:00:23** · I guess b doesn't matter what it is.

**2:00:29** · Yeah.

**2:00:30** · Okay.

**2:01:19** · Two and two.

**2:01:29** · Okay.

**2:01:31** · So it's just mods.

**2:01:33** · Oh, and it also returns something, right?

**2:01:39** · Um, I guess we don't have to set b and c.

**2:01:50** · Okay.

**2:01:51** · So c is this.

**2:01:52** · Um, okay.

**2:02:03** · Yeah.

**2:02:04** · So mods for floats is not really that useful for what we need.

**2:02:14** · Um, okay.

### Writing a float modulo

**2:02:18** · I mean, what we could do is, um, like if you need a mod where you specify it a number.

**2:02:37** · Um, so I want to get like mods.

**2:02:42** · Um, I give it floats a and float b, right?

**2:02:54** · I can call this thing first.

**2:03:00** · I give it a.

**2:03:04** · Uh, frac.

**2:03:07** · So here, this is the fractional part, right?

**2:03:11** · Oh no, this is the fractional part.

**2:03:15** · This is the fractional part and this is the whole part.

**2:03:22** · I don't know how to call that, like integral or something.

**2:03:24** · They called it in the manual page, the man page, but this is the, so now I have the frac part.

**2:03:45** · I mean, I don't need that really.

**2:03:49** · Can I pass NULL?

**2:03:54** · And then I just do a mod.

**2:04:01** · Yeah.

**2:04:02** · If I do, yeah, so I want to just do an, I make this an int.

**2:04:09** · Then I do a modulo with b.

**2:04:15** · Maybe this should be an int actually.

**2:04:22** · Or I just do this.

**2:04:28** · And then I do plus the frac.

**2:04:37** · And now I can say a is.

**2:04:43** · Is this b is, um, let's say.

**2:04:52** · Oh, no, you want that to be.

**2:05:03** · I'm not even a hundred percent sure if the Wikipedia thing is a modulo or something, some other thing, but let's say this is two and this is 4.1.

**2:05:17** · Then I expect c to be a 2.1.

**2:05:53** · full part. And now we can also say just use the full part. 0.1.

**2:06:16** · Yeah, yeah, yeah, yeah, that makes sense. Maybe I just use this.

**2:06:32** · This is my mod thing.

**2:06:39** · So my mod becomes this 12. It becomes red. We get a warning. Oh, value is not used.

**2:06:56** · Okay, sure. Okay, but yeah, a hue of zero is reddish. So I think that is correct. If we have a, if a luminance 0.5, yeah, we, okay, I think we are on the right track now, actually. So this should be white.

### Playing with HSL values

**2:07:17** · Okay. So let's try the hue, set that to the value times 360.

**2:07:46** · What? Whoa. Am I using random numbers?

**2:07:57** · Oh, yeah, I still set the matrix equal to random.

**2:08:01** · Oh, wow. Cool. Yes. This is it. I think we got it. So okay, the hue is working. That's really cool.

**2:08:17** · Okay, I'm actually happy that I went through this kind of rabbit hole. I had no idea I was going to do this in this video. That's kind of cool. I might not be the most streamlined. But there is a place for this kind of content where I'm just doing troubleshooting. Yeah. Okay. Nice. Now, what I want to do.

**2:08:45** · Okay, so we could make the saturation super high. And this is the highest oh yeah, that's very, very saturated. And it's supposed to have a kind of a constant lightness.

**2:09:03** · I don't know if that is true, though.

**2:09:09** · Okay, okay. Pretty cool.

**2:09:15** · So my value is now driving the hue. And it's going full circle 360 degrees. How do I want to make how do I want to distinguish between the warm and the cold part or the positive and the negative part? Maybe the positive should be kind of reddish and the negative kind of blue.

**2:09:50** · And green could be in the middle, maybe.

**2:09:56** · Yeah, so we could do like, I don't know if this is useful, but kind of green could be somewhere here. A zero could be somewhere here and then red. So what I want is if the value is one, it should be zero.

**2:10:24** · And then I want to go all the way up to if the hue is great, this is zero, this is 360. So 180 is here.

**2:10:50** · This is one third. So this is 120. This is probably 240. So if so I want to take 240 times one minus val.

**2:11:14** · So then when the value is when the value is two, maybe I don't know about this, I should probably make them.

**2:11:46** · I should make it go from negative to positive.

**2:11:53** · So I'm going to do j minus my m cols divided by two.

**2:12:44** · Oh wow, that was...

**2:12:53** · Why is this so...

**2:12:55** · Which is minus 36.

**2:13:03** · Is this a bug?

**2:13:09** · Okay, so if the value is negative 1...

**2:13:21** · I should probably just do this to keep it simple.

**2:13:28** · Why is there only two values?

**2:13:47** · Oh, j is a size\_t, I'm dumb.

**2:13:54** · Ah, there we go.

**2:13:56** · Okay.

**2:14:01** · So, if...

**2:14:12** · My mod function probably doesn't work well for negative values.

**2:14:20** · So maybe add a 360 to it.

**2:14:25** · And then we just do this.

**2:14:29** · Yeah, okay, so now I'm rotating it.

**2:14:33** · So if you make the range smaller...

**2:14:36** · Yeah, okay.

**2:14:41** · So, I want to shift it a bit.

**2:14:46** · You just play around with this, right?

**2:14:50** · Yeah, this is kind of good.

**2:14:55** · It's kind of like the opposite of what I want now.

**2:15:04** · I actually want something more like this.

**2:15:08** · Oh no, it should be...

**2:15:18** · Yeah, no, it should be opposite.

**2:15:22** · But then it should be shifted more.

**2:15:24** · So if we have 0, okay, if we have 90...

**2:15:33** · Yeah, this is kind of what I'm after.

**2:15:37** · So you have like the warm colors at the positive and then cold negative.

**2:15:45** · Maybe this should be slightly more, so maybe 100.

**2:15:54** · Yeah, something like this. 110.

**2:16:04** · Yeah, I think this is pretty good, actually.

**2:16:12** · And then we could do something with the saturation.

**2:16:18** · Yeah, so this is supposed to be negative values, this is supposed to be 0, and this is positive values.

**2:16:24** · So, I think it's a little bit too green now.

**2:16:29** · So maybe we should lower the saturation in the middle.

**2:16:37** · So maybe the saturation can be value squared.

**2:16:48** · Okay, 0.3 plus 0.7.

**2:16:58** · I'm just playing around right now.

**2:17:03** · Oh, we don't even have to do that, so yeah.

**2:17:11** · Okay, 0.5 maybe.

**2:17:18** · Could work.

**2:17:19** · I mean, you can spend a lot of time customizing this.

**2:17:22** · Let's think about the luminance.

**2:17:25** · I guess I want to do similar stuff with the luminance, but maybe don't let it go that high.

**2:17:34** · This.

**2:17:37** · Oh, L.

**2:17:40** · Okay, interesting.

**2:17:47** · I mean...

**2:17:56** · Looks pretty ugly.

**2:18:04** · Let's do more saturation.

**2:18:06** · Oh, that's not possible.

**2:18:37** · I don't want to spend too much time.

**2:18:40** · Okay, I'm going to do a little bit more.

**2:18:41** · Maybe I'll skip through this in the edit.

**2:18:46** · So what does this look like if you do this?

**2:18:49** · Okay.

**2:18:52** · And get negative as well.

**2:18:57** · Yeah.

**2:19:33** · Oh, negative 1.

**2:19:47** · Yeah.

**2:20:02** · Maybe we can do if val.

**2:20:23** · 60.

**2:21:26** · Okay, now there's a clear separation between negative and positive numbers, which I think could be useful for visualization purposes.

**2:21:39** · But we can blend a little bit between them maybe by taking these and removing this.

**2:21:51** · Yeah, now it blends more.

**2:22:04** · I don't know if I like this.

**2:22:12** · Hmm.

**2:22:26** · It looks pretty ugly now, but I think it's a useful visualization.

**2:22:32** · I guess...

**2:22:35** · Maybe we can reduce the range here.

**2:22:43** · Yeah, okay. I'm going to leave it with this right now.

**2:22:54** · I think this is pretty cool.

**2:23:00** · So now if I go back to here and I...

**2:23:05** · We can do something more...

**2:23:08** · I mean, we can do some randomness.

**2:23:13** · We can see clearly like we have negative and positive numbers.

### Trying to get a heat map look

**2:23:21** · Heat map gradient.

**2:23:26** · I'm still curious about, yeah, this kind of stuff.

**2:23:32** · This is the typical...

**2:23:38** · So here...

**2:23:41** · They go to yellow. That's interesting.

**2:23:45** · I mean...

**2:23:51** · They go more to yellow.

**2:23:55** · So that means...

**2:23:57** · Hmm, interesting.

**2:24:01** · Can we then just add like...

**2:24:06** · Val?

**2:24:11** · H is 360 plus val times...

**2:24:21** · I don't know, 60.

**2:24:29** · Maybe this is good.

**2:24:37** · Yeah, now it's like pinkish.

**2:24:42** · Oh, wow. This is actually looking like a heat map a little bit more.

**2:24:45** · Maybe this is better.

**2:24:47** · We don't even need the if statement.

**2:24:52** · Luminance, maybe go dark.

**2:24:56** · Hmm.

**2:24:57** · Um...

**2:25:01** · Really dark.

**2:25:06** · Maybe we don't do this.

**2:25:08** · Hmm.

**2:25:39** · This is actually pretty good.

**2:25:43** · Yeah.

**2:25:44** · That little look at the...

**2:25:47** · Oh, it is pretty close actually.

**2:25:50** · Nice.

**2:25:53** · It shifted a little bit.

**2:26:09** · Hmm.

**2:26:09** · That's too much.

**2:26:12** · I guess 100 or 90, maybe 100.

**2:26:55** · Hmm.

**2:27:08** · Pretty cool.

**2:27:13** · I mean, it looks nice, but there is a less clear distinction between positive and negative.

**2:27:21** · But I'll... Okay, I'm going to stop tweaking this thing for now.

**2:27:26** · It's pretty interesting.

**2:27:31** · And we have everything integrated.

### Testing with a math pattern

**2:27:36** · So let's look at a more... I mean, I can make it random.

**2:27:42** · Yeah, this looks like...

**2:27:44** · This looks pretty decent.

**2:27:47** · I mean, we can do this and then maybe loop over it and use some kind of math to say...

**2:27:58** · I don't know.

**2:28:02** · float x equals j minus...

**2:28:06** · Well, int j minus...

**2:28:11** · I can actually do...

**2:28:15** · float j...

**2:28:20** · Divide by m.cols...

**2:28:24** · Minus...

**2:28:26** · 0.5.

**2:28:29** · And then maybe times...

**2:28:32** · 2 or something...

**2:28:33** · Times 5.

**2:28:36** · Give it a bit of scale.

**2:28:40** · Then we can do y for the i and the rows.

**2:28:44** · And...

**2:28:48** · Maybe we do it also with rows.

**2:28:51** · Then we get a more square image.

**2:28:55** · Maybe 2.

**2:28:56** · Then we can say something like x times x...

**2:29:01** · Minus y times y.

**2:29:03** · I don't know.

**2:29:15** · I would expect a more...

**2:29:23** · \[no audio\] Ah, there we go.

**2:29:41** · Yeah, I was trying to scale it more...

**2:29:48** · Yeah, okay, that makes sense.

**2:29:50** · Okay, we can make it...

**2:29:52** · Then the columns need to be multiplied...

**2:29:58** · Less.

**2:30:02** · One more...

**2:30:03** · More, yeah.

**2:30:09** · Okay, yeah, so we have this kind of stuff.

**2:30:12** · And maybe we could just add that to whatever we already had.

**2:30:16** · Now we have some noise.

**2:30:18** · Yeah, so we can do some interesting visualizations now with our...

**2:30:24** · And we can also do a histogram actually.

**2:30:27** · Okay, we have the histogram and we have the heat map.

**2:30:31** · And we can just visualize a matrix that is huge without having to print the matrix.

**2:30:37** · Because you can print the matrix.

**2:30:39** · We have a mat\_print.

**2:30:42** · But that is not going to help you much.

**2:30:46** · I mean...

**2:30:49** · Right?

**2:30:51** · So instead of mat\_print, we can now do this heat map thing.

**2:30:55** · I think this is going to be useful.

**2:30:58** · It's just going to be a nice tool in our toolbox if we want to start doing more with neural networks.

**2:31:09** · So...

**2:31:10** · Yeah.

**2:31:41** · I want more blue. I'm sorry.

**2:31:45** · If we just subtract something from this, do we get more blue?

**2:31:57** · It's not that blue.

**2:31:59** · I want it slightly bluer.

**2:32:01** · \[no audio\] Yeah, maybe like this.

**2:32:17** · \[no audio\] Hmm, doesn't look that good.

**2:32:30** · Okay.

### What's next

**2:32:32** · Cool. That is where I'm going to leave it, I think.

**2:32:37** · I'm going to save this.

**2:32:41** · I'm going to push all this code to plt.c.

**2:32:50** · So that you can check it out as well.

**2:32:53** · And now we have some cool little tools in our toolbox that we can use whenever we want to make a neural network, which is made up of matrices, and use bigger matrices.

**2:33:09** · So probably if we're going to do MNIST, the handwritten digits, we need matrices of, I believe, 28 by 28 is going to be...

**2:33:23** · So that is how much is that?

**2:33:26** · Python...

**2:33:29** · 28...

**2:33:31** · 784 will be the number of columns, and then the number of examples in our mini-batch will be the number of rows.

**2:33:42** · So those are big.

**2:33:44** · So we now have some tools to kind of check out what's going on inside these matrices.

**2:33:52** · And yeah, I think it's going to be pretty useful and pretty interesting.

**2:34:00** · So thanks for watching.

**2:34:02** · If you want to see what we're going to do with this in the next video, you can subscribe.

**2:34:09** · Check the links in the description.

**2:34:11** · I got some people asking me if they can get help one-on-one with me.

**2:34:17** · So I'm trying this out.

**2:34:19** · You can check the links in the description for that.

**2:34:23** · And I will probably also share links to my website where I do written versions of these videos.

**2:34:33** · Sometimes...

**2:34:34** · I don't always do it, but for the neural network videos, I've done...

**2:34:40** · I'm working on a big article for that.

**2:34:43** · So you can check that out.

**2:34:45** · And other than that, have an amazing day, and I'll see you in the next one.