unit ExAot114_DKwsScsi;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drvws/DKwsScsi.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init114(var Image: TCodeModule);
procedure Run114(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init114(var Image: TCodeModule);
  const DataBytes: array[0..119] of Byte = (
    68,75,119,115,83,99,115,105,0,0,0,0,24,4,0,0,27,4,0,0,57,4,0,0,57,4,0,0,57,4,0,0,
    53,4,0,0,46,4,0,0,36,4,0,0,57,4,0,0,30,4,0,0,33,4,0,0,61,4,0,0,0,0,0,0,
    100,107,48,0,0,0,0,0,62,4,0,0,40,0,0,0,13,2,0,0,149,2,0,0,50,3,0,0,93,3,0,0,
    136,3,0,0,151,3,0,0,185,3,0,0,2,4,0,0,6,0,0,0,2,0,0,0);

  begin with Image do begin
    Name := 'DKwsScsi'; Path := Name+'.pas';
    Pool := 18; Procs := 10; Code := Procs;
    Multi := 1; Extra := 2;
    Globals := 18; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 46;
    Imports[1].Target := 34;
    Imports[2].Target := 50;
    Imports[3].Target := 0;
    Imports[4].Target := 56;
    Imports[5].Target := 58;
    Imports[6].Target := 55;
  end end;

procedure Run114(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B40, B49, B523;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75, v76, v77, v78, v79, v80, v81, v82, v83, v84, v85, v86, v87, v88, v89, v90, v91, v92, v93, v94, v95, v96, v97, v98, v99, v100, v101, v102, v103, v104, v105, v106, v107, v108, v109, v110, v111, v112, v113, v114, v115, v116, v117, v118, v119, v120, v121, v122, v123, v124, v125, v126, v127, v128, v129, v130, v131, v132, v133, v134, v135, v136, v137, v138, v139, v140, v141, v142, v143, v144, v145, v146, v147, v148, v149, v150, v151, v152, v153, v154, v155, v156, v157, v158, v159, v160, v161, v162, v163, v164, v165, v166, v167, v168, v169, v170, v171, v172, v173, v174, v175, v176, v177, v178, v179, v180, v181, v182, v183, v184, v185, v186, v187, v188, v189, v190, v191, v192, v193, v194, v195, v196, v197, v198, v199, v200, v201, v202, v203, v204, v205, v206, v207, v208, v209, v210, v211, v212, v213: LongInt;
  begin
    case PC of
      40: goto B40;
      49: goto B49;
      523: goto B523;
    else D.Trap('invalid continuation') end;
  B40:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 7;
    D.ResultWord(v3);
    begin D.Step(49); goto B49 end;
  B49:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v2)+1)];
    v5 := D.Words[D.Check(Int64(v2)+2)];
    v6 := D.Words[D.Check(Int64(v2)+3)];
    v7 := LongInt(Int64(v2) + (4));
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := LongInt(RolDWord(Cardinal(v6),8 and 31));
    v9 := v5 or (v8);
    v10 := LongInt(RolDWord(Cardinal(v9),8 and 31));
    v11 := v4 or (v10);
    v12 := LongInt(RolDWord(Cardinal(v11),8 and 31));
    v13 := v3 or (v12);
    D.Words[D.Check(Int64(v1)+0)] := v13;
    v14 := LongInt(Int64(v1) + (1));
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := D.Words[D.Check(Int64(v15)+1)];
    v18 := D.Words[D.Check(Int64(v15)+2)];
    v19 := D.Words[D.Check(Int64(v15)+3)];
    v20 := LongInt(Int64(v15) + (4));
    D.Words[D.Check(D.Frame^+5)] := v20;
    v21 := LongInt(RolDWord(Cardinal(v19),8 and 31));
    v22 := v18 or (v21);
    v23 := LongInt(RolDWord(Cardinal(v22),8 and 31));
    v24 := v17 or (v23);
    v25 := LongInt(RolDWord(Cardinal(v24),8 and 31));
    v26 := v16 or (v25);
    D.Words[D.Check(Int64(v14)+0)] := v26;
    v27 := LongInt(Int64(v14) + (1));
    v28 := D.Words[D.Check(D.Frame^+5)];
    v29 := D.Words[D.Check(Int64(v28)+0)];
    v30 := D.Words[D.Check(Int64(v28)+1)];
    v31 := D.Words[D.Check(Int64(v28)+2)];
    v32 := D.Words[D.Check(Int64(v28)+3)];
    v33 := LongInt(Int64(v28) + (4));
    D.Words[D.Check(D.Frame^+5)] := v33;
    v34 := LongInt(RolDWord(Cardinal(v32),8 and 31));
    v35 := v31 or (v34);
    v36 := LongInt(RolDWord(Cardinal(v35),8 and 31));
    v37 := v30 or (v36);
    v38 := LongInt(RolDWord(Cardinal(v37),8 and 31));
    v39 := v29 or (v38);
    D.Words[D.Check(Int64(v27)+0)] := v39;
    v40 := LongInt(Int64(v27) + (1));
    v41 := D.Words[D.Check(D.Frame^+5)];
    v42 := D.Words[D.Check(Int64(v41)+0)];
    v43 := D.Words[D.Check(Int64(v41)+1)];
    v44 := D.Words[D.Check(Int64(v41)+2)];
    v45 := D.Words[D.Check(Int64(v41)+3)];
    v46 := LongInt(Int64(v41) + (4));
    D.Words[D.Check(D.Frame^+5)] := v46;
    v47 := LongInt(RolDWord(Cardinal(v45),8 and 31));
    v48 := v44 or (v47);
    v49 := LongInt(RolDWord(Cardinal(v48),8 and 31));
    v50 := v43 or (v49);
    v51 := LongInt(RolDWord(Cardinal(v50),8 and 31));
    v52 := v42 or (v51);
    D.Words[D.Check(Int64(v40)+0)] := v52;
    v53 := LongInt(Int64(v40) + (1));
    v54 := D.Words[D.Check(D.Frame^+5)];
    v55 := D.Words[D.Check(Int64(v54)+0)];
    v56 := D.Words[D.Check(Int64(v54)+1)];
    v57 := D.Words[D.Check(Int64(v54)+2)];
    v58 := D.Words[D.Check(Int64(v54)+3)];
    v59 := LongInt(Int64(v54) + (4));
    D.Words[D.Check(D.Frame^+5)] := v59;
    v60 := LongInt(RolDWord(Cardinal(v58),8 and 31));
    v61 := v57 or (v60);
    v62 := LongInt(RolDWord(Cardinal(v61),8 and 31));
    v63 := v56 or (v62);
    v64 := LongInt(RolDWord(Cardinal(v63),8 and 31));
    v65 := v55 or (v64);
    D.Words[D.Check(Int64(v53)+0)] := v65;
    v66 := LongInt(Int64(v53) + (1));
    v67 := D.Words[D.Check(D.Frame^+5)];
    v68 := D.Words[D.Check(Int64(v67)+0)];
    v69 := D.Words[D.Check(Int64(v67)+1)];
    v70 := D.Words[D.Check(Int64(v67)+2)];
    v71 := D.Words[D.Check(Int64(v67)+3)];
    v72 := LongInt(Int64(v67) + (4));
    D.Words[D.Check(D.Frame^+5)] := v72;
    v73 := LongInt(RolDWord(Cardinal(v71),8 and 31));
    v74 := v70 or (v73);
    v75 := LongInt(RolDWord(Cardinal(v74),8 and 31));
    v76 := v69 or (v75);
    v77 := LongInt(RolDWord(Cardinal(v76),8 and 31));
    v78 := v68 or (v77);
    D.Words[D.Check(Int64(v66)+0)] := v78;
    v79 := LongInt(Int64(v66) + (1));
    v80 := D.Words[D.Check(D.Frame^+5)];
    v81 := D.Words[D.Check(Int64(v80)+0)];
    v82 := D.Words[D.Check(Int64(v80)+1)];
    v83 := D.Words[D.Check(Int64(v80)+2)];
    v84 := D.Words[D.Check(Int64(v80)+3)];
    v85 := LongInt(Int64(v80) + (4));
    D.Words[D.Check(D.Frame^+5)] := v85;
    v86 := LongInt(RolDWord(Cardinal(v84),8 and 31));
    v87 := v83 or (v86);
    v88 := LongInt(RolDWord(Cardinal(v87),8 and 31));
    v89 := v82 or (v88);
    v90 := LongInt(RolDWord(Cardinal(v89),8 and 31));
    v91 := v81 or (v90);
    D.Words[D.Check(Int64(v79)+0)] := v91;
    v92 := LongInt(Int64(v79) + (1));
    v93 := D.Words[D.Check(D.Frame^+5)];
    v94 := D.Words[D.Check(Int64(v93)+0)];
    v95 := D.Words[D.Check(Int64(v93)+1)];
    v96 := D.Words[D.Check(Int64(v93)+2)];
    v97 := D.Words[D.Check(Int64(v93)+3)];
    v98 := LongInt(Int64(v93) + (4));
    D.Words[D.Check(D.Frame^+5)] := v98;
    v99 := LongInt(RolDWord(Cardinal(v97),8 and 31));
    v100 := v96 or (v99);
    v101 := LongInt(RolDWord(Cardinal(v100),8 and 31));
    v102 := v95 or (v101);
    v103 := LongInt(RolDWord(Cardinal(v102),8 and 31));
    v104 := v94 or (v103);
    D.Words[D.Check(Int64(v92)+0)] := v104;
    v105 := LongInt(Int64(v92) + (1));
    v106 := D.Words[D.Check(D.Frame^+5)];
    v107 := D.Words[D.Check(Int64(v106)+0)];
    v108 := D.Words[D.Check(Int64(v106)+1)];
    v109 := D.Words[D.Check(Int64(v106)+2)];
    v110 := D.Words[D.Check(Int64(v106)+3)];
    v111 := LongInt(Int64(v106) + (4));
    D.Words[D.Check(D.Frame^+5)] := v111;
    v112 := LongInt(RolDWord(Cardinal(v110),8 and 31));
    v113 := v109 or (v112);
    v114 := LongInt(RolDWord(Cardinal(v113),8 and 31));
    v115 := v108 or (v114);
    v116 := LongInt(RolDWord(Cardinal(v115),8 and 31));
    v117 := v107 or (v116);
    D.Words[D.Check(Int64(v105)+0)] := v117;
    v118 := LongInt(Int64(v105) + (1));
    v119 := D.Words[D.Check(D.Frame^+5)];
    v120 := D.Words[D.Check(Int64(v119)+0)];
    v121 := D.Words[D.Check(Int64(v119)+1)];
    v122 := D.Words[D.Check(Int64(v119)+2)];
    v123 := D.Words[D.Check(Int64(v119)+3)];
    v124 := LongInt(Int64(v119) + (4));
    D.Words[D.Check(D.Frame^+5)] := v124;
    v125 := LongInt(RolDWord(Cardinal(v123),8 and 31));
    v126 := v122 or (v125);
    v127 := LongInt(RolDWord(Cardinal(v126),8 and 31));
    v128 := v121 or (v127);
    v129 := LongInt(RolDWord(Cardinal(v128),8 and 31));
    v130 := v120 or (v129);
    D.Words[D.Check(Int64(v118)+0)] := v130;
    v131 := LongInt(Int64(v118) + (1));
    v132 := D.Words[D.Check(D.Frame^+5)];
    v133 := D.Words[D.Check(Int64(v132)+0)];
    v134 := D.Words[D.Check(Int64(v132)+1)];
    v135 := D.Words[D.Check(Int64(v132)+2)];
    v136 := D.Words[D.Check(Int64(v132)+3)];
    v137 := LongInt(Int64(v132) + (4));
    D.Words[D.Check(D.Frame^+5)] := v137;
    v138 := LongInt(RolDWord(Cardinal(v136),8 and 31));
    v139 := v135 or (v138);
    v140 := LongInt(RolDWord(Cardinal(v139),8 and 31));
    v141 := v134 or (v140);
    v142 := LongInt(RolDWord(Cardinal(v141),8 and 31));
    v143 := v133 or (v142);
    D.Words[D.Check(Int64(v131)+0)] := v143;
    v144 := LongInt(Int64(v131) + (1));
    v145 := D.Words[D.Check(D.Frame^+5)];
    v146 := D.Words[D.Check(Int64(v145)+0)];
    v147 := D.Words[D.Check(Int64(v145)+1)];
    v148 := D.Words[D.Check(Int64(v145)+2)];
    v149 := D.Words[D.Check(Int64(v145)+3)];
    v150 := LongInt(Int64(v145) + (4));
    D.Words[D.Check(D.Frame^+5)] := v150;
    v151 := LongInt(RolDWord(Cardinal(v149),8 and 31));
    v152 := v148 or (v151);
    v153 := LongInt(RolDWord(Cardinal(v152),8 and 31));
    v154 := v147 or (v153);
    v155 := LongInt(RolDWord(Cardinal(v154),8 and 31));
    v156 := v146 or (v155);
    D.Words[D.Check(Int64(v144)+0)] := v156;
    v157 := LongInt(Int64(v144) + (1));
    v158 := D.Words[D.Check(D.Frame^+5)];
    v159 := D.Words[D.Check(Int64(v158)+0)];
    v160 := D.Words[D.Check(Int64(v158)+1)];
    v161 := D.Words[D.Check(Int64(v158)+2)];
    v162 := D.Words[D.Check(Int64(v158)+3)];
    v163 := LongInt(Int64(v158) + (4));
    D.Words[D.Check(D.Frame^+5)] := v163;
    v164 := LongInt(RolDWord(Cardinal(v162),8 and 31));
    v165 := v161 or (v164);
    v166 := LongInt(RolDWord(Cardinal(v165),8 and 31));
    v167 := v160 or (v166);
    v168 := LongInt(RolDWord(Cardinal(v167),8 and 31));
    v169 := v159 or (v168);
    D.Words[D.Check(Int64(v157)+0)] := v169;
    v170 := LongInt(Int64(v157) + (1));
    v171 := D.Words[D.Check(D.Frame^+5)];
    v172 := D.Words[D.Check(Int64(v171)+0)];
    v173 := D.Words[D.Check(Int64(v171)+1)];
    v174 := D.Words[D.Check(Int64(v171)+2)];
    v175 := D.Words[D.Check(Int64(v171)+3)];
    v176 := LongInt(Int64(v171) + (4));
    D.Words[D.Check(D.Frame^+5)] := v176;
    v177 := LongInt(RolDWord(Cardinal(v175),8 and 31));
    v178 := v174 or (v177);
    v179 := LongInt(RolDWord(Cardinal(v178),8 and 31));
    v180 := v173 or (v179);
    v181 := LongInt(RolDWord(Cardinal(v180),8 and 31));
    v182 := v172 or (v181);
    D.Words[D.Check(Int64(v170)+0)] := v182;
    v183 := LongInt(Int64(v170) + (1));
    v184 := D.Words[D.Check(D.Frame^+5)];
    v185 := D.Words[D.Check(Int64(v184)+0)];
    v186 := D.Words[D.Check(Int64(v184)+1)];
    v187 := D.Words[D.Check(Int64(v184)+2)];
    v188 := D.Words[D.Check(Int64(v184)+3)];
    v189 := LongInt(Int64(v184) + (4));
    D.Words[D.Check(D.Frame^+5)] := v189;
    v190 := LongInt(RolDWord(Cardinal(v188),8 and 31));
    v191 := v187 or (v190);
    v192 := LongInt(RolDWord(Cardinal(v191),8 and 31));
    v193 := v186 or (v192);
    v194 := LongInt(RolDWord(Cardinal(v193),8 and 31));
    v195 := v185 or (v194);
    D.Words[D.Check(Int64(v183)+0)] := v195;
    v196 := LongInt(Int64(v183) + (1));
    v197 := D.Words[D.Check(D.Frame^+5)];
    v198 := D.Words[D.Check(Int64(v197)+0)];
    v199 := D.Words[D.Check(Int64(v197)+1)];
    v200 := D.Words[D.Check(Int64(v197)+2)];
    v201 := D.Words[D.Check(Int64(v197)+3)];
    v202 := LongInt(Int64(v197) + (4));
    D.Words[D.Check(D.Frame^+5)] := v202;
    v203 := LongInt(RolDWord(Cardinal(v201),8 and 31));
    v204 := v200 or (v203);
    v205 := LongInt(RolDWord(Cardinal(v204),8 and 31));
    v206 := v199 or (v205);
    v207 := LongInt(RolDWord(Cardinal(v206),8 and 31));
    v208 := v198 or (v207);
    D.Words[D.Check(Int64(v196)+0)] := v208;
    v209 := LongInt(Int64(v196) + (1));
    v210 := D.Words[D.Check(D.Frame^+6)];
    v211 := LongInt(Int64(v210) + (1));
    D.Words[D.Check(D.Frame^+6)] := v211;
    v212 := D.Words[D.Check(D.Frame^+7)];
    v213 := Ord(v211 > v212);
    D.ResultWord(v209);
    if v213=0 then begin D.Step(49); goto B49 end else begin D.Step(523); goto B523 end;
  B523:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B525, B543, B548, B556, B593, B601, B606, B611, B616, B622, B630, B640, B648, B660;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      525: goto B525;
      543: goto B543;
      548: goto B548;
      556: goto B556;
      593: goto B593;
      601: goto B601;
      606: goto B606;
      611: goto B611;
      616: goto B616;
      622: goto B622;
      630: goto B630;
      640: goto B640;
      648: goto B648;
      660: goto B660;
    else D.Trap('invalid continuation') end;
  B525:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+6)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Words[D.Check(D.Frame^+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+2)] := 0;
    begin D.Step(543); goto B543 end;
  B543:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(660); goto B660 end else begin D.Step(548); goto B548 end;
  B548:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (3);
    v4 := Ord(v3 = 3);
    if v4=0 then begin D.Step(548); goto B548 end else begin D.Step(556); goto B556 end;
  B556:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v2)+1)] := 8;
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := SarLongInt(v4,16 and 31);
    D.Words[D.Check(Int64(v3)+2)] := v5;
    v6 := D.Words[D.Global(5)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := SarLongInt(v7,8 and 31);
    D.Words[D.Check(Int64(v6)+3)] := v8;
    v9 := D.Words[D.Global(5)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v9)+4)] := v10;
    v11 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v11)+5)] := 1;
    v12 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v12)+6)] := 0;
    v13 := D.Words[D.Global(5)];
    v14 := LongInt(Int64(v13) + (519));
    D.Words[D.Check(Int64(v14)+0)] := 255;
    v15 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v15)+0)] := 2;
    begin D.Step(593); goto B593 end;
  B593:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (3);
    v4 := Ord(v3 = 3);
    if v4=0 then begin D.Step(593); goto B593 end else begin D.Step(601); goto B601 end;
  B601:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(616); goto B616 end else begin D.Step(606); goto B606 end;
  B606:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 611;
    D.Enter(1,D.Frame^);
    Exit;
  B611:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],128);
    begin D.Step(616); goto B616 end;
  B616:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (8);
    if v3=0 then begin D.Step(630); goto B630 end else begin D.Step(622); goto B622 end;
  B622:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := -2147483135;
    D.ReturnFrame();
    Exit;
  B630:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+(519))];
    v3 := v2 and (30);
    if v3=0 then begin D.Step(648); goto B648 end else begin D.Step(640); goto B640 end;
  B640:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := -2147483647;
    D.ReturnFrame();
    Exit;
  B648:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (6));
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(543); goto B543 end;
  B660:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B661, B681, B686, B694, B732, B750, B761, B769, B775, B783, B793, B801, B817;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      661: goto B661;
      681: goto B681;
      686: goto B686;
      694: goto B694;
      732: goto B732;
      750: goto B750;
      761: goto B761;
      769: goto B769;
      775: goto B775;
      783: goto B783;
      793: goto B793;
      801: goto B801;
      817: goto B817;
    else D.Trap('invalid continuation') end;
  B661:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+6)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Words[D.Check(D.Frame^+10)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+2)] := 0;
    begin D.Step(681); goto B681 end;
  B681:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(817); goto B817 end else begin D.Step(686); goto B686 end;
  B686:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (3);
    v4 := Ord(v3 = 3);
    if v4=0 then begin D.Step(686); goto B686 end else begin D.Step(694); goto B694 end;
  B694:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v2)+1)] := 10;
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := SarLongInt(v4,16 and 31);
    D.Words[D.Check(Int64(v3)+2)] := v5;
    v6 := D.Words[D.Global(5)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := SarLongInt(v7,8 and 31);
    D.Words[D.Check(Int64(v6)+3)] := v8;
    v9 := D.Words[D.Global(5)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v9)+4)] := v10;
    v11 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v11)+5)] := 1;
    v12 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v12)+6)] := 0;
    v13 := D.Words[D.Global(5)];
    v14 := LongInt(Int64(v13) + (7));
    D.Words[D.Check(D.Frame^+8)] := v14;
    v15 := LongInt(Int64(v14) + (512));
    D.Words[D.Check(D.Frame^+9)] := v15;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(732); goto B732 end;
  B732:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := Ord(v8 = v9);
    if v10=0 then begin D.Step(732); goto B732 end else begin D.Step(750); goto B750 end;
  B750:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (519));
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v3 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v3)+0)] := 2;
    begin D.Step(761); goto B761 end;
  B761:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (3);
    v4 := Ord(v3 = 3);
    if v4=0 then begin D.Step(761); goto B761 end else begin D.Step(769); goto B769 end;
  B769:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (8);
    if v3=0 then begin D.Step(783); goto B783 end else begin D.Step(775); goto B775 end;
  B775:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := -2147483135;
    D.ReturnFrame();
    Exit;
  B783:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+(519))];
    v3 := v2 and (30);
    if v3=0 then begin D.Step(801); goto B801 end else begin D.Step(793); goto B793 end;
  B793:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := -2147483647;
    D.ReturnFrame();
    Exit;
  B801:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (6));
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Check(Int64(v5)+128);
    D.Words[D.Check(D.Frame^+10)] := v6;
    begin D.Step(681); goto B681 end;
  B817:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B818, B831, B836, B841, B843, B851, B853, B855, B856;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      818: goto B818;
      831: goto B831;
      836: goto B836;
      841: goto B841;
      843: goto B843;
      851: goto B851;
      853: goto B853;
      855: goto B855;
      856: goto B856;
    else D.Trap('invalid continuation') end;
  B818:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 8;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(836); goto B836 end else begin D.Step(831); goto B831 end;
  B831:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B836:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Global(3)];
    Inc(D.Words[D.Check(v2)],v3);
    begin D.Step(841); goto B841 end;
  B841:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 843;
    D.Enter(2,D.Frame^);
    Exit;
  B843:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(853); goto B853 end end else begin D.Step(851); goto B851 end;
  B851:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(853); goto B853 end;
  B853:
    v1 := D.Argument();
    if v1=0 then begin D.Step(856); goto B856 end else begin D.Step(855); goto B855 end;
  B855:
    D.ReturnFrame();
    Exit;
  B856:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    begin D.Step(841); goto B841 end;
  end;
  procedure Routine5;
  label B861, B874, B879, B884, B886, B894, B896, B898, B899;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      861: goto B861;
      874: goto B874;
      879: goto B879;
      884: goto B884;
      886: goto B886;
      894: goto B894;
      896: goto B896;
      898: goto B898;
      899: goto B899;
    else D.Trap('invalid continuation') end;
  B861:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 8;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(879); goto B879 end else begin D.Step(874); goto B874 end;
  B874:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B879:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Global(3)];
    Inc(D.Words[D.Check(v2)],v3);
    begin D.Step(884); goto B884 end;
  B884:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 886;
    D.Enter(3,D.Frame^);
    Exit;
  B886:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(896); goto B896 end end else begin D.Step(894); goto B894 end;
  B894:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(896); goto B896 end;
  B896:
    v1 := D.Argument();
    if v1=0 then begin D.Step(899); goto B899 end else begin D.Step(898); goto B898 end;
  B898:
    D.ReturnFrame();
    Exit;
  B899:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    begin D.Step(884); goto B884 end;
  end;
  procedure Routine6;
  label B904, B918;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      904: goto B904;
      918: goto B918;
    else D.Trap('invalid continuation') end;
  B904:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Words[D.Global(3)];
    Inc(D.Words[D.Check(v3)],v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+4)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+6)] := 1;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    PC := 918;
    D.Enter(2,D.Frame^);
    Exit;
  B918:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B919;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      919: goto B919;
    else D.Trap('invalid continuation') end;
  B919:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+3)] := 37;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v3)+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v5)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+6)] := 512;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+5)] := 9;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Global(2)];
    v11 := SarLongInt(v10,1 and 31);
    D.Words[D.Check(Int64(v9)+7)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v12)+9)] := 0;
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v13)+8)] := 2;
    v14 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v14)+10)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B953, B969, B973, B975, B979, B980, B988, B996, B1002, B1004, B1005;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      953: goto B953;
      969: goto B969;
      973: goto B973;
      975: goto B975;
      979: goto B979;
      980: goto B980;
      988: goto B988;
      996: goto B996;
      1002: goto B1002;
      1004: goto B1004;
      1005: goto B1005;
    else D.Trap('invalid continuation') end;
  B953:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+6)] := 1;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+3)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    PC := 969;
    D.Enter(2,D.Frame^);
    Exit;
  B969:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(975); goto B975 end else begin D.Step(973); goto B973 end;
  B973:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 975;
    D.Enter(2,D.Frame^);
    Exit;
  B975:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(980); goto B980 end else begin D.Step(979); goto B979 end;
  B979:
    D.ReturnFrame();
    Exit;
  B980:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,8)];
    v3 := Ord(v2 <> 88);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1002); goto B1002 end end else begin D.Step(988); goto B988 end;
  B988:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,9)];
    v3 := Ord(v2 <> 68);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1002); goto B1002 end end else begin D.Step(996); goto B996 end;
  B996:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,10)];
    v3 := Ord(v2 <> 48);
    D.ResultWord(v3);
    begin D.Step(1002); goto B1002 end;
  B1002:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1005); goto B1005 end else begin D.Step(1004); goto B1004 end;
  B1004:
    D.ReturnFrame();
    Exit;
  B1005:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,12)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,13)];
    v5 := LongInt(Cardinal(v4) shl (8 and 31));
    v6 := LongInt(Int64(v2) + (v5));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Bytes[D.ByteIndex(v7,16)];
    v9 := LongInt(Int64(v6) * (v8));
    D.Words[D.Global(2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Bytes[D.ByteIndex(v10,18)];
    D.Words[D.Global(3)] := v11;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1026, B1045, B1048, B1050, B1051, B1053, B1054, B1056, B1057, B1059, B1060, B1069, B1070, B1077, B1079, B1080, B1081, B1085;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1026: goto B1026;
      1045: goto B1045;
      1048: goto B1048;
      1050: goto B1050;
      1051: goto B1051;
      1053: goto B1053;
      1054: goto B1054;
      1056: goto B1056;
      1057: goto B1057;
      1059: goto B1059;
      1060: goto B1060;
      1069: goto B1069;
      1070: goto B1070;
      1077: goto B1077;
      1079: goto B1079;
      1080: goto B1080;
      1081: goto B1081;
      1085: goto B1085;
    else D.Trap('invalid continuation') end;
  B1026:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+3;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) - (3));
    v7 := Ord((v6>=0) and (v6<=11));
    D.ResultWord(v6);
    if v7=0 then begin D.Step(1080); goto B1080 end else begin D.Step(1045); goto B1045 end;
  B1045:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1048:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1050;
    D.Enter(4,D.Frame^);
    Exit;
  B1050:
    D.ReturnFrame();
    Exit;
  B1051:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1053;
    D.Enter(5,D.Frame^);
    Exit;
  B1053:
    D.ReturnFrame();
    Exit;
  B1054:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1056;
    D.Enter(6,D.Frame^);
    Exit;
  B1056:
    D.ReturnFrame();
    Exit;
  B1057:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1059;
    D.Enter(8,D.Frame^);
    Exit;
  B1059:
    D.ReturnFrame();
    Exit;
  B1060:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := 84253;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1069;
    D.Enter(6,D.Frame^);
    Exit;
  B1069:
    D.ReturnFrame();
    Exit;
  B1070:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Global(3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Global(2)] := v4;
    D.ReturnFrame();
    Exit;
  B1077:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1079;
    D.Enter(7,D.Frame^);
    Exit;
  B1079:
    D.ReturnFrame();
    Exit;
  B1080:
    v1 := D.Argument();
    begin D.Step(1081); goto B1081 end;
  B1081:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 133;
    begin D.Step(1085); goto B1085 end;
  B1085:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1086, B1106, B1112, B1118, B1120, B1129, B1131, B1138, B1155, B1163, B1191, B1206, B1209, B1213, B1216, B1219, B1224;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1086: goto B1086;
      1106: goto B1106;
      1112: goto B1112;
      1118: goto B1118;
      1120: goto B1120;
      1129: goto B1129;
      1131: goto B1131;
      1138: goto B1138;
      1155: goto B1155;
      1163: goto B1163;
      1191: goto B1191;
      1206: goto B1206;
      1209: goto B1209;
      1213: goto B1213;
      1216: goto B1216;
      1219: goto B1219;
      1224: goto B1224;
    else D.Trap('invalid continuation') end;
  B1086:
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(8)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(9)] := v1;
    v2 := D.ExternalWord(D.Target(7),1);
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Global(8);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(v4);
    PC := 1106;
    D.Invoke(D.Target(7),1);
    Exit;
  B1106:
    v1 := D.ExternalWord(D.Target(7),3);
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1118); goto B1118 end end else begin D.Step(1112); goto B1112 end;
  B1112:
    v1 := D.Pool()+15;
    v2 := D.Words[D.Global(8)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(1118); goto B1118 end;
  B1118:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1131); goto B1131 end else begin D.Step(1120); goto B1120 end;
  B1120:
    v1 := D.Words[D.Global(6)];
    v2 := D.Pool()+16;
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 1129;
    D.Invoke(D.Target(6),3);
    Exit;
  B1129:
    begin D.Step(1138); goto B1138 end;
  B1131:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1138;
    D.Invoke(D.Target(6),3);
    Exit;
  B1138:
    D.Words[D.Global(5)] := 8391680;
    D.Words[D.Global(4)] := 8395776;
    v1 := D.Words[D.Check(Int64(8395776)+0)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1163); goto B1163 end else begin D.Step(1155); goto B1155 end;
  B1155:
    D.ResultWord(-2147483391);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1163:
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(2)] := 84254;
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 7;
    v3 := D.Pool()+17;
    v4 := D.Token(0,9);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(64);
    D.ResultWord(v4);
    PC := 1191;
    D.Invoke(D.Target(5),33);
    Exit;
  B1191:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Global(7)] := v1;
    v2 := D.ExternalWord(D.Target(7),1);
    v3 := D.Check(Int64(v2)+22);
    v4 := D.Words[D.Global(6)];
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(v4);
    D.ResultWord(7);
    D.ResultWord(1);
    PC := 1206;
    D.Invoke(D.Target(7),4);
    Exit;
  B1206:
    v1 := D.Words[D.Global(7)];
    if v1=0 then begin D.Step(1213); goto B1213 end else begin D.Step(1209); goto B1209 end;
  B1209:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1213:
    PC := 1216;
    D.Invoke(D.Target(7),8);
    Exit;
  B1216:
    PC := 1219;
    D.Invoke(D.Target(4),1);
    Exit;
  B1219:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 1224;
    D.Invoke(D.Target(4),9);
    Exit;
  B1224:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    40..523: Routine1;
    525..660: Routine2;
    661..817: Routine3;
    818..856: Routine4;
    861..899: Routine5;
    904..918: Routine6;
    919..919: Routine7;
    953..1005: Routine8;
    1026..1085: Routine9;
    1086..1224: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
