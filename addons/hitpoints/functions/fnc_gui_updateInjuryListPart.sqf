#define DEBUG_MODE_FULL
#include "..\script_component.hpp"
/*
 * Author: Blue
 * Updates injury list for given body part for the target.
 *
 * Arguments:
 * 0: Injury list <CONTROL>
 * 1: Target <OBJECT>
 * 2: Body part, -1 to only show overall health info <NUMBER>
 * 3: Entries <ARRAY>
 *
 * Return Value:
 * None
 *
 * Example:
 * [_ctrlInjuries, _target, 0] call kat_breathing_fnc_gui_updateInjuryListPart
 *
 * Public: No
 */

params ["_ctrl", "_target", "_selectionN", "_entries"];

private _eviscEntry = [];
if (_selectionN isEqualTo 3) then {
    if ((_target getVariable [QGVAR(evisceration), 0]) > 0) then {
        _eviscEntry pushBack [LLSTRING(Evisceration), [1,0.95,0,1]];
    };

    if (_target getVariable [QGVAR(activeWoundPack), 0] == 1) then {
        _eviscEntry pushBack [LLSTRING(WoundPackApplied), [1,0.95,0,1]];
    };

    if (_target getVariable [QGVAR(activeWoundPack), 0] == 2) then {
        _eviscEntry pushBack [LLSTRING(WoundVacApplied), [1,0.95,0,1]];
    };
};

_target setVariable [QGVAR(gui_updateInjuryList_eviscEntries), _eviscEntry];
private _pressureArray = GET_APPLIEDPRESSURE(_target);
if ((_pressureArray select _selectionN) > 0) then {
    _entries pushBack [LLSTRING(pressure_GUI), [0.1, 1, 1, 1]];
};
private _hasInjury = false;
private _jointArray = GET_JOINTS(_target);
private _wrappedJointArray = GET_WRAPPED_JOINTS(_target);
private _icepackArray = GET_ICEPACKS(_target);
if (_selectionN < 4 || _selectionN > 11) exitWith {};
private _jointIndex = floor ((_selectionN - 4) / 2);
private _position = 1 - ((_selectionN - 4) mod 2);
private _joint = _jointArray select _jointIndex;
private _wrapped = _wrappedJointArray select _jointIndex;
private _icepack = _icepackArray select _jointIndex;
private _upperIndex = _position;
private _lowerIndex = _position + 1;
private _upperInjury = (_joint select _upperIndex) > 0;
private _lowerInjury = (_joint select _lowerIndex) > 0;
private _upperWrapped = (_wrapped select _upperIndex) > 0;
private _lowerWrapped = (_wrapped select _lowerIndex) > 0;
private _upperIcepack = (_icepack select _upperIndex) > 0;
private _lowerIcepack = (_icepack select _lowerIndex) > 0;
TRACE_6("jointStatus",_upperInjury,_lowerInjury,_upperIndex,_lowerIndex,_position,_jointIndex);


switch (true) do {
    case (_upperInjury && _upperWrapped && _upperIcepack): {
        _entries pushBack [LLSTRING(jointInjuryGUIWrappedIced), [1, 0, 0, 1]];
    };
    case (_upperInjury && _upperWrapped): {
        _entries pushBack [LLSTRING(jointInjuryGUIWrapped), [1, 0, 0, 1]];
    };
    case (_upperInjury && _upperIcepack): {
        _entries pushBack [LLSTRING(jointInjuryGUIIced), [1, 0, 0, 1]];
    };
    case (_upperInjury): {
        _entries pushBack [LLSTRING(jointInjuryGUI), [1, 0, 0, 1]];
    };
};

switch (true) do {
    case (_lowerInjury && _lowerWrapped && _lowerIcepack): {
        _entries pushBack [LLSTRING(jointInjuryGUIWrappedIced), [1, 0, 0, 1]];
    };
    case (_lowerInjury && _lowerWrapped): {
        _entries pushBack [LLSTRING(jointInjuryGUIWrapped), [1, 0, 0, 1]];
    };
    case (_lowerInjury && _lowerIcepack): {
        _entries pushBack [LLSTRING(jointInjuryGUIIced), [1, 0, 0, 1]];
    };
    case (_lowerInjury): {
        _entries pushBack [LLSTRING(jointInjuryGUI), [1, 0, 0, 1]];
    };
};
    
