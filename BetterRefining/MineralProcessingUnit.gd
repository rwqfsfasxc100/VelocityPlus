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

extends "res://ships/modules/MineralProcessingUnit.gd"

var vp_modify_processor : bool = false
var vp_modify_printing : bool = false

var vp_modified_mineral_efficiency : float = 0.5
var vp_modified_remass_efficiency : float = 0.5
var vp_modified_kgps : float = 50.0
var vp_modified_power_draw : float = 150.0
var vp_modified_drone_print_speed : float = 0.014
var vp_modified_ammo_print_speed : float = 1.4
var vp_modified_print_power_draw : float = 70.0

var vp_default_mineral_efficiency : float = 0.0
var vp_default_remass_efficiency : float = 0.0
var vp_default_kgps : float = 0.0
var vp_default_power_draw : float = 0.0
var vp_default_drone_print_speed : float = 0.0
var vp_default_ammo_print_speed : float = 0.0
var vp_default_print_power_draw : float = 0.0

func _ready() -> void:
	if ship and ship.isPlayerControlled():
		vp_default_ammo_print_speed = bulletPrintTime
		vp_default_drone_print_speed = dronePrintTime
		vp_default_kgps = kgps
		vp_default_mineral_efficiency = mineralEfficiency
		vp_default_power_draw = powerDrawPerKg
		vp_default_print_power_draw = powerDrawPrint
		vp_default_remass_efficiency = remassEfficiency
		
		var pointers : HevLibPointers._ConfigDriver = ModLoader._savedObjects[0].ConfigDriver
		
		pointers.__subscribe_to_setting_change("vp_toggle_mpu_override", self, "VelocityPlus", "VP_SHIPS", "override_mpu")
		pointers.__subscribe_to_setting_change("vp_mineral_eff_override", self, "VelocityPlus", "VP_SHIPS", "override_mpu_mineral_efficiency")
		pointers.__subscribe_to_setting_change("vp_remass_eff_override", self, "VelocityPlus", "VP_SHIPS", "override_mpu_remass_efficiency")
		pointers.__subscribe_to_setting_change("vp_kgps_override", self, "VelocityPlus", "VP_SHIPS", "override_mpu_kgps")
		pointers.__subscribe_to_setting_change("vp_power_draw_override", self, "VelocityPlus", "VP_SHIPS", "override_mpu_power_draw")
		pointers.__subscribe_to_setting_change("vp_toggle_print_override", self, "VelocityPlus", "VP_SHIPS", "override_mpu_modify_printing")
		pointers.__subscribe_to_setting_change("vp_print_ammo_override", self, "VelocityPlus", "VP_SHIPS", "override_mpu_ammo_print_time")
		pointers.__subscribe_to_setting_change("vp_print_dnd_override", self, "VelocityPlus", "VP_SHIPS", "override_mpu_drone_print_time")
		pointers.__subscribe_to_setting_change("vp_print_power_draw_override", self, "VelocityPlus", "VP_SHIPS", "override_mpu_print_power_draw")
		vp_modified_mineral_efficiency = pointers.__get_value("VelocityPlus", "VP_SHIPS", "override_mpu_mineral_efficiency", 0.5)
		vp_modified_remass_efficiency = pointers.__get_value("VelocityPlus", "VP_SHIPS", "override_mpu_remass_efficiency", 0.5)
		vp_modified_kgps = pointers.__get_value("VelocityPlus", "VP_SHIPS", "override_mpu_kgps", 50)
		vp_modified_power_draw = pointers.__get_value("VelocityPlus", "VP_SHIPS", "override_mpu_power_draw", 150)
		vp_modify_printing = pointers.__get_value("VelocityPlus", "VP_SHIPS", "override_mpu_modify_printing", false)
		vp_modified_ammo_print_speed = pointers.__get_value("VelocityPlus", "VP_SHIPS", "override_mpu_ammo_print_time", 4)
		vp_modified_drone_print_speed = pointers.__get_value("VelocityPlus", "VP_SHIPS", "override_mpu_drone_print_time", 0.014)
		vp_modified_print_power_draw = pointers.__get_value("VelocityPlus", "VP_SHIPS", "override_mpu_print_power_draw", 70)
		vp_toggle_mpu_override(pointers.__get_value("VelocityPlus","VP_SHIPS","override_mpu"))

func vp_toggle_mpu_override(how : bool):
	vp_modify_processor = how
	handle_modifications()

func vp_mineral_eff_override(how : float):
	vp_modified_mineral_efficiency = how
	handle_modifications()

func vp_remass_eff_override(how : float):
	vp_modified_remass_efficiency = how
	handle_modifications()

func vp_kgps_override(how : float):
	vp_modified_kgps = how
	handle_modifications()

func vp_power_draw_override(how : float):
	vp_modified_power_draw = how
	handle_modifications()

func vp_toggle_print_override(how : bool):
	vp_modify_printing = how
	handle_modifications()

func vp_print_ammo_override(how : float):
	vp_modified_ammo_print_speed = how
	handle_modifications()

func vp_print_dnd_override(how : float):
	vp_modified_drone_print_speed = how
	handle_modifications()

func vp_print_power_draw_override(how : float):
	vp_modified_print_power_draw = how
	handle_modifications()

func handle_modifications():
	if vp_modify_processor:
		kgps = vp_modified_kgps
		mineralEfficiency = vp_modified_mineral_efficiency
		powerDrawPerKg = 1000.0 * vp_modified_power_draw / vp_modified_kgps
		remassEfficiency = vp_modified_remass_efficiency
		if vp_modify_printing:
			bulletPrintTime = vp_modified_ammo_print_speed
			dronePrintTime = vp_modified_drone_print_speed
			powerDrawPrint = vp_modified_print_power_draw * 10000.0
		else:
			bulletPrintTime = vp_default_ammo_print_speed
			dronePrintTime = vp_default_drone_print_speed
			powerDrawPrint = vp_default_print_power_draw
	else:
		kgps = vp_default_kgps
		mineralEfficiency = vp_default_mineral_efficiency
		powerDrawPerKg = vp_default_power_draw
		remassEfficiency = vp_default_remass_efficiency
		bulletPrintTime = vp_default_ammo_print_speed
		dronePrintTime = vp_default_drone_print_speed
		powerDrawPrint = vp_default_print_power_draw
