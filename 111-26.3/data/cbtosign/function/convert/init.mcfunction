## RESET STORAGE DATA
data remove storage cbtosign:data sign
data remove storage cbtosign:data sign_result
## CREATE TEMPLATE
data modify storage cbtosign:data sign_result."minecraft:block_entity_data" set value {allow_op_features:1b,id:"minecraft:sign"}
data modify storage cbtosign:data sign_result."minecraft:waxed" set value { }
data modify storage cbtosign:data sign_result."minecraft:sign_text_front" set value {has_glowing_text:0b,color:"black",messages:[{text:"",click_event:{action:"run_command",command:""}},{text:"",click_event:{action:"run_command",command:""}},{text:"",click_event:{action:"run_command",command:""}},{text:"",click_event:{action:"run_command",command:""}}]}
## AS SIGN IS ON A COMMAND BLOCK, DO THE SETUP ON MARKER POSITION REFERENCE
execute as @e[distance=0..,tag=cbtosign_marker,type=marker] at @s run function cbtosign:convert/setup
## GET ALL COMMANDS
# init of line score value
scoreboard players set .current_line cbtosign 0
## set default command values
data modify storage cbtosign:data sign.command_0 set value ""
data modify storage cbtosign:data sign.command_1 set value ""
data modify storage cbtosign:data sign.command_2 set value ""
data modify storage cbtosign:data sign.command_3 set value ""
# search for command blocks
function cbtosign:convert/search_command_blocks
## NOW THAT ALL VALUES ARE COLLECTED, INSERT THEM INTO SIGN ITEM
# fill out template
data modify storage cbtosign:data sign_result."minecraft:sign_text_front".messages[0].text set from storage cbtosign:data sign.line_0
data modify storage cbtosign:data sign_result."minecraft:sign_text_front".messages[0].click_event.command set from storage cbtosign:data sign.command_0
data modify storage cbtosign:data sign_result."minecraft:sign_text_front".messages[1].text set from storage cbtosign:data sign.line_1
data modify storage cbtosign:data sign_result."minecraft:sign_text_front".messages[1].click_event.command set from storage cbtosign:data sign.command_1
data modify storage cbtosign:data sign_result."minecraft:sign_text_front".messages[2].text set from storage cbtosign:data sign.line_2
data modify storage cbtosign:data sign_result."minecraft:sign_text_front".messages[2].click_event.command set from storage cbtosign:data sign.command_2
data modify storage cbtosign:data sign_result."minecraft:sign_text_front".messages[3].text set from storage cbtosign:data sign.line_3
data modify storage cbtosign:data sign_result."minecraft:sign_text_front".messages[3].click_event.command set from storage cbtosign:data sign.command_3
# insert it into the item frame
data modify entity @e[distance=0..,tag=cbtosign_sign_item,limit=1,type=item_frame] Item.components set from storage cbtosign:data sign_result
## GIVE SIGN ITEM TO PLAYER
item replace entity @s weapon.mainhand from entity @e[tag=cbtosign_sign_item,limit=1,distance=0..,type=item_frame] container.0
give @s honeycomb
## KILL ITEM FRAME
kill @e[tag=cbtosign_sign_item,limit=1,distance=0..,type=item_frame]