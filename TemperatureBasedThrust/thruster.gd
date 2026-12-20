# [license]
# SPDX-License-Identifier: LicenseRef-Proprietary
# Copyright © 2026 __hev (Benjamin Buckhurst). All Rights Reserved.
# 
# Redistribution and use in source and binary forms, with or without modification,
# are permitted provided that all following conditions are met:
# 
# 1. Redistributions of source code must retain the above copyright notice, this list of conditions and the following disclaimer.
# 
# 2. Redistributions in binary form must reproduce the above copyright notice, this list of conditions and the following disclaimer
# in the documentation and/or other materials provided with the distribution.
# 
# 3. Neither the name of the copyright holder nor the names of its contributors may be used to endorse or promote products
# derived from this software without specific prior written permission.
# 
# 4. The source code and the binary form, and any modifications made to them may not be used for the purpose of input data, reference code snippets and/or files, OR used in the training of, or improvement of machine learning algorithms,
# including but not limited to artificial intelligence, natural language processing, or data mining. This condition applies to any derivatives,
# modifications, or updates based on the Software code. Any usage of the source code or the binary form may not be present in any form as data fed, inputted, or provided to an AI, or present in any AI-training dataset is considered a breach of this License.
# 
# 5. Any projects deriving work from this project MUST include a copy of this license and all other license and/or copyright agreements posed within other source material,
# all of which must be followed to its entirety. Failure to follow these licenses prohibit all modification and redistribution of the material until all licensing has been reinstated.
# 
# THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS “AS IS” AND ANY EXPRESS OR IMPLIED WARRANTIES,
# INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE DISCLAIMED.
# IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY,
# OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS;
# OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY,
# OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE,
# EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
# [/license]

extends "res://sfx/thruster.gd"

var adjust_thrust_to_temperature : bool = false
var adjust_thrust_multi : float = 1.0

var temp : float = 0
var avgTarget : float = 0
var count : float = 0

var interruptObject
func a1(how : bool):
	adjust_thrust_to_temperature = how
func a3(how : float):
	adjust_thrust_multi = how
var vp_tempbasedthrusthandler_uinit : bool = false
func _ready():
	if vp_tempbasedthrusthandler_uinit:
		ModLoader._savedObjects[0].log_double_load_error(get_script().resource_path)
	vp_tempbasedthrusthandler_uinit = true
	if ship.isPlayerControlled() and ship.isRealShip():
		var VP_pointers : HevLibPointers._ConfigDriver = ModLoader._savedObjects[0].ConfigDriver
		VP_pointers.__subscribe_to_setting_change("a1",self,"VelocityPlus","VP_SHIPS","adjust_thrust_to_temperature")
		VP_pointers.__subscribe_to_setting_change("a3",self,"VelocityPlus","VP_SHIPS","adjust_thrust_multi")
		a1(VP_pointers.__get_value("VelocityPlus","VP_SHIPS","adjust_thrust_to_temperature",false))
		a3(VP_pointers.__get_value("VelocityPlus","VP_SHIPS","adjust_thrust_multi",1.0))
		yield(CurrentGame.get_tree(),"idle_frame")
		interruptObject = load("res://VelocityPlus/TemperatureBasedThrust/ThrusterShipInterrupt.gd").new(VP_pointers,ship,self)
		ship = interruptObject

func _physics_process(delta : float):
	if adjust_thrust_to_temperature:
		count += 1
		if count > 5:
			count = 0
			var reactors : Array = ship.reactors
			var rt : float = 0
			var rc : int = reactors.size()
			if rc:
				temp = ship.sensorGet("reactor_temperature")
				for i in reactors:
					rt += i.targetTemperature
				avgTarget = floor(float(rt) / float(rc))
			else:
				temp = 1
				avgTarget = 1

func getThrust(force = false):
	var outThrust : float = .getThrust(force)
	if adjust_thrust_to_temperature and not externalPower:
		if temp > 1000:
			var multi : float = (temp/float(avgTarget))
			if multi != 1:
				return max(outThrust * (((multi - 1.0) * adjust_thrust_multi) + 1.0),outThrust * 0.1)
	return outThrust
