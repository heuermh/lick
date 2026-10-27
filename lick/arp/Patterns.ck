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

//
// arpeggiator patterns, based on Shruthi user manual
// http://mutable-instruments.net/shruthi1/manual
//
// Olivier Gillet, Mutable instruments SARL 2011-2013.
// Except where otherwise noted, content on this site is licensed under a cc-by-sa 3.0 license.
//
// As such, this class is dual licensed GPL v3.0 or later as described above
// and also under the cc-by-sa 3.0 license per the Share Alike clause
//

@import "../fn/DurProcedure"
@import "../fn/FloatProcedure"
@import "../fn/Procedure"
@import "Pattern"
@import "PatternedDurProcedure"
@import "PatternedFloatProcedure"
@import "PatternedIntProcedure"
@import "PatternedProcedure"

public class Patterns
{

    //  1: o o o o o o o o 
    fun static Pattern p1()
    {
        return pattern(1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0);
    }

    //  2: ooo ooo ooo ooo 
    fun static Pattern p2()
    {
        return pattern(1, 1, 1, 0, 1, 1, 1, 0, 1, 1, 1, 0, 1, 1, 1, 0);
    }

    //  3: o o ooooo o oooo
    fun static Pattern p3()
    {
        return pattern(1, 0, 1, 0, 1, 1, 1, 1, 1, 0, 1, 0, 1, 1, 1, 1);
    }

    //  4: o o oo oo o oo o
    fun static Pattern p4()
    {
        return pattern(1, 0, 1, 0, 1, 1, 0, 1, 1, 0, 1, 0, 1, 1, 0, 1);
    }

    //  5: oooo oo oooo oo 
    fun static Pattern p5()
    {
        return pattern(1, 1, 1, 1, 0, 1, 1, 0, 1, 1, 1, 1, 0, 1, 1, 0);
    }

    //  6: o  o    o  o    
    fun static Pattern p6()
    {
        return pattern(1, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0);
    }

    //  7: o  o  o o  o  o 
    fun static Pattern p7()
    {
        return pattern(1, 0, 0, 1, 0, 0, 1, 0, 1, 0, 0, 1, 0, 0, 1, 0);
    }

    //  8: o  o  o  o  o o 
    fun static Pattern p8()
    {
       return pattern(1, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 1, 0);
    }

    //  9: o o  o  o  o  o 
    fun static Pattern p9()
    {
        return pattern(1, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0);
    }

    // 10: oo oo oooo oo oo
    fun static Pattern p10()
    {
        return pattern(1, 1, 0, 1, 1, 0, 1, 1, 1, 1, 0, 1, 1, 0, 1, 1);
    }

    // 11: ooooo oo oo ooo 
    fun static Pattern p11()
    {
        return pattern(1, 1, 1, 1, 1, 0, 1, 1, 0, 1, 1, 0, 1, 1, 1, 0);
    }

    // 12: o   o   o  o o o
    fun static Pattern p12()
    {
        return pattern(1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 1, 0, 1, 0, 1);
    }

    // 13: o  oo   o o o oo
    fun static Pattern p13()
    {
        return pattern(1, 0, 0, 1, 1, 0, 0, 0, 1, 0, 1, 0, 1, 0, 1, 1);
    }

    // 14: o     oooooo oo 
    fun static Pattern p14()
    {
        return pattern(1, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 0, 1, 1, 0);
    }

    // 15: o       o   o oo
    fun static Pattern p15()
    {
        return pattern(1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 1, 1);
    }

    fun static void _dumpChars()
    {
        "1+*xXoO" @=> string str;
        str.length() => int n;
        for (0 => int i; i < n; i++)
        {
            <<<str.charAt(i)>>>;
        }
    }

    /*

      01010, -+-+-, -x-x-, -*-*-,  o o ,  x x ,  * * , .x.x., etc.

    */
    fun static Pattern pattern(string p)
    {
        p.length() => int n;

        Pattern pattern;
        pattern.size(n);

        for (0 => int i; i < n; i++)
        {
            p.charAt(i) => int c;
            if (c == 49 || c == 43 || c == 42 || c == 120 || c == 88 || c == 111 || c == 79)
            {
                pattern.pattern.set(i, 1);
            }
            else
            {
                pattern.pattern.set(i, 0);
            }
        }
        return pattern;
    }

