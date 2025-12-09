/////////////////////////////////////////////////////////// HOTKEYS
// "ctrl + b" to boot server
// "ctrl + ENTER" to run current line that cursor is on
// "ctrl + ." to stop sound
// "ctrl + shift + p" to clear the post window

/////////////////////////////////////////////////////////// GUI STUFF
// this line will give you a volume slider
s.volume.gui;
// Start recording (see pg 7 notes for doing this in a CODE BLOCK)
s.record;
// Stop Recording (see pg 7 notes for doing this in a CODE BLOCK)
s.stopRecording;
// GUI with record button, volume control, mute button
s.makeWindow;

/////////////////////////////////////////////////////////// Chapter Exercises
// from pg 3 of "A Gentle Introduction to Super Collider"
{SinOsc.ar(LFNoise0.kr(10).range(500, 1500), mul: 0.1)}.play;

// from pg 5 of "A Gentle Introduction to Super Collider"
{RLPF.ar(Dust.ar([12, 15]), LFNoise1.ar([0.3, 0.2]).range(100, 3000), 0.02)}.play;
{RLPF.ar(Dust.ar([1, 5]), LFNoise1.ar([0.3, 0.2]).range(100, 3000), 0.02)}.play;
{RLPF.ar(Dust.ar([12, 15]), LFNoise1.ar([1, 2]).range(100, 3000), 0.02)}.play;

// from pg 6 of "A Gentle Introduction to Super Collider"
(
"First Line".postln;
"Second Line".postln;
(2 + 2).postln;
3 + 3;
"Finished".postln;
)

// from pg 7 of "A Gentle Introduction to Super Collider"
// "ctrl + shift + p" to clear the post window afterwards
100.do({"Print this line over and over...".scramble.postln});

// also from pg 7 of "A Gentle Introduction to Super Collider"
// Start recording
s.record;
// Make some cool sound
{Saw.ar(LFNoise0.kr([2, 3]).range(100, 2000), LFPulse.kr([4, 5]) * 0.1)}.play;
// Stop Recording
s.stopRecording;
// Optional: GUI with record button, volume control, mute button
s.makeWindow;

// PUTTING THEM IN A CODE BLOCK:
// WILL START Recording and start playing at the same time
// AND WILL ALSO STOP Recording as soon as you stop playback
(
// Start recording
s.record;
// Make some cool sound
{Saw.ar(LFNoise0.kr([2, 3]).range(100, 2000), LFPulse.kr([4, 5]) * 0.1)}.play;
// Stop Recording
s.stopRecording;
)

// from pg 8 of "A Gentle Introduction to Super Collider"
x = 10;
y = 660;
y;
x;
x + y;
y - x;

a = "Hello World!"; // a string of characters
b = [0, 1, 2, 3, 5]; // a list
c = Pbind(\note, Pwhite(0, 10), \dur, 0.1); // you'll learn all about Pbind later, dont' worry

// ...and now you can use them just like you would use the original data:
a.postln; // post it
b + 100; // do some math
c.play; // play that Pbind
d = b * 5; // take b, multiply by 5, and assign that to a new variable
d; // not in the book, I was just testing the previous statement

~myFreqs = [415, 220, 440, 880, 220, 990];
~myDurs = [0.1, 0.2, 0.2, 0.5, 0.2, 0.1];

Pbind(\freq, Pseq(~myFreqs), \dur, Pseq(~myDurs)).play;

// from pg 9-10 of "A Gentle Introduction to Super Collider"

// TODO: FILL THIS IN (starting on page 9 -> 14 of 83 in the pdf)
// SKIMMED IT AND SKIPPING FOR NOW TO JUMP INTO THE NEXT CHAPTER

// from pg 11 of "A Gentle Introduction to Super Collider"

Pbind(\degree, Pseries(0, 1, 30), \dur, 0.05).play;
Pbind(\degree, Pseries(0, 1, 30), \dur, 0.5).play; // not in the book, experimenting
Pbind(\degree, Pseries(0, 1, 30), \dur, 0.25).play; // not in the book, experimenting

Pbind(\degree, 0).play;
Pbind(\degree, 0, \dur, 0.1).play; // not in the book, experimenting

Pbind(\degree, 0, \dur, 0.5).play;

Pbind(\degree, Pseq([0, 1, 2, 3, 4, 5, 6, 7], 1), \dur, 0.2).play;
Pbind(\degree, Pseq([0, 1, 2, 3, 4, 5, 6, 7], 8), \dur, 0.2).play; // not in the book, experimenting


