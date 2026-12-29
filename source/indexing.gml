#define sprite_get_count
    ///sprite_get_count()
    //Returns the number of sprites in the project.
    //Keep in mind that new sprites created after the first search are not counted.
    
    if (__gm82core_index_sprites==noone) sprite_find("")
    return ds_map_size(__gm82core_index_sprites)
    

#define sound_get_count
    ///sound_get_count()
    //Returns the number of sounds in the project.
    //Keep in mind that new sounds created after the first search are not counted.
    
    if (__gm82core_index_sounds==noone) sound_find("")
    
    if (extension_detect("dsound")) {
        //hello, gm82dsound
        return ds_map_size(__dsound_map)
    } else if (extension_detect("sound")) {
        //hello, gm82snd
        show_error("Sorry, sound_get_count is not supported when using 8.2 Sound.",1)
        return noone
    }
    
    return ds_map_size(__gm82core_index_sounds)
    

#define background_get_count
    ///background_get_count()
    //Returns the number of backgrounds in the project.
    //Keep in mind that new backgrounds created after the first search are not counted.
    
    if (__gm82core_index_backgrounds==noone) background_find("")
    return ds_map_size(__gm82core_index_backgrounds)
    

#define path_get_count
    ///path_get_count()
    //Returns the number of paths in the project.
    //Keep in mind that new paths created after the first search are not counted.
    
    if (__gm82core_index_paths==noone) path_find("")
    return ds_map_size(__gm82core_index_paths)
    

#define font_get_count
    ///font_get_count()
    //Returns the number of fonts in the project.
    //Keep in mind that new fonts created after the first search are not counted.
    
    if (__gm82core_index_fonts==noone) font_find("")
    return ds_map_size(__gm82core_index_fonts)


#define timeline_get_count
    ///timeline_get_count()
    //Returns the number of timelines in the project.
    //Keep in mind that new timelines created after the first search are not counted.
    
    if (__gm82core_index_timelines==noone) timeline_find("")
    return ds_map_size(__gm82core_index_timelines)
    

#define object_get_count
    ///object_get_count()
    //Returns the number of objects in the project.
    //Keep in mind that new objects created after the first search are not counted.
    
    if (__gm82core_index_objects==noone) object_find("")
    return ds_map_size(__gm82core_index_objects)
    

#define room_get_count
    ///room_get_count()
    //Returns the number of rooms in the project.
    //Keep in mind that new rooms created after the first search are not counted.
    
    if (__gm82core_index_rooms==noone) room_find("")
    return ds_map_size(__gm82core_index_rooms)
    

#define sprite_find
    ///sprite_find(name)
    //name: Name of the sprite to find.
    //returns: sprite id, or noone
    //Finds a sprite by its name.
    //The first time this function is called, extra time is spent building an index, and subsequent calls are much faster.    
    var __l,__i;
    
    if (__gm82core_index_sprites==noone) {
        __gm82core_index_sprites=ds_map_create()
        __l=sprite_create_from_screen(0,0,1,1,0,0,0,0) sprite_delete(__l)
        __i=0 repeat (__l) {if (sprite_exists(__i)) ds_map_add(__gm82core_index_sprites,sprite_get_name(__i),__i) __i+=1}
    }
    if (ds_map_exists(__gm82core_index_sprites,argument0)) return ds_map_find_value(__gm82core_index_sprites,argument0)
    return noone


#define sound_find
    ///sound_find(name)
    //name: Name of the sound to find.
    //returns: sound id, or noone
    //Finds a sound by its name. if the sound doesn't exist, noone is returned.
    //The first time this function is called, extra time is spent building an index, and subsequent calls are much faster.
    //Note: if the 8.2 Sound/DirectSound extensions are present, it is always fast and returns an empty string on failed search.
    var __l,__i;
    
    if (extension_detect("dsound")) {
        //hello, gm82dsound
        if (ds_map_exists(__dsound_map,argument0)) return ds_map_find_value(__dsound_map,argument0)
        return noone
    } else if (extension_detect("sound")) {
        //hello, gm82snd
        if (sound_exists(argument0)) return argument0
        return ""
    } else {
        //builtin gm, make an index
        if (__gm82core_index_sounds==noone) {
            if (extension_detect("audio")) {
                //hello, gm82audio
                __l=execute_string("return __gm82audio_get_builtin_count()")
            } else {
                __l=sound_add("c:\windows\media\flourish.mid",1,0)
                sound_delete(__l)
            }
            __gm82core_index_sounds=ds_map_create()
            __i=0 repeat (__l) {if (sound_exists(__i)) ds_map_add(__gm82core_index_sounds,sound_get_name(__i),__i) __i+=1}
        }        
        if (ds_map_exists(__gm82core_index_sounds,argument0)) return ds_map_find_value(__gm82core_index_sounds,argument0)
        return noone    
    }
    