    // choose yer own t
    fun static Pattern pattern(string p, int t)
    {
        p.length() => int n;

        Pattern pattern;
        pattern.size(n);

        for (0 => int i; i < n; i++)
        {
            p.charAt(i) => int c;
            if (c == t)
            {
                pattern.pattern.set(i, 1);
            }
            else
            {
                pattern.pattern.set(i, 0);
            }
        }
        return pattern;
    }

    fun static Pattern pattern(int v0, int v1, int v2, int v3)
    {
        Pattern pattern;
        pattern.size(4);
        pattern.pattern.set(0, v0);
        pattern.pattern.set(1, v1);
        pattern.pattern.set(2, v2);
        pattern.pattern.set(3, v3);
        return pattern;
    }

    fun static Pattern pattern(int v0, int v1, int v2, int v3, int v4, int v5, int v6, int v7)
    {
        Pattern pattern;
        pattern.size(8);
        pattern.pattern.set(0, v0);
        pattern.pattern.set(1, v1);
        pattern.pattern.set(2, v2);
        pattern.pattern.set(3, v3);
        pattern.pattern.set(4, v4);
        pattern.pattern.set(5, v5);
        pattern.pattern.set(6, v6);
        pattern.pattern.set(7, v7);
        return pattern;
    }

    fun static Pattern pattern(int v0, int v1, int v2, int v3, int v4, int v5, int v6, int v7,
                               int v8, int v9, int v10, int v11, int v12, int v13, int v14, int v15)
    {
        Pattern pattern;
        pattern.size(16);
        pattern.pattern.set(0, v0);
        pattern.pattern.set(1, v1);
        pattern.pattern.set(2, v2);
        pattern.pattern.set(3, v3);
        pattern.pattern.set(4, v4);
        pattern.pattern.set(5, v5);
        pattern.pattern.set(6, v6);
        pattern.pattern.set(7, v7);
        pattern.pattern.set(8, v8);
        pattern.pattern.set(9, v9);
        pattern.pattern.set(10, v10);
        pattern.pattern.set(11, v11);
        pattern.pattern.set(12, v12);
        pattern.pattern.set(13, v13);
        pattern.pattern.set(14, v14);
        pattern.pattern.set(15, v15);
        return pattern;
    }

    fun static Procedure condition(Pattern p, Procedure r)
    {
        PatternedProcedure patterned;
        p @=> patterned.p;
        r @=> patterned.r;
        return patterned;
    }

    fun static DurProcedure conditiond(Pattern p, DurProcedure r)
    {
        PatternedDurProcedure patterned;
        p @=> patterned.p;
        r @=> patterned.r;
        return patterned;
    }

    fun static FloatProcedure conditionf(Pattern p, FloatProcedure r)
    {
        PatternedFloatProcedure patterned;
        p @=> patterned.p;
        r @=> patterned.r;
        return patterned;
    }

    fun static IntProcedure conditioni(Pattern p, IntProcedure r)
    {
        PatternedIntProcedure patterned;
        p @=> patterned.p;
        r @=> patterned.r;
        return patterned;
    }


    //
    // adapted from
    // https://github.com/heuermh/Euclidean-Pattern-Generator/blob/master/src/com/hisschemoller/sequencer/util/BjorklundGenerator.java

    fun static Pattern euclidian(int steps, int pulses)
    {
        if (steps < 1)
        {
            Pattern empty;
            empty.size(0);
            return empty;
        }
        if (pulses < 1)
        {
            Pattern empty;
            empty.size(steps);
            return empty;
        }
        if (pulses >= steps)
        {
            Pattern full;
            full.size(steps);
            for (0 => int i; i < steps; i++)
            {
                full.pattern.set(i, 1);
            }
            return full;
        }

        // appending to string is easier than keeping track of index
        string s;
        steps - pulses => int pauses;
        if (pauses >= pulses)
        {
            pauses / pulses => int per;
            pauses % pulses => int rem;

            for (0 => int i; i < pulses; i++)
            {
                "x" +=> s;
                for (0 => int j; j < per; j++)
                {
                    "-" +=> s;
                }
                if (i < rem)
                {
                    "-" +=> s;
                }
            }
        }
        else
        {
            (pulses - pauses) / pauses => int per;
            (pulses - pauses) % pauses => int rem;

            for (0 => int i; i < pauses; i++)
            {
                "x" +=> s;
                "-" +=> s;
                for (0 => int j; j < per; j++)
                {
                    "x" +=> s;
                }
                if (i < rem)
                {
                    "x" +=> s;
                }
            }
        }
        //<<<steps, pulses, s, s.length()>>>;
        return Patterns.pattern(s);
    }

