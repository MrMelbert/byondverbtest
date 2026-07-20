world
	icon_size = 32
	view = 2

turf
	icon = 'test.dmi'
	color = "grey"

obj
	icon = 'test.dmi'
	a
		icon_state = "1"
	b
		icon_state = "2"
	c
		icon_state = "3"

var/list/hider_images = list()

world/New()
	..()
	var/obj/a/a = new(locate(1, 2, 1))
	a.name = "object 1"

	var/image/a_hider = image(a.icon, a, a.icon_state)
	a_hider.override = 1
	a_hider.name = "object 1 override name"
	hider_images += a_hider

	var/obj/b/b = new(locate(2, 2, 1))
	b.name = "object 2"

	var/obj/c/c = new(locate(3, 2, 1))
	c.name = "object 3"

mob/Login()
	. = ..()
	client.images |= hider_images
	loc = locate(2, 2, 1)

mob/verb/world_poke(obj/poke in world)
	set name = "Poke (in world)"
	world.log << "Poked [poke.name] (in world)"

mob/verb/poke(obj/poke)
	set name = "Poke (default)"
	world.log << "Poked [poke.name] (default)"