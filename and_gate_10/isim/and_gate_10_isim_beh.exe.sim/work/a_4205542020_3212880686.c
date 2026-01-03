/**********************************************************************/
/*   ____  ____                                                       */
/*  /   /\/   /                                                       */
/* /___/  \  /                                                        */
/* \   \   \/                                                       */
/*  \   \        Copyright (c) 2003-2009 Xilinx, Inc.                */
/*  /   /          All Right Reserved.                                 */
/* /---/   /\                                                         */
/* \   \  /  \                                                      */
/*  \___\/\___\                                                    */
/***********************************************************************/

/* This file is designed for use with ISim build 0xc3576ebc */

#define XSI_HIDE_SYMBOL_SPEC true
#include "xsi.h"
#include <memory.h>
#ifdef __GNUC__
#include <stdlib.h>
#else
#include <malloc.h>
#define alloca _alloca
#endif
static const char *ng0 = "C:/Users/Nitish Deogam/Desktop/VHDL/and_gate_10/and_gate_10.vhd";
extern char *IEEE_P_2592010699;

unsigned char ieee_p_2592010699_sub_1605435078_503743352(char *, unsigned char , unsigned char );


static void work_a_4205542020_3212880686_p_0(char *t0)
{
    char *t1;
    char *t2;
    int t3;
    int t4;
    char *t5;
    char *t6;
    unsigned char t7;
    char *t8;
    int t9;
    int t10;
    unsigned int t11;
    unsigned int t12;
    unsigned int t13;
    char *t14;
    unsigned char t15;
    unsigned char t16;
    char *t17;
    char *t18;

LAB0:    xsi_set_current_line(43, ng0);
    t1 = (t0 + 1488U);
    t2 = *((char **)t1);
    t1 = (t2 + 0);
    *((unsigned char *)t1) = (unsigned char)3;
    xsi_set_current_line(44, ng0);
    t1 = (t0 + 4567);
    *((int *)t1) = 0;
    t2 = (t0 + 4571);
    *((int *)t2) = 9;
    t3 = 0;
    t4 = 9;

LAB2:    if (t3 <= t4)
        goto LAB3;

LAB5:    xsi_set_current_line(47, ng0);
    t1 = (t0 + 1488U);
    t2 = *((char **)t1);
    t7 = *((unsigned char *)t2);
    t1 = (t0 + 2872);
    t5 = (t1 + 56U);
    t6 = *((char **)t5);
    t8 = (t6 + 56U);
    t14 = *((char **)t8);
    *((unsigned char *)t14) = t7;
    xsi_driver_first_trans_fast_port(t1);
    t1 = (t0 + 2792);
    *((int *)t1) = 1;

LAB1:    return;
LAB3:    xsi_set_current_line(45, ng0);
    t5 = (t0 + 1488U);
    t6 = *((char **)t5);
    t7 = *((unsigned char *)t6);
    t5 = (t0 + 1032U);
    t8 = *((char **)t5);
    t5 = (t0 + 4567);
    t9 = *((int *)t5);
    t10 = (t9 - 9);
    t11 = (t10 * -1);
    xsi_vhdl_check_range_of_index(9, 0, -1, *((int *)t5));
    t12 = (1U * t11);
    t13 = (0 + t12);
    t14 = (t8 + t13);
    t15 = *((unsigned char *)t14);
    t16 = ieee_p_2592010699_sub_1605435078_503743352(IEEE_P_2592010699, t7, t15);
    t17 = (t0 + 1488U);
    t18 = *((char **)t17);
    t17 = (t18 + 0);
    *((unsigned char *)t17) = t16;

LAB4:    t1 = (t0 + 4567);
    t3 = *((int *)t1);
    t2 = (t0 + 4571);
    t4 = *((int *)t2);
    if (t3 == t4)
        goto LAB5;

LAB6:    t9 = (t3 + 1);
    t3 = t9;
    t5 = (t0 + 4567);
    *((int *)t5) = t3;
    goto LAB2;

}


extern void work_a_4205542020_3212880686_init()
{
	static char *pe[] = {(void *)work_a_4205542020_3212880686_p_0};
	xsi_register_didat("work_a_4205542020_3212880686", "isim/and_gate_10_isim_beh.exe.sim/work/a_4205542020_3212880686.didat");
	xsi_register_executes(pe);
}