    fun static Pattern euclidian2(int steps, int pulses)
    {
        if (steps < 1)
        {
            Pattern empty;
            empty.size(0);
            return empty;
        }
        if (pulses < 1)
        {
            Pattern empty;
            empty.size(steps);
            return empty;
        }
        if (pulses >= steps)
        {
            Pattern full;
            full.size(steps);
            for (0 => int i; i < steps; i++)
            {
                full.pattern.set(i, 1);
            }
            return full;
        }

        Pattern p;
        p.size(steps);

        steps - pulses => int pauses;
        if (pauses >= pulses)
        {
            pauses / pulses => int per;
            pauses % pulses => int rem;

            0 => int x;
            for (0 => int i; i < pulses; i++)
            {
                p.pattern.set(x, true);
                x++;

                for (0 => int j; j < per; j++)
                {
                    p.pattern.set(x, false);
                    x++;
                }
                if (i < rem)
                {
                    p.pattern.set(x, false);
                    x++;
                }
            }
        }
        else
        {
            (pulses - pauses) / pauses => int per;
            (pulses - pauses) % pauses => int rem;

            0 => int x;
            for (0 => int i; i < pauses; i++)
            {
                p.pattern.set(x, true);
                x++;
                p.pattern.set(x, false);
                x++;

                for (0 => int j; j < per; j++)
                {
                    p.pattern.set(x, true);
                    x++;
                }
                if (i < rem)
                {
                    p.pattern.set(x, true);
                    x++;
                }
            }
        }
        return p;
    }


    // numeric repetitor

    fun static Pattern[] numeric1()
    {
        pattern("x---x---x---x---") @=> Pattern p1;
        pattern("--x---x---x---x-") @=> Pattern p2;
        pattern("x-------x-------") @=> Pattern p3;
        pattern("x---------------") @=> Pattern p4;
        return [ p1, p2, p3, p4 ];
    }

    fun static Pattern[] numeric2()
    {
        pattern("x---x---x---x-x-") @=> Pattern p1;
        pattern("x-x---x---x---x-") @=> Pattern p2;
        pattern("x-------x-------") @=> Pattern p3;
        pattern("x-------------x-") @=> Pattern p4;
        return [ p1, p2, p3, p4 ];
    }

    fun static Pattern[] numeric3()
    {
        pattern("x---x---x--x--x-") @=> Pattern p1;
        pattern("x-x---x---x--x--") @=> Pattern p2;
        pattern("x-------x--x----") @=> Pattern p3;
        pattern("x-------------x-") @=> Pattern p4;
        return [ p1, p2, p3, p4 ];
    }

    fun static Pattern[] numeric4()
    {
        pattern("x---x---x--x-x--") @=> Pattern p1;
        pattern("--x---x---x--x-x") @=> Pattern p2;
        pattern("x-------x--x----") @=> Pattern p3;
        pattern("x---------------") @=> Pattern p4;
        return [ p1, p2, p3, p4 ];
    }

    fun static Pattern[] numeric5()
    {
        pattern("x---x---x-x---x-") @=> Pattern p1;
        pattern("x-x---x---x-x---") @=> Pattern p2;
        pattern("x-------x-x-----") @=> Pattern p3;
        pattern("x-------------x-") @=> Pattern p4;
        return [ p1, p2, p3, p4 ];
    }

    fun static Pattern[] numeric6()
    {
        pattern("x---x---x-x--x--") @=> Pattern p1;
        pattern("--x---x---x-x--x") @=> Pattern p2;
        pattern("x-------x-x-----") @=> Pattern p3;
        pattern("x---------------") @=> Pattern p4;
        return [ p1, p2, p3, p4 ];
    }

    fun static Pattern[] numeric7()
    {
        pattern("x---x--x---x--x-") @=> Pattern p1;
        pattern("x-x---x--x---x--") @=> Pattern p2;
        pattern("x----------x----") @=> Pattern p3;
        pattern("x-------------x-") @=> Pattern p4;
        return [ p1, p2, p3, p4 ];
    }

    fun static Pattern[] numeric8()
    {
        pattern("x---x--x---x-x--") @=> Pattern p1;
        pattern("--x---x--x---x-x") @=> Pattern p2;
        pattern("x----------x----") @=> Pattern p3;
        pattern("x---------------") @=> Pattern p4;
        return [ p1, p2, p3, p4 ];
    }

