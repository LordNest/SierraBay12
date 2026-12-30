// Manmade horror byond your imagination. Fully orgainc exosuit

/*
 * HOLLOW GUARDIAN
 *
 * Полностью органический экзокостюм, выращенный, а не построенный.
 * Его невозможно произвести: ни у одной части нет дизайна в фабрикаторе,
 * а собрать Стража можно только из выращенных ритуалом частей.
 * Единственный источник — «Пустой Ритуал» Пути Плоти
 * (/datum/heretic_knowledge/summon/hollow_guardian в flesh_lore.dm).
 *
 * В Страже нет ни микросхем, ни проводки: корпус, оружие и снаряжение
 * невосприимчивы к ЭМИ, для этого ниже переопределён emp_act().
 */

// Всё, что Страж вообще способен нести. Любое другое снаряжение в него не встанет.
#define HOLLOW_GUARDIAN_EQUIPMENT list( \
	/obj/item/mech_equipment/light/hollow_guardian, \
	/obj/item/mech_equipment/ionjets/hollow_guardian, \
	/obj/item/mech_equipment/mounted_system/melee/hollow_guardian, \
	/obj/item/mech_equipment/mounted_system/taser/ballistic/hollow_guardian, \
	/obj/item/mech_equipment/mounted_system/taser/ballistic/launcher/hollow_guardian \
)

// Собственные калибры: промышленные патроны в живое оружие не лезут.
#define CALIBER_BONE_SHARDS "bone shards"
#define CALIBER_OSSIFIED_SPEARS "ossified spears"

// Метка выращенных частей, чтобы их нельзя было смешать с фабричными.
#define HOLLOW_GUARDIAN_TAG "HOLLOW GUARDIAN"


/*                           */
/*  САМ СТРАЖ / THE GUARDIAN  */
/*                           */

/mob/living/exosuit/premade/hollow_guardian
	name = "Hollow Guardian"
	desc = "A hunched cathedral of bone and sinew, grown rather than built. \
		Its ribcage has been split open along the sternum into a cockpit, and something inside it \
		keeps breathing long after the thing that wore it has stopped. It has no seams, no bolts and \
		no wiring - only wet muscle wrapped around a hollow cavity just large enough for a pilot."

/mob/living/exosuit/premade/hollow_guardian/Initialize()
	// Цвет выставляем на инстансах: отдельные спрайты для Стража не нужны,
	// боевые части просто перекрашиваются в цвета плоти.
	if(!head)
		head = new /obj/item/mech_component/sensors/combat/hollow_guardian(src)
		head.color = COLOR_PALE_RED_GRAY
	if(!body)
		body = new /obj/item/mech_component/chassis/combat/hollow_guardian(src)
		body.color = COLOR_RED_GRAY
	if(!L_arm)
		L_arm = new /obj/item/mech_component/manipulators/combat/hollow_guardian(src)
		L_arm.color = COLOR_PALE_RED_GRAY
	if(!R_arm)
		R_arm = new /obj/item/mech_component/manipulators/combat/hollow_guardian(src)
		R_arm.color = COLOR_PALE_RED_GRAY
		R_arm.side = RIGHT
		R_arm.setup_side()
	if(!L_leg)
		L_leg = new /obj/item/mech_component/propulsion/combat/hollow_guardian(src)
		L_leg.color = COLOR_PALE_RED_GRAY
	if(!R_leg)
		R_leg = new /obj/item/mech_component/propulsion/combat/hollow_guardian(src)
		R_leg.color = COLOR_PALE_RED_GRAY
		R_leg.side = RIGHT
		R_leg.setup_side()
	. = ..()

/mob/living/exosuit/premade/hollow_guardian/get_blood_name()
	return "ichor"

// Главная особенность Стража: ЭМИ ему совершенно безразличен.
/mob/living/exosuit/premade/hollow_guardian/emp_act(severity)
	SHOULD_CALL_PARENT(FALSE)
	// Внутри нет электроники, которой можно выжечь схему или разогнать тепло.
	// Импульс проходит сквозь плоть, не задевая ни деталей, ни пилота.
	for(var/mob/living/pilot in pilots)
		to_chat(pilot, SPAN_NOTICE("The [src] shivers, but the pulse finds nothing inside it to burn."))
	return

