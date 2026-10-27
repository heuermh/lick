@import "../lick/arp/Patterns"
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

for (0 => int steps; steps < 65; steps++)
{
    <<<steps, "steps">>>;
    for (0 => int pulses; pulses < (steps + 2); pulses++)
    {
        <<<Patterns.euclidian2(steps, pulses).toString(), steps, pulses>>>;
    }
}
<<<"done">>>;
