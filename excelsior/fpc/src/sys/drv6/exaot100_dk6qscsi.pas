unit ExAot100_DK6qSCSI;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drv6/DK6qSCSI.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init100(var Image: TCodeModule);
procedure Run100(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init100(var Image: TCodeModule);
  const DataBytes: array[0..135] of Byte = (
    68,75,54,113,83,67,83,73,0,0,0,0,182,5,0,0,177,5,0,0,177,5,0,0,146,5,0,0,150,5,0,0,
    177,5,0,0,177,5,0,0,177,5,0,0,172,5,0,0,177,5,0,0,166,5,0,0,177,5,0,0,177,5,0,0,
    154,5,0,0,160,5,0,0,100,107,48,0,0,0,0,0,197,5,0,0,56,0,0,0,66,0,0,0,102,0,0,0,
    7,1,0,0,22,3,0,0,117,3,0,0,116,4,0,0,203,4,0,0,252,4,0,0,27,5,0,0,58,5,0,0,
    72,5,0,0,108,5,0,0);

  begin with Image do begin
    Name := 'DK6qSCSI'; Path := Name+'.pas';
    Pool := 20; Procs := 14; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 17; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 46;
    Imports[1].Target := 50;
    Imports[2].Target := 0;
    Imports[3].Target := 55;
    Imports[4].Target := 56;
    Imports[5].Target := 58;
  end end;

procedure Run100(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B56, B57, B65;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      56: goto B56;
      57: goto B57;
      65: goto B65;
    else D.Trap('invalid continuation') end;
  B56:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(57); goto B57 end;
  B57:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Ports[Word(31288)];
    v3 := v1 and (v2);
    if v3=0 then begin D.Step(57); goto B57 end else begin D.Step(65); goto B65 end;
  B65:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B66, B80, B88, B94;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      66: goto B66;
      80: goto B80;
      88: goto B88;
      94: goto B94;
    else D.Trap('invalid continuation') end;
  B66:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and (4095);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord((Cardinal(0)<32) and Odd(Cardinal(v4) shr (0 and 31)));
    if v5=0 then begin D.Step(88); goto B88 end else begin D.Step(80); goto B80 end;
  B80:
    D.Words[D.Check(D.Frame^+6)] := 7878656;
    begin D.Step(94); goto B94 end;
  B88:
    D.Words[D.Check(D.Frame^+6)] := 6830080;
    begin D.Step(94); goto B94 end;
  B94:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,1 and 31);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := v2 or (v3);
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B102, B128, B135, B147, B156, B165, B173, B238, B242, B253, B262;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      102: goto B102;
      128: goto B128;
      135: goto B135;
      147: goto B147;
      156: goto B156;
      165: goto B165;
      173: goto B173;
      238: goto B238;
      242: goto B242;
      253: goto B253;
      262: goto B262;
    else D.Trap('invalid continuation') end;
  B102:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 and (255);
    D.Bytes[D.ByteIndex(v1,0)] := Byte(v3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := v4 and (1);
    v6 := LongInt(RolDWord(Cardinal(v5),5 and 31));
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := Ord(1040 <= v7);
    if v8=0 then begin D.Step(147); goto B147 end else begin D.Step(128); goto B128 end;
  B128:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 1047);
    if v2=0 then begin D.Step(147); goto B147 end else begin D.Step(135); goto B135 end;
  B135:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (7);
    v3 := LongInt(Int64(84240) + (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(173); goto B173 end;
  B147:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(84240 <= v1);
    if v2=0 then begin D.Step(173); goto B173 end else begin D.Step(156); goto B156 end;
  B156:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 84247);
    if v2=0 then begin D.Step(173); goto B173 end else begin D.Step(165); goto B165 end;
  B165:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (7);
    v3 := LongInt(Int64(1040) + (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(173); goto B173 end;
  B173:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (2097151);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := v5 and (2031616);
    v7 := LongInt(RorDWord(Cardinal(v6),16 and 31));
    v8 := LongInt(Int64(v4) + (v7));
    D.Bytes[D.ByteIndex(v3,1)] := Byte(v8);
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := v10 and (65280);
    v12 := LongInt(RorDWord(Cardinal(v11),8 and 31));
    D.Bytes[D.ByteIndex(v9,2)] := Byte(v12);
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := v14 and (255);
    D.Bytes[D.ByteIndex(v13,3)] := Byte(v15);
    v16 := D.Words[D.Check(D.Frame^+8)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := v17 and (255);
    D.Bytes[D.ByteIndex(v16,4)] := Byte(v18);
    v19 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v19,5)] := Byte(0);
    D.Ports[Word(31289)] := 1;
    D.Ports[Word(31288)] := 1;
    D.ResultWord(32768);
    PC := 238;
    D.Enter(1,D.Frame^);
    Exit;
  B238:
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 5;
    begin D.Step(242); goto B242 end;
  B242:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Ports[Word(31289)] := v3;
    D.ResultWord(32768);
    PC := 253;
    D.Enter(1,D.Frame^);
    Exit;
  B253:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(242); goto B242 end else begin D.Step(262); goto B262 end;
  B262:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B263, B274, B281, B291, B303, B305, B538, B787;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75, v76, v77, v78, v79, v80, v81, v82, v83, v84, v85, v86, v87, v88, v89, v90, v91, v92, v93, v94, v95, v96, v97, v98, v99, v100, v101, v102, v103, v104, v105, v106, v107, v108, v109, v110, v111, v112, v113, v114, v115, v116, v117, v118, v119, v120, v121, v122, v123, v124, v125, v126, v127, v128, v129, v130, v131, v132, v133, v134, v135, v136, v137, v138, v139, v140, v141, v142, v143, v144, v145, v146, v147, v148, v149, v150, v151, v152, v153, v154, v155, v156, v157, v158, v159, v160, v161, v162, v163, v164, v165, v166, v167, v168, v169, v170, v171, v172, v173, v174, v175, v176, v177, v178, v179, v180, v181, v182, v183, v184, v185, v186, v187, v188, v189: LongInt;
  begin
    case PC of
      263: goto B263;
      274: goto B274;
      281: goto B281;
      291: goto B291;
      303: goto B303;
      305: goto B305;
      538: goto B538;
      787: goto B787;
    else D.Trap('invalid continuation') end;
  B263:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.ResultWord(32768);
    PC := 274;
    D.Enter(1,D.Frame^);
    Exit;
  B274:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Ports[Word(31289)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(v2);
    begin D.Step(281); goto B281 end;
  B281:
    v1 := D.Ports[Word(31288)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord((Cardinal(15)<32) and Odd(Cardinal(v2) shr (15 and 31)));
    if v3=0 then begin D.Step(281); goto B281 end else begin D.Step(291); goto B291 end;
  B291:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Ports[Word(31289)];
    D.Bytes[D.ByteIndex(v1,1)] := Byte(v2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord((Cardinal(10)<32) and Odd(Cardinal(v3) shr (10 and 31)));
    if v4=0 then begin D.Step(305); goto B305 end else begin D.Step(303); goto B303 end;
  B303:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B305:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Ports[Word(31289)];
    D.Bytes[D.ByteIndex(v1,2)] := Byte(v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Ports[Word(31289)];
    D.Bytes[D.ByteIndex(v3,3)] := Byte(v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+4)] := v6;
    v7 := D.Words[D.Global(2)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Global(3)];
    v10 := v8 and (v9);
    v11 := D.Words[D.Global(2)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Global(3)];
    v14 := v12 and (v13);
    v15 := LongInt(RolDWord(Cardinal(v14),8 and 31));
    v16 := v10 or (v15);
    v17 := D.Words[D.Global(2)];
    v18 := D.Words[D.Check(Int64(v17)+0)];
    v19 := D.Words[D.Global(3)];
    v20 := v18 and (v19);
    v21 := LongInt(RolDWord(Cardinal(v20),16 and 31));
    v22 := v16 or (v21);
    v23 := D.Words[D.Global(2)];
    v24 := D.Words[D.Check(Int64(v23)+0)];
    v25 := D.Words[D.Global(3)];
    v26 := v24 and (v25);
    v27 := LongInt(RorDWord(Cardinal(v26),8 and 31));
    v28 := v22 or (v27);
    D.Words[D.Check(Int64(v6)+0)] := v28;
    v29 := LongInt(Int64(v6) + (1));
    v30 := D.Words[D.Global(2)];
    v31 := D.Words[D.Check(Int64(v30)+0)];
    v32 := D.Words[D.Global(3)];
    v33 := v31 and (v32);
    v34 := D.Words[D.Global(2)];
    v35 := D.Words[D.Check(Int64(v34)+0)];
    v36 := D.Words[D.Global(3)];
    v37 := v35 and (v36);
    v38 := LongInt(RolDWord(Cardinal(v37),8 and 31));
    v39 := v33 or (v38);
    v40 := D.Words[D.Global(2)];
    v41 := D.Words[D.Check(Int64(v40)+0)];
    v42 := D.Words[D.Global(3)];
    v43 := v41 and (v42);
    v44 := LongInt(RolDWord(Cardinal(v43),16 and 31));
    v45 := v39 or (v44);
    v46 := D.Words[D.Global(2)];
    v47 := D.Words[D.Check(Int64(v46)+0)];
    v48 := D.Words[D.Global(3)];
    v49 := v47 and (v48);
    v50 := LongInt(RorDWord(Cardinal(v49),8 and 31));
    v51 := v45 or (v50);
    D.Words[D.Check(Int64(v29)+0)] := v51;
    v52 := LongInt(Int64(v29) + (1));
    v53 := D.Words[D.Global(2)];
    v54 := D.Words[D.Check(Int64(v53)+0)];
    v55 := D.Words[D.Global(3)];
    v56 := v54 and (v55);
    v57 := D.Words[D.Global(2)];
    v58 := D.Words[D.Check(Int64(v57)+0)];
    v59 := D.Words[D.Global(3)];
    v60 := v58 and (v59);
    v61 := LongInt(RolDWord(Cardinal(v60),8 and 31));
    v62 := v56 or (v61);
    v63 := D.Words[D.Global(2)];
    v64 := D.Words[D.Check(Int64(v63)+0)];
    v65 := D.Words[D.Global(3)];
    v66 := v64 and (v65);
    v67 := LongInt(RolDWord(Cardinal(v66),16 and 31));
    v68 := v62 or (v67);
    v69 := D.Words[D.Global(2)];
    v70 := D.Words[D.Check(Int64(v69)+0)];
    v71 := D.Words[D.Global(3)];
    v72 := v70 and (v71);
    v73 := LongInt(RorDWord(Cardinal(v72),8 and 31));
    v74 := v68 or (v73);
    D.Words[D.Check(Int64(v52)+0)] := v74;
    v75 := LongInt(Int64(v52) + (1));
    v76 := D.Words[D.Global(2)];
    v77 := D.Words[D.Check(Int64(v76)+0)];
    v78 := D.Words[D.Global(3)];
    v79 := v77 and (v78);
    v80 := D.Words[D.Global(2)];
    v81 := D.Words[D.Check(Int64(v80)+0)];
    v82 := D.Words[D.Global(3)];
    v83 := v81 and (v82);
    v84 := LongInt(RolDWord(Cardinal(v83),8 and 31));
    v85 := v79 or (v84);
    v86 := D.Words[D.Global(2)];
    v87 := D.Words[D.Check(Int64(v86)+0)];
    v88 := D.Words[D.Global(3)];
    v89 := v87 and (v88);
    v90 := LongInt(RolDWord(Cardinal(v89),16 and 31));
    v91 := v85 or (v90);
    v92 := D.Words[D.Global(2)];
    v93 := D.Words[D.Check(Int64(v92)+0)];
    v94 := D.Words[D.Global(3)];
    v95 := v93 and (v94);
    v96 := LongInt(RorDWord(Cardinal(v95),8 and 31));
    v97 := v91 or (v96);
    D.Words[D.Check(Int64(v75)+0)] := v97;
    v98 := LongInt(Int64(v75) + (1));
    v99 := D.Words[D.Global(2)];
    v100 := D.Words[D.Check(Int64(v99)+0)];
    v101 := D.Words[D.Global(3)];
    v102 := v100 and (v101);
    v103 := D.Words[D.Global(2)];
    v104 := D.Words[D.Check(Int64(v103)+0)];
    v105 := D.Words[D.Global(3)];
    v106 := v104 and (v105);
    v107 := LongInt(RolDWord(Cardinal(v106),8 and 31));
    v108 := v102 or (v107);
    v109 := D.Words[D.Global(2)];
    v110 := D.Words[D.Check(Int64(v109)+0)];
    v111 := D.Words[D.Global(3)];
    v112 := v110 and (v111);
    v113 := LongInt(RolDWord(Cardinal(v112),16 and 31));
    v114 := v108 or (v113);
    v115 := D.Words[D.Global(2)];
    v116 := D.Words[D.Check(Int64(v115)+0)];
    v117 := D.Words[D.Global(3)];
    v118 := v116 and (v117);
    v119 := LongInt(RorDWord(Cardinal(v118),8 and 31));
    v120 := v114 or (v119);
    D.Words[D.Check(Int64(v98)+0)] := v120;
    v121 := LongInt(Int64(v98) + (1));
    v122 := D.Words[D.Global(2)];
    v123 := D.Words[D.Check(Int64(v122)+0)];
    v124 := D.Words[D.Global(3)];
    v125 := v123 and (v124);
    v126 := D.Words[D.Global(2)];
    v127 := D.Words[D.Check(Int64(v126)+0)];
    v128 := D.Words[D.Global(3)];
    v129 := v127 and (v128);
    v130 := LongInt(RolDWord(Cardinal(v129),8 and 31));
    v131 := v125 or (v130);
    v132 := D.Words[D.Global(2)];
    v133 := D.Words[D.Check(Int64(v132)+0)];
    v134 := D.Words[D.Global(3)];
    v135 := v133 and (v134);
    v136 := LongInt(RolDWord(Cardinal(v135),16 and 31));
    v137 := v131 or (v136);
    v138 := D.Words[D.Global(2)];
    v139 := D.Words[D.Check(Int64(v138)+0)];
    v140 := D.Words[D.Global(3)];
    v141 := v139 and (v140);
    v142 := LongInt(RorDWord(Cardinal(v141),8 and 31));
    v143 := v137 or (v142);
    D.Words[D.Check(Int64(v121)+0)] := v143;
    v144 := LongInt(Int64(v121) + (1));
    v145 := D.Words[D.Global(2)];
    v146 := D.Words[D.Check(Int64(v145)+0)];
    v147 := D.Words[D.Global(3)];
    v148 := v146 and (v147);
    v149 := D.Words[D.Global(2)];
    v150 := D.Words[D.Check(Int64(v149)+0)];
    v151 := D.Words[D.Global(3)];
    v152 := v150 and (v151);
    v153 := LongInt(RolDWord(Cardinal(v152),8 and 31));
    v154 := v148 or (v153);
    v155 := D.Words[D.Global(2)];
    v156 := D.Words[D.Check(Int64(v155)+0)];
    v157 := D.Words[D.Global(3)];
    v158 := v156 and (v157);
    v159 := LongInt(RolDWord(Cardinal(v158),16 and 31));
    v160 := v154 or (v159);
    v161 := D.Words[D.Global(2)];
    v162 := D.Words[D.Check(Int64(v161)+0)];
    v163 := D.Words[D.Global(3)];
    v164 := v162 and (v163);
    v165 := LongInt(RorDWord(Cardinal(v164),8 and 31));
    v166 := v160 or (v165);
    D.Words[D.Check(Int64(v144)+0)] := v166;
    v167 := LongInt(Int64(v144) + (1));
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 14;
    D.ResultWord(v167);
    begin D.Step(538); goto B538 end;
  B538:
    v1 := D.Argument();
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(3)];
    v5 := v3 and (v4);
    v6 := D.Words[D.Global(2)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Global(3)];
    v9 := v7 and (v8);
    v10 := LongInt(RolDWord(Cardinal(v9),8 and 31));
    v11 := v5 or (v10);
    v12 := D.Words[D.Global(2)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Global(3)];
    v15 := v13 and (v14);
    v16 := LongInt(RolDWord(Cardinal(v15),16 and 31));
    v17 := v11 or (v16);
    v18 := D.Words[D.Global(2)];
    v19 := D.Words[D.Check(Int64(v18)+0)];
    v20 := D.Words[D.Global(3)];
    v21 := v19 and (v20);
    v22 := LongInt(RorDWord(Cardinal(v21),8 and 31));
    v23 := v17 or (v22);
    D.Words[D.Check(Int64(v1)+0)] := v23;
    v24 := LongInt(Int64(v1) + (1));
    v25 := D.Words[D.Global(2)];
    v26 := D.Words[D.Check(Int64(v25)+0)];
    v27 := D.Words[D.Global(3)];
    v28 := v26 and (v27);
    v29 := D.Words[D.Global(2)];
    v30 := D.Words[D.Check(Int64(v29)+0)];
    v31 := D.Words[D.Global(3)];
    v32 := v30 and (v31);
    v33 := LongInt(RolDWord(Cardinal(v32),8 and 31));
    v34 := v28 or (v33);
    v35 := D.Words[D.Global(2)];
    v36 := D.Words[D.Check(Int64(v35)+0)];
    v37 := D.Words[D.Global(3)];
    v38 := v36 and (v37);
    v39 := LongInt(RolDWord(Cardinal(v38),16 and 31));
    v40 := v34 or (v39);
    v41 := D.Words[D.Global(2)];
    v42 := D.Words[D.Check(Int64(v41)+0)];
    v43 := D.Words[D.Global(3)];
    v44 := v42 and (v43);
    v45 := LongInt(RorDWord(Cardinal(v44),8 and 31));
    v46 := v40 or (v45);
    D.Words[D.Check(Int64(v24)+0)] := v46;
    v47 := LongInt(Int64(v24) + (1));
    v48 := D.Words[D.Global(2)];
    v49 := D.Words[D.Check(Int64(v48)+0)];
    v50 := D.Words[D.Global(3)];
    v51 := v49 and (v50);
    v52 := D.Words[D.Global(2)];
    v53 := D.Words[D.Check(Int64(v52)+0)];
    v54 := D.Words[D.Global(3)];
    v55 := v53 and (v54);
    v56 := LongInt(RolDWord(Cardinal(v55),8 and 31));
    v57 := v51 or (v56);
    v58 := D.Words[D.Global(2)];
    v59 := D.Words[D.Check(Int64(v58)+0)];
    v60 := D.Words[D.Global(3)];
    v61 := v59 and (v60);
    v62 := LongInt(RolDWord(Cardinal(v61),16 and 31));
    v63 := v57 or (v62);
    v64 := D.Words[D.Global(2)];
    v65 := D.Words[D.Check(Int64(v64)+0)];
    v66 := D.Words[D.Global(3)];
    v67 := v65 and (v66);
    v68 := LongInt(RorDWord(Cardinal(v67),8 and 31));
    v69 := v63 or (v68);
    D.Words[D.Check(Int64(v47)+0)] := v69;
    v70 := LongInt(Int64(v47) + (1));
    v71 := D.Words[D.Global(2)];
    v72 := D.Words[D.Check(Int64(v71)+0)];
    v73 := D.Words[D.Global(3)];
    v74 := v72 and (v73);
    v75 := D.Words[D.Global(2)];
    v76 := D.Words[D.Check(Int64(v75)+0)];
    v77 := D.Words[D.Global(3)];
    v78 := v76 and (v77);
    v79 := LongInt(RolDWord(Cardinal(v78),8 and 31));
    v80 := v74 or (v79);
    v81 := D.Words[D.Global(2)];
    v82 := D.Words[D.Check(Int64(v81)+0)];
    v83 := D.Words[D.Global(3)];
    v84 := v82 and (v83);
    v85 := LongInt(RolDWord(Cardinal(v84),16 and 31));
    v86 := v80 or (v85);
    v87 := D.Words[D.Global(2)];
    v88 := D.Words[D.Check(Int64(v87)+0)];
    v89 := D.Words[D.Global(3)];
    v90 := v88 and (v89);
    v91 := LongInt(RorDWord(Cardinal(v90),8 and 31));
    v92 := v86 or (v91);
    D.Words[D.Check(Int64(v70)+0)] := v92;
    v93 := LongInt(Int64(v70) + (1));
    v94 := D.Words[D.Global(2)];
    v95 := D.Words[D.Check(Int64(v94)+0)];
    v96 := D.Words[D.Global(3)];
    v97 := v95 and (v96);
    v98 := D.Words[D.Global(2)];
    v99 := D.Words[D.Check(Int64(v98)+0)];
    v100 := D.Words[D.Global(3)];
    v101 := v99 and (v100);
    v102 := LongInt(RolDWord(Cardinal(v101),8 and 31));
    v103 := v97 or (v102);
    v104 := D.Words[D.Global(2)];
    v105 := D.Words[D.Check(Int64(v104)+0)];
    v106 := D.Words[D.Global(3)];
    v107 := v105 and (v106);
    v108 := LongInt(RolDWord(Cardinal(v107),16 and 31));
    v109 := v103 or (v108);
    v110 := D.Words[D.Global(2)];
    v111 := D.Words[D.Check(Int64(v110)+0)];
    v112 := D.Words[D.Global(3)];
    v113 := v111 and (v112);
    v114 := LongInt(RorDWord(Cardinal(v113),8 and 31));
    v115 := v109 or (v114);
    D.Words[D.Check(Int64(v93)+0)] := v115;
    v116 := LongInt(Int64(v93) + (1));
    v117 := D.Words[D.Global(2)];
    v118 := D.Words[D.Check(Int64(v117)+0)];
    v119 := D.Words[D.Global(3)];
    v120 := v118 and (v119);
    v121 := D.Words[D.Global(2)];
    v122 := D.Words[D.Check(Int64(v121)+0)];
    v123 := D.Words[D.Global(3)];
    v124 := v122 and (v123);
    v125 := LongInt(RolDWord(Cardinal(v124),8 and 31));
    v126 := v120 or (v125);
    v127 := D.Words[D.Global(2)];
    v128 := D.Words[D.Check(Int64(v127)+0)];
    v129 := D.Words[D.Global(3)];
    v130 := v128 and (v129);
    v131 := LongInt(RolDWord(Cardinal(v130),16 and 31));
    v132 := v126 or (v131);
    v133 := D.Words[D.Global(2)];
    v134 := D.Words[D.Check(Int64(v133)+0)];
    v135 := D.Words[D.Global(3)];
    v136 := v134 and (v135);
    v137 := LongInt(RorDWord(Cardinal(v136),8 and 31));
    v138 := v132 or (v137);
    D.Words[D.Check(Int64(v116)+0)] := v138;
    v139 := LongInt(Int64(v116) + (1));
    v140 := D.Words[D.Global(2)];
    v141 := D.Words[D.Check(Int64(v140)+0)];
    v142 := D.Words[D.Global(3)];
    v143 := v141 and (v142);
    v144 := D.Words[D.Global(2)];
    v145 := D.Words[D.Check(Int64(v144)+0)];
    v146 := D.Words[D.Global(3)];
    v147 := v145 and (v146);
    v148 := LongInt(RolDWord(Cardinal(v147),8 and 31));
    v149 := v143 or (v148);
    v150 := D.Words[D.Global(2)];
    v151 := D.Words[D.Check(Int64(v150)+0)];
    v152 := D.Words[D.Global(3)];
    v153 := v151 and (v152);
    v154 := LongInt(RolDWord(Cardinal(v153),16 and 31));
    v155 := v149 or (v154);
    v156 := D.Words[D.Global(2)];
    v157 := D.Words[D.Check(Int64(v156)+0)];
    v158 := D.Words[D.Global(3)];
    v159 := v157 and (v158);
    v160 := LongInt(RorDWord(Cardinal(v159),8 and 31));
    v161 := v155 or (v160);
    D.Words[D.Check(Int64(v139)+0)] := v161;
    v162 := LongInt(Int64(v139) + (1));
    v163 := D.Words[D.Global(2)];
    v164 := D.Words[D.Check(Int64(v163)+0)];
    v165 := D.Words[D.Global(3)];
    v166 := v164 and (v165);
    v167 := D.Words[D.Global(2)];
    v168 := D.Words[D.Check(Int64(v167)+0)];
    v169 := D.Words[D.Global(3)];
    v170 := v168 and (v169);
    v171 := LongInt(RolDWord(Cardinal(v170),8 and 31));
    v172 := v166 or (v171);
    v173 := D.Words[D.Global(2)];
    v174 := D.Words[D.Check(Int64(v173)+0)];
    v175 := D.Words[D.Global(3)];
    v176 := v174 and (v175);
    v177 := LongInt(RolDWord(Cardinal(v176),16 and 31));
    v178 := v172 or (v177);
    v179 := D.Words[D.Global(2)];
    v180 := D.Words[D.Check(Int64(v179)+0)];
    v181 := D.Words[D.Global(3)];
    v182 := v180 and (v181);
    v183 := LongInt(RorDWord(Cardinal(v182),8 and 31));
    v184 := v178 or (v183);
    D.Words[D.Check(Int64(v162)+0)] := v184;
    v185 := LongInt(Int64(v162) + (1));
    v186 := D.Words[D.Check(D.Frame^+5)];
    v187 := LongInt(Int64(v186) + (1));
    D.Words[D.Check(D.Frame^+5)] := v187;
    v188 := D.Words[D.Check(D.Frame^+8)];
    v189 := Ord(v187 > v188);
    D.ResultWord(v185);
    if v189=0 then begin D.Step(538); goto B538 end else begin D.Step(787); goto B787 end;
  B787:
    v1 := D.Argument();
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B790, B794, B797, B802, B811, B813, B816, B821, B825, B830, B832, B834, B840, B852, B856, B869, B877, B883;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      790: goto B790;
      794: goto B794;
      797: goto B797;
      802: goto B802;
      811: goto B811;
      813: goto B813;
      816: goto B816;
      821: goto B821;
      825: goto B825;
      830: goto B830;
      832: goto B832;
      834: goto B834;
      840: goto B840;
      852: goto B852;
      856: goto B856;
      869: goto B869;
      877: goto B877;
      883: goto B883;
    else D.Trap('invalid continuation') end;
  B790:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(797); goto B797 end else begin D.Step(794); goto B794 end;
  B794:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B797:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(811); goto B811 end end else begin D.Step(802); goto B802 end;
  B802:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := Ord(v3 > 84254);
    D.ResultWord(v4);
    begin D.Step(811); goto B811 end;
  B811:
    v1 := D.Argument();
    if v1=0 then begin D.Step(816); goto B816 end else begin D.Step(813); goto B813 end;
  B813:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B816:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 821;
    D.Enter(3,D.Frame^);
    Exit;
  B821:
    D.ResultWord(32768);
    PC := 825;
    D.Enter(1,D.Frame^);
    Exit;
  B825:
    D.Ports[Word(31288)] := 0;
    begin D.Step(830); goto B830 end;
  B830:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 832;
    D.Enter(4,D.Frame^);
    Exit;
  B832:
    v1 := D.Argument();
    if v1=0 then begin D.Step(840); goto B840 end else begin D.Step(834); goto B834 end;
  B834:
    D.ResultWord(-2147483647);
    D.ReturnFrame();
    Exit;
  B840:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(Int64(v3)+128);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(830); goto B830 end else begin D.Step(852); goto B852 end;
  B852:
    D.ResultWord(32768);
    PC := 856;
    D.Enter(1,D.Frame^);
    Exit;
  B856:
    v1 := D.Ports[Word(31289)];
    v2 := 2 and (v1);
    v3 := Ord(v2 <> 0);
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.ResultWord(32768);
    PC := 869;
    D.Enter(1,D.Frame^);
    Exit;
  B869:
    v1 := D.Ports[Word(31289)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=0 then begin D.Step(883); goto B883 end else begin D.Step(877); goto B877 end;
  B877:
    D.ResultWord(-2147483647);
    D.ReturnFrame();
    Exit;
  B883:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B885, B893, B897, B1138;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75, v76, v77, v78, v79, v80, v81, v82, v83, v84, v85: LongInt;
  begin
    case PC of
      885: goto B885;
      893: goto B893;
      897: goto B897;
      1138: goto B1138;
    else D.Trap('invalid continuation') end;
  B885:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(32768);
    PC := 893;
    D.Enter(1,D.Frame^);
    Exit;
  B893:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 15;
    begin D.Step(897); goto B897 end;
  B897:
    v1 := D.Argument();
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Global(7)] := v2;
    v3 := LongInt(RolDWord(Cardinal(v2),8 and 31));
    D.Words[D.Global(4)] := v3;
    v4 := LongInt(RolDWord(Cardinal(v3),8 and 31));
    D.Words[D.Global(5)] := v4;
    v5 := LongInt(RolDWord(Cardinal(v4),8 and 31));
    D.Words[D.Global(6)] := v5;
    v6 := D.Words[D.Global(2)];
    v7 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v6)+0)] := v9;
    v10 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v6)+0)] := v10;
    v11 := LongInt(Int64(v1) + (1));
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.Words[D.Global(7)] := v12;
    v13 := LongInt(RolDWord(Cardinal(v12),8 and 31));
    D.Words[D.Global(4)] := v13;
    v14 := LongInt(RolDWord(Cardinal(v13),8 and 31));
    D.Words[D.Global(5)] := v14;
    v15 := LongInt(RolDWord(Cardinal(v14),8 and 31));
    D.Words[D.Global(6)] := v15;
    v16 := D.Words[D.Global(2)];
    v17 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v16)+0)] := v17;
    v18 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v16)+0)] := v18;
    v19 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v16)+0)] := v19;
    v20 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v16)+0)] := v20;
    v21 := LongInt(Int64(v11) + (1));
    v22 := D.Words[D.Check(Int64(v21)+0)];
    D.Words[D.Global(7)] := v22;
    v23 := LongInt(RolDWord(Cardinal(v22),8 and 31));
    D.Words[D.Global(4)] := v23;
    v24 := LongInt(RolDWord(Cardinal(v23),8 and 31));
    D.Words[D.Global(5)] := v24;
    v25 := LongInt(RolDWord(Cardinal(v24),8 and 31));
    D.Words[D.Global(6)] := v25;
    v26 := D.Words[D.Global(2)];
    v27 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v26)+0)] := v27;
    v28 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v26)+0)] := v28;
    v29 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v26)+0)] := v29;
    v30 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v26)+0)] := v30;
    v31 := LongInt(Int64(v21) + (1));
    v32 := D.Words[D.Check(Int64(v31)+0)];
    D.Words[D.Global(7)] := v32;
    v33 := LongInt(RolDWord(Cardinal(v32),8 and 31));
    D.Words[D.Global(4)] := v33;
    v34 := LongInt(RolDWord(Cardinal(v33),8 and 31));
    D.Words[D.Global(5)] := v34;
    v35 := LongInt(RolDWord(Cardinal(v34),8 and 31));
    D.Words[D.Global(6)] := v35;
    v36 := D.Words[D.Global(2)];
    v37 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v36)+0)] := v37;
    v38 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v36)+0)] := v38;
    v39 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v36)+0)] := v39;
    v40 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v36)+0)] := v40;
    v41 := LongInt(Int64(v31) + (1));
    v42 := D.Words[D.Check(Int64(v41)+0)];
    D.Words[D.Global(7)] := v42;
    v43 := LongInt(RolDWord(Cardinal(v42),8 and 31));
    D.Words[D.Global(4)] := v43;
    v44 := LongInt(RolDWord(Cardinal(v43),8 and 31));
    D.Words[D.Global(5)] := v44;
    v45 := LongInt(RolDWord(Cardinal(v44),8 and 31));
    D.Words[D.Global(6)] := v45;
    v46 := D.Words[D.Global(2)];
    v47 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v46)+0)] := v47;
    v48 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v46)+0)] := v48;
    v49 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v46)+0)] := v49;
    v50 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v46)+0)] := v50;
    v51 := LongInt(Int64(v41) + (1));
    v52 := D.Words[D.Check(Int64(v51)+0)];
    D.Words[D.Global(7)] := v52;
    v53 := LongInt(RolDWord(Cardinal(v52),8 and 31));
    D.Words[D.Global(4)] := v53;
    v54 := LongInt(RolDWord(Cardinal(v53),8 and 31));
    D.Words[D.Global(5)] := v54;
    v55 := LongInt(RolDWord(Cardinal(v54),8 and 31));
    D.Words[D.Global(6)] := v55;
    v56 := D.Words[D.Global(2)];
    v57 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v56)+0)] := v57;
    v58 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v56)+0)] := v58;
    v59 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v56)+0)] := v59;
    v60 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v56)+0)] := v60;
    v61 := LongInt(Int64(v51) + (1));
    v62 := D.Words[D.Check(Int64(v61)+0)];
    D.Words[D.Global(7)] := v62;
    v63 := LongInt(RolDWord(Cardinal(v62),8 and 31));
    D.Words[D.Global(4)] := v63;
    v64 := LongInt(RolDWord(Cardinal(v63),8 and 31));
    D.Words[D.Global(5)] := v64;
    v65 := LongInt(RolDWord(Cardinal(v64),8 and 31));
    D.Words[D.Global(6)] := v65;
    v66 := D.Words[D.Global(2)];
    v67 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v66)+0)] := v67;
    v68 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v66)+0)] := v68;
    v69 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v66)+0)] := v69;
    v70 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v66)+0)] := v70;
    v71 := LongInt(Int64(v61) + (1));
    v72 := D.Words[D.Check(Int64(v71)+0)];
    D.Words[D.Global(7)] := v72;
    v73 := LongInt(RolDWord(Cardinal(v72),8 and 31));
    D.Words[D.Global(4)] := v73;
    v74 := LongInt(RolDWord(Cardinal(v73),8 and 31));
    D.Words[D.Global(5)] := v74;
    v75 := LongInt(RolDWord(Cardinal(v74),8 and 31));
    D.Words[D.Global(6)] := v75;
    v76 := D.Words[D.Global(2)];
    v77 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v76)+0)] := v77;
    v78 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v76)+0)] := v78;
    v79 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v76)+0)] := v79;
    v80 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v76)+0)] := v80;
    v81 := LongInt(Int64(v71) + (1));
    v82 := D.Words[D.Check(D.Frame^+5)];
    v83 := LongInt(Int64(v82) + (1));
    D.Words[D.Check(D.Frame^+5)] := v83;
    v84 := D.Words[D.Check(D.Frame^+6)];
    v85 := Ord(v83 > v84);
    D.ResultWord(v81);
    if v85=0 then begin D.Step(897); goto B897 end else begin D.Step(1138); goto B1138 end;
  B1138:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1140, B1144, B1147, B1152, B1161, B1163, B1166, B1171, B1175, B1180, B1182, B1194, B1198, B1211, B1219, B1225;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1140: goto B1140;
      1144: goto B1144;
      1147: goto B1147;
      1152: goto B1152;
      1161: goto B1161;
      1163: goto B1163;
      1166: goto B1166;
      1171: goto B1171;
      1175: goto B1175;
      1180: goto B1180;
      1182: goto B1182;
      1194: goto B1194;
      1198: goto B1198;
      1211: goto B1211;
      1219: goto B1219;
      1225: goto B1225;
    else D.Trap('invalid continuation') end;
  B1140:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(1147); goto B1147 end else begin D.Step(1144); goto B1144 end;
  B1144:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1147:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1161); goto B1161 end end else begin D.Step(1152); goto B1152 end;
  B1152:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := Ord(v3 > 84254);
    D.ResultWord(v4);
    begin D.Step(1161); goto B1161 end;
  B1161:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1166); goto B1166 end else begin D.Step(1163); goto B1163 end;
  B1163:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1166:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1171;
    D.Enter(3,D.Frame^);
    Exit;
  B1171:
    D.ResultWord(32768);
    PC := 1175;
    D.Enter(1,D.Frame^);
    Exit;
  B1175:
    D.Ports[Word(31288)] := 0;
    begin D.Step(1180); goto B1180 end;
  B1180:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1182;
    D.Enter(6,D.Frame^);
    Exit;
  B1182:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(Int64(v3)+128);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(1180); goto B1180 end else begin D.Step(1194); goto B1194 end;
  B1194:
    D.ResultWord(32768);
    PC := 1198;
    D.Enter(1,D.Frame^);
    Exit;
  B1198:
    v1 := D.Ports[Word(31289)];
    v2 := 2 and (v1);
    v3 := Ord(v2 <> 0);
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.ResultWord(32768);
    PC := 1211;
    D.Enter(1,D.Frame^);
    Exit;
  B1211:
    v1 := D.Ports[Word(31289)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=0 then begin D.Step(1225); goto B1225 end else begin D.Step(1219); goto B1219 end;
  B1219:
    D.ResultWord(-2147483647);
    D.ReturnFrame();
    Exit;
  B1225:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1227, B1243, B1252, B1257, B1261, B1270;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1227: goto B1227;
      1243: goto B1243;
      1252: goto B1252;
      1257: goto B1257;
      1261: goto B1261;
      1270: goto B1270;
    else D.Trap('invalid continuation') end;
  B1227:
    D.Reserve(2);
    D.Ports[Word(31289)] := 1;
    D.Ports[Word(31288)] := 2;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 3;
    begin D.Step(1243); goto B1243 end;
  B1243:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1243); goto B1243 end else begin D.Step(1252); goto B1252 end;
  B1252:
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 1257;
    D.Enter(3,D.Frame^);
    Exit;
  B1257:
    D.ResultWord(32768);
    PC := 1261;
    D.Enter(1,D.Frame^);
    Exit;
  B1261:
    v1 := D.Ports[Word(31289)];
    D.ResultWord(32768);
    PC := 1270;
    D.Enter(1,D.Frame^);
    Exit;
  B1270:
    v1 := D.Ports[Word(31289)];
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1276, B1281, B1292, B1302, B1304, B1306;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1276: goto B1276;
      1281: goto B1281;
      1292: goto B1292;
      1302: goto B1302;
      1304: goto B1304;
      1306: goto B1306;
    else D.Trap('invalid continuation') end;
  B1276:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 8;
    begin D.Step(1281); goto B1281 end;
  B1281:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 1292;
    D.Enter(5,D.Frame^);
    Exit;
  B1292:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord(v6=0);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(1304); goto B1304 end end else begin D.Step(1302); goto B1302 end;
  B1302:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(1304); goto B1304 end;
  B1304:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1281); goto B1281 end else begin D.Step(1306); goto B1306 end;
  B1306:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1307, B1312, B1323, B1333, B1335, B1337;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1307: goto B1307;
      1312: goto B1312;
      1323: goto B1323;
      1333: goto B1333;
      1335: goto B1335;
      1337: goto B1337;
    else D.Trap('invalid continuation') end;
  B1307:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 8;
    begin D.Step(1312); goto B1312 end;
  B1312:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 1323;
    D.Enter(7,D.Frame^);
    Exit;
  B1323:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord(v6=0);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(1335); goto B1335 end end else begin D.Step(1333); goto B1333 end;
  B1333:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(1335); goto B1335 end;
  B1335:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1312); goto B1312 end else begin D.Step(1337); goto B1337 end;
  B1337:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1338, B1345, B1349;
  begin
    case PC of
      1338: goto B1338;
      1345: goto B1345;
      1349: goto B1349;
    else D.Trap('invalid continuation') end;
  B1338:
    D.ResultWord(0);
    D.ResultWord(8);
    D.ResultWord(1040);
    D.ResultWord(1);
    PC := 1345;
    D.Enter(3,D.Frame^);
    Exit;
  B1345:
    D.ResultWord(32768);
    PC := 1349;
    D.Enter(1,D.Frame^);
    Exit;
  B1349:
    D.Words[D.Global(8)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1352;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1352: goto B1352;
    else D.Trap('invalid continuation') end;
  B1352:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(Int64(v2)+4)] := 84254;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := -(1);
    D.Words[D.Check(Int64(v7)+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+5)] := 9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+6)] := 512;
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v11)+11)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1388, B1398, B1404, B1409, B1414, B1421, B1424, B1426, B1428, B1430, B1432, B1434, B1435, B1440, B1441, B1446, B1447, B1452, B1454, B1456, B1457, B1462, B1466, B1469, B1471, B1472;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1388: goto B1388;
      1398: goto B1398;
      1404: goto B1404;
      1409: goto B1409;
      1414: goto B1414;
      1421: goto B1421;
      1424: goto B1424;
      1426: goto B1426;
      1428: goto B1428;
      1430: goto B1430;
      1432: goto B1432;
      1434: goto B1434;
      1435: goto B1435;
      1440: goto B1440;
      1441: goto B1441;
      1446: goto B1446;
      1447: goto B1447;
      1452: goto B1452;
      1454: goto B1454;
      1456: goto B1456;
      1457: goto B1457;
      1462: goto B1462;
      1466: goto B1466;
      1469: goto B1469;
      1471: goto B1471;
      1472: goto B1472;
    else D.Trap('invalid continuation') end;
  B1388:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+3;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(8)];
    if v3=0 then begin D.Step(1409); goto B1409 end else begin D.Step(1398); goto B1398 end;
  B1398:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 10);
    if v3=0 then begin D.Step(1409); goto B1409 end else begin D.Step(1404); goto B1404 end;
  B1404:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 145;
    D.ReturnFrame();
    Exit;
  B1409:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 8;
    begin D.Step(1414); goto B1414 end;
  B1414:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((v2>=0) and (v2<=14));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1456); goto B1456 end else begin D.Step(1421); goto B1421 end;
  B1421:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1424:
    begin D.Step(1462); goto B1462 end;
  B1426:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1428;
    D.Enter(9,D.Frame^);
    Exit;
  B1428:
    begin D.Step(1462); goto B1462 end;
  B1430:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1432;
    D.Enter(10,D.Frame^);
    Exit;
  B1432:
    begin D.Step(1462); goto B1462 end;
  B1434:
    PC := 1435;
    D.Enter(8,D.Frame^);
    Exit;
  B1435:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    begin D.Step(1462); goto B1462 end;
  B1440:
    PC := 1441;
    D.Enter(8,D.Frame^);
    Exit;
  B1441:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    begin D.Step(1462); goto B1462 end;
  B1446:
    PC := 1447;
    D.Enter(11,D.Frame^);
    Exit;
  B1447:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    begin D.Step(1462); goto B1462 end;
  B1452:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1454;
    D.Enter(12,D.Frame^);
    Exit;
  B1454:
    begin D.Step(1462); goto B1462 end;
  B1456:
    v1 := D.Argument();
    begin D.Step(1457); goto B1457 end;
  B1457:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 133;
    D.ReturnFrame();
    Exit;
  B1462:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1469); goto B1469 end end else begin D.Step(1466); goto B1466 end;
  B1466:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(1469); goto B1469 end;
  B1469:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1472); goto B1472 end else begin D.Step(1471); goto B1471 end;
  B1471:
    D.ReturnFrame();
    Exit;
  B1472:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1414); goto B1414 end;
  end;
  procedure Routine0;
  label B1477, B1484, B1517, B1523, B1527, B1528, B1531, B1536;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1477: goto B1477;
      1484: goto B1484;
      1517: goto B1517;
      1523: goto B1523;
      1527: goto B1527;
      1528: goto B1528;
      1531: goto B1531;
      1536: goto B1536;
    else D.Trap('invalid continuation') end;
  B1477:
    D.Words[D.Global(3)] := 255;
    D.ResultWord(31289);
    PC := 1484;
    D.Enter(2,D.Frame^);
    Exit;
  B1484:
    v1 := D.Argument();
    D.Words[D.Global(2)] := v1;
    D.Words[D.Global(4)] := 4;
    D.Words[D.Global(5)] := 5;
    D.Words[D.Global(6)] := 6;
    D.Words[D.Global(7)] := 7;
    D.Words[D.Global(8)] := 0;
    v2 := D.Reserve(2);
    v3 := D.Pool()+18;
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 3;
    v4 := D.Pool()+19;
    v5 := D.Token(0,13);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(64);
    D.ResultWord(v5);
    PC := 1517;
    D.Invoke(D.Target(5),33);
    Exit;
  B1517:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Global(9)] := v1;
    if v1=0 then begin D.Step(1527); goto B1527 end else begin D.Step(1523); goto B1523 end;
  B1523:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1527:
    PC := 1528;
    D.Enter(8,D.Frame^);
    Exit;
  B1528:
    PC := 1531;
    D.Invoke(D.Target(4),1);
    Exit;
  B1531:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 1536;
    D.Invoke(D.Target(4),9);
    Exit;
  B1536:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    56..65: Routine1;
    66..94: Routine2;
    102..262: Routine3;
    263..787: Routine4;
    790..883: Routine5;
    885..1138: Routine6;
    1140..1225: Routine7;
    1227..1270: Routine8;
    1276..1306: Routine9;
    1307..1337: Routine10;
    1338..1349: Routine11;
    1352..1352: Routine12;
    1388..1472: Routine13;
    1477..1536: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