/mob/living/exosuit/premade/hollow_guardian/spawn_mech_equipment()
	// Родителя не вызываем: стандартный прожектор в голове нам не нужен,
	// на его месте растёт биолюминесцентный орган.
	set waitfor = FALSE
	install_system(new /obj/item/mech_equipment/light/hollow_guardian(src), HARDPOINT_HEAD)
	install_system(new /obj/item/mech_equipment/ionjets/hollow_guardian(src), HARDPOINT_BACK)
	install_system(new /obj/item/mech_equipment/mounted_system/melee/hollow_guardian(src), HARDPOINT_LEFT_HAND)
	install_system(new /obj/item/mech_equipment/mounted_system/taser/ballistic/hollow_guardian(src), HARDPOINT_RIGHT_HAND)
	install_system(new /obj/item/mech_equipment/mounted_system/taser/ballistic/launcher/hollow_guardian(src), HARDPOINT_LEFT_SHOULDER)


/*          */
/*  ЧАСТИ   */
/*          */

/obj/item/mech_component/sensors/combat/hollow_guardian
	name = "hollow guardian sensory sac"
	desc = "A knot of glassy eyes and exposed nerve endings grows where a sensor array should be. \
		It twitches toward movement and never blinks."
	exosuit_desc_string = "a wet, unblinking sensory sac"
	prebuilt_software = list(/obj/item/circuitboard/exosystem/utility, /obj/item/circuitboard/exosystem/weapons)
	whitelist_equipment_paths = HOLLOW_GUARDIAN_EQUIPMENT
	component_tag = HOLLOW_GUARDIAN_TAG
	power_use = 100
	max_hp = 200
	min_damage = 100
	max_repair = 60
	repair_damage = 20
	max_heat = 250
	heat_cooling = 10
	emp_heat_generation = 0

/obj/item/mech_component/sensors/combat/hollow_guardian/emp_act(severity)
	SHOULD_CALL_PARENT(FALSE)
	return

/obj/item/mech_component/chassis/combat/hollow_guardian
	name = "hollow guardian carapace"
	desc = "A cage of fused ribs and calcified plates, split open along the sternum. \
		The pilot sits where the lungs used to be."
	exosuit_desc_string = "a ribbed, breathing carapace"
	power_use = 20
	climb_time = 8
	max_hp = 300
	min_damage = 150
	max_repair = 100
	repair_damage = 30
	back_modificator_damage = 1.2
	front_modificator_damage = 0.9
	max_heat = 300
	heat_cooling = 12
	emp_heat_generation = 0
	weight = 350
	whitelist_equipment_paths = HOLLOW_GUARDIAN_EQUIPMENT
	component_tag = HOLLOW_GUARDIAN_TAG

/obj/item/mech_component/chassis/combat/hollow_guardian/prebuild()
	. = ..()
	// Базовая батарея и стальная броня нам не нужны - растить так растить.
	QDEL_NULL(cell)
	QDEL_NULL(m_armour)
	cell = new /obj/item/cell/infinite/hollow_guardian(src)
	m_armour = new /obj/item/robot_parts/robot_component/armour/exosuit/combat/hollow_guardian(src)
	update_parts_images()

/obj/item/mech_component/chassis/combat/hollow_guardian/emp_act(severity)
	SHOULD_CALL_PARENT(FALSE)
	return

/obj/item/mech_component/manipulators/combat/hollow_guardian
	name = "hollow guardian manipulator"
	desc = "Long, tendon-wrapped arms that end in fused bone fingers. \
		They bend in places that should not bend."
	exosuit_desc_string = "long, sinewy manipulators"
	melee_damage = 40
	action_delay = 12
	power_use = 10
	max_hp = 120
	min_damage = 60
	max_repair = 40
	repair_damage = 10
	max_heat = 150
	heat_cooling = 6
	emp_heat_generation = 0
	weight = 125
	whitelist_equipment_paths = HOLLOW_GUARDIAN_EQUIPMENT
	component_tag = HOLLOW_GUARDIAN_TAG

/obj/item/mech_component/manipulators/combat/hollow_guardian/emp_act(severity)
	SHOULD_CALL_PARENT(FALSE)
	return

/obj/item/mech_component/propulsion/combat/hollow_guardian
	name = "hollow guardian strider"
	desc = "Digitigrade legs of bone and sinew, strung like a bow and driven by muscle instead of hydraulics."
	exosuit_desc_string = "bent, tendon-driven legs"
	power_use = 10
	max_hp = 140
	min_damage = 70
	max_repair = 50
	repair_damage = 10
	move_delay = 2.5
	turn_delay = 3
	max_speed = 30
	min_speed = 24
	acceleration = 2
	turn_slowdown = 2
	turn_diogonal_slowdown = 1.5
	max_heat = 150
	heat_cooling = 6
	emp_heat_generation = 0
	weight = 125
	whitelist_equipment_paths = HOLLOW_GUARDIAN_EQUIPMENT
	component_tag = HOLLOW_GUARDIAN_TAG

/obj/item/mech_component/propulsion/combat/hollow_guardian/emp_act(severity)
	SHOULD_CALL_PARENT(FALSE)
	return


