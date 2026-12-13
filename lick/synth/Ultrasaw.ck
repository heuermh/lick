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
// inspired by
// https://atosynth.blogspot.com/2016/07/the-ultrasaw-explained.html
//

public class Ultrasaw extends Chugraph
{
    SawOsc _saw;
    SawOsc _phasedSaw1; // phase LFO fixed at 1.0 Hz
    SawOsc _phasedSaw2; // phase LFO variable between 0.1 Hz and 10.0 Hz

    SinOsc _lfo1;
    SinOsc _lfo2;

    ADSR adsr;
    Gain _phasedMix;
    Gain _mix;

    float _freq;
    float _amount;
    float _lfoRate;

    {
        _saw => _mix => adsr => outlet;
        _phasedSaw1 => _phasedMix => _mix;
        _phasedSaw2 => _phasedMix;

        _lfo1 => _phasedSaw1;
        _lfo2 => _phasedSaw2;

        // sync phase to input
        _phasedSaw1.sync(1);
        _phasedSaw2.sync(1);

        0.5f => _phasedSaw1.gain;
        0.5f => _phasedSaw2.gain;

        1.0f => _phasedSaw1.freq;

        220.0f => freq;
        1.0f => amount;
        0.1f => lfoRate;

        adsr.set(120::ms, 10::ms, 0.8, 60::ms);
    }

    fun float freq()
    {
        return _freq;
    }

    fun float freq(float f)
    {
        f => _freq;
        f => _saw.freq;
        f => _phasedSaw1.freq;
        f => _phasedSaw2.freq;
        return f;
    }

    fun float lfoRate()
    {
        return _lfoRate;
    }

    fun float lfoRate(float f)
    {
        f => _lfoRate;
        f => _phasedSaw1.freq;
        return f;
    }

    fun float amount()
    {
        return _amount;
    }

    fun float amount(float f)
    {
        f => _amount;
        f => _phasedMix.gain;
        return f;
    }

    fun void keyOn()
    {
        adsr.keyOn();
    }

    fun void keyOff()
    {
        adsr.keyOff();
    }

    fun void resetPhase()
    {
        0.0f => _saw.phase;
        0.0f => _phasedSaw1.phase;
        0.0f => _phasedSaw2.phase;
    }
}
