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

const LOAD_RESOURCES = {
	"res://VelocityPlus/MicrowavesMeltOre/emp.gd": {"original_path":"res://weapons/emp.gd"},
	"res://VelocityPlus/MVFSShaderStyles/SimulationLayer.gd": {"original_path":"res://enceladus/Simulator/SimulationLayer.gd"},
	"res://VelocityPlus/VariatedBroadcasts/ConversationPlayer.gd": {"original_path":"res://comms/ConversationPlayer.gd"},
	"res://VelocityPlus/CrewHider/CrewFaceOnEnceladus.gd": {"original_path":"res://enceladus/CrewFaceOnEnceladus.gd"},
	"res://VelocityPlus/CrewHider/RestricedCrewList.gd": {"original_path":"res://hud/components/RestricedCrewList.gd"},
	"res://VelocityPlus/RemoveRingLimits/Escape Veloity.gd": {"original_path":"res://hud/Escape Veloity.gd"},
	"res://VelocityPlus/RemoveRingLimits/Leaving Rings.gd": {"original_path":"res://hud/Leaving Rings.gd"},
	"res://VelocityPlus/RemoveRingLimits/ship-ctrl.gd": {"original_path":"res://ships/ship-ctrl.gd"},
	"res://VelocityPlus/TurretOverrides/PDT.gd": {"original_path":"res://ships/modules/PDT.gd"},
	"res://VelocityPlus/RemoveWeaponGimbals/PDT.gd": {"original_path":"res://ships/modules/PDT.gd"},
	"res://VelocityPlus/ShowMarketValue/MineralMarket.tscn":{"original_path":"res://enceladus/MineralMarket.tscn"},
	"res://VelocityPlus/ScoopExtraReturnDialogue/DIALOG_SCOOP_RETURNING_1.tscn":{"original_path":"res://comms/conversation/subtrees/DIALOG_SCOOP_RETURNING_1.tscn"},
	"res://VelocityPlus/BetterTooltips/DoTradeIn.gd": {"original_path":"res://enceladus/DoTradeIn.gd"},
	"res://VelocityPlus/HideUndamagedEquipment/SystemShipRepairUI.gd": {"original_path":"res://enceladus/SystemShipRepairUI.gd"},
	"res://VelocityPlus/BetterTooltips/SystemShipRepairUI.tscn":{"original_path":"res://enceladus/SystemShipRepairUI.tscn"},
	"res://VelocityPlus/AchievementEnabler/AchievementAbstract.gd": {"original_path":"res://achievement/AchivementAbstract.gd"},
	"res://VelocityPlus/ExtendedCrewIdentificationLimits/AutopilotOverlay.gd": {"original_path":"res://hud/AutopilotOverlay.gd"},
	"res://VelocityPlus/ArmTargetToAutopilot/DockingArm.gd": {"original_path":"res://ships/modules/DockingArm.gd"},
	"res://VelocityPlus/DisplayNegativeDepth/ship-ctrl.gd": {"original_path":"res://ships/ship-ctrl.gd"},
	"res://VelocityPlus/ExtraOMSDisplays/OMS.gd": {"original_path":"res://hud/OMS.gd"},
	"res://VelocityPlus/ExtraOMSDisplays/CurrentGame.gd": {"original_path":"res://CurrentGame.gd"},
	"res://VelocityPlus/ExtraOMSDisplays/ship-ctrl.gd": {"original_path":"res://ships/ship-ctrl.gd"},
	"res://VelocityPlus/ShowEquipmentReliability/Upgrades.gd": {"original_path":"res://enceladus/Upgrades.gd"},
	"res://VelocityPlus/PilotsReduceAstrogationCalcTime/ship-ctrl.gd": {"original_path":"res://ships/ship-ctrl.gd"},
	"res://VelocityPlus/ScoopAutoReturnProtocol/ship-ctrl.gd": {"original_path":"res://ships/ship-ctrl.gd"},
	"res://VelocityPlus/DisablePilotAutoAdrenaline/ship-ctrl.gd": {"original_path":"res://ships/ship-ctrl.gd"},
	"res://VelocityPlus/ToggleSystemsAtEnceladus/SystemList.gd": {"original_path":"res://hud/SystemList.gd"},
	"res://VelocityPlus/ToggleSystemsAtEnceladus/Tuning.gd": {"original_path":"res://enceladus/Tuning.gd"},
	"res://VelocityPlus/ToggleSystemsAtEnceladus/ship-ctrl.gd": {"original_path":"res://ships/ship-ctrl.gd"},
	"res://VelocityPlus/ChooseStarterShip/NewGamePlus.gd": {"original_path":"res://menu/NewGamePlus.gd"},
	"res://VelocityPlus/ChooseStarterShip/CurrentGame.gd": {"original_path":"res://CurrentGame.gd"},
	"res://VelocityPlus/MaxAstrogatorTrackingTime/CurrentGame.gd": {"original_path":"res://CurrentGame.gd"},
	"res://VelocityPlus/DisableMaintDroneSanBUS/drone-plant.gd": {"original_path":"res://weapons/drone-plant.gd"},
	"res://VelocityPlus/TemperatureBasedThrust/thruster.gd": {"original_path":"res://sfx/thruster.gd"},
	"res://VelocityPlus/NaturalTimeSkip/CurrentGame.gd": {"original_path":"res://CurrentGame.gd"},
	"res://VelocityPlus/AutoRepairs/Repairs.gd": {"original_path":"res://enceladus/Repairs.gd"},
	"res://VelocityPlus/StationTransferSpeed/TradingHub.gd": {"original_path":"res://story/habitat/TradingHub.gd"},
	"res://VelocityPlus/AllHudEMPResist/Display-K37.gd":{"original_path":"res://hud/Display-K37.gd"},
	"res://VelocityPlus/AllHudEMPResist/Display-K225.gd":{"original_path":"res://hud/Display-K225.gd"},
	"res://VelocityPlus/AllHudEMPResist/Display-Prospector.gd":{"original_path":"res://hud/Display-Prospector.gd"},
	"res://VelocityPlus/CrewSort/CurrentCrewManagement.gd":{"original_path":"res://enceladus/CurrentCrewManagement.gd"},
	"res://VelocityPlus/CrewSort/HireableCrew.gd":{"original_path":"res://enceladus/HireableCrew.gd"},
	"res://VelocityPlus/OCPVoyagerFix/ocp-209.tscn":{"original_path":"res://ships/ocp-209.tscn","config":{"id":"VelocityPlus","section":"VP_SHIPS","entry":"fix_voyager_MPU_in_OCP"}},
	"res://VelocityPlus/ShowCrewAgenda/CrewBio.gd":{"original_path":"res://enceladus/CrewBio.gd"},
	"res://VelocityPlus/SalaryAlert/Enceladus.gd":{"original_path":"res://enceladus/Enceladus.gd"},
	"res://VelocityPlus/BetterRefining/MineralProcessingUnit.gd":{"original_path":"res://ships/modules/MineralProcessingUnit.gd"},
}
