<?xml version="1.0" encoding="UTF-8"?>
<drawing version="7">
    <attr value="spartan3adsp" name="DeviceFamilyName">
        <trait delete="all:0" />
        <trait editname="all:0" />
        <trait edittrait="all:0" />
    </attr>
    <netlist>
        <signal name="Reset" />
        <signal name="XLXN_13(15:0)" />
        <signal name="XLXN_14(7:0)" />
        <signal name="XLXN_23" />
        <signal name="DATA_TO_CPU(7:0)" />
        <signal name="XLXN_28" />
        <signal name="XLXN_29" />
        <signal name="XLXN_30" />
        <signal name="XLXN_31" />
        <signal name="XLXN_32(15:0)" />
        <signal name="XLXN_33(7:0)" />
        <signal name="XLXN_34(15:0)" />
        <signal name="XLXN_35(7:0)" />
        <signal name="XLXN_36" />
        <signal name="XLXN_37" />
        <signal name="XLXN_41" />
        <signal name="XLXN_42(7:0)" />
        <signal name="XLXN_43(15:0)" />
        <signal name="XLXN_44(7:0)" />
        <signal name="XLXN_45(7:0)" />
        <signal name="XLXN_47" />
        <signal name="CLOCK_input" />
        <signal name="XLXN_50" />
        <signal name="XLXN_52" />
        <signal name="XLXN_57" />
        <signal name="XLXN_58" />
        <signal name="XLXN_59" />
        <signal name="XLXN_60" />
        <signal name="XLXN_61" />
        <port polarity="Input" name="Reset" />
        <port polarity="Output" name="DATA_TO_CPU(7:0)" />
        <port polarity="Input" name="CLOCK_input" />
        <blockdef name="CPU_gen">
            <timestamp>2020-10-8T0:5:32</timestamp>
            <rect width="256" x="64" y="-256" height="256" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <line x2="0" y1="-128" y2="-128" x1="64" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="384" y1="-224" y2="-224" x1="320" />
            <line x2="384" y1="-160" y2="-160" x1="320" />
            <rect width="64" x="320" y="-108" height="24" />
            <line x2="384" y1="-96" y2="-96" x1="320" />
            <rect width="64" x="320" y="-44" height="24" />
            <line x2="384" y1="-32" y2="-32" x1="320" />
        </blockdef>
        <blockdef name="FSM">
            <timestamp>2020-10-26T18:12:16</timestamp>
            <line x2="608" y1="160" y2="160" x1="544" />
            <rect width="64" x="544" y="212" height="24" />
            <line x2="608" y1="224" y2="224" x1="544" />
            <rect width="64" x="0" y="20" height="24" />
            <line x2="0" y1="32" y2="32" x1="64" />
            <rect width="64" x="0" y="84" height="24" />
            <line x2="0" y1="96" y2="96" x1="64" />
            <line x2="0" y1="-416" y2="-416" x1="64" />
            <rect width="64" x="0" y="-236" height="24" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <rect width="64" x="544" y="-92" height="24" />
            <line x2="608" y1="-80" y2="-80" x1="544" />
            <line x2="0" y1="-304" y2="-304" x1="64" />
            <line x2="0" y1="-352" y2="-352" x1="64" />
            <line x2="608" y1="-272" y2="-272" x1="544" />
            <rect width="64" x="544" y="-204" height="24" />
            <line x2="608" y1="-192" y2="-192" x1="544" />
            <rect width="480" x="64" y="-448" height="896" />
            <line x2="608" y1="-368" y2="-368" x1="544" />
        </blockdef>
        <blockdef name="SDRAM_controller">
            <timestamp>2020-10-25T1:54:34</timestamp>
            <rect width="352" x="64" y="-320" height="320" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="416" y="-300" height="24" />
            <line x2="480" y1="-288" y2="-288" x1="416" />
            <line x2="0" y1="-288" y2="-288" x1="64" />
            <line x2="0" y1="-176" y2="-176" x1="64" />
            <line x2="0" y1="-240" y2="-240" x1="64" />
        </blockdef>
        <block symbolname="CPU_gen" name="XLXI_3">
            <blockpin signalname="CLOCK_input" name="clk" />
            <blockpin signalname="Reset" name="rst" />
            <blockpin signalname="XLXN_60" name="trig" />
            <blockpin signalname="XLXN_36" name="wr_rd" />
            <blockpin signalname="XLXN_37" name="cs" />
            <blockpin signalname="XLXN_13(15:0)" name="Address(15:0)" />
            <blockpin signalname="XLXN_14(7:0)" name="DOut(7:0)" />
        </block>
        <block symbolname="SDRAM_controller" name="XLXI_8">
            <blockpin signalname="XLXN_43(15:0)" name="Adr_DRAM(15:0)" />
            <blockpin signalname="XLXN_42(7:0)" name="Data_IN(7:0)" />
            <blockpin signalname="XLXN_45(7:0)" name="Data_OUT(7:0)" />
            <blockpin signalname="CLOCK_input" name="CLOCK" />
            <blockpin signalname="XLXN_41" name="WEN_DRAM" />
            <blockpin signalname="XLXN_61" name="MSTRB" />
        </block>
        <block symbolname="FSM" name="XLXI_9">
            <blockpin signalname="CLOCK_input" name="CLOCK" />
            <blockpin signalname="XLXN_37" name="CS" />
            <blockpin signalname="XLXN_36" name="WEN" />
            <blockpin signalname="XLXN_13(15:0)" name="input_adr(15:0)" />
            <blockpin signalname="XLXN_45(7:0)" name="data_IN_SDRAM(7:0)" />
            <blockpin signalname="XLXN_14(7:0)" name="CPU_data_IN(7:0)" />
            <blockpin signalname="XLXN_41" name="WEN_SDRAM" />
            <blockpin signalname="XLXN_60" name="ready" />
            <blockpin signalname="XLXN_42(7:0)" name="data_OUT_SDRAM(7:0)" />
            <blockpin signalname="DATA_TO_CPU(7:0)" name="CPU_data_OUT(7:0)" />
            <blockpin signalname="XLXN_43(15:0)" name="adr_SDRAM(15:0)" />
            <blockpin signalname="XLXN_61" name="memory_strobe" />
        </block>
    </netlist>
    <sheet sheetnum="1" width="3520" height="2720">
        <instance x="592" y="1056" name="XLXI_3" orien="R0">
        </instance>
        <branch name="Reset">
            <wire x2="592" y1="928" y2="928" x1="560" />
        </branch>
        <iomarker fontsize="28" x="560" y="928" name="Reset" orien="R180" />
        <branch name="XLXN_13(15:0)">
            <wire x2="1040" y1="960" y2="960" x1="976" />
            <wire x2="1040" y1="960" y2="992" x1="1040" />
            <wire x2="1296" y1="992" y2="992" x1="1040" />
        </branch>
        <branch name="XLXN_14(7:0)">
            <wire x2="992" y1="1024" y2="1024" x1="976" />
            <wire x2="992" y1="1024" y2="1248" x1="992" />
            <wire x2="1296" y1="1248" y2="1248" x1="992" />
        </branch>
        <branch name="DATA_TO_CPU(7:0)">
            <wire x2="1952" y1="1440" y2="1440" x1="1904" />
        </branch>
        <instance x="1296" y="1216" name="XLXI_9" orien="R0">
        </instance>
        <branch name="XLXN_36">
            <wire x2="1136" y1="832" y2="832" x1="976" />
            <wire x2="1136" y1="832" y2="864" x1="1136" />
            <wire x2="1296" y1="864" y2="864" x1="1136" />
        </branch>
        <branch name="XLXN_37">
            <wire x2="1104" y1="896" y2="896" x1="976" />
            <wire x2="1104" y1="896" y2="912" x1="1104" />
            <wire x2="1296" y1="912" y2="912" x1="1104" />
        </branch>
        <branch name="XLXN_41">
            <wire x2="2000" y1="944" y2="944" x1="1904" />
            <wire x2="2000" y1="944" y2="960" x1="2000" />
            <wire x2="2080" y1="960" y2="960" x1="2000" />
            <wire x2="2096" y1="960" y2="960" x1="2080" />
        </branch>
        <iomarker fontsize="28" x="1952" y="1440" name="DATA_TO_CPU(7:0)" orien="R0" />
        <branch name="XLXN_43(15:0)">
            <wire x2="2000" y1="1024" y2="1024" x1="1904" />
            <wire x2="2000" y1="1024" y2="1040" x1="2000" />
            <wire x2="2080" y1="1040" y2="1040" x1="2000" />
            <wire x2="2096" y1="1040" y2="1040" x1="2080" />
        </branch>
        <branch name="XLXN_45(7:0)">
            <wire x2="1040" y1="1312" y2="1760" x1="1040" />
            <wire x2="2640" y1="1760" y2="1760" x1="1040" />
            <wire x2="1296" y1="1312" y2="1312" x1="1040" />
            <wire x2="2592" y1="848" y2="848" x1="2576" />
            <wire x2="2640" y1="848" y2="848" x1="2592" />
            <wire x2="2640" y1="848" y2="1760" x1="2640" />
        </branch>
        <branch name="XLXN_42(7:0)">
            <wire x2="2000" y1="1136" y2="1136" x1="1904" />
            <wire x2="2000" y1="1104" y2="1136" x1="2000" />
            <wire x2="2080" y1="1104" y2="1104" x1="2000" />
            <wire x2="2096" y1="1104" y2="1104" x1="2080" />
        </branch>
        <instance x="2096" y="1136" name="XLXI_8" orien="R0">
        </instance>
        <branch name="CLOCK_input">
            <wire x2="640" y1="640" y2="640" x1="576" />
            <wire x2="640" y1="640" y2="736" x1="640" />
            <wire x2="976" y1="640" y2="640" x1="640" />
            <wire x2="992" y1="640" y2="640" x1="976" />
            <wire x2="992" y1="640" y2="800" x1="992" />
            <wire x2="1296" y1="800" y2="800" x1="992" />
            <wire x2="1968" y1="640" y2="640" x1="976" />
            <wire x2="1968" y1="640" y2="848" x1="1968" />
            <wire x2="2096" y1="848" y2="848" x1="1968" />
            <wire x2="640" y1="736" y2="736" x1="576" />
            <wire x2="576" y1="736" y2="832" x1="576" />
            <wire x2="592" y1="832" y2="832" x1="576" />
        </branch>
        <iomarker fontsize="28" x="576" y="640" name="CLOCK_input" orien="R180" />
        <branch name="XLXN_60">
            <wire x2="592" y1="1024" y2="1024" x1="576" />
            <wire x2="576" y1="1024" y2="1696" x1="576" />
            <wire x2="2496" y1="1696" y2="1696" x1="576" />
            <wire x2="1920" y1="1376" y2="1376" x1="1904" />
            <wire x2="2480" y1="1376" y2="1376" x1="1920" />
            <wire x2="2496" y1="1376" y2="1376" x1="2480" />
            <wire x2="2496" y1="1376" y2="1696" x1="2496" />
        </branch>
        <branch name="XLXN_61">
            <wire x2="1952" y1="848" y2="848" x1="1904" />
            <wire x2="1952" y1="848" y2="896" x1="1952" />
            <wire x2="2096" y1="896" y2="896" x1="1952" />
        </branch>
    </sheet>
</drawing>