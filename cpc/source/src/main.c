//-----------------------------LICENSE NOTICE------------------------------------
//  This file is part of CPCtelera: An Amstrad CPC Game Engine 
//  Copyright (C) 2015 ronaldo / Fremos / Cheesetea / ByteRealms (@FranGallegoBR)
//  Logo Fremos, included in this example, is
//  Copyright (C) 2015 Dardalorth / Fremos / Carlio
//
//  This program is free software: you can redistribute it and/or modify
//  it under the terms of the GNU Lesser General Public License as published by
//  the Free Software Foundation, either version 3 of the License, or
//  (at your option) any later version.
//
//  This program is distributed in the hope that it will be useful,
//  but WITHOUT ANY WARRANTY; without even the implied warranty of
//  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
//  GNU Lesser General Public License for more details.
//
//  You should have received a copy of the GNU Lesser General Public License
//  along with this program.  If not, see <http://www.gnu.org/licenses/>.
//------------------------------------------------------------------------------

#include <cpctelera.h>
#include "entities/oldgeek.h"
#include "entities/entities.h"
#include "msg/message.h"

const int EFFECT_1=120*2;
const int EFFECT_2=120*7;
const int EFFECT_3=120*17;

//
// Checks user input and returns acceleration values based on
// the keys pressed by the user
//
void checkUserInput (f32 *ax, f32 *ay) {
   // Read the keyboard
   cpct_scanKeyboard_f();

   // Check for pressed keys and do correspondant actions
   // Cursor keys = apply acceleration to the entity
   if      (cpct_isKeyPressed(Key_CursorRight) ) { *ax=0.5;  }
   else if (cpct_isKeyPressed(Key_CursorLeft)  ) { *ax=-0.5; }
   if      (cpct_isKeyPressed(Key_CursorUp)    ) { *ay=-0.5; }
   else if (cpct_isKeyPressed(Key_CursorDown)  ) { *ay=0.5;  }

   // Q, A = Modify gravity
   if      (cpct_isKeyPressed(Key_Q)) {
      g_gravity += 0.01;
   } else  if (cpct_isKeyPressed(Key_A)) {
      g_gravity -= 0.01;
   } else {
      // Ensure Gravity message only appears when Q or A has been pressed
      return;
   }

   // Show a message with the new value of gravity
   strcpy(g_message.str, "Gravity:");
   concatNum(&g_message.str[8], g_gravity*100);
   g_message.time  = 25;
}

void drawSpriteWithSinOffset(TEntity *logo, int frameCount, int sinStart) {

   int nbSlices=50;
   int sliceHeight=logo->height/nbSlices;
   int sprite_offset = logo->width*sliceHeight;
 
   int sinIdx=0;
   int sinVal=0;
   u8* screenPtr = logo->videopos;
 
   sinIdx=(frameCount/2)%120;  

   for (int i =0; i < nbSlices; i++) {
 
     if (sinStart<=i) {
        sinVal=sin_table[sinIdx];
     }     
     screenPtr = cpct_getScreenPtr(CPCT_VMEM_START, logo->x+sinVal, 2*logo->y + (i)*sliceHeight);
     cpct_drawSprite(logo->sprite+i*sprite_offset, screenPtr , logo->width, logo->height/nbSlices);
     
     if (i>=sinStart) {
      sinIdx=(sinIdx+1)%120;
     }      
   }
} 


void drawSpriteWithSinOffsetX(TEntity *logo, int frameCount) {

   int nbSlices=50;
   int sliceHeight=logo->height/nbSlices;
   int sprite_offset = logo->width*sliceHeight;
 
   int sinIdx=0;
   int sinVal=0;
   u8* screenPtr = logo->videopos;
 
   sinIdx=(frameCount/2)%240;  
   for (int i =0; i < nbSlices; i++) {

     if (sinIdx<120) {
         sinVal = sin_table_2[0];
     } else {
         if (i%2==0) {
            sinVal = sin_table_2[sinIdx-120];
         } else {
            sinVal = sin_table_2[240-sinIdx];
         }
     }

     screenPtr = cpct_getScreenPtr(CPCT_VMEM_START, logo->x+sinVal, 2*logo->y + (i)*sliceHeight);
     cpct_drawSprite(logo->sprite+i*sprite_offset, screenPtr , logo->width, logo->height/nbSlices);
     sinIdx=(sinIdx+1)%240;
          
   } 

} 
   
void main(void) {
   // Set up Logo entity
   TEntity logo = {
      src_pic, CPCT_VMEM_START,  // Sprite and video memory location
      0, 0, 50, 100,                  // X, Y, Width and Height (bytes)
      { 0.7, -0.5, 0, 0, 1, 1 }       // Velocity values (vx, vy, acum_x,acum_y, max_x, max_y)
   };

   u8* screenPtr = CPCT_VMEM_START;

   int sinStart=50;

   screenPtr=cpct_getScreenPtr(CPCT_VMEM_START, logo.x, 2*logo.y + logo.height+10 );

   // Set up global message
   g_message.videopos = CPCT_VMEM_START + 160*90;
   g_message.str[0]   = '\0';
   g_message.time     = 0;

   
   // Set up gravity
   g_gravity = 0.0;

   // We dont want the firmware to interfere with us
   cpct_disableFirmware();

   // Set up palette and border 
   cpct_fw2hw(og_palette, 16);      // Convert firmware color values to hardware values
   cpct_setBorder(og_palette[0]);   // Set the border
   cpct_setPalette(og_palette, 16); // Set the palette

   // Set video mode to 0 (160x200, 16 colours)
   cpct_setVideoMode(0);

   //copySprite(&logo);
   
   // MAIN LOOP
   while(1) {
      f32 ax=0, ay=0;    // User acceleration values
      //int frameCount = 0;
      
      //checkUserInput(&ax, &ay);
      updateEntities(&logo, ax, ay);
      //drawMessage();

      if (frameCount==0) {
   /*         g_message.videopos = screenPtr;
            strcpy(g_message.str, "160x200");
            g_message.str[7]='\0';
            g_message.str[8]='\0';
            g_message.str[17]='\0';
            g_message.str[18]='\0';
            g_message.str[19]='\0';
            g_message.str[14]='\0';
            
            g_message.str[15]='\0';
            //g_message.str[14]='\0';
            g_message.str[17]=0;
   
            g_message.time  = 1000;*/
      }
      else if (frameCount < EFFECT_1) {
         cpct_drawSprite(logo.sprite, logo.videopos, logo.width, logo.height);
         
      } else if (frameCount == EFFECT_1) {
         cpct_clearScreen(0x00);
      }
      else if (frameCount < EFFECT_2) {
         drawSpriteWithSinOffset(&logo, frameCount, sinStart);
         if (sinStart>0) {
            sinStart--;
         }
         if (sinStart==5) {
            cpct_clearScreen(0x00);
         }
      } 
      else if (frameCount == EFFECT_2) {
         cpct_clearScreen(0x00);
      }
      else if (frameCount < EFFECT_3) {
         //cpct_clearScreen(0x00);
         drawSpriteWithSinOffsetX(&logo, frameCount);
      }
       else {
         cpct_clearScreen(0x00);
         frameCount=0;
      }

      frameCount++;

   }
}