Pbind(\degree, Pseq([0, 1, 2, 3, 4, 5, 6, 7], 5), \dur, Pseq([0.2, 0.1, 0.1, 0.2, 0.2, 0.35], inf)).play;
Pbind(\degree, Pseq([0, 1, 2, 3, 4], 5), \dur, Pseq([0.2, 0.1, 0.1, 0.2, 0.2, 0.35], inf)).play; // not in the book, experimenting

// Practice exercises pg 12 (17 of 83)
// Practice exercise 1: "try the number 1 instead of inf for repeats argument of second Pseq"
Pbind(\degree, Pseq([0, 1, 2, 3, 4, 5, 6, 7], 5), \dur, Pseq([0.2, 0.1, 0.1, 0.2, 0.2, 0.35], 1)).play;

// Practice exercise 2: "how can you make this Pbind play forever?"
Pbind(\degree, Pseq([0, 1, 2, 3, 4, 5, 6, 7], inf), \dur, Pseq([0.2, 0.1, 0.1, 0.2, 0.2, 0.35], inf)).play;

// from pg 13 of "A Gentle Introduction to Super Collider"
(
Pbind(
	\degree, Pseq([0, 1, 2, 3, 4, 5, 6, 7], 5),
	\dur, Pseq([0.2, 0.1, 0.1, 0.2, 0.2, 0.35], inf)
).play;
)

// PARAPHRASED FROM PG 13
// you can use chromatic notes by specifying \note instead of \degree
(
Pbind(
	\note, Pseq([0, 1, 2, 3, 4, 5, 6, 7], 5),
	\dur, Pseq([0.2, 0.1, 0.1, 0.2, 0.2, 0.35], inf)
).play;
)

// PARAPHRASED FROM PG 13
// you can use MIDI notes by specifying \midinote
(
Pbind(
	\midinote, Pseq([60, 61, 62, 63, 64, 65, 66, 67], 5),
	\dur, Pseq([0.2, 0.1, 0.1, 0.2, 0.2, 0.35], inf)
).play;
)

// PARAPHRASED FROM PG 13
// you can specify frequencies directly in Herz with \freq
(
Pbind(
	\freq, Pseq([220, 440, 660, 880], 5),
	\dur, Pseq([0.2, 0.1, 0.1, 0.2, 0.2, 0.35], inf)
).play;
)


// from pg 14 of "A Gentle Introduction to Super Collider"
Pbind(\degree, 5).play;
Pbind(\note, 9).play;
Pbind(\midinote, 69).play;
Pbind(\freq, 440).play;

// from the chart on pg 14 -> C4
Pbind(\degree, 0).play;
Pbind(\note, 0).play;
Pbind(\midinote, 60).play;
Pbind(\freq, 261.6).play;

// from the chart on pg 14 -> A4
Pbind(\degree, 5).play;
Pbind(\note, 9).play;
Pbind(\midinote, 69).play;
Pbind(\freq, 440).play;

// from the chart on pg 14 -> C5
Pbind(\degree, 7).play;
Pbind(\note, 12).play;
Pbind(\midinote, 72).play;
Pbind(\freq, 523.2).play;

// continuing the lessons from pg 14 (section 13.5)
(
Pbind(
	\degree, Pseq([0, -1, 2, -3, 4, -3, 7, 11, 4, 2, 0, -3], 5),
	\dur, Pseq([0.2, 0.1, 0.1], inf),
	\amp, Pseq([0.7, 0.5, 0.3, 0.2], inf),
	\legato, 0.4
).play;
)

// experimenting with constant duration version of last example
(
Pbind(
	\degree, Pseq([0, -1, 2, -3, 4, -3, 7, 11, 4, 2, 0, -3], 5),
	\dur, 0.2,
	\amp, Pseq([0.7, 0.5, 0.3, 0.2], inf),
	\legato, 0.4
).play;
)


// from pg 15 of "A Gentle Introduction to Super Collider" - Prand
(
Pbind(
	\degree, Prand([2, 3, 4, 5, 6], inf),
	\dur, 0.15,
	\amp, 0.2,
	\legato, 0.1
).play;
)

// from pg 15 of "A Gentle Introduction to Super Collider" - Pwhite
(
Pbind(
	\freq, Pwhite(100, 500),
	\dur, Prand([0.15, 0.25, 0.3], inf),
	\amp, 0.2,
	\legato, 0.3
).trace.play;
)



// TODO: START ON PG 16 (21 of 83)