#define background_find
    ///background_find(name)
    //name: Name of the background to find.
    //returns: background id, or noone
    //Finds a background by its name. if the background doesn't exist, noone is returned.
    //The first time this function is called, extra time is spent building an index, and subsequent calls are much faster.
    var __l,__i;

    if (__gm82core_index_backgrounds==noone) {
        __gm82core_index_backgrounds=ds_map_create()
        __l=background_create_color(1,1,0) background_delete(__l)
        __i=0 repeat (__l) {if (background_exists(__i)) ds_map_add(__gm82core_index_backgrounds,background_get_name(__i),__i) __i+=1}
    }
    if (ds_map_exists(__gm82core_index_backgrounds,argument0)) return ds_map_find_value(__gm82core_index_backgrounds,argument0)
    return noone


#define path_find
    ///path_find(name)
    //name: Name of the path to find.
    //returns: path id, or noone
    //Finds a path by its name. if the path doesn't exist, noone is returned.
    //The first time this function is called, extra time is spent building an index, and subsequent calls are much faster.
    var __l,__i;

    if (__gm82core_index_paths==noone) {
        __gm82core_index_paths=ds_map_create()
        __l=path_add() path_delete(__l)
        __i=0 repeat (__l) {if (path_exists(__i)) ds_map_add(__gm82core_index_paths,path_get_name(__i),__i) __i+=1}
    }
    if (ds_map_exists(__gm82core_index_paths,argument0)) return ds_map_find_value(__gm82core_index_paths,argument0)
    return noone


#define font_find
    ///font_find(name)
    //name: Name of the font to find.
    //returns: font id, or noone
    //Finds a font resource by its name. if the font doesn't exist, noone is returned.
    //The first time this function is called, extra time is spent building an index, and subsequent calls are much faster.
    var __l,__i;

    if (__gm82core_index_fonts==noone) {
        __gm82core_index_fonts=ds_map_create()
        __l=font_add("Arial",10,0,0,32,32) font_delete(__l)
        __i=0 repeat (__l) {if (font_exists(__i)) ds_map_add(__gm82core_index_fonts,font_get_name(__i),__i) __i+=1}
    }
    if (ds_map_exists(__gm82core_index_fonts,argument0)) return ds_map_find_value(__gm82core_index_fonts,argument0)
    return noone


#define timeline_find
    ///timeline_find(name)
    //name: Name of the timeline to find.
    //returns: timeline id, or noone
    //Finds a timeline by its name. if the timeline doesn't exist, noone is returned.
    //The first time this function is called, extra time is spent building an index, and subsequent calls are much faster.
    var l,i;

    if (__gm82core_index_timelines==noone) {
        __gm82core_index_timelines=ds_map_create()
        __l=timeline_add() timeline_delete(__l)
        __i=0 repeat (__l) {if (timeline_exists(__i)) ds_map_add(__gm82core_index_timelines,timeline_get_name(__i),__i) __i+=1}
    }
    if (ds_map_exists(__gm82core_index_timelines,argument0)) return ds_map_find_value(__gm82core_index_timelines,argument0)
    return noone


#define object_find
    ///object_find(name)
    //name: Name of the object to find.
    //returns: object id, or noone
    //Finds a object by its name. if the object doesn't exist, noone is returned.
    //The first time this function is called, extra time is spent building an index, and subsequent calls are much faster.
    var __l,__i;

    if (__gm82core_index_objects==noone) {
        __gm82core_index_objects=ds_map_create()
        __l=object_add() object_delete(__l)
        __i=0 repeat (__l) {if (object_exists(__i)) ds_map_add(__gm82core_index_objects,object_get_name(__i),__i) __i+=1}
    }
    if (ds_map_exists(__gm82core_index_objects,argument0)) return ds_map_find_value(__gm82core_index_objects,argument0)
    return noone


#define room_find
    ///room_find(name)
    //name: Name of the room to find.
    //returns: room id, or noone
    //Finds a room by its name. if the room doesn't exist, noone is returned.
    //The first time this function is called, extra time is spent building an index, and subsequent calls are much faster.
    var __l,__i;

    if (__gm82core_index_rooms==noone) {
        __gm82core_index_rooms=ds_map_create()
        __i=room_first while (__i!=room_last) {ds_map_add(__gm82core_index_rooms,room_get_name(__i),__i) __i=room_next(__i)}
        //add last room
        ds_map_add(__gm82core_index_rooms,room_get_name(__i),__i)
    }
    if (ds_map_exists(__gm82core_index_rooms,argument0)) return ds_map_find_value(__gm82core_index_rooms,argument0)
    return noone
//
//