/*          */
/*  БРОНЯ   */
/*          */

/obj/item/robot_parts/robot_component/armour/exosuit/combat/hollow_guardian
	name = "ossified carapace plating"
	desc = "Slabs of bone fused with callused hide, still warm to the touch. \
		It swallows an electromagnetic pulse the way a body swallows a bruise."
	armor = list(
		melee = ARMOR_MELEE_VERY_HIGH,
		bullet = ARMOR_BALLISTIC_RIFLE,
		laser = ARMOR_LASER_RIFLES,
		energy = ARMOR_ENERGY_SHIELDED,
		bomb = ARMOR_BOMB_RESISTANT,
		bio = ARMOR_BIO_SHIELDED,
		rad = ARMOR_RAD_RESISTANT
	)

/obj/item/robot_parts/robot_component/armour/exosuit/combat/hollow_guardian/emp_act(severity)
	SHOULD_CALL_PARENT(FALSE)
	return

// «Сердце» Стража: самоподдерживающийся источник питания, который не боится ЭМИ.
/obj/item/cell/infinite/hollow_guardian
	name = "living heart"
	desc = "A fist-sized organ of muscle and bone, beating in a slow, patient rhythm. \
		It produces its own current, and no shock can make it skip a beat."
	icon_state = "icell"

/obj/item/cell/infinite/hollow_guardian/emp_act(severity)
	SHOULD_CALL_PARENT(FALSE)
	return


/*                        */
/*  СНАРЯЖЕНИЕ / GEAR     */
/*                        */

/obj/item/mech_equipment/light/hollow_guardian
	name = "bioluminescent growth"
	desc = "A glob of translucent tissue that glows with a pale, sickly light. \
		It has no switch and no wiring; it simply opens and closes."
	icon_state = "mech_floodlight"
	item_state = "mech_floodlight"
	restricted_hardpoints = list(HARDPOINT_HEAD, HARDPOINT_LEFT_SHOULDER, HARDPOINT_RIGHT_SHOULDER)
	l_range = 7
	l_power = 2

/obj/item/mech_equipment/light/hollow_guardian/emp_act(severity)
	SHOULD_CALL_PARENT(FALSE)
	return

/obj/item/mech_equipment/ionjets/hollow_guardian
	name = "gasping vents"
	desc = "A pair of contractile bladders that gulp atmosphere and spit it back out as a jet of hot vapour. \
		They take the place of a maneuvering unit and, like everything else on the Guardian, contain no electronics."
	icon_state = "mech_jet_off"
	restricted_hardpoints = list(HARDPOINT_BACK)
	restricted_software = list(MECH_SOFTWARE_UTILITY)
	heat_generation = 0

/obj/item/mech_equipment/ionjets/hollow_guardian/emp_act(severity)
	SHOULD_CALL_PARENT(FALSE)
	return


/*                      */
/*  ВООРУЖЕНИЕ / ARMS   */
/*                      */

// Ближний бой: гигантский клинок из сросшейся кости.
/obj/item/mech_equipment/mounted_system/melee/hollow_guardian
	name = "\improper \"Suture\" bone cleaver"
	desc = "A slab of fused bone with a serrated edge, lashed to a haft of tendon. \
		It cuts with a wet, ripping sound and never needs sharpening."
	icon_state = "mech_blade"
	holding_type = /obj/item/material/hatchet/machete/mech/hollow_guardian
	restricted_hardpoints = list(HARDPOINT_LEFT_HAND, HARDPOINT_RIGHT_HAND)
	restricted_software = list(MECH_SOFTWARE_WEAPONS)
	heat_generation = 0

// Страж ведёт своё оружие сам, поэтому пилоту не нужен навык пилотирования мехов.
/obj/item/mech_equipment/mounted_system/melee/hollow_guardian/need_combat_skill()
	return FALSE

/obj/item/mech_equipment/mounted_system/melee/hollow_guardian/emp_act(severity)
	SHOULD_CALL_PARENT(FALSE)
	return

/obj/item/material/hatchet/machete/mech/hollow_guardian
	name = "giant bone cleaver"
	desc = "A single piece of grown bone, wider than a man's chest. The grip is warm."
	default_material = MATERIAL_BONE_GENERIC
	applies_material_name = FALSE
	max_force = 45
	force_multiplier = 0.9

