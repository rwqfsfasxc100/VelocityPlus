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

extends "res://comms/ConversationPlayer.gd"

func vp_conversation_UV(how : bool):
	broadcast_variations = how

var broadcast_variations : bool = true
var vp_varbroadcastshandler_uinit : bool = false
func _ready():
	var pointersVP : HevLibPointers = ModLoader._savedObjects[0]
	if vp_varbroadcastshandler_uinit:
		pointersVP.log_double_load_error(get_script().resource_path)
	vp_varbroadcastshandler_uinit = true
	var random : int = CurrentGame.srai(hash(CurrentGame.getDateString()),1)[0]
	if name.begins_with("DIALOG_SALVAGE_"):
		pointersVP.ConfigDriver.__subscribe_to_setting_change("vp_conversation_UV",self,"VelocityPlus","VP_RING","broadcast_variations")
		broadcast_variations = pointersVP.ConfigDriver.__get_value("VelocityPlus","VP_RING","broadcast_variations",true)
		if broadcast_variations:
			var rename_this_comms_to : String = ""
			if name.begins_with("DIALOG_SALVAGE_EXPOSE_"):
				var rd : int = (random % 74) + 6
				poiTimeHours = rd
				if rd < 16:
					rename_this_comms_to = "DIALOG_SALVAGE_EXPOSE_FAST_" + name.split("DIALOG_SALVAGE_EXPOSE_")[1]
			elif random % 2 == 0:
				var stat : int = pointersVP.Achievements.__get_stat_data("stat:salvaged_ships")
				if name.begins_with("DIALOG_SALVAGE_START_"):
					if stat > 6 and stat < 15:
						rename_this_comms_to = "DIALOG_SALVAGE_START_BEGINNER_" + name.split("DIALOG_SALVAGE_START_")[1]
					elif stat > 34 and stat < 50:
						rename_this_comms_to = "DIALOG_SALVAGE_START_EXPERIENCED_" + name.split("DIALOG_SALVAGE_START_")[1]
					elif stat > 49:
						rename_this_comms_to = "DIALOG_SALVAGE_START_MASTER_" + name.split("DIALOG_SALVAGE_START_")[1]
					else:
						rename_this_comms_to = "DIALOG_SALVAGE_START_NEW_" + name.split("DIALOG_SALVAGE_START_")[1]
				elif name.begins_with("DIALOG_SALVAGE_BYE_"):
					if stat > 6 and stat < 15:
						rename_this_comms_to = "DIALOG_SALVAGE_BYE_BEGINNER_" + name.split("DIALOG_SALVAGE_BYE_")[1]
					elif stat > 34 and stat < 50:
						rename_this_comms_to = "DIALOG_SALVAGE_BYE_EXPERIENCED_" + name.split("DIALOG_SALVAGE_BYE_")[1]
					elif stat > 49:
						rename_this_comms_to = "DIALOG_SALVAGE_BYE_MASTER_" + name.split("DIALOG_SALVAGE_BYE_")[1]
					else:
						rename_this_comms_to = "DIALOG_SALVAGE_BYE_NEW_" + name.split("DIALOG_SALVAGE_BYE_")[1]
			if rename_this_comms_to:
				name = rename_this_comms_to
	elif name.begins_with("DIALOG_POI_RANDOM_"):
		pointersVP.ConfigDriver.__subscribe_to_setting_change("vp_conversation_UV",self,"VelocityPlus","VP_RING","broadcast_variations")
		broadcast_variations = pointersVP.ConfigDriver.__get_value("VelocityPlus","VP_RING","broadcast_variations",true)
		if broadcast_variations:
			poiTimeHours = (random % 2424) + 168
	elif name.begins_with("DIALOG_MINER_SEEN_"):
		pointersVP.ConfigDriver.__subscribe_to_setting_change("vp_conversation_UV",self,"VelocityPlus","VP_RING","broadcast_variations")
		broadcast_variations = pointersVP.ConfigDriver.__get_value("VelocityPlus","VP_RING","broadcast_variations",true)
		if broadcast_variations:
			poiTimeHours = (random % 2424) + 168
	elif name == "DIALOG_PIRATE_BUSINESS_DEAL":
		pointersVP.ConfigDriver.__subscribe_to_setting_change("vp_conversation_UV",self,"VelocityPlus","VP_RING","broadcast_variations")
		broadcast_variations = pointersVP.ConfigDriver.__get_value("VelocityPlus","VP_RING","broadcast_variations",true)
		if broadcast_variations:
			poiTimeHours = (random % 2424) + 168
	if importChildren and "DIALOG_SALVAGE_" in str(importChildren) and pointersVP.ConfigDriver.__get_value("VelocityPlus","VP_RING","broadcast_variations",true):
		var reconcat_names : PoolStringArray = PoolStringArray()
		var reconcat_subnames : PoolStringArray = PoolStringArray()
		for i in importChildren.get_name_count():
			var nd : String = importChildren.get_name(i)
			if nd.begins_with("DIALOG_SALVAGE_EXPOSE_"):
				if (random % 74) + 6 < 16:
					nd = "DIALOG_SALVAGE_EXPOSE_FAST_" + nd.split("DIALOG_SALVAGE_EXPOSE_")[1]
			elif random % 2 == 0 and nd.begins_with("DIALOG_SALVAGE_"):
				var stat : int = pointersVP.Achievements.__get_stat_data("stat:salvaged_ships")
				if nd.begins_with("DIALOG_SALVAGE_START_"):
					if stat > 6 and stat < 15:
						nd = "DIALOG_SALVAGE_START_BEGINNER_" + nd.split("DIALOG_SALVAGE_START_")[1]
					elif stat > 34 and stat < 50:
						nd = "DIALOG_SALVAGE_START_EXPERIENCED_" + nd.split("DIALOG_SALVAGE_START_")[1]
					elif stat > 49:
						nd = "DIALOG_SALVAGE_START_MASTER_" + nd.split("DIALOG_SALVAGE_START_")[1]
					else:
						nd = "DIALOG_SALVAGE_START_NEW_" + nd.split("DIALOG_SALVAGE_START_")[1]
				elif nd.begins_with("DIALOG_SALVAGE_BYE_"):
					if stat > 6 and stat < 15:
						nd = "DIALOG_SALVAGE_BYE_BEGINNER_" + nd.split("DIALOG_SALVAGE_BYE_")[1]
					elif stat > 34 and stat < 50:
						nd = "DIALOG_SALVAGE_BYE_EXPERIENCED_" + nd.split("DIALOG_SALVAGE_BYE_")[1]
					elif stat > 49:
						nd = "DIALOG_SALVAGE_BYE_MASTER_" + nd.split("DIALOG_SALVAGE_BYE_")[1]
					else:
						nd = "DIALOG_SALVAGE_BYE_NEW_" + nd.split("DIALOG_SALVAGE_BYE_")[1]
			reconcat_names.append(nd)
		for i in importChildren.get_subname_count():
			reconcat_subnames.append(importChildren.get_subname(i))
		var comp : String = reconcat_names.join("/")
		if reconcat_subnames:
			comp += ":" + reconcat_subnames.join(":")
		importChildren = NodePath(comp)
