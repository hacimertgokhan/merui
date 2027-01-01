#ifndef MERUI_TEST_CONTROLS_H
#define MERUI_TEST_CONTROLS_H
#include <stdlib.h>
#include <stdio.h>
#include <string.h>
#include "merui.h"
#define VERIFY(expr) do { if (!(expr)) { fprintf(stderr,"Failed at %d: %s\n",__LINE__,#expr); abort(); } } while (0)
static void controls(void) {
    VERIFY(mer_open("Control contract"));
    VERIFY(!mer_open("Duplicate"));
    VERIFY(mer_theme(1) && mer_theme(2) && mer_theme(0) && !mer_theme(3));
    int menus = mer_menu_bar("File|New|Open\nView|Zoom in|Zoom out");
    VERIFY(menus && mer_value(menus)==-1 && !mer_menu_bar("File|Open\nView"));
    int statusBar = mer_status_bar("Saved","3 files");
    VERIFY(statusBar && mer_set_text(statusBar,"Saving"));
    int views9[] = {mer_list_view("One|Two",0),mer_timeline("One|Two",0),
                    mer_carousel("../docs/alpine.jpg|../docs/dusk.jpg",0)};
    for (int i=0;i<3;i++) {
        VERIFY(views9[i] && mer_value(views9[i])==0);
        VERIFY(mer_set_value(views9[i],1) && mer_value(views9[i])==1);
        VERIFY(!mer_set_value(views9[i],2) && mer_value(views9[i])==1);
    }
    int viewer = mer_image_viewer("../docs/lunar.jpg",100);
    VERIFY(viewer && mer_value(viewer)==100 && mer_set_value(viewer,300));
    VERIFY(!mer_set_value(viewer,301) && mer_value(viewer)==300);
    VERIFY(!mer_image_viewer("../docs/lunar.jpg",99) && !mer_carousel("missing.jpg",0));
    VERIFY(!mer_list_view("One||Two",1) && !mer_timeline("One",1));
    VERIFY(mer_heading("Preferences") && mer_label("Local settings"));
    VERIFY(!mer_end_card() && !mer_card("Invalid","",3));
    for (int i=0;i<3;i++) {
        VERIFY(mer_card("Storage","Local files",i));
        VERIFY(!mer_card("Nested","",0));
        VERIFY(mer_detail("Used","12 GB") && mer_progress(60));
        VERIFY(mer_end_card() && !mer_end_card());
    }
    VERIFY(mer_profile("AL","Avery Lee","Owner"));
    VERIFY(mer_badge("Synced",1) && !mer_badge("Invalid",4));
    VERIFY(mer_banner("Update","Ready",0) && !mer_banner("","",-1));
    VERIFY(mer_stat("Downloads","1,248","+12% this week"));
    VERIFY(mer_section("Profile") && mer_divider());
    VERIFY(mer_avatar("AL",0) && !mer_avatar("",0) && !mer_avatar("AL",4));
    int tags = mer_tag_input("Add tag","Design|Desktop");
    char tagsBuffer[64];
    VERIFY(tags && mer_read(tags,tagsBuffer,sizeof(tagsBuffer))==14 && !strcmp(tagsBuffer,"Design|Desktop"));
    VERIFY(mer_set_text(tags,"") && mer_read(tags,tagsBuffer,sizeof(tagsBuffer))==0);
    VERIFY(!mer_set_text(tags,"bad||tag") && !mer_tag_input("Tags","A|"));
    int combo = mer_combobox("Language","Blood|Rust|C",1);
    VERIFY(combo && mer_value(combo)==1 && mer_set_value(combo,2) && !mer_set_value(combo,3));
    VERIFY(mer_read(combo,tagsBuffer,sizeof(tagsBuffer))==1 && !strcmp(tagsBuffer,"C"));
    VERIFY(mer_set_text(combo,"Other") && mer_value(combo)==-1);
    int drawer = mer_drawer("Browse","Library","Recent|Shared");
    int center = mer_notification_center("Inbox","Update|Release");
    VERIFY(drawer && center && mer_value(center)==-1 && !mer_set_value(drawer,1));
    VERIFY(!mer_drawer("Browse","Library","") && !mer_notification_center("Inbox","A||B"));
    int grid = mer_data_grid("Name|Size","Notes|12\nDraft|2",1);
    VERIFY(grid && mer_value(grid)==1 && mer_set_value(grid,0) && mer_value(grid)==0);
    VERIFY(!mer_set_value(grid,2) && !mer_data_grid("Name|Size","Notes",0));
    int palette = mer_command_palette("Commands","Open|Save");
    VERIFY(palette && mer_value(palette)==-1 && !mer_set_value(palette,0));
    VERIFY(!mer_command_palette("Commands","Open|"));
    int file = mer_file_picker("Choose");
    char path[2] = "x";
    VERIFY(file && mer_read(file,path,sizeof(path))==0 && path[0]==0);
    int crumb = mer_breadcrumb("Files|Work|Notes",2);
    VERIFY(crumb && mer_value(crumb)==2 && mer_set_value(crumb,0) && !mer_set_value(crumb,3));
    int paging = mer_pagination(8,1);
    VERIFY(paging && mer_set_value(paging,8) && mer_value(paging)==8);
    VERIFY(!mer_set_value(paging,0) && !mer_set_value(paging,9) && !mer_pagination(0,1));
    int loading[] = {mer_skeleton(3,1),mer_spinner("Loading",1)};
    for (int i=0;i<2;i++) {
        VERIFY(loading[i] && mer_value(loading[i])==1);
        VERIFY(mer_set_value(loading[i],0) && mer_value(loading[i])==0);
        VERIFY(mer_set_value(loading[i],1) && !mer_set_value(loading[i],2));
    }
    VERIFY(!mer_skeleton(13,1) && !mer_spinner("Loading",-1));
    int widgets[] = {mer_color_picker("Color",0x3578fa),mer_time_picker("Time",570),
        mer_stepper("Copies",1,10,3),mer_radio_group("A|B|C",1),
        mer_tree_view("Files|Files/A|Files/A/B|Notes",2),mer_split_view("Left","Right",40)};
    int initial[] = {0x3578fa,570,3,1,2,40};
    int valid[] = {0xffffff,1439,10,2,3,85};
    int invalid[] = {0x1000000,1440,11,3,4,86};
    for (int i=0;i<6;i++) {
        VERIFY(widgets[i] && mer_value(widgets[i])==initial[i]);
        VERIFY(mer_set_value(widgets[i],valid[i]) && mer_value(widgets[i])==valid[i]);
        VERIFY(!mer_set_value(widgets[i],invalid[i]) && mer_value(widgets[i])==valid[i]);
    }
    VERIFY(!mer_tree_view("A/B",0) && !mer_tree_view("A|A",0));
    VERIFY(!mer_stepper("Invalid",2,1,1) && !mer_split_view("A","B",14));
    VERIFY(!mer_time_picker("Time",1440) && !mer_color_picker("Color",-1));
    VERIFY(!mer_calendar(20250229) && !mer_date_picker("Due",20260431));
    int dates[] = {mer_date_picker("Due",20240229),mer_calendar(20240229)};
    for (int i=0;i<2;i++) {
        VERIFY(dates[i] && mer_value(dates[i])==20240229);
        VERIFY(!mer_set_value(dates[i],20240230) && mer_set_value(dates[i],20270101));
        VERIFY(mer_value(dates[i])==20270101);
    }
    int menu = mer_context_menu("File","Open|Copy");
    int toolbar = mer_toolbar("Open|Save");
    VERIFY(menu && toolbar && mer_value(menu)==-1 && mer_value(toolbar)==-1);
    VERIFY(!mer_set_value(toolbar,1) && !mer_context_menu("File","A|"));
    VERIFY(mer_popover("Info","File","Local copy"));
    int fold = mer_accordion("Details","Notes",0);
    VERIFY(fold && mer_value(fold)==0 && mer_set_value(fold,1) && mer_value(fold)==1);
    VERIFY(!mer_set_value(fold,2) && !mer_accordion("A","B",2));
    int modal = mer_modal("Review","Publish?","Visible to everyone.","Publish");
    VERIFY(modal && mer_value(modal)==-1 && !mer_set_value(modal,1));
    int toast = mer_toast("Save","Saved");
    VERIFY(toast && mer_tooltip(toast,"Save changes") && !mer_tooltip(0,"Invalid"));
    VERIFY(!mer_tabs("A|B","X",0) && !mer_sidebar("A","X",1));
    VERIFY(!mer_table("A|B","1|2\n3",0) && !mer_table("A","1",1));
    int views[] = {mer_tabs("A|B","One|Two",1),mer_sidebar("A|B","One|Two",1),
                   mer_table("Name|Size","A|1\nB|2",1)};
    for (int i=0;i<3;i++) {
        VERIFY(views[i] && mer_value(views[i])==1);
        VERIFY(mer_set_value(views[i],0) && mer_value(views[i])==0);
        VERIFY(!mer_set_value(views[i],2) && mer_value(views[i])==0);
    }
    int field = mer_input("Name");
    const char *name = "G\303\266khan";
    VERIFY(field && mer_set_text(field,name));
    char buffer[32] = "safe";
    VERIFY(mer_read(field,NULL,0)==(int)strlen(name));
    VERIFY(mer_read(field,buffer,strlen(name))==(int)strlen(name) && !strcmp(buffer,"safe"));
    VERIFY(mer_read(field,buffer,sizeof buffer)==(int)strlen(name) && !strcmp(buffer,name));
    VERIFY(mer_search("Search") && mer_password("Password") && mer_secondary("Cancel"));
    int level = mer_slider("Volume",55);
    int choice = mer_select("Device","Internal|External",1);
    int mode = mer_segments("System|Light|Dark",0);
    int on = mer_toggle("Sound",1);
    VERIFY(mer_checked(on) && mer_set_value(on,0) && !mer_checked(on));
    VERIFY(!mer_set_value(on,2) && mer_check("Other",0));
    VERIFY(mer_value(level)==55 && !mer_set_value(level,101));
    VERIFY(mer_set_value(level,0) && mer_value(level)==0);
    VERIFY(mer_value(choice)==1 && !mer_set_value(choice,2));
    VERIFY(!mer_segments("One||Two",0) && !mer_select("A","B",1));
    VERIFY(mer_set_value(mode,2) && mer_value(mode)==2);
    VERIFY(mer_read(level,NULL,0)==-1 && mer_value(field)==-1);
    VERIFY(mer_set_progress(mer_progress(0),100) && !mer_set_progress(level,20));
    VERIFY(mer_enable(field,0) && mer_enable(field,1));
    mer_close();
    VERIFY(!mer_enable(level,1));
}
#endif
