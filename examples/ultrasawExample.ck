/*

    LiCK  Library for ChucK.
    Copyright (c) 2007-2026 held jointly by the individual authors.

    This file is part of LiCK.

    LiCK is free software: you can redistribute it and/or modify
    it under the terms of the GNU General Public License as published by
    the Free Software Foundation, either version 3 of the License, or
    (at your option) any later version.

    LiCK is distributed in the hope that it will be useful,
    but WITHOUT ANY WARRANTY; without even the implied warranty of
    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
    GNU General Public License for more details.

    You should have received a copy of the GNU General Public License
    along with LiCK.  If not, see <http://www.gnu.org/licenses/>.

*/

Ultrasaw saw => dac;
saw.keyOff();

class Play extends FloatProcedure
{
    fun void run(float value)
    {
        value => saw.freq;
        saw.keyOn();
        500::ms => now;
        saw.keyOff();
        100::ms => now;
    }
}

261.6256 => float c;
110.0 => float a;

Play play;
Chords.majorSixth(c, "C") @=> Chord c_maj;
Chords.minorNinth(a, "A") @=> Chord a_min;

2::second => now;

CoinFlip coinFlip;

while (true)
{
    1.0f => float lfoRate;
    if (coinFlip.test()) {
       Math.random2f(1.0f, 10.0f) => lfoRate;
    }
    else {
       Math.random2f(0.1f, 1.0f) => lfoRate;
    }
    lfoRate => saw.lfoRate;

    Math.random2f(0.7f, 1.0f) => float amount;
    amount => saw.amount;

    <<<"lfoRate", lfoRate, "amount", amount>>>;

    <<<c_maj.symbol>>>;
    c_maj.forEach(play);

    <<<a_min.symbol>>>;
    a_min.forEach(play);
}

play.run(c_maj.root);

<<<"done">>>;