// Дальний бой: очередь костяной шрапнели.
/obj/item/mech_equipment/mounted_system/taser/ballistic/hollow_guardian
	name = "\improper \"Marrow\" shard cannon"
	desc = "A pulsating funnel of muscle and gristle that spits jagged splinters of bone. \
		It regrows its ammunition from the creature's own skeleton."
	icon_state = "mech_scatter"
	holding_type = /obj/item/gun/projectile/automatic/assault_rifle/mounted/hollow_guardian
	restricted_hardpoints = list(HARDPOINT_LEFT_HAND, HARDPOINT_RIGHT_HAND)
	restricted_software = list(MECH_SOFTWARE_WEAPONS)
	heat_generation = 0

/obj/item/mech_equipment/mounted_system/taser/ballistic/hollow_guardian/need_combat_skill()
	return FALSE

/obj/item/mech_equipment/mounted_system/taser/ballistic/hollow_guardian/emp_act(severity)
	SHOULD_CALL_PARENT(FALSE)
	return

/obj/item/gun/projectile/automatic/assault_rifle/mounted/hollow_guardian
	name = "bone shard cannon"
	desc = "A living weapon that grows bony splinters and spits them at terrible speed."
	force = 10
	burst = 3
	accuracy = 1
	bulk = GUN_BULK_RIFLE
	w_class = ITEM_SIZE_HUGE
	caliber = CALIBER_BONE_SHARDS
	one_hand_penalty = 0
	load_method = SINGLE_CASING
	max_shells = 60
	ammo_type = /obj/item/ammo_casing/bone_shard
	starts_loaded = TRUE
	has_safety = FALSE
	firemodes = list(
		list("mode_name" = "burst", "burst" = 3, "fire_delay" = null, "move_delay" = null, "one_hand_penalty" = 0, "burst_accuracy" = null, "dispersion" = null),
		)

/obj/item/mech_equipment/mounted_system/taser/ballistic/launcher/hollow_guardian
	name = "\improper \"Osseous Hive\" spear launcher"
	desc = "A shoulder-borne hive of bone spines. Each volley launches hardened spears grown in the creature's back; \
		only spears grown in the same body will fit inside it."
	holding_type = /obj/item/gun/projectile/automatic/rocket_launcher/hollow_guardian
	restricted_hardpoints = list(HARDPOINT_LEFT_SHOULDER, HARDPOINT_RIGHT_SHOULDER)
	restricted_software = list(MECH_SOFTWARE_WEAPONS)
	heat_generation = 0

/obj/item/mech_equipment/mounted_system/taser/ballistic/launcher/hollow_guardian/need_combat_skill()
	return FALSE

/obj/item/mech_equipment/mounted_system/taser/ballistic/launcher/hollow_guardian/emp_act(severity)
	SHOULD_CALL_PARENT(FALSE)
	return

/obj/item/gun/projectile/automatic/rocket_launcher/hollow_guardian
	name = "Osseous Hive"
	desc = "A living hive that throws grown bone spears. It only accepts spears grown by a Hollow Guardian."
	starts_loaded = TRUE
	max_shells = 6
	caliber = CALIBER_OSSIFIED_SPEARS
	ammo_type = /obj/item/ammo_casing/rocket/mech/hollow_guardian
	magazine_type = null
	allowed_magazines = null
	// Паттерн из premades/security.dm: в установку лезут только свои боеприпасы.
	white_list_ammo_types = list(/obj/item/ammo_casing/rocket/mech/hollow_guardian)
	firemodes = list(
		list("mode_name" = "semi auto", "burst" = 1, "fire_delay" = null, "move_delay" = null, "one_hand_penalty" = 0, "burst_accuracy" = null, "dispersion" = null),
		)


/*                      */
/*  БОЕПРИПАСЫ / AMMO   */
/*                      */

/obj/item/ammo_casing/bone_shard
	name = "bone shard"
	desc = "A jagged splinter of bone, still wet with marrow. It is grown, not machined."
	caliber = CALIBER_BONE_SHARDS
	projectile_type = /obj/item/projectile/bullet/bone_shard
	icon_state = "riflecasing"
	spent_icon = "riflecasing-spent"
	matter = list(MATERIAL_BONE_GENERIC = 100)

/obj/item/projectile/bullet/bone_shard
	name = "bone shard"
	desc = "A splinter of bone tumbling through the air."
	damage = 35
	armor_penetration = 20
	penetrating = 1

/obj/item/ammo_casing/rocket/mech/hollow_guardian
	name = "bone spear"
	desc = "A long, hardened spine with a barbed tip. It is not a rocket; it is simply thrown very, very hard."
	caliber = CALIBER_OSSIFIED_SPEARS
	projectile_type = /obj/item/projectile/bullet/rocket/hollow_guardian

/obj/item/projectile/bullet/rocket/hollow_guardian
	name = "bone spear"
	desc = "A grown spear of bone, hardened and barbed along its length."
	damage = 60
	armor_penetration = 40
	penetrating = 2
	embed = FALSE
