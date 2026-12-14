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
    // phase ramps 0.0 to 1.0 at freq, shared by all three saws
    Phasor _phasor;

    SawOsc _saw;
    SawOsc _phasedSaw1; // phase LFO fixed at 1.0 Hz
    SawOsc _phasedSaw2; // phase LFO variable between 0.1 Hz and 10.0 Hz

    SinOsc _lfo1;
    SinOsc _lfo2;

    ADSR adsr;
    Gain _phase1;
    Gain _phase2;

    // wrap phase to 0.0 to 1.0, SawOsc sync(1) only subtracts 1.0 once and does not wrap negative phase
    Phasor _wrap1;
    Phasor _wrap2;

    Gain _phasedMix;
    Gain _mix;

    float _freq;
    float _amount;
    float _lfoRate;

    {
        _phasor => _saw => _mix => adsr => outlet;
        _phasor => _phase1 => _wrap1 => _phasedSaw1 => _phasedMix => _mix;
        _phasor => _phase2 => _wrap2 => _phasedSaw2 => _phasedMix;

        _lfo1 => _phase1;
        _lfo2 => _phase2;

        // sync phase to input
        _saw.sync(1);
        _phasedSaw1.sync(1);
        _phasedSaw2.sync(1);
        _wrap1.sync(1);
        _wrap2.sync(1);

        // LFOs swing the phase +/- half a cycle
        0.5f => _lfo1.gain;
        0.5f => _lfo2.gain;

        0.5f => _phasedSaw1.gain;
        0.5f => _phasedSaw2.gain;

        1.0f => _lfo1.freq;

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
        f => _phasor.freq;
        return f;
    }

    fun float lfoRate()
    {
        return _lfoRate;
    }

    fun float lfoRate(float f)
    {
        f => _lfoRate;
        f => _lfo2.freq;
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

        // keep loudness within ~2 dB of a plain saw, average power is 1 + amount^2 if the saws were uncorrelated
        1.0 / Math.sqrt(1.0 + f * f) => _mix.gain;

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
        0.0f => _phasor.phase;
    }
}