    fun static Pattern[] numeric9()
    {
        pattern("x---x--x--x---x-") @=> Pattern p1;
        pattern("x-x---x--x--x---") @=> Pattern p2;
        pattern("x---------x-----") @=> Pattern p3;
        pattern("x-------------x-") @=> Pattern p4;
        return [ p1, p2, p3, p4 ];
    }

    fun static Pattern[] numeric10()
    {
        pattern("x---x--x--x--x--") @=> Pattern p1;
        pattern("--x---x--x--x--x") @=> Pattern p2;
        pattern("x---------x-----") @=> Pattern p3;
        pattern("x---------------") @=> Pattern p4;
        return [ p1, p2, p3, p4 ];
    }

    fun static Pattern[] numeric11()
    {
        pattern("x---x-x-x---x-x-") @=> Pattern p1;
        pattern("x-x---x-x-x---x-") @=> Pattern p2;
        pattern("x-------x-------") @=> Pattern p3;
        pattern("x-------------x-") @=> Pattern p4;
        return [ p1, p2, p3, p4 ];
    }

    fun static Pattern[] numeric12()
    {
        pattern("x---x-x-x-x-x-x-") @=> Pattern p1;
        pattern("x-x---x-x-x-x-x-") @=> Pattern p2;
        pattern("x-------x-x-----") @=> Pattern p3;
        pattern("x-------------x-") @=> Pattern p4;
        return [ p1, p2, p3, p4 ];
    }

    fun static Pattern[] numeric13()
    {
        pattern("x--x--x-x--x--x-") @=> Pattern p1;
        pattern("x-x--x--x-x--x--") @=> Pattern p2;
        pattern("x--x----x--x----") @=> Pattern p3;
        pattern("x--x----------x-") @=> Pattern p4;
        return [ p1, p2, p3, p4 ];
    }

    fun static Pattern[] numeric14()
    {
        pattern("x--x--x-x-x-x-x-") @=> Pattern p1;
        pattern("x-x--x--x-x-x-x-") @=> Pattern p2;
        pattern("x--x----x-x-----") @=> Pattern p3;
        pattern("x--x----------x-") @=> Pattern p4;
        return [ p1, p2, p3, p4 ];
    }

    fun static Pattern[] numeric15()
    {
        pattern("x--x-x--x-x-x-x-") @=> Pattern p1;
        pattern("x-x--x-x--x-x-x-") @=> Pattern p2;
        pattern("x--x----x-x-----") @=> Pattern p3;
        pattern("x--x----------x-") @=> Pattern p4;
        return [ p1, p2, p3, p4 ];
    }

    fun static Pattern[] numeric16()
    {
        pattern("x--x-x-x--x-x-x-") @=> Pattern p1;
        pattern("x-x--x-x-x--x-x-") @=> Pattern p2;
        pattern("x--x------x-----") @=> Pattern p3;
        pattern("x--x----------x-") @=> Pattern p4;
        return [ p1, p2, p3, p4 ];
    }


    // zularic repetitor

    fun static Pattern[] zularic1()
    {
        pattern("x-x-xx-x-x-x") @=> Pattern p1;
        pattern("x-x-xx-x-x-x") @=> Pattern p2;
        pattern("x--xx-x--xx-") @=> Pattern p3;
        pattern("x--xx-x--xx-") @=> Pattern p4;
        return [ p1, p2, p3, p4 ];
    }

    fun static Pattern[] zularic2()
    {
        pattern("x--xx-x--xx-") @=> Pattern p1;
        pattern("x--xx-x--xx-") @=> Pattern p2;
        pattern("x-x-xx-x-x-x") @=> Pattern p3;
        pattern("x-x-xx-x-x-x") @=> Pattern p4;
        return [ p1, p2, p3, p4 ];
    }

    fun static Pattern[] zularic3()
    {
        pattern("--x-xx--x-xx") @=> Pattern p1;
        pattern("--x-xx--x-xx") @=> Pattern p2;
        pattern("x-----x--x--") @=> Pattern p3;
        pattern("x--xx-x--xx-") @=> Pattern p4;
        return [ p1, p2, p3, p4 ];
    }

    fun static Pattern[] zularic4()
    {
        pattern("x-x-x-xx-x-x") @=> Pattern p1;
        pattern("x-x-x-xx-x-x") @=> Pattern p2;
        pattern("x-----x--x--") @=> Pattern p3;
        pattern("----xx----xx") @=> Pattern p4;
        return [ p1, p2, p3, p4 ];
    }

