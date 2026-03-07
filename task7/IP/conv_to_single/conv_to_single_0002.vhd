-- ------------------------------------------------------------------------- 
-- High Level Design Compiler for Intel(R) FPGAs Version 23.1std (Release Build #991)
-- Quartus Prime development tool and MATLAB/Simulink Interface
-- 
-- Legal Notice: Copyright 2023 Intel Corporation.  All rights reserved.
-- Your use of  Intel Corporation's design tools,  logic functions and other
-- software and  tools, and its AMPP partner logic functions, and any output
-- files any  of the foregoing (including  device programming  or simulation
-- files), and  any associated  documentation  or information  are expressly
-- subject  to the terms and  conditions of the  Intel FPGA Software License
-- Agreement, Intel MegaCore Function License Agreement, or other applicable
-- license agreement,  including,  without limitation,  that your use is for
-- the  sole  purpose of  programming  logic devices  manufactured by  Intel
-- and  sold by Intel  or its authorized  distributors. Please refer  to the
-- applicable agreement for further details.
-- ---------------------------------------------------------------------------

-- VHDL created from conv_to_single_0002
-- VHDL created on Fri Mar  6 22:45:52 2026


library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.NUMERIC_STD.all;
use IEEE.MATH_REAL.all;
use std.TextIO.all;
use work.dspba_library_package.all;

LIBRARY altera_mf;
USE altera_mf.altera_mf_components.all;
LIBRARY altera_lnsim;
USE altera_lnsim.altera_lnsim_components.altera_syncram;
LIBRARY lpm;
USE lpm.lpm_components.all;

entity conv_to_single_0002 is
    port (
        a : in std_logic_vector(22 downto 0);  -- sfix23_en21
        q : out std_logic_vector(31 downto 0);  -- float32_m23
        clk : in std_logic;
        areset : in std_logic
    );
end conv_to_single_0002;

architecture normal of conv_to_single_0002 is

    attribute altera_attribute : string;
    attribute altera_attribute of normal : architecture is "-name AUTO_SHIFT_REGISTER_RECOGNITION OFF; -name PHYSICAL_SYNTHESIS_REGISTER_DUPLICATION ON; -name MESSAGE_DISABLE 10036; -name MESSAGE_DISABLE 10037; -name MESSAGE_DISABLE 14130; -name MESSAGE_DISABLE 14320; -name MESSAGE_DISABLE 15400; -name MESSAGE_DISABLE 14130; -name MESSAGE_DISABLE 10036; -name MESSAGE_DISABLE 12020; -name MESSAGE_DISABLE 12030; -name MESSAGE_DISABLE 12010; -name MESSAGE_DISABLE 12110; -name MESSAGE_DISABLE 14320; -name MESSAGE_DISABLE 13410; -name MESSAGE_DISABLE 113007";
    
    signal GND_q : STD_LOGIC_VECTOR (0 downto 0);
    signal VCC_q : STD_LOGIC_VECTOR (0 downto 0);
    signal signX_uid6_fxpToFPTest_b : STD_LOGIC_VECTOR (0 downto 0);
    signal xXorSign_uid7_fxpToFPTest_b : STD_LOGIC_VECTOR (22 downto 0);
    signal xXorSign_uid7_fxpToFPTest_q : STD_LOGIC_VECTOR (22 downto 0);
    signal yE_uid8_fxpToFPTest_a : STD_LOGIC_VECTOR (23 downto 0);
    signal yE_uid8_fxpToFPTest_b : STD_LOGIC_VECTOR (23 downto 0);
    signal yE_uid8_fxpToFPTest_o : STD_LOGIC_VECTOR (23 downto 0);
    signal yE_uid8_fxpToFPTest_q : STD_LOGIC_VECTOR (23 downto 0);
    signal y_uid9_fxpToFPTest_in : STD_LOGIC_VECTOR (22 downto 0);
    signal y_uid9_fxpToFPTest_b : STD_LOGIC_VECTOR (22 downto 0);
    signal maxCount_uid11_fxpToFPTest_q : STD_LOGIC_VECTOR (4 downto 0);
    signal inIsZero_uid12_fxpToFPTest_q : STD_LOGIC_VECTOR (0 downto 0);
    signal msbIn_uid13_fxpToFPTest_q : STD_LOGIC_VECTOR (7 downto 0);
    signal expPreRnd_uid14_fxpToFPTest_a : STD_LOGIC_VECTOR (8 downto 0);
    signal expPreRnd_uid14_fxpToFPTest_b : STD_LOGIC_VECTOR (8 downto 0);
    signal expPreRnd_uid14_fxpToFPTest_o : STD_LOGIC_VECTOR (8 downto 0);
    signal expPreRnd_uid14_fxpToFPTest_q : STD_LOGIC_VECTOR (8 downto 0);
    signal fracRU_uid16_fxpToFPTest_in : STD_LOGIC_VECTOR (21 downto 0);
    signal fracRU_uid16_fxpToFPTest_b : STD_LOGIC_VECTOR (21 downto 0);
    signal fracRR_uid17_fxpToFPTest_q : STD_LOGIC_VECTOR (22 downto 0);
    signal udf_uid19_fxpToFPTest_a : STD_LOGIC_VECTOR (10 downto 0);
    signal udf_uid19_fxpToFPTest_b : STD_LOGIC_VECTOR (10 downto 0);
    signal udf_uid19_fxpToFPTest_o : STD_LOGIC_VECTOR (10 downto 0);
    signal udf_uid19_fxpToFPTest_n : STD_LOGIC_VECTOR (0 downto 0);
    signal expInf_uid20_fxpToFPTest_q : STD_LOGIC_VECTOR (7 downto 0);
    signal ovf_uid21_fxpToFPTest_a : STD_LOGIC_VECTOR (10 downto 0);
    signal ovf_uid21_fxpToFPTest_b : STD_LOGIC_VECTOR (10 downto 0);
    signal ovf_uid21_fxpToFPTest_o : STD_LOGIC_VECTOR (10 downto 0);
    signal ovf_uid21_fxpToFPTest_n : STD_LOGIC_VECTOR (0 downto 0);
    signal excSelector_uid22_fxpToFPTest_q : STD_LOGIC_VECTOR (0 downto 0);
    signal fracZ_uid23_fxpToFPTest_q : STD_LOGIC_VECTOR (22 downto 0);
    signal fracRPostExc_uid24_fxpToFPTest_s : STD_LOGIC_VECTOR (0 downto 0);
    signal fracRPostExc_uid24_fxpToFPTest_q : STD_LOGIC_VECTOR (22 downto 0);
    signal udfOrInZero_uid25_fxpToFPTest_q : STD_LOGIC_VECTOR (0 downto 0);
    signal excSelector_uid26_fxpToFPTest_q : STD_LOGIC_VECTOR (1 downto 0);
    signal expZ_uid29_fxpToFPTest_q : STD_LOGIC_VECTOR (7 downto 0);
    signal expR_uid30_fxpToFPTest_in : STD_LOGIC_VECTOR (7 downto 0);
    signal expR_uid30_fxpToFPTest_b : STD_LOGIC_VECTOR (7 downto 0);
    signal expRPostExc_uid31_fxpToFPTest_s : STD_LOGIC_VECTOR (1 downto 0);
    signal expRPostExc_uid31_fxpToFPTest_q : STD_LOGIC_VECTOR (7 downto 0);
    signal outRes_uid32_fxpToFPTest_q : STD_LOGIC_VECTOR (31 downto 0);
    signal zs_uid34_lzcShifterZ1_uid10_fxpToFPTest_q : STD_LOGIC_VECTOR (15 downto 0);
    signal vCount_uid36_lzcShifterZ1_uid10_fxpToFPTest_q : STD_LOGIC_VECTOR (0 downto 0);
    signal cStage_uid39_lzcShifterZ1_uid10_fxpToFPTest_q : STD_LOGIC_VECTOR (22 downto 0);
    signal vStagei_uid40_lzcShifterZ1_uid10_fxpToFPTest_s : STD_LOGIC_VECTOR (0 downto 0);
    signal vStagei_uid40_lzcShifterZ1_uid10_fxpToFPTest_q : STD_LOGIC_VECTOR (22 downto 0);
    signal vCount_uid43_lzcShifterZ1_uid10_fxpToFPTest_q : STD_LOGIC_VECTOR (0 downto 0);
    signal cStage_uid46_lzcShifterZ1_uid10_fxpToFPTest_q : STD_LOGIC_VECTOR (22 downto 0);
    signal vStagei_uid47_lzcShifterZ1_uid10_fxpToFPTest_s : STD_LOGIC_VECTOR (0 downto 0);
    signal vStagei_uid47_lzcShifterZ1_uid10_fxpToFPTest_q : STD_LOGIC_VECTOR (22 downto 0);
    signal zs_uid48_lzcShifterZ1_uid10_fxpToFPTest_q : STD_LOGIC_VECTOR (3 downto 0);
    signal vCount_uid50_lzcShifterZ1_uid10_fxpToFPTest_q : STD_LOGIC_VECTOR (0 downto 0);
    signal cStage_uid53_lzcShifterZ1_uid10_fxpToFPTest_q : STD_LOGIC_VECTOR (22 downto 0);
    signal vStagei_uid54_lzcShifterZ1_uid10_fxpToFPTest_s : STD_LOGIC_VECTOR (0 downto 0);
    signal vStagei_uid54_lzcShifterZ1_uid10_fxpToFPTest_q : STD_LOGIC_VECTOR (22 downto 0);
    signal zs_uid55_lzcShifterZ1_uid10_fxpToFPTest_q : STD_LOGIC_VECTOR (1 downto 0);
    signal vCount_uid57_lzcShifterZ1_uid10_fxpToFPTest_q : STD_LOGIC_VECTOR (0 downto 0);
    signal cStage_uid60_lzcShifterZ1_uid10_fxpToFPTest_q : STD_LOGIC_VECTOR (22 downto 0);
    signal vStagei_uid61_lzcShifterZ1_uid10_fxpToFPTest_s : STD_LOGIC_VECTOR (0 downto 0);
    signal vStagei_uid61_lzcShifterZ1_uid10_fxpToFPTest_q : STD_LOGIC_VECTOR (22 downto 0);
    signal vCount_uid64_lzcShifterZ1_uid10_fxpToFPTest_q : STD_LOGIC_VECTOR (0 downto 0);
    signal cStage_uid67_lzcShifterZ1_uid10_fxpToFPTest_q : STD_LOGIC_VECTOR (22 downto 0);
    signal vStagei_uid68_lzcShifterZ1_uid10_fxpToFPTest_s : STD_LOGIC_VECTOR (0 downto 0);
    signal vStagei_uid68_lzcShifterZ1_uid10_fxpToFPTest_q : STD_LOGIC_VECTOR (22 downto 0);
    signal vCount_uid69_lzcShifterZ1_uid10_fxpToFPTest_q : STD_LOGIC_VECTOR (4 downto 0);
    signal vCountBig_uid71_lzcShifterZ1_uid10_fxpToFPTest_a : STD_LOGIC_VECTOR (6 downto 0);
    signal vCountBig_uid71_lzcShifterZ1_uid10_fxpToFPTest_b : STD_LOGIC_VECTOR (6 downto 0);
    signal vCountBig_uid71_lzcShifterZ1_uid10_fxpToFPTest_o : STD_LOGIC_VECTOR (6 downto 0);
    signal vCountBig_uid71_lzcShifterZ1_uid10_fxpToFPTest_c : STD_LOGIC_VECTOR (0 downto 0);
    signal vCountFinal_uid73_lzcShifterZ1_uid10_fxpToFPTest_s : STD_LOGIC_VECTOR (0 downto 0);
    signal vCountFinal_uid73_lzcShifterZ1_uid10_fxpToFPTest_q : STD_LOGIC_VECTOR (4 downto 0);
    signal rVStage_uid35_lzcShifterZ1_uid10_fxpToFPTest_merged_bit_select_b : STD_LOGIC_VECTOR (15 downto 0);
    signal rVStage_uid35_lzcShifterZ1_uid10_fxpToFPTest_merged_bit_select_c : STD_LOGIC_VECTOR (6 downto 0);
    signal rVStage_uid42_lzcShifterZ1_uid10_fxpToFPTest_merged_bit_select_b : STD_LOGIC_VECTOR (7 downto 0);
    signal rVStage_uid42_lzcShifterZ1_uid10_fxpToFPTest_merged_bit_select_c : STD_LOGIC_VECTOR (14 downto 0);
    signal rVStage_uid49_lzcShifterZ1_uid10_fxpToFPTest_merged_bit_select_b : STD_LOGIC_VECTOR (3 downto 0);
    signal rVStage_uid49_lzcShifterZ1_uid10_fxpToFPTest_merged_bit_select_c : STD_LOGIC_VECTOR (18 downto 0);
    signal rVStage_uid56_lzcShifterZ1_uid10_fxpToFPTest_merged_bit_select_b : STD_LOGIC_VECTOR (1 downto 0);
    signal rVStage_uid56_lzcShifterZ1_uid10_fxpToFPTest_merged_bit_select_c : STD_LOGIC_VECTOR (20 downto 0);
    signal rVStage_uid63_lzcShifterZ1_uid10_fxpToFPTest_merged_bit_select_b : STD_LOGIC_VECTOR (0 downto 0);
    signal rVStage_uid63_lzcShifterZ1_uid10_fxpToFPTest_merged_bit_select_c : STD_LOGIC_VECTOR (21 downto 0);
    signal redist0_vCount_uid50_lzcShifterZ1_uid10_fxpToFPTest_q_1_q : STD_LOGIC_VECTOR (0 downto 0);
    signal redist1_vCount_uid43_lzcShifterZ1_uid10_fxpToFPTest_q_1_q : STD_LOGIC_VECTOR (0 downto 0);
    signal redist2_vCount_uid36_lzcShifterZ1_uid10_fxpToFPTest_q_1_q : STD_LOGIC_VECTOR (0 downto 0);
    signal redist3_signX_uid6_fxpToFPTest_b_1_q : STD_LOGIC_VECTOR (0 downto 0);

begin


    -- VCC(CONSTANT,1)
    VCC_q <= "1";

    -- signX_uid6_fxpToFPTest(BITSELECT,5)@0
    signX_uid6_fxpToFPTest_b <= STD_LOGIC_VECTOR(a(22 downto 22));

    -- redist3_signX_uid6_fxpToFPTest_b_1(DELAY,83)
    redist3_signX_uid6_fxpToFPTest_b_1 : dspba_delay
    GENERIC MAP ( width => 1, depth => 1, reset_kind => "ASYNC" )
    PORT MAP ( xin => signX_uid6_fxpToFPTest_b, xout => redist3_signX_uid6_fxpToFPTest_b_1_q, clk => clk, aclr => areset );

    -- expInf_uid20_fxpToFPTest(CONSTANT,19)
    expInf_uid20_fxpToFPTest_q <= "11111111";

    -- expZ_uid29_fxpToFPTest(CONSTANT,28)
    expZ_uid29_fxpToFPTest_q <= "00000000";

    -- maxCount_uid11_fxpToFPTest(CONSTANT,10)
    maxCount_uid11_fxpToFPTest_q <= "10111";

    -- zs_uid34_lzcShifterZ1_uid10_fxpToFPTest(CONSTANT,33)
    zs_uid34_lzcShifterZ1_uid10_fxpToFPTest_q <= "0000000000000000";

    -- xXorSign_uid7_fxpToFPTest(LOGICAL,6)@0
    xXorSign_uid7_fxpToFPTest_b <= STD_LOGIC_VECTOR(STD_LOGIC_VECTOR((22 downto 1 => signX_uid6_fxpToFPTest_b(0)) & signX_uid6_fxpToFPTest_b));
    xXorSign_uid7_fxpToFPTest_q <= a xor xXorSign_uid7_fxpToFPTest_b;

    -- yE_uid8_fxpToFPTest(ADD,7)@0
    yE_uid8_fxpToFPTest_a <= STD_LOGIC_VECTOR("0" & xXorSign_uid7_fxpToFPTest_q);
    yE_uid8_fxpToFPTest_b <= STD_LOGIC_VECTOR("00000000000000000000000" & signX_uid6_fxpToFPTest_b);
    yE_uid8_fxpToFPTest_o <= STD_LOGIC_VECTOR(UNSIGNED(yE_uid8_fxpToFPTest_a) + UNSIGNED(yE_uid8_fxpToFPTest_b));
    yE_uid8_fxpToFPTest_q <= yE_uid8_fxpToFPTest_o(23 downto 0);

    -- y_uid9_fxpToFPTest(BITSELECT,8)@0
    y_uid9_fxpToFPTest_in <= STD_LOGIC_VECTOR(yE_uid8_fxpToFPTest_q(22 downto 0));
    y_uid9_fxpToFPTest_b <= STD_LOGIC_VECTOR(y_uid9_fxpToFPTest_in(22 downto 0));

    -- rVStage_uid35_lzcShifterZ1_uid10_fxpToFPTest_merged_bit_select(BITSELECT,75)@0
    rVStage_uid35_lzcShifterZ1_uid10_fxpToFPTest_merged_bit_select_b <= y_uid9_fxpToFPTest_b(22 downto 7);
    rVStage_uid35_lzcShifterZ1_uid10_fxpToFPTest_merged_bit_select_c <= y_uid9_fxpToFPTest_b(6 downto 0);

    -- vCount_uid36_lzcShifterZ1_uid10_fxpToFPTest(LOGICAL,35)@0
    vCount_uid36_lzcShifterZ1_uid10_fxpToFPTest_q <= "1" WHEN rVStage_uid35_lzcShifterZ1_uid10_fxpToFPTest_merged_bit_select_b = zs_uid34_lzcShifterZ1_uid10_fxpToFPTest_q ELSE "0";

    -- redist2_vCount_uid36_lzcShifterZ1_uid10_fxpToFPTest_q_1(DELAY,82)
    redist2_vCount_uid36_lzcShifterZ1_uid10_fxpToFPTest_q_1 : dspba_delay
    GENERIC MAP ( width => 1, depth => 1, reset_kind => "ASYNC" )
    PORT MAP ( xin => vCount_uid36_lzcShifterZ1_uid10_fxpToFPTest_q, xout => redist2_vCount_uid36_lzcShifterZ1_uid10_fxpToFPTest_q_1_q, clk => clk, aclr => areset );

    -- cStage_uid39_lzcShifterZ1_uid10_fxpToFPTest(BITJOIN,38)@0
    cStage_uid39_lzcShifterZ1_uid10_fxpToFPTest_q <= rVStage_uid35_lzcShifterZ1_uid10_fxpToFPTest_merged_bit_select_c & zs_uid34_lzcShifterZ1_uid10_fxpToFPTest_q;

    -- vStagei_uid40_lzcShifterZ1_uid10_fxpToFPTest(MUX,39)@0
    vStagei_uid40_lzcShifterZ1_uid10_fxpToFPTest_s <= vCount_uid36_lzcShifterZ1_uid10_fxpToFPTest_q;
    vStagei_uid40_lzcShifterZ1_uid10_fxpToFPTest_combproc: PROCESS (vStagei_uid40_lzcShifterZ1_uid10_fxpToFPTest_s, y_uid9_fxpToFPTest_b, cStage_uid39_lzcShifterZ1_uid10_fxpToFPTest_q)
    BEGIN
        CASE (vStagei_uid40_lzcShifterZ1_uid10_fxpToFPTest_s) IS
            WHEN "0" => vStagei_uid40_lzcShifterZ1_uid10_fxpToFPTest_q <= y_uid9_fxpToFPTest_b;
            WHEN "1" => vStagei_uid40_lzcShifterZ1_uid10_fxpToFPTest_q <= cStage_uid39_lzcShifterZ1_uid10_fxpToFPTest_q;
            WHEN OTHERS => vStagei_uid40_lzcShifterZ1_uid10_fxpToFPTest_q <= (others => '0');
        END CASE;
    END PROCESS;

    -- rVStage_uid42_lzcShifterZ1_uid10_fxpToFPTest_merged_bit_select(BITSELECT,76)@0
    rVStage_uid42_lzcShifterZ1_uid10_fxpToFPTest_merged_bit_select_b <= vStagei_uid40_lzcShifterZ1_uid10_fxpToFPTest_q(22 downto 15);
    rVStage_uid42_lzcShifterZ1_uid10_fxpToFPTest_merged_bit_select_c <= vStagei_uid40_lzcShifterZ1_uid10_fxpToFPTest_q(14 downto 0);

    -- vCount_uid43_lzcShifterZ1_uid10_fxpToFPTest(LOGICAL,42)@0
    vCount_uid43_lzcShifterZ1_uid10_fxpToFPTest_q <= "1" WHEN rVStage_uid42_lzcShifterZ1_uid10_fxpToFPTest_merged_bit_select_b = expZ_uid29_fxpToFPTest_q ELSE "0";

    -- redist1_vCount_uid43_lzcShifterZ1_uid10_fxpToFPTest_q_1(DELAY,81)
    redist1_vCount_uid43_lzcShifterZ1_uid10_fxpToFPTest_q_1 : dspba_delay
    GENERIC MAP ( width => 1, depth => 1, reset_kind => "ASYNC" )
    PORT MAP ( xin => vCount_uid43_lzcShifterZ1_uid10_fxpToFPTest_q, xout => redist1_vCount_uid43_lzcShifterZ1_uid10_fxpToFPTest_q_1_q, clk => clk, aclr => areset );

    -- zs_uid48_lzcShifterZ1_uid10_fxpToFPTest(CONSTANT,47)
    zs_uid48_lzcShifterZ1_uid10_fxpToFPTest_q <= "0000";

    -- cStage_uid46_lzcShifterZ1_uid10_fxpToFPTest(BITJOIN,45)@0
    cStage_uid46_lzcShifterZ1_uid10_fxpToFPTest_q <= rVStage_uid42_lzcShifterZ1_uid10_fxpToFPTest_merged_bit_select_c & expZ_uid29_fxpToFPTest_q;

    -- vStagei_uid47_lzcShifterZ1_uid10_fxpToFPTest(MUX,46)@0
    vStagei_uid47_lzcShifterZ1_uid10_fxpToFPTest_s <= vCount_uid43_lzcShifterZ1_uid10_fxpToFPTest_q;
    vStagei_uid47_lzcShifterZ1_uid10_fxpToFPTest_combproc: PROCESS (vStagei_uid47_lzcShifterZ1_uid10_fxpToFPTest_s, vStagei_uid40_lzcShifterZ1_uid10_fxpToFPTest_q, cStage_uid46_lzcShifterZ1_uid10_fxpToFPTest_q)
    BEGIN
        CASE (vStagei_uid47_lzcShifterZ1_uid10_fxpToFPTest_s) IS
            WHEN "0" => vStagei_uid47_lzcShifterZ1_uid10_fxpToFPTest_q <= vStagei_uid40_lzcShifterZ1_uid10_fxpToFPTest_q;
            WHEN "1" => vStagei_uid47_lzcShifterZ1_uid10_fxpToFPTest_q <= cStage_uid46_lzcShifterZ1_uid10_fxpToFPTest_q;
            WHEN OTHERS => vStagei_uid47_lzcShifterZ1_uid10_fxpToFPTest_q <= (others => '0');
        END CASE;
    END PROCESS;

    -- rVStage_uid49_lzcShifterZ1_uid10_fxpToFPTest_merged_bit_select(BITSELECT,77)@0
    rVStage_uid49_lzcShifterZ1_uid10_fxpToFPTest_merged_bit_select_b <= vStagei_uid47_lzcShifterZ1_uid10_fxpToFPTest_q(22 downto 19);
    rVStage_uid49_lzcShifterZ1_uid10_fxpToFPTest_merged_bit_select_c <= vStagei_uid47_lzcShifterZ1_uid10_fxpToFPTest_q(18 downto 0);

    -- vCount_uid50_lzcShifterZ1_uid10_fxpToFPTest(LOGICAL,49)@0
    vCount_uid50_lzcShifterZ1_uid10_fxpToFPTest_q <= "1" WHEN rVStage_uid49_lzcShifterZ1_uid10_fxpToFPTest_merged_bit_select_b = zs_uid48_lzcShifterZ1_uid10_fxpToFPTest_q ELSE "0";

    -- redist0_vCount_uid50_lzcShifterZ1_uid10_fxpToFPTest_q_1(DELAY,80)
    redist0_vCount_uid50_lzcShifterZ1_uid10_fxpToFPTest_q_1 : dspba_delay
    GENERIC MAP ( width => 1, depth => 1, reset_kind => "ASYNC" )
    PORT MAP ( xin => vCount_uid50_lzcShifterZ1_uid10_fxpToFPTest_q, xout => redist0_vCount_uid50_lzcShifterZ1_uid10_fxpToFPTest_q_1_q, clk => clk, aclr => areset );

    -- zs_uid55_lzcShifterZ1_uid10_fxpToFPTest(CONSTANT,54)
    zs_uid55_lzcShifterZ1_uid10_fxpToFPTest_q <= "00";

    -- cStage_uid53_lzcShifterZ1_uid10_fxpToFPTest(BITJOIN,52)@0
    cStage_uid53_lzcShifterZ1_uid10_fxpToFPTest_q <= rVStage_uid49_lzcShifterZ1_uid10_fxpToFPTest_merged_bit_select_c & zs_uid48_lzcShifterZ1_uid10_fxpToFPTest_q;

    -- vStagei_uid54_lzcShifterZ1_uid10_fxpToFPTest(MUX,53)@0 + 1
    vStagei_uid54_lzcShifterZ1_uid10_fxpToFPTest_s <= vCount_uid50_lzcShifterZ1_uid10_fxpToFPTest_q;
    vStagei_uid54_lzcShifterZ1_uid10_fxpToFPTest_clkproc: PROCESS (clk, areset)
    BEGIN
        IF (areset = '1') THEN
            vStagei_uid54_lzcShifterZ1_uid10_fxpToFPTest_q <= (others => '0');
        ELSIF (clk'EVENT AND clk = '1') THEN
            CASE (vStagei_uid54_lzcShifterZ1_uid10_fxpToFPTest_s) IS
                WHEN "0" => vStagei_uid54_lzcShifterZ1_uid10_fxpToFPTest_q <= vStagei_uid47_lzcShifterZ1_uid10_fxpToFPTest_q;
                WHEN "1" => vStagei_uid54_lzcShifterZ1_uid10_fxpToFPTest_q <= cStage_uid53_lzcShifterZ1_uid10_fxpToFPTest_q;
                WHEN OTHERS => vStagei_uid54_lzcShifterZ1_uid10_fxpToFPTest_q <= (others => '0');
            END CASE;
        END IF;
    END PROCESS;

    -- rVStage_uid56_lzcShifterZ1_uid10_fxpToFPTest_merged_bit_select(BITSELECT,78)@1
    rVStage_uid56_lzcShifterZ1_uid10_fxpToFPTest_merged_bit_select_b <= vStagei_uid54_lzcShifterZ1_uid10_fxpToFPTest_q(22 downto 21);
    rVStage_uid56_lzcShifterZ1_uid10_fxpToFPTest_merged_bit_select_c <= vStagei_uid54_lzcShifterZ1_uid10_fxpToFPTest_q(20 downto 0);

    -- vCount_uid57_lzcShifterZ1_uid10_fxpToFPTest(LOGICAL,56)@1
    vCount_uid57_lzcShifterZ1_uid10_fxpToFPTest_q <= "1" WHEN rVStage_uid56_lzcShifterZ1_uid10_fxpToFPTest_merged_bit_select_b = zs_uid55_lzcShifterZ1_uid10_fxpToFPTest_q ELSE "0";

    -- GND(CONSTANT,0)
    GND_q <= "0";

    -- cStage_uid60_lzcShifterZ1_uid10_fxpToFPTest(BITJOIN,59)@1
    cStage_uid60_lzcShifterZ1_uid10_fxpToFPTest_q <= rVStage_uid56_lzcShifterZ1_uid10_fxpToFPTest_merged_bit_select_c & zs_uid55_lzcShifterZ1_uid10_fxpToFPTest_q;

    -- vStagei_uid61_lzcShifterZ1_uid10_fxpToFPTest(MUX,60)@1
    vStagei_uid61_lzcShifterZ1_uid10_fxpToFPTest_s <= vCount_uid57_lzcShifterZ1_uid10_fxpToFPTest_q;
    vStagei_uid61_lzcShifterZ1_uid10_fxpToFPTest_combproc: PROCESS (vStagei_uid61_lzcShifterZ1_uid10_fxpToFPTest_s, vStagei_uid54_lzcShifterZ1_uid10_fxpToFPTest_q, cStage_uid60_lzcShifterZ1_uid10_fxpToFPTest_q)
    BEGIN
        CASE (vStagei_uid61_lzcShifterZ1_uid10_fxpToFPTest_s) IS
            WHEN "0" => vStagei_uid61_lzcShifterZ1_uid10_fxpToFPTest_q <= vStagei_uid54_lzcShifterZ1_uid10_fxpToFPTest_q;
            WHEN "1" => vStagei_uid61_lzcShifterZ1_uid10_fxpToFPTest_q <= cStage_uid60_lzcShifterZ1_uid10_fxpToFPTest_q;
            WHEN OTHERS => vStagei_uid61_lzcShifterZ1_uid10_fxpToFPTest_q <= (others => '0');
        END CASE;
    END PROCESS;

    -- rVStage_uid63_lzcShifterZ1_uid10_fxpToFPTest_merged_bit_select(BITSELECT,79)@1
    rVStage_uid63_lzcShifterZ1_uid10_fxpToFPTest_merged_bit_select_b <= vStagei_uid61_lzcShifterZ1_uid10_fxpToFPTest_q(22 downto 22);
    rVStage_uid63_lzcShifterZ1_uid10_fxpToFPTest_merged_bit_select_c <= vStagei_uid61_lzcShifterZ1_uid10_fxpToFPTest_q(21 downto 0);

    -- vCount_uid64_lzcShifterZ1_uid10_fxpToFPTest(LOGICAL,63)@1
    vCount_uid64_lzcShifterZ1_uid10_fxpToFPTest_q <= "1" WHEN rVStage_uid63_lzcShifterZ1_uid10_fxpToFPTest_merged_bit_select_b = GND_q ELSE "0";

    -- vCount_uid69_lzcShifterZ1_uid10_fxpToFPTest(BITJOIN,68)@1
    vCount_uid69_lzcShifterZ1_uid10_fxpToFPTest_q <= redist2_vCount_uid36_lzcShifterZ1_uid10_fxpToFPTest_q_1_q & redist1_vCount_uid43_lzcShifterZ1_uid10_fxpToFPTest_q_1_q & redist0_vCount_uid50_lzcShifterZ1_uid10_fxpToFPTest_q_1_q & vCount_uid57_lzcShifterZ1_uid10_fxpToFPTest_q & vCount_uid64_lzcShifterZ1_uid10_fxpToFPTest_q;

    -- vCountBig_uid71_lzcShifterZ1_uid10_fxpToFPTest(COMPARE,70)@1
    vCountBig_uid71_lzcShifterZ1_uid10_fxpToFPTest_a <= STD_LOGIC_VECTOR("00" & maxCount_uid11_fxpToFPTest_q);
    vCountBig_uid71_lzcShifterZ1_uid10_fxpToFPTest_b <= STD_LOGIC_VECTOR("00" & vCount_uid69_lzcShifterZ1_uid10_fxpToFPTest_q);
    vCountBig_uid71_lzcShifterZ1_uid10_fxpToFPTest_o <= STD_LOGIC_VECTOR(UNSIGNED(vCountBig_uid71_lzcShifterZ1_uid10_fxpToFPTest_a) - UNSIGNED(vCountBig_uid71_lzcShifterZ1_uid10_fxpToFPTest_b));
    vCountBig_uid71_lzcShifterZ1_uid10_fxpToFPTest_c(0) <= vCountBig_uid71_lzcShifterZ1_uid10_fxpToFPTest_o(6);

    -- vCountFinal_uid73_lzcShifterZ1_uid10_fxpToFPTest(MUX,72)@1
    vCountFinal_uid73_lzcShifterZ1_uid10_fxpToFPTest_s <= vCountBig_uid71_lzcShifterZ1_uid10_fxpToFPTest_c;
    vCountFinal_uid73_lzcShifterZ1_uid10_fxpToFPTest_combproc: PROCESS (vCountFinal_uid73_lzcShifterZ1_uid10_fxpToFPTest_s, vCount_uid69_lzcShifterZ1_uid10_fxpToFPTest_q, maxCount_uid11_fxpToFPTest_q)
    BEGIN
        CASE (vCountFinal_uid73_lzcShifterZ1_uid10_fxpToFPTest_s) IS
            WHEN "0" => vCountFinal_uid73_lzcShifterZ1_uid10_fxpToFPTest_q <= vCount_uid69_lzcShifterZ1_uid10_fxpToFPTest_q;
            WHEN "1" => vCountFinal_uid73_lzcShifterZ1_uid10_fxpToFPTest_q <= maxCount_uid11_fxpToFPTest_q;
            WHEN OTHERS => vCountFinal_uid73_lzcShifterZ1_uid10_fxpToFPTest_q <= (others => '0');
        END CASE;
    END PROCESS;

    -- msbIn_uid13_fxpToFPTest(CONSTANT,12)
    msbIn_uid13_fxpToFPTest_q <= "10000000";

    -- expPreRnd_uid14_fxpToFPTest(SUB,13)@1
    expPreRnd_uid14_fxpToFPTest_a <= STD_LOGIC_VECTOR("0" & msbIn_uid13_fxpToFPTest_q);
    expPreRnd_uid14_fxpToFPTest_b <= STD_LOGIC_VECTOR("0000" & vCountFinal_uid73_lzcShifterZ1_uid10_fxpToFPTest_q);
    expPreRnd_uid14_fxpToFPTest_o <= STD_LOGIC_VECTOR(UNSIGNED(expPreRnd_uid14_fxpToFPTest_a) - UNSIGNED(expPreRnd_uid14_fxpToFPTest_b));
    expPreRnd_uid14_fxpToFPTest_q <= expPreRnd_uid14_fxpToFPTest_o(8 downto 0);

    -- expR_uid30_fxpToFPTest(BITSELECT,29)@1
    expR_uid30_fxpToFPTest_in <= expPreRnd_uid14_fxpToFPTest_q(7 downto 0);
    expR_uid30_fxpToFPTest_b <= expR_uid30_fxpToFPTest_in(7 downto 0);

    -- ovf_uid21_fxpToFPTest(COMPARE,20)@1
    ovf_uid21_fxpToFPTest_a <= STD_LOGIC_VECTOR(STD_LOGIC_VECTOR((10 downto 9 => expPreRnd_uid14_fxpToFPTest_q(8)) & expPreRnd_uid14_fxpToFPTest_q));
    ovf_uid21_fxpToFPTest_b <= STD_LOGIC_VECTOR(STD_LOGIC_VECTOR("000" & expInf_uid20_fxpToFPTest_q));
    ovf_uid21_fxpToFPTest_o <= STD_LOGIC_VECTOR(SIGNED(ovf_uid21_fxpToFPTest_a) - SIGNED(ovf_uid21_fxpToFPTest_b));
    ovf_uid21_fxpToFPTest_n(0) <= not (ovf_uid21_fxpToFPTest_o(10));

    -- inIsZero_uid12_fxpToFPTest(LOGICAL,11)@1
    inIsZero_uid12_fxpToFPTest_q <= "1" WHEN vCountFinal_uid73_lzcShifterZ1_uid10_fxpToFPTest_q = maxCount_uid11_fxpToFPTest_q ELSE "0";

    -- udf_uid19_fxpToFPTest(COMPARE,18)@1
    udf_uid19_fxpToFPTest_a <= STD_LOGIC_VECTOR(STD_LOGIC_VECTOR("0000000000" & GND_q));
    udf_uid19_fxpToFPTest_b <= STD_LOGIC_VECTOR(STD_LOGIC_VECTOR((10 downto 9 => expPreRnd_uid14_fxpToFPTest_q(8)) & expPreRnd_uid14_fxpToFPTest_q));
    udf_uid19_fxpToFPTest_o <= STD_LOGIC_VECTOR(SIGNED(udf_uid19_fxpToFPTest_a) - SIGNED(udf_uid19_fxpToFPTest_b));
    udf_uid19_fxpToFPTest_n(0) <= not (udf_uid19_fxpToFPTest_o(10));

    -- udfOrInZero_uid25_fxpToFPTest(LOGICAL,24)@1
    udfOrInZero_uid25_fxpToFPTest_q <= udf_uid19_fxpToFPTest_n or inIsZero_uid12_fxpToFPTest_q;

    -- excSelector_uid26_fxpToFPTest(BITJOIN,25)@1
    excSelector_uid26_fxpToFPTest_q <= ovf_uid21_fxpToFPTest_n & udfOrInZero_uid25_fxpToFPTest_q;

    -- expRPostExc_uid31_fxpToFPTest(MUX,30)@1
    expRPostExc_uid31_fxpToFPTest_s <= excSelector_uid26_fxpToFPTest_q;
    expRPostExc_uid31_fxpToFPTest_combproc: PROCESS (expRPostExc_uid31_fxpToFPTest_s, expR_uid30_fxpToFPTest_b, expZ_uid29_fxpToFPTest_q, expInf_uid20_fxpToFPTest_q)
    BEGIN
        CASE (expRPostExc_uid31_fxpToFPTest_s) IS
            WHEN "00" => expRPostExc_uid31_fxpToFPTest_q <= expR_uid30_fxpToFPTest_b;
            WHEN "01" => expRPostExc_uid31_fxpToFPTest_q <= expZ_uid29_fxpToFPTest_q;
            WHEN "10" => expRPostExc_uid31_fxpToFPTest_q <= expInf_uid20_fxpToFPTest_q;
            WHEN "11" => expRPostExc_uid31_fxpToFPTest_q <= expInf_uid20_fxpToFPTest_q;
            WHEN OTHERS => expRPostExc_uid31_fxpToFPTest_q <= (others => '0');
        END CASE;
    END PROCESS;

    -- fracZ_uid23_fxpToFPTest(CONSTANT,22)
    fracZ_uid23_fxpToFPTest_q <= "00000000000000000000000";

    -- cStage_uid67_lzcShifterZ1_uid10_fxpToFPTest(BITJOIN,66)@1
    cStage_uid67_lzcShifterZ1_uid10_fxpToFPTest_q <= rVStage_uid63_lzcShifterZ1_uid10_fxpToFPTest_merged_bit_select_c & GND_q;

    -- vStagei_uid68_lzcShifterZ1_uid10_fxpToFPTest(MUX,67)@1
    vStagei_uid68_lzcShifterZ1_uid10_fxpToFPTest_s <= vCount_uid64_lzcShifterZ1_uid10_fxpToFPTest_q;
    vStagei_uid68_lzcShifterZ1_uid10_fxpToFPTest_combproc: PROCESS (vStagei_uid68_lzcShifterZ1_uid10_fxpToFPTest_s, vStagei_uid61_lzcShifterZ1_uid10_fxpToFPTest_q, cStage_uid67_lzcShifterZ1_uid10_fxpToFPTest_q)
    BEGIN
        CASE (vStagei_uid68_lzcShifterZ1_uid10_fxpToFPTest_s) IS
            WHEN "0" => vStagei_uid68_lzcShifterZ1_uid10_fxpToFPTest_q <= vStagei_uid61_lzcShifterZ1_uid10_fxpToFPTest_q;
            WHEN "1" => vStagei_uid68_lzcShifterZ1_uid10_fxpToFPTest_q <= cStage_uid67_lzcShifterZ1_uid10_fxpToFPTest_q;
            WHEN OTHERS => vStagei_uid68_lzcShifterZ1_uid10_fxpToFPTest_q <= (others => '0');
        END CASE;
    END PROCESS;

    -- fracRU_uid16_fxpToFPTest(BITSELECT,15)@1
    fracRU_uid16_fxpToFPTest_in <= vStagei_uid68_lzcShifterZ1_uid10_fxpToFPTest_q(21 downto 0);
    fracRU_uid16_fxpToFPTest_b <= fracRU_uid16_fxpToFPTest_in(21 downto 0);

    -- fracRR_uid17_fxpToFPTest(BITJOIN,16)@1
    fracRR_uid17_fxpToFPTest_q <= fracRU_uid16_fxpToFPTest_b & GND_q;

    -- excSelector_uid22_fxpToFPTest(LOGICAL,21)@1
    excSelector_uid22_fxpToFPTest_q <= inIsZero_uid12_fxpToFPTest_q or ovf_uid21_fxpToFPTest_n or udf_uid19_fxpToFPTest_n;

    -- fracRPostExc_uid24_fxpToFPTest(MUX,23)@1
    fracRPostExc_uid24_fxpToFPTest_s <= excSelector_uid22_fxpToFPTest_q;
    fracRPostExc_uid24_fxpToFPTest_combproc: PROCESS (fracRPostExc_uid24_fxpToFPTest_s, fracRR_uid17_fxpToFPTest_q, fracZ_uid23_fxpToFPTest_q)
    BEGIN
        CASE (fracRPostExc_uid24_fxpToFPTest_s) IS
            WHEN "0" => fracRPostExc_uid24_fxpToFPTest_q <= fracRR_uid17_fxpToFPTest_q;
            WHEN "1" => fracRPostExc_uid24_fxpToFPTest_q <= fracZ_uid23_fxpToFPTest_q;
            WHEN OTHERS => fracRPostExc_uid24_fxpToFPTest_q <= (others => '0');
        END CASE;
    END PROCESS;

    -- outRes_uid32_fxpToFPTest(BITJOIN,31)@1
    outRes_uid32_fxpToFPTest_q <= redist3_signX_uid6_fxpToFPTest_b_1_q & expRPostExc_uid31_fxpToFPTest_q & fracRPostExc_uid24_fxpToFPTest_q;

    -- xOut(GPOUT,4)@1
    q <= outRes_uid32_fxpToFPTest_q;

END normal;
