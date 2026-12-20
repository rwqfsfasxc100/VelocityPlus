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

extends "res://enceladus/Enceladus.gd"

onready var salary_alert_crew_button : Button = $EnceladusMenu/MenuContainer/MarginContainer/HBoxContainer/Options/Crew
onready var salary_alert_warning_anim : AnimationPlayer = load("res://VelocityPlus/SalaryAlert/ButtonWarningAnim.tscn").instance()

func _ready() -> void:
	salary_alert_crew_button.add_child(salary_alert_warning_anim)
	update_crew_list_for_salary()
	CurrentGame.connect("inGameSomeTimePassed",self,"check_crew_for_salary")
	CurrentGame.connect("employmentChanged",self,"update_crew_list_for_salary")
	var pointers : HevLibPointers._ConfigDriver = ModLoader._savedObjects[0].ConfigDriver
	pointers.__subscribe_to_setting_change("show_salary_UV",self,"VelocityPlus","VP_CREW","salary_alert")
	show_salary_UV(pointers.__get_value("VelocityPlus","VP_CREW","salary_alert",true))

var vp_show_salary_alert : bool = true
func show_salary_UV(how : bool):
	vp_show_salary_alert = how
	if how:
		update_crew_list_for_salary()
		check_crew_for_salary(0.0)
	else:
		salary_alert_warning_anim.play("RESET")

var salary_alert_crew_names : PoolStringArray = PoolStringArray()
func update_crew_list_for_salary():
	if vp_show_salary_alert:
		salary_alert_crew_names = PoolStringArray(CurrentGame.state.crew.keys())

func check_crew_for_salary(delta : float):
	if vp_show_salary_alert and salary_alert_crew_button and salary_alert_crew_button.is_visible_in_tree():
		var haveUnpaid : bool = false
		for fullName in salary_alert_crew_names:
			if CurrentGame.getInGameTimestamp() > CurrentGame.getNextWages(fullName):
				if not salary_alert_warning_anim.is_playing():
					salary_alert_warning_anim.play("WARNING")
				return
		salary_alert_warning_anim.play("RESET")