    fun static Pattern[] zularic5()
    {
        pattern("-xx-xx-xx-xx") @=> Pattern p1;
        pattern("-xx-xx-xx-xx") @=> Pattern p2;
        pattern("x-x-x-xx-x-x") @=> Pattern p3;
        pattern("----xx----xx") @=> Pattern p4;
        return [ p1, p2, p3, p4 ];
    }

    fun static Pattern[] zularic6()
    {
        pattern("x-----x--x--") @=> Pattern p1;
        pattern("x-----x--x--") @=> Pattern p2;
        pattern("-xx-xx-xx-xx") @=> Pattern p3;
        pattern("----xx----xx") @=> Pattern p4;
        return [ p1, p2, p3, p4 ];
    }

    fun static Pattern[] zularic7()
    {
        pattern("xx-x-x-x-x-x-x--") @=> Pattern p1;
        pattern("xx-x-x-x-x-x-x--") @=> Pattern p2;
        pattern("x---------------") @=> Pattern p3;
        pattern("x--x---x---x-x--") @=> Pattern p4;
        return [ p1, p2, p3, p4 ];
    }

    fun static Pattern[] zularic8()
    {
        pattern("x--x--x---x-x---") @=> Pattern p1;
        pattern("x--x--x---x-x---") @=> Pattern p2;
        pattern("x-xx-x-xx-x-xx-x") @=> Pattern p3;
        pattern("--xx--xx--x---xx") @=> Pattern p4;
        return [ p1, p2, p3, p4 ];
    }

    fun static Pattern[] zularic9()
    {
        pattern("x--x---x--x-x---") @=> Pattern p1;
        pattern("x--x---x--x-x---") @=> Pattern p2;
        pattern("x-xx-x-xx-x-xx-x") @=> Pattern p3;
        pattern("--xx--xx--x---xx") @=> Pattern p4;
        return [ p1, p2, p3, p4 ];
    }

    fun static Pattern[] zularic10()
    {
        pattern("-x--xxx--x") @=> Pattern p1;
        pattern("-x--xxx--x") @=> Pattern p2;
        pattern("x-xx---xx-") @=> Pattern p3;
        pattern("x----x----") @=> Pattern p4;
        return [ p1, p2, p3, p4 ];
    }

    fun static Pattern[] zularic11()
    {
        pattern("x--------") @=> Pattern p1;
        pattern("x-xx---xx-") @=> Pattern p2;
        pattern("x-xx---xx-") @=> Pattern p3;
        pattern("x----x----") @=> Pattern p4;
        return [ p1, p2, p3, p4 ];
    }

    fun static Pattern[] zularic12()
    {
        pattern("x---------------x---------------") @=> Pattern p1;
        pattern("x-------x-x-----x-------x-x-----") @=> Pattern p2;
        pattern("----x-------x-------x-------x---") @=> Pattern p3;
        pattern("------------------------------xx") @=> Pattern p4;
        return [ p1, p2, p3, p4 ];
    }

    fun static Pattern[] zularic13()
    {
        pattern("x--------------x--") @=> Pattern p1;
        pattern("x---x-x-----x--x--") @=> Pattern p2;
        pattern("x---x-x-----xx-xx-") @=> Pattern p3;
        pattern("--------x-----x--x") @=> Pattern p4;
        return [ p1, p2, p3, p4 ];
    }

    fun static Pattern[] zularic14()
    {
        pattern("x-------------") @=> Pattern p1;
        pattern("----xx------x-") @=> Pattern p2;
        pattern("----xx------x-") @=> Pattern p3;
        pattern("x-----x---x---") @=> Pattern p4;
        return [ p1, p2, p3, p4 ];
    }

    fun static Pattern[] zularic15()
    {
        pattern("x-----------") @=> Pattern p1;
        pattern("x-----x-----") @=> Pattern p2;
        pattern("x-x-x-x---x-") @=> Pattern p3;
        pattern("xxxxxxxxxxxx") @=> Pattern p4;
        return [ p1, p2, p3, p4 ];
    }

    fun static Pattern[] zularic16()
    {
        pattern("x-xx------xx----x-xx------xx----") @=> Pattern p1;
        pattern("x---x---x---x---x-x-x----x--x-x-") @=> Pattern p2;
        pattern("----x-xx----x-xx----x-xx----x-xx") @=> Pattern p3;
        pattern("x---x---x---x---x---x---x---x---") @=> Pattern p4;
        return [ p1, p2, p3, p4 ];
    }
}
