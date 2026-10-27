@import "../lick/fn/QuasirandomWalk"
@import "../lick/fn/Chance"
@import "../lick/fn/Quasirandom"
@import "../lick/fn/Chance"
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

Impulse impulse => dac;
(10::second / 1::samp) $ int => int j;

<<<"chance">>>;

Chance chance;

for (0 => int i; i < j; i++)
{
  chance.get() => impulse.next;
  1::samp => now;
}

<<<"quasirandom">>>;

Quasirandom quasirandom;

for (0 => int i; i < j; i++)
{
  quasirandom.get() => impulse.next;
  1::samp => now;
}

<<<"quasirandomwalk">>>;

QuasirandomWalk quasirandomWalk;

for (0 => int i; i < j; i++)
{
  quasirandomWalk.get() => impulse.next;
  1::samp => now;
}

<<<"done">>>;
