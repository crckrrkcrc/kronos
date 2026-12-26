unit ExAot178_mxscan_cyr;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from mx/mxscan.cyr.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init178(var Image: TCodeModule);
procedure Run178(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init178(var Image: TCodeModule);
  const DataBytes: array[0..4823] of Byte = (
    109,120,83,99,97,110,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,
    1,1,0,0,0,0,0,1,0,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,
    1,1,1,0,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,
    1,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,
    1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,
    1,1,1,1,1,1,1,0,37,100,0,0,36,42,42,42,42,42,42,36,0,0,0,0,0,0,0,0,61,32,35,32,
    48,50,60,32,62,32,60,61,62,61,42,32,48,56,48,57,47,32,45,32,43,32,60,60,62,62,49,53,49,54,49,55,
    49,56,49,57,50,48,50,49,50,50,50,51,50,52,59,32,50,54,50,55,50,56,50,57,51,48,51,49,51,50,51,51,
    51,52,51,53,51,54,94,32,46,32,58,32,91,32,93,32,40,32,41,32,123,32,125,32,44,32,46,46,58,61,0,0,
    36,73,68,69,78,84,36,0,117,110,107,110,111,119,110,32,115,121,109,98,111,108,32,35,37,100,0,0,0,0,0,0,
    149,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,
    153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,
    153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,
    153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,139,8,0,0,153,8,0,0,
    155,8,0,0,38,8,0,0,76,7,0,0,150,7,0,0,153,8,0,0,153,8,0,0,116,7,0,0,76,7,0,0,
    21,8,0,0,141,7,0,0,83,7,0,0,79,7,0,0,136,7,0,0,154,7,0,0,191,7,0,0,87,7,0,0,
    73,7,0,0,73,7,0,0,73,7,0,0,73,7,0,0,73,7,0,0,73,7,0,0,73,7,0,0,73,7,0,0,
    73,7,0,0,73,7,0,0,173,7,0,0,131,7,0,0,237,7,0,0,146,7,0,0,209,7,0,0,38,8,0,0,
    153,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,
    38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,
    38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,
    38,8,0,0,38,8,0,0,38,8,0,0,91,7,0,0,153,8,0,0,96,7,0,0,111,7,0,0,38,8,0,0,
    153,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,
    38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,
    38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,
    38,8,0,0,38,8,0,0,38,8,0,0,101,7,0,0,126,7,0,0,106,7,0,0,121,7,0,0,153,8,0,0,
    153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,
    153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,
    153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,
    153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,
    153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,
    153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,
    153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,
    153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,153,8,0,0,
    38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,
    38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,
    38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,
    38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,153,8,0,0,153,8,0,0,
    38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,
    38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,
    38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,
    38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,38,8,0,0,66,89,0,0,73,70,0,0,
    68,79,0,0,79,70,0,0,73,78,0,0,84,79,0,0,79,82,0,0,67,79,68,69,0,0,0,0,70,79,82,0,
    68,73,86,0,69,78,68,0,77,79,68,0,78,79,84,0,83,69,84,0,86,65,82,0,67,65,83,69,0,0,0,0,
    69,76,83,69,0,0,0,0,69,88,73,84,0,0,0,0,70,82,79,77,0,0,0,0,76,79,79,80,0,0,0,0,
    84,72,69,78,0,0,0,0,84,89,80,69,0,0,0,0,87,73,84,72,0,0,0,0,65,82,82,65,89,0,0,0,
    66,69,71,73,78,0,0,0,67,79,78,83,84,0,0,0,69,76,83,73,70,0,0,0,85,78,84,73,76,0,0,0,
    87,72,73,76,69,0,0,0,69,88,80,79,82,84,0,0,73,77,80,79,82,84,0,0,77,79,68,85,76,69,0,0,
    82,69,67,79,82,68,0,0,82,69,80,69,65,84,0,0,80,79,73,78,84,69,82,0,82,69,84,85,82,78,0,0,
    80,82,79,67,69,68,85,82,69,0,0,0,70,79,82,87,65,82,68,0,81,85,65,76,73,70,73,69,68,0,0,0,
    68,69,70,73,78,73,84,73,79,78,0,0,65,78,68,0,83,69,81,0,86,65,76,0,73,77,80,76,69,77,69,78,
    84,65,84,73,79,78,0,0,68,89,78,65,82,82,0,0,82,69,77,0,42,49,0,0,42,50,0,0,37,115,0,0,
    37,115,32,37,115,0,0,0,239,244,236,225,228,235,225,46,0,0,0,0,0,0,0,0,240,197,210,197,208,207,204,206,
    197,206,193,32,200,197,219,32,212,193,194,204,201,195,193,32,40,211,204,201,219,203,207,205,32,205,206,207,199,207,32,201,
    205,197,206,41,0,0,0,0,240,197,210,197,208,207,204,206,197,206,201,197,32,211,212,197,203,193,32,215,217,210,193,214,
    197,206,201,202,33,0,0,0,238,197,207,214,201,196,193,206,206,217,202,32,203,207,206,197,195,32,201,211,200,207,196,206,
    207,199,207,32,212,197,203,211,212,193,33,0,239,219,201,194,203,193,32,215,32,218,193,199,207,204,207,215,203,197,32,205,
    207,196,213,204,209,0,0,0,239,214,201,196,193,204,211,209,32,201,196,197,206,212,201,198,201,203,193,212,207,210,0,0,
    228,207,204,214,206,207,32,194,217,212,216,32,201,205,209,32,194,204,207,203,193,0,0,0,238,197,208,210,193,215,201,204,
    216,206,217,202,32,40,206,197,203,207,206,211,212,193,206,212,206,217,202,41,32,201,204,201,32,215,217,210,207,214,196,197,
    206,206,217,202,32,207,212,210,197,218,207,203,0,0,0,0,242,193,218,205,193,200,32,205,197,212,207,203,32,207,208,197,
    210,193,212,207,210,193,32,215,217,194,207,210,193,32,62,32,50,53,54,32,0,0,0,0,239,212,211,213,212,211,212,215,
    213,197,212,32,39,104,39,32,208,207,211,204,197,32,219,197,211,212,206,193,196,195,193,212,197,210,201,222,206,207,199,207,
    0,0,0,0,238,197,218,193,203,210,217,212,193,209,32,201,204,201,32,211,204,201,219,203,207,205,32,196,204,201,206,206,
    193,209,32,211,212,210,207,203,193,33,0,0,238,197,208,207,206,209,212,206,217,202,32,218,206,193,203,32,201,199,206,207,
    210,201,210,213,197,212,211,209,0,0,0,0,238,197,215,201,196,201,205,217,202,32,207,194,223,197,203,212,0,0,0,0,
    240,207,215,212,207,210,206,207,32,207,194,223,209,215,204,197,206,0,0,0,238,197,210,197,193,204,201,218,207,215,193,206,
    207,0,0,0,242,197,203,213,210,211,201,215,206,207,197,32,207,208,210,197,196,197,204,197,206,201,197,32,207,194,223,197,
    203,212,193,0,239,214,201,196,193,204,211,209,32,211,201,205,215,207,204,0,228,207,204,214,197,206,32,194,217,212,216,32,
    212,201,208,0,238,197,196,207,208,213,211,212,201,205,207,197,32,208,210,197,207,194,210,193,218,207,215,193,206,201,197,32,
    212,201,208,193,0,0,0,0,244,201,208,217,32,206,197,211,207,215,205,197,211,212,201,205,217,0,0,0,228,207,204,214,
    197,206,32,194,217,212,216,32,211,203,193,204,209,210,206,217,202,32,212,201,208,0,0,0,239,219,201,194,203,193,32,215,
    32,203,207,206,211,212,210,213,203,212,207,210,197,32,212,201,208,193,0,0,228,207,204,214,197,206,32,194,217,212,216,32,
    208,210,207,211,212,207,202,32,40,49,32,211,204,207,215,207,41,32,212,201,208,0,0,0,238,197,208,210,193,215,201,204,
    216,206,207,197,32,203,207,206,211,212,193,206,212,206,207,197,32,215,217,210,193,214,197,206,201,197,0,0,238,197,208,210,
    193,215,201,204,216,206,207,197,32,215,217,210,193,214,197,206,201,197,0,0,228,207,204,214,206,193,32,194,217,212,216,32,
    208,197,210,197,205,197,206,206,193,209,0,0,228,207,204,214,197,206,32,194,217,212,216,32,205,193,211,211,201,215,0,0,
    238,197,32,207,194,204,193,196,193,197,212,32,193,196,210,197,211,207,205,0,238,197,32,207,194,204,193,196,193,197,212,32,
    218,206,193,222,197,206,201,197,205,0,0,0,228,207,204,214,206,193,32,194,217,212,216,32,218,193,208,201,211,216,0,0,
    243,204,201,219,203,207,205,32,211,204,207,214,206,207,197,32,213,211,204,207,215,206,207,197,32,215,217,210,193,214,197,206,
    201,197,0,0,239,214,201,196,193,204,207,211,216,32,203,207,206,211,212,193,206,212,206,207,197,32,215,217,210,193,214,197,
    206,201,197,0,239,214,201,196,193,204,211,209,32,207,208,197,210,193,212,207,210,0,0,0,239,219,201,194,203,193,32,215,
    32,207,208,201,211,193,206,201,209,200,0,0,238,197,196,207,208,213,211,212,201,205,207,32,215,32,207,208,210,197,196,197,
    204,209,192,221,197,205,32,205,207,196,213,204,197,0,0,0,238,197,196,207,208,213,211,212,201,205,207,197,32,201,211,208,
    207,204,216,218,207,215,193,206,201,197,32,198,207,210,205,193,204,216,206,207,199,207,32,212,201,208,193,0,247,217,218,207,
    215,32,208,210,207,195,197,196,213,210,217,32,215,32,215,217,210,193,214,197,206,201,201,0,240,197,210,197,205,197,206,206,
    193,209,32,195,201,203,204,193,32,196,207,204,214,206,193,32,194,217,212,216,32,204,207,203,193,204,216,206,207,202,0,0,
    69,88,73,84,32,215,206,197,32,76,79,79,80,39,193,0,252,212,207,32,206,197,32,205,207,196,213,204,216,0,0,0,
    238,197,208,210,193,215,201,204,216,206,217,202,32,215,217,218,207,215,0,0,247,217,200,207,196,32,218,193,32,199,210,193,
    206,201,195,217,32,196,201,193,208,193,218,207,206,193,0,0,244,193,203,193,209,32,205,197,212,203,193,32,213,214,197,32,
    194,217,204,193,0,0,0,0,247,217,218,207,215,32,198,213,206,203,195,201,201,32,215,32,208,207,218,201,195,201,201,32,
    207,208,197,210,193,212,207,210,193,0,0,0,252,203,211,208,207,210,212,32,206,197,215,207,218,205,207,214,197,206,46,32,
    239,194,223,197,203,212,32,213,214,197,32,207,194,223,209,215,204,197,206,0,235,207,196,32,218,193,208,201,211,217,215,193,
    197,212,211,209,32,194,193,202,212,193,205,201,33,32,91,48,46,46,48,70,70,104,93,0,238,197,208,210,193,215,201,204,
    216,206,207,197,32,222,201,211,204,207,32,208,193,210,193,205,197,212,210,207,215,0,0,0,252,212,207,32,206,197,32,208,
    210,207,195,197,196,213,210,193,0,0,0,0,228,207,204,214,197,206,32,194,217,212,216,32,212,201,208,32,213,203,193,218,
    193,212,197,204,209,0,0,0,228,207,204,214,197,206,32,194,217,212,216,32,212,201,208,32,205,206,207,214,197,211,212,215,
    193,0,0,0,82,69,84,85,82,78,32,205,207,214,206,207,32,208,201,211,193,212,216,32,212,207,204,216,203,207,32,215,
    32,208,210,207,195,197,196,213,210,197,0,0,240,197,210,197,208,207,204,206,197,206,201,197,32,40,201,211,222,197,210,208,
    193,206,201,197,41,32,215,32,203,207,206,211,212,193,206,212,206,207,205,32,215,217,210,193,214,197,206,201,201,0,0,0,
    239,219,201,194,203,193,32,215,32,218,193,199,207,204,207,215,203,197,32,211,201,205,198,193,202,204,193,0,238,197,203,207,
    210,210,197,203,212,206,193,209,32,215,197,210,211,201,209,32,211,201,205,198,193,202,204,193,0,0,0,0,228,207,211,212,
    213,208,32,203,32,196,197,211,203,210,201,208,212,207,210,213,32,212,207,204,216,203,207,32,211,32,203,204,192,222,207,205,
    32,36,85,43,32,40,117,110,115,97,102,101,41,0,0,0,238,197,210,197,193,204,201,218,207,215,193,206,206,193,209,32,
    208,210,207,195,197,196,213,210,193,0,0,0,243,203,210,217,212,217,202,32,212,201,208,32,196,207,204,214,197,206,32,194,
    217,212,216,32,207,196,206,207,211,204,207,215,206,217,205,32,201,32,206,197,32,204,201,212,197,210,206,217,205,0,0,0,
    243,204,201,219,203,207,205,32,194,207,204,216,219,207,202,32,210,193,218,205,197,210,32,212,201,208,193,0,238,197,203,207,
    210,210,197,203,212,206,193,209,32,201,206,198,207,210,205,193,195,201,209,32,215,32,211,201,205,198,193,202,204,197,0,0,
    240,207,208,217,212,203,193,32,208,207,196,211,213,206,213,212,216,32,222,213,214,207,202,32,211,201,205,198,193,202,204,32,
    40,206,197,32,206,193,32,237,207,196,213,204,197,45,50,41,0,0,0,0,240,207,215,212,207,210,206,217,202,32,70,79,
    82,87,65,82,68,0,0,0,243,204,201,219,203,207,205,32,194,207,204,216,219,193,209,32,208,210,207,195,197,196,213,210,
    193,0,0,0,238,197,196,207,208,213,211,212,201,205,207,197,32,201,211,208,207,204,216,218,207,215,193,206,201,197,32,201,
    196,197,206,212,201,198,201,203,193,212,207,210,193,32,205,207,196,213,204,209,0,0,0,0,238,197,218,193,203,210,217,212,
    217,202,32,203,207,205,197,206,212,193,210,201,202,44,32,206,193,222,193,215,219,201,202,211,209,32,215,32,211,212,210,207,
    203,197,0,0,238,197,208,210,193,215,201,204,216,206,217,202,32,211,201,206,212,193,203,211,201,211,32,211,212,210,207,203,
    201,0,0,0,242,193,218,210,197,219,197,206,207,32,212,207,204,216,203,207,32,206,193,32,213,210,207,215,206,197,32,197,
    196,201,206,201,195,217,32,203,207,205,208,201,204,209,195,201,201,0,0,0,238,197,196,207,211,212,213,208,206,193,209,32,
    82,84,83,32,208,210,207,195,197,196,213,210,193,0,0,0,243,208,197,195,201,198,201,203,193,212,207,210,32,86,65,76,
    32,206,197,196,207,208,213,211,212,201,205,32,215,32,207,208,201,211,193,206,201,201,32,208,210,207,195,197,196,213,210,206,
    207,199,207,32,212,201,208,193,0,0,0,0,243,204,201,219,203,207,205,32,205,206,207,199,207,32,208,193,210,193,205,197,
    212,210,207,215,0,0,0,0,247,32,67,65,83,69,32,206,213,214,206,193,32,200,207,212,216,32,207,196,206,193,32,193,
    204,216,212,197,210,206,193,212,201,215,193,0,242,193,218,204,201,222,206,207,197,32,210,193,218,205,197,221,197,206,201,197,
    32,208,193,210,193,205,197,212,210,193,0,0,240,197,210,197,205,197,206,206,193,209,32,195,201,203,204,193,32,206,197,32,
    205,207,214,197,212,32,194,217,212,216,32,86,65,82,32,208,193,210,193,205,197,212,210,207,205,0,0,0,240,210,201,211,
    215,193,201,215,193,206,201,197,32,86,65,76,32,208,197,210,197,205,197,206,206,207,202,32,40,244,207,204,216,203,207,32,
    228,204,209,32,254,212,197,206,201,209,41,0,242,193,218,210,197,219,197,206,207,32,212,207,204,216,203,207,32,215,32,207,
    208,210,197,196,197,204,209,192,221,197,205,32,205,207,196,213,204,197,0,0,235,207,206,198,204,201,203,212,32,215,197,210,
    211,201,202,32,40,208,207,32,215,210,197,205,197,206,201,32,203,207,205,208,201,204,209,195,201,201,41,0,239,199,210,193,
    206,201,222,197,206,201,197,32,212,210,193,206,211,204,209,212,207,210,193,58,32,211,204,201,219,203,207,205,32,205,206,207,
    199,207,0,0,235,207,208,201,210,207,215,193,206,201,197,32,196,201,206,205,193,211,211,201,215,207,215,32,212,207,204,216,
    203,207,32,211,32,203,204,192,222,207,205,32,36,88,43,0,238,197,201,218,215,197,211,212,206,193,209,32,207,219,201,194,
    203,193,32,35,32,37,100,0,48,11,0,0,147,13,0,0,55,11,0,0,63,11,0,0,71,11,0,0,147,13,0,0,
    79,11,0,0,87,11,0,0,95,11,0,0,103,11,0,0,111,11,0,0,119,11,0,0,127,11,0,0,135,11,0,0,
    143,11,0,0,151,11,0,0,159,11,0,0,166,11,0,0,174,11,0,0,181,11,0,0,188,11,0,0,196,11,0,0,
    204,11,0,0,212,11,0,0,220,11,0,0,228,11,0,0,236,11,0,0,244,11,0,0,252,11,0,0,4,12,0,0,
    12,12,0,0,147,13,0,0,20,12,0,0,28,12,0,0,36,12,0,0,44,12,0,0,52,12,0,0,60,12,0,0,
    68,12,0,0,76,12,0,0,84,12,0,0,92,12,0,0,99,12,0,0,106,12,0,0,114,12,0,0,122,12,0,0,
    130,12,0,0,138,12,0,0,146,12,0,0,154,12,0,0,162,12,0,0,170,12,0,0,178,12,0,0,186,12,0,0,
    194,12,0,0,202,12,0,0,210,12,0,0,218,12,0,0,226,12,0,0,234,12,0,0,242,12,0,0,250,12,0,0,
    2,13,0,0,10,13,0,0,18,13,0,0,26,13,0,0,34,13,0,0,42,13,0,0,50,13,0,0,58,13,0,0,
    66,13,0,0,74,13,0,0,82,13,0,0,147,13,0,0,90,13,0,0,98,13,0,0,106,13,0,0,114,13,0,0,
    122,13,0,0,130,13,0,0,138,13,0,0,32,45,45,32,34,37,115,34,0,0,0,0,0,0,0,0,0,0,0,0,
    32,37,115,0,230,225,244,225,236,248,238,239,46,32,235,207,205,208,201,204,209,195,201,209,32,208,210,197,210,215,193,206,
    193,0,0,0,184,14,0,0,7,6,0,0,5,5,0,0,40,7,0,0,219,13,0,0,255,13,0,0,236,13,0,0,
    63,14,0,0,91,14,0,0,97,6,0,0,99,14,0,0,140,14,0,0,124,0,0,0,137,0,0,0,245,0,0,0,
    7,1,0,0,31,1,0,0,252,1,0,0,42,3,0,0,206,3,0,0,52,4,0,0,96,5,0,0,64,6,0,0,
    159,8,0,0,172,8,0,0,47,10,0,0,137,10,0,0,175,10,0,0,32,11,0,0,176,10,0,0,167,13,0,0,
    32,0,0,0,64,0,0,0,29,0,0,0,79,0,0,0,7,0,0,0,64,0,0,0);

  begin with Image do begin
    Name := 'mxScan'; Path := Name+'.pas';
    Pool := 1169; Procs := 31; Code := Procs;
    Multi := 3; Extra := 207;
    Globals := 39; SetLength(Imports,2);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 23;
    Imports[1].Target := 52;
  end end;

procedure Run178(var PC: Integer; const D: TDirectContext);
  procedure Routine12;
  label B124, B129, B134;
  var v1: LongInt;
  begin
    case PC of
      124: goto B124;
      129: goto B129;
      134: goto B134;
    else D.Trap('invalid continuation') end;
  B124:
    v1 := D.Global(14);
    D.ResultWord(v1);
    PC := 129;
    D.Invoke(D.Target(2),12);
    Exit;
  B129:
    v1 := D.Global(14);
    D.ResultWord(v1);
    PC := 134;
    D.Invoke(D.Target(2),10);
    Exit;
  B134:
    v1 := D.Words[D.Global(13)];
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B137, B140, B145, B149, B158, B166, B175, B203, B205, B206, B207, B209, B215, B216, B217, B222, B227, B244;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      137: goto B137;
      140: goto B140;
      145: goto B145;
      149: goto B149;
      158: goto B158;
      166: goto B166;
      175: goto B175;
      203: goto B203;
      205: goto B205;
      206: goto B206;
      207: goto B207;
      209: goto B209;
      215: goto B215;
      216: goto B216;
      217: goto B217;
      222: goto B222;
      227: goto B227;
      244: goto B244;
    else D.Trap('invalid continuation') end;
  B137:
    D.Words[D.Global(20)] := 0;
    begin D.Step(140); goto B140 end;
  B140:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Global(15)];
    D.ResultWord(v3);
    PC := 145;
    D.IndirectCall();
    Exit;
  B145:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(158); goto B158 end else begin D.Step(149); goto B149 end;
  B149:
    v1 := D.Global(18);
    v2 := D.Words[D.Global(15)];
    v3 := LongInt(Int64(v2) + (4));
    D.ForwardWords(v1,v3,2);
    begin D.Step(203); goto B203 end;
  B158:
    v1 := D.Words[D.Global(19)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := Ord(v2 < 2);
    if v3=0 then begin D.Step(175); goto B175 end else begin D.Step(166); goto B166 end;
  B166:
    v1 := D.Global(18);
    v2 := D.Global(19);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(1);
    PC := 175;
    D.Invoke(D.Target(2),9);
    Exit;
  B175:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(19)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,0)] := Byte(32);
    v3 := D.Words[D.Global(18)];
    v4 := D.Words[D.Global(19)];
    if (1<0) or (1>v4) then D.Trap('range');
    D.Bytes[D.ByteIndex(v3,1)] := Byte(0);
    v5 := D.Global(23);
    Inc(D.Words[D.Check(v5)],1);
    D.Words[D.Global(22)] := 0;
    D.Words[D.Global(16)] := 30;
    D.ReturnFrame();
    Exit;
  B203:
    v1 := D.Global(23);
    D.ResultWord(v1);
    begin D.Step(205); goto B205 end;
  B205:
    v1 := D.Argument();
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(206); goto B206 end;
  B206:
    D.ResultWord(0);
    begin D.Step(207); goto B207 end;
  B207:
    v1 := D.Argument();
    D.Words[D.Global(22)] := v1;
    begin D.Step(209); goto B209 end;
  B209:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    begin D.Step(215); goto B215 end;
  B215:
    v1 := D.Argument();
    v2 := D.Argument();
    if (v2<0) or (v2>v1) then D.Trap('range');
    D.ResultWord(v2);
    begin D.Step(216); goto B216 end;
  B216:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := D.Bytes[D.ByteIndex(v2,v1)];
    D.ResultWord(v3);
    begin D.Step(217); goto B217 end;
  B217:
    v1 := D.Argument();
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(227); goto B227 end else begin D.Step(222); goto B222 end;
  B222:
    v1 := D.Global(22);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(209); goto B209 end;
  B227:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Global(19)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Global(16)] := v4;
    v5 := D.Global(22);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Global(16)];
    if v6=0 then begin D.Step(140); goto B140 end else begin D.Step(244); goto B244 end;
  B244:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B245, B256, B257;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      245: goto B245;
      256: goto B256;
      257: goto B257;
    else D.Trap('invalid continuation') end;
  B245:
    v1 := D.Words[D.Global(16)];
    D.Words[D.Global(17)] := v1;
    v2 := D.Words[D.Global(18)];
    v3 := D.Words[D.Global(22)];
    v4 := D.Words[D.Global(19)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    D.ResultWord(v2);
    D.ResultWord(v3);
    begin D.Step(256); goto B256 end;
  B256:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := D.Bytes[D.ByteIndex(v2,v1)];
    D.ResultWord(v3);
    begin D.Step(257); goto B257 end;
  B257:
    v1 := D.Argument();
    D.Words[D.Global(16)] := v1;
    v2 := D.Global(22);
    Inc(D.Words[D.Check(v2)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B263, B285, B286;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      263: goto B263;
      285: goto B285;
      286: goto B286;
    else D.Trap('invalid continuation') end;
  B263:
    v1 := D.Words[D.Global(16)];
    D.Words[D.Global(17)] := v1;
    v2 := D.Words[D.Global(18)];
    v3 := D.Words[D.Global(22)];
    v4 := D.Words[D.Global(19)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v3)];
    D.Words[D.Global(16)] := v5;
    v6 := D.Global(22);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Global(17)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(286); goto B286 end else begin D.Step(285); goto B285 end;
  B285:
    PC := 286;
    D.Enter(13,D.Frame^);
    Exit;
  B286:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B287, B297, B300, B301, B320, B331, B349, B363, B366, B367, B369, B379, B380, B389, B393, B395, B402, B403, B405, B416, B422, B432, B433, B435, B441, B444, B445, B450, B455, B464, B467, B468, B478, B488, B491, B492, B500, B505;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      287: goto B287;
      297: goto B297;
      300: goto B300;
      301: goto B301;
      320: goto B320;
      331: goto B331;
      349: goto B349;
      363: goto B363;
      366: goto B366;
      367: goto B367;
      369: goto B369;
      379: goto B379;
      380: goto B380;
      389: goto B389;
      393: goto B393;
      395: goto B395;
      402: goto B402;
      403: goto B403;
      405: goto B405;
      416: goto B416;
      422: goto B422;
      432: goto B432;
      433: goto B433;
      435: goto B435;
      441: goto B441;
      444: goto B444;
      445: goto B445;
      450: goto B450;
      455: goto B455;
      464: goto B464;
      467: goto B467;
      468: goto B468;
      478: goto B478;
      488: goto B488;
      491: goto B491;
      492: goto B492;
      500: goto B500;
      505: goto B505;
    else D.Trap('invalid continuation') end;
  B287:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(17)];
    v3 := Ord(v2 <> 46);
    if v3=0 then begin D.Step(300); goto B300 end else begin D.Step(297); goto B297 end;
  B297:
    D.Trap('TRAP 72');
    Exit;
  B300:
    PC := 301;
    D.Enter(14,D.Frame^);
    Exit;
  B301:
    D.Words[D.Global(2)] := 33;
    D.Words[D.Global(6)] := 1065353216;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := RealBits(v1);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 1065353216;
    begin D.Step(320); goto B320 end;
  B320:
    v1 := D.Words[D.Global(17)];
    v2 := LongInt(Int64(v1) - (48));
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(1023) shr (v2 and 31)));
    if v3=0 then begin D.Step(369); goto B369 end else begin D.Step(331); goto B331 end;
  B331:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if RealValue(1092616192)=0 then D.Trap('real division by zero');
    v2 := RealBits(RealValue(v1) / RealValue(1092616192));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)>RealValue(8388608)));
    v4 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)<RealValue(8388608)));
    v5 := Ord(v3 >= v4);
    if v5=0 then begin D.Step(363); goto B363 end else begin D.Step(349); goto B349 end;
  B349:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(17)];
    v3 := LongInt(Int64(v2) - (48));
    v4 := RealBits(v3);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := RealBits(RealValue(v4) * RealValue(v5));
    v7 := RealBits(RealValue(v1) + RealValue(v6));
    D.Words[D.Check(D.Frame^+5)] := v7;
    begin D.Step(366); goto B366 end;
  B363:
    D.ResultWord(54);
    PC := 366;
    D.Enter(4,D.Frame^);
    Exit;
  B366:
    PC := 367;
    D.Enter(14,D.Frame^);
    Exit;
  B367:
    begin D.Step(320); goto B320 end;
  B369:
    v1 := D.Words[D.Global(17)];
    v2 := v1 and not (32);
    v3 := Ord(v2 = 69);
    if v3=0 then begin D.Step(505); goto B505 end else begin D.Step(379); goto B379 end;
  B379:
    PC := 380;
    D.Enter(14,D.Frame^);
    Exit;
  B380:
    D.Words[D.Check(D.Frame^+8)] := 1;
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 45);
    if v2=0 then begin D.Step(395); goto B395 end else begin D.Step(389); goto B389 end;
  B389:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    PC := 393;
    D.Enter(14,D.Frame^);
    Exit;
  B393:
    begin D.Step(403); goto B403 end;
  B395:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 43);
    if v2=0 then begin D.Step(403); goto B403 end else begin D.Step(402); goto B402 end;
  B402:
    PC := 403;
    D.Enter(14,D.Frame^);
    Exit;
  B403:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(405); goto B405 end;
  B405:
    v1 := D.Words[D.Global(17)];
    v2 := LongInt(Int64(v1) - (48));
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(1023) shr (v2 and 31)));
    if v3=0 then begin D.Step(435); goto B435 end else begin D.Step(416); goto B416 end;
  B416:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 255);
    if v2=0 then begin D.Step(432); goto B432 end else begin D.Step(422); goto B422 end;
  B422:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) * (10));
    v3 := D.Words[D.Global(17)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (48));
    D.Words[D.Check(D.Frame^+7)] := v5;
    begin D.Step(432); goto B432 end;
  B432:
    PC := 433;
    D.Enter(14,D.Frame^);
    Exit;
  B433:
    begin D.Step(405); goto B405 end;
  B435:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 40);
    if v2=0 then begin D.Step(445); goto B445 end else begin D.Step(441); goto B441 end;
  B441:
    D.ResultWord(54);
    PC := 444;
    D.Enter(4,D.Frame^);
    Exit;
  B444:
    D.ReturnFrame();
    Exit;
  B445:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(505); goto B505 end else begin D.Step(450); goto B450 end;
  B450:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(478); goto B478 end else begin D.Step(455); goto B455 end;
  B455:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(2);
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    v4 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v3 and $7fffffff)<=$7f800000) and (RealValue(v1)>RealValue(v3)));
    v5 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v3 and $7fffffff)<=$7f800000) and (RealValue(v1)<RealValue(v3)));
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(468); goto B468 end else begin D.Step(464); goto B464 end;
  B464:
    D.ResultWord(54);
    PC := 467;
    D.Enter(4,D.Frame^);
    Exit;
  B467:
    D.ReturnFrame();
    Exit;
  B468:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := RealBits(RealValue(v1) * RealValue(1092616192));
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(500); goto B500 end;
  B478:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)>RealValue(8388608)));
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)<RealValue(8388608)));
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(492); goto B492 end else begin D.Step(488); goto B488 end;
  B488:
    D.ResultWord(54);
    PC := 491;
    D.Enter(4,D.Frame^);
    Exit;
  B491:
    D.ReturnFrame();
    Exit;
  B492:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if RealValue(1092616192)=0 then D.Trap('real division by zero');
    v2 := RealBits(RealValue(v1) / RealValue(1092616192));
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(500); goto B500 end;
  B500:
    v1 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(445); goto B445 end;
  B505:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(6)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B508, B525, B544, B548, B555, B561, B573, B577, B586, B587, B590, B599, B603, B607, B616, B622, B626, B628, B645, B654, B658, B660, B664, B672, B675, B687, B691, B697, B700, B709, B713, B719, B728, B731, B738, B741, B742, B748, B749, B752, B755, B758, B759, B765, B769, B771, B772, B775, B779, B782, B788, B792, B795, B798, B801, B803, B806, B809;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      508: goto B508;
      525: goto B525;
      544: goto B544;
      548: goto B548;
      555: goto B555;
      561: goto B561;
      573: goto B573;
      577: goto B577;
      586: goto B586;
      587: goto B587;
      590: goto B590;
      599: goto B599;
      603: goto B603;
      607: goto B607;
      616: goto B616;
      622: goto B622;
      626: goto B626;
      628: goto B628;
      645: goto B645;
      654: goto B654;
      658: goto B658;
      660: goto B660;
      664: goto B664;
      672: goto B672;
      675: goto B675;
      687: goto B687;
      691: goto B691;
      697: goto B697;
      700: goto B700;
      709: goto B709;
      713: goto B713;
      719: goto B719;
      728: goto B728;
      731: goto B731;
      738: goto B738;
      741: goto B741;
      742: goto B742;
      748: goto B748;
      749: goto B749;
      752: goto B752;
      755: goto B755;
      758: goto B758;
      759: goto B759;
      765: goto B765;
      769: goto B769;
      771: goto B771;
      772: goto B772;
      775: goto B775;
      779: goto B779;
      782: goto B782;
      788: goto B788;
      792: goto B792;
      795: goto B795;
      798: goto B798;
      801: goto B801;
      803: goto B803;
      806: goto B806;
      809: goto B809;
    else D.Trap('invalid continuation') end;
  B508:
    D.Reserve(9);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 1;
    D.Words[D.Check(D.Frame^+10)] := 1;
    D.Words[D.Check(D.Frame^+11)] := 1;
    D.Words[D.Global(2)] := 32;
    begin D.Step(525); goto B525 end;
  B525:
    v1 := D.Words[D.Global(17)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := LongInt(Int64(v1) - (48));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := v3 and not (32);
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord((Cardinal(v5)<32) and Odd(Cardinal(255) shr (v5 and 31)));
    if v6=0 then begin D.Step(548); goto B548 end else begin D.Step(544); goto B544 end;
  B544:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(577); goto B577 end;
  B548:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(768) shr (v1 and 31)));
    if v2=0 then begin D.Step(561); goto B561 end else begin D.Step(555); goto B555 end;
  B555:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(577); goto B577 end;
  B561:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) - (55));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(64512) shr (v2 and 31)));
    if v3=0 then begin D.Step(577); goto B577 end else begin D.Step(573); goto B573 end;
  B573:
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(577); goto B577 end;
  B577:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(65535) shr (v1 and 31)));
    v3 := Ord(v2=0);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(719); goto B719 end else begin D.Step(586); goto B586 end;
  B586:
    PC := 587;
    D.Enter(14,D.Frame^);
    Exit;
  B587:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(672); goto B672 end else begin D.Step(590); goto B590 end;
  B590:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RolDWord(Cardinal(v1),3 and 31));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := v2 and (7);
    if v3=0 then begin D.Step(603); goto B603 end else begin D.Step(599); goto B599 end;
  B599:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(607); goto B607 end;
  B603:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v1)],v2);
    begin D.Step(607); goto B607 end;
  B607:
    v1 := D.Words[D.Global(17)];
    v2 := v1 and not (32);
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    if v3=0 then begin D.Step(672); goto B672 end else begin D.Step(616); goto B616 end;
  B616:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 66);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(626); goto B626 end end else begin D.Step(622); goto B622 end;
  B622:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 67);
    D.ResultWord(v2);
    begin D.Step(626); goto B626 end;
  B626:
    v1 := D.Argument();
    if v1=0 then begin D.Step(672); goto B672 end else begin D.Step(628); goto B628 end;
  B628:
    v1 := D.Words[D.Global(16)];
    v2 := v1 and not (32);
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Global(16)];
    v4 := LongInt(Int64(v3) - (48));
    v5 := Ord((Cardinal(v4)<32) and Odd(Cardinal(1023) shr (v4 and 31)));
    if v5<>0 then begin D.ResultWord(1); begin D.Step(658); goto B658 end end else begin D.Step(645); goto B645 end;
  B645:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) - (65));
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(63) shr (v2 and 31)));
    if v3<>0 then begin D.ResultWord(1); begin D.Step(658); goto B658 end end else begin D.Step(654); goto B654 end;
  B654:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 72);
    D.ResultWord(v2);
    begin D.Step(658); goto B658 end;
  B658:
    v1 := D.Argument();
    if v1=0 then begin D.Step(664); goto B664 end else begin D.Step(660); goto B660 end;
  B660:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(672); goto B672 end;
  B664:
    v1 := D.Words[D.Global(17)];
    v2 := v1 and not (32);
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(719); goto B719 end;
  B672:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(697); goto B697 end else begin D.Step(675); goto B675 end;
  B675:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(2);
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := KronosDivide(v5,10,kdDiv);
    v7 := Ord(v1 > v6);
    if v7=0 then begin D.Step(691); goto B691 end else begin D.Step(687); goto B687 end;
  B687:
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(697); goto B697 end;
  B691:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) * (10));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(D.Frame^+4)] := v4;
    begin D.Step(697); goto B697 end;
  B697:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(525); goto B525 end else begin D.Step(700); goto B700 end;
  B700:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(RolDWord(Cardinal(v1),4 and 31));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := v2 and (15);
    if v3=0 then begin D.Step(713); goto B713 end else begin D.Step(709); goto B709 end;
  B709:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(525); goto B525 end;
  B713:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+8)];
    Inc(D.Words[D.Check(v1)],v2);
    begin D.Step(525); goto B525 end;
  B719:
    D.Words[D.Global(6)] := 1;
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 46);
    if v2=0 then begin D.Step(742); goto B742 end else begin D.Step(728); goto B728 end;
  B728:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(742); goto B742 end else begin D.Step(731); goto B731 end;
  B731:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 <> 46);
    if v2=0 then begin D.Step(742); goto B742 end else begin D.Step(738); goto B738 end;
  B738:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 741;
    D.Enter(16,D.Frame^);
    Exit;
  B741:
    D.ReturnFrame();
    Exit;
  B742:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 72);
    if v2=0 then begin D.Step(759); goto B759 end else begin D.Step(748); goto B748 end;
  B748:
    PC := 749;
    D.Enter(14,D.Frame^);
    Exit;
  B749:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(755); goto B755 end else begin D.Step(752); goto B752 end;
  B752:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(6)] := v1;
    D.ReturnFrame();
    Exit;
  B755:
    D.ResultWord(54);
    PC := 758;
    D.Enter(4,D.Frame^);
    Exit;
  B758:
    D.ReturnFrame();
    Exit;
  B759:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 66);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(769); goto B769 end end else begin D.Step(765); goto B765 end;
  B765:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 67);
    D.ResultWord(v2);
    begin D.Step(769); goto B769 end;
  B769:
    v1 := D.Argument();
    if v1=0 then begin D.Step(792); goto B792 end else begin D.Step(771); goto B771 end;
  B771:
    PC := 772;
    D.Enter(14,D.Frame^);
    Exit;
  B772:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(779); goto B779 end else begin D.Step(775); goto B775 end;
  B775:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(6)] := v1;
    begin D.Step(782); goto B782 end;
  B779:
    D.ResultWord(54);
    PC := 782;
    D.Enter(4,D.Frame^);
    Exit;
  B782:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 67);
    if v2=0 then begin D.Step(809); goto B809 end else begin D.Step(788); goto B788 end;
  B788:
    D.Words[D.Global(2)] := 34;
    D.ReturnFrame();
    Exit;
  B792:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(798); goto B798 end else begin D.Step(795); goto B795 end;
  B795:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(6)] := v1;
    D.ReturnFrame();
    Exit;
  B798:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(806); goto B806 end else begin D.Step(801); goto B801 end;
  B801:
    D.ResultWord(11);
    PC := 803;
    D.Enter(4,D.Frame^);
    Exit;
  B803:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(6)] := v1;
    D.ReturnFrame();
    Exit;
  B806:
    D.ResultWord(54);
    PC := 809;
    D.Enter(4,D.Frame^);
    Exit;
  B809:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B810, B819, B822, B823, B836, B837, B842, B844, B851, B852, B858, B861, B865, B872, B873, B874, B876, B883, B884, B886, B893, B900, B911, B913, B919, B925, B931, B932, B939, B940, B952, B959, B960, B972, B973;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      810: goto B810;
      819: goto B819;
      822: goto B822;
      823: goto B823;
      836: goto B836;
      837: goto B837;
      842: goto B842;
      844: goto B844;
      851: goto B851;
      852: goto B852;
      858: goto B858;
      861: goto B861;
      865: goto B865;
      872: goto B872;
      873: goto B873;
      874: goto B874;
      876: goto B876;
      883: goto B883;
      884: goto B884;
      886: goto B886;
      893: goto B893;
      900: goto B900;
      911: goto B911;
      913: goto B913;
      919: goto B919;
      925: goto B925;
      931: goto B931;
      932: goto B932;
      939: goto B939;
      940: goto B940;
      952: goto B952;
      959: goto B959;
      960: goto B960;
      972: goto B972;
      973: goto B973;
    else D.Trap('invalid continuation') end;
  B810:
    D.Reserve(2);
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 <> 36);
    if v2=0 then begin D.Step(822); goto B822 end else begin D.Step(819); goto B819 end;
  B819:
    D.Trap('TRAP 72');
    Exit;
  B822:
    PC := 823;
    D.Enter(15,D.Frame^);
    Exit;
  B823:
    v1 := D.Words[D.Global(17)];
    v2 := v1 and not (32);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Global(17)];
    v4 := Ord(v3 = 60);
    if v4=0 then begin D.Step(844); goto B844 end else begin D.Step(836); goto B836 end;
  B836:
    PC := 837;
    D.Enter(15,D.Frame^);
    Exit;
  B837:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 842;
    D.Invoke(D.Target(2),13);
    Exit;
  B842:
    begin D.Step(823); goto B823 end;
  B844:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 62);
    if v2=0 then begin D.Step(865); goto B865 end else begin D.Step(851); goto B851 end;
  B851:
    PC := 852;
    D.Enter(15,D.Frame^);
    Exit;
  B852:
    v1 := D.Words[D.Global(14)];
    v2 := D.Global(3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 858;
    D.Invoke(D.Target(2),14);
    Exit;
  B858:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(823); goto B823 end else begin D.Step(861); goto B861 end;
  B861:
    v1 := D.Words[D.Global(13)];
    D.Words[D.Global(3)] := v1;
    begin D.Step(823); goto B823 end;
  B865:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 33);
    if v2=0 then begin D.Step(876); goto B876 end else begin D.Step(872); goto B872 end;
  B872:
    PC := 873;
    D.Enter(15,D.Frame^);
    Exit;
  B873:
    PC := 874;
    D.Enter(12,D.Frame^);
    Exit;
  B874:
    begin D.Step(823); goto B823 end;
  B876:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 43);
    if v2=0 then begin D.Step(919); goto B919 end else begin D.Step(883); goto B883 end;
  B883:
    PC := 884;
    D.Enter(15,D.Frame^);
    Exit;
  B884:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(886); goto B886 end;
  B886:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 >= 48);
    if v2=0 then begin D.Step(913); goto B913 end else begin D.Step(893); goto B893 end;
  B893:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 <= 57);
    if v2=0 then begin D.Step(913); goto B913 end else begin D.Step(900); goto B900 end;
  B900:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) * (10));
    v3 := D.Words[D.Global(17)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (48));
    D.Words[D.Check(D.Frame^+5)] := v5;
    PC := 911;
    D.Enter(15,D.Frame^);
    Exit;
  B911:
    begin D.Step(886); goto B886 end;
  B913:
    v1 := D.Global(12);
    v2 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],v2);
    begin D.Step(823); goto B823 end;
  B919:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 65);
    if v2=0 then begin D.Step(973); goto B973 end else begin D.Step(925); goto B925 end;
  B925:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 90);
    if v2=0 then begin D.Step(973); goto B973 end else begin D.Step(931); goto B931 end;
  B931:
    PC := 932;
    D.Enter(15,D.Frame^);
    Exit;
  B932:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 43);
    if v2=0 then begin D.Step(952); goto B952 end else begin D.Step(939); goto B939 end;
  B939:
    PC := 940;
    D.Enter(15,D.Frame^);
    Exit;
  B940:
    v1 := D.Global(3);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (65));
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Check(v1);
    if Cardinal(v3)>31 then D.Trap('set element');
    D.Words[v4] := D.Words[v4] or (1 shl v3);
    begin D.Step(823); goto B823 end;
  B952:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 45);
    if v2=0 then begin D.Step(972); goto B972 end else begin D.Step(959); goto B959 end;
  B959:
    PC := 960;
    D.Enter(15,D.Frame^);
    Exit;
  B960:
    v1 := D.Global(3);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (65));
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Check(v1);
    if Cardinal(v3)>31 then D.Trap('set element');
    D.Words[v4] := D.Words[v4] and not (1 shl v3);
    begin D.Step(823); goto B823 end;
  B972:
    D.ReturnFrame();
    Exit;
  B973:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B974, B989, B992, B993, B1000, B1001, B1008, B1012, B1019, B1020, B1027, B1029, B1031, B1038, B1040, B1042, B1049, B1066, B1069, B1072, B1073, B1074;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      974: goto B974;
      989: goto B989;
      992: goto B992;
      993: goto B993;
      1000: goto B1000;
      1001: goto B1001;
      1008: goto B1008;
      1012: goto B1012;
      1019: goto B1019;
      1020: goto B1020;
      1027: goto B1027;
      1029: goto B1029;
      1031: goto B1031;
      1038: goto B1038;
      1040: goto B1040;
      1042: goto B1042;
      1049: goto B1049;
      1066: goto B1066;
      1069: goto B1069;
      1072: goto B1072;
      1073: goto B1073;
      1074: goto B1074;
    else D.Trap('invalid continuation') end;
  B974:
    D.Reserve(1);
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(9)];
    D.Words[D.Global(21)] := v2;
    v3 := D.Words[D.Global(17)];
    v4 := Ord(v3 <> 42);
    if v4=0 then begin D.Step(992); goto B992 end else begin D.Step(989); goto B989 end;
  B989:
    D.Trap('TRAP 72');
    Exit;
  B992:
    PC := 993;
    D.Enter(15,D.Frame^);
    Exit;
  B993:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 42);
    if v2=0 then begin D.Step(1012); goto B1012 end else begin D.Step(1000); goto B1000 end;
  B1000:
    PC := 1001;
    D.Enter(15,D.Frame^);
    Exit;
  B1001:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 41);
    if v2=0 then begin D.Step(993); goto B993 end else begin D.Step(1008); goto B1008 end;
  B1008:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(21)] := v1;
    D.ReturnFrame();
    Exit;
  B1012:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 40);
    if v2=0 then begin D.Step(1031); goto B1031 end else begin D.Step(1019); goto B1019 end;
  B1019:
    PC := 1020;
    D.Enter(15,D.Frame^);
    Exit;
  B1020:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 42);
    if v2=0 then begin D.Step(993); goto B993 end else begin D.Step(1027); goto B1027 end;
  B1027:
    PC := 1029;
    D.Enter(19,D.Frame^);
    Exit;
  B1029:
    begin D.Step(993); goto B993 end;
  B1031:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 36);
    if v2=0 then begin D.Step(1042); goto B1042 end else begin D.Step(1038); goto B1038 end;
  B1038:
    PC := 1040;
    D.Enter(18,D.Frame^);
    Exit;
  B1040:
    begin D.Step(993); goto B993 end;
  B1042:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 30);
    if v2=0 then begin D.Step(1069); goto B1069 end else begin D.Step(1049); goto B1049 end;
  B1049:
    v1 := D.Pool()+66;
    v2 := D.Reserve(1);
    D.ResultWord(66);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Global(21)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 1066;
    D.Enter(7,D.Frame^);
    Exit;
  B1066:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B1069:
    v1 := D.Words[D.Global(4)];
    if v1=0 then begin D.Step(1073); goto B1073 end else begin D.Step(1072); goto B1072 end;
  B1072:
    D.ReturnFrame();
    Exit;
  B1073:
    PC := 1074;
    D.Enter(15,D.Frame^);
    Exit;
  B1074:
    begin D.Step(993); goto B993 end;
  end;
  procedure Routine20;
  label B1076, B1080, B1084, B1088, B1094, B1100, B1111, B1112, B1114, B1119, B1125, B1127, B1129, B1134, B1135, B1136, B1143, B1146, B1148, B1149, B1151, B1158, B1165, B1166, B1172, B1175, B1181, B1191, B1196, B1197, B1204, B1207, B1209, B1210, B1212, B1219, B1226, B1238, B1244, B1246, B1248, B1253, B1261, B1268, B1284;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1076: goto B1076;
      1080: goto B1080;
      1084: goto B1084;
      1088: goto B1088;
      1094: goto B1094;
      1100: goto B1100;
      1111: goto B1111;
      1112: goto B1112;
      1114: goto B1114;
      1119: goto B1119;
      1125: goto B1125;
      1127: goto B1127;
      1129: goto B1129;
      1134: goto B1134;
      1135: goto B1135;
      1136: goto B1136;
      1143: goto B1143;
      1146: goto B1146;
      1148: goto B1148;
      1149: goto B1149;
      1151: goto B1151;
      1158: goto B1158;
      1165: goto B1165;
      1166: goto B1166;
      1172: goto B1172;
      1175: goto B1175;
      1181: goto B1181;
      1191: goto B1191;
      1196: goto B1196;
      1197: goto B1197;
      1204: goto B1204;
      1207: goto B1207;
      1209: goto B1209;
      1210: goto B1210;
      1212: goto B1212;
      1219: goto B1219;
      1226: goto B1226;
      1238: goto B1238;
      1244: goto B1244;
      1246: goto B1246;
      1248: goto B1248;
      1253: goto B1253;
      1261: goto B1261;
      1268: goto B1268;
      1284: goto B1284;
    else D.Trap('invalid continuation') end;
  B1076:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(1080); goto B1080 end;
  B1080:
    v1 := D.Words[D.Global(17)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 1084;
    D.Enter(14,D.Frame^);
    Exit;
  B1084:
    v1 := D.Words[D.Global(17)];
    if v1=0 then begin D.Step(1114); goto B1114 end else begin D.Step(1088); goto B1088 end;
  B1088:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1114); goto B1114 end else begin D.Step(1094); goto B1094 end;
  B1094:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 255);
    if v2=0 then begin D.Step(1111); goto B1111 end else begin D.Step(1100); goto B1100 end;
  B1100:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Global(17)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(1111); goto B1111 end;
  B1111:
    PC := 1112;
    D.Enter(14,D.Frame^);
    Exit;
  B1112:
    begin D.Step(1084); goto B1084 end;
  B1114:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1125); goto B1125 end end else begin D.Step(1119); goto B1119 end;
  B1119:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := Ord(v2 >= 255);
    D.ResultWord(v3);
    begin D.Step(1125); goto B1125 end;
  B1125:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1129); goto B1129 end else begin D.Step(1127); goto B1127 end;
  B1127:
    D.ResultWord(12);
    PC := 1129;
    D.Enter(4,D.Frame^);
    Exit;
  B1129:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1135); goto B1135 end else begin D.Step(1134); goto B1134 end;
  B1134:
    PC := 1135;
    D.Enter(13,D.Frame^);
    Exit;
  B1135:
    PC := 1136;
    D.Enter(15,D.Frame^);
    Exit;
  B1136:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 32);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1146); goto B1146 end end else begin D.Step(1143); goto B1143 end;
  B1143:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(1146); goto B1146 end;
  B1146:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1151); goto B1151 end else begin D.Step(1148); goto B1148 end;
  B1148:
    PC := 1149;
    D.Enter(15,D.Frame^);
    Exit;
  B1149:
    begin D.Step(1136); goto B1136 end;
  B1151:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 >= 48);
    if v2=0 then begin D.Step(1212); goto B1212 end else begin D.Step(1158); goto B1158 end;
  B1158:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 <= 57);
    if v2=0 then begin D.Step(1212); goto B1212 end else begin D.Step(1165); goto B1165 end;
  B1165:
    PC := 1166;
    D.Enter(3,D.Frame^);
    Exit;
  B1166:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 <> 34);
    if v2=0 then begin D.Step(1175); goto B1175 end else begin D.Step(1172); goto B1172 end;
  B1172:
    D.ResultWord(67);
    PC := 1175;
    D.Enter(4,D.Frame^);
    Exit;
  B1175:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 255);
    if v2=0 then begin D.Step(1191); goto B1191 end else begin D.Step(1181); goto B1181 end;
  B1181:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Global(6)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(1191); goto B1191 end;
  B1191:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1197); goto B1197 end else begin D.Step(1196); goto B1196 end;
  B1196:
    PC := 1197;
    D.Enter(13,D.Frame^);
    Exit;
  B1197:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 32);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1207); goto B1207 end end else begin D.Step(1204); goto B1204 end;
  B1204:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(1207); goto B1207 end;
  B1207:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1151); goto B1151 end else begin D.Step(1209); goto B1209 end;
  B1209:
    PC := 1210;
    D.Enter(15,D.Frame^);
    Exit;
  B1210:
    begin D.Step(1197); goto B1197 end;
  B1212:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 <> 34);
    if v2=0 then begin D.Step(1080); goto B1080 end else begin D.Step(1219); goto B1219 end;
  B1219:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 <> 39);
    if v2=0 then begin D.Step(1080); goto B1080 end else begin D.Step(1226); goto B1226 end;
  B1226:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Global(17)];
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1244); goto B1244 end end else begin D.Step(1238); goto B1238 end;
  B1238:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := Ord(v2 >= 255);
    D.ResultWord(v3);
    begin D.Step(1244); goto B1244 end;
  B1244:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1248); goto B1248 end else begin D.Step(1246); goto B1246 end;
  B1246:
    D.ResultWord(12);
    PC := 1248;
    D.Enter(4,D.Frame^);
    Exit;
  B1248:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1261); goto B1261 end else begin D.Step(1253); goto B1253 end;
  B1253:
    D.Words[D.Global(2)] := 34;
    v1 := D.Words[D.Global(7)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    D.Words[D.Global(6)] := v2;
    D.ReturnFrame();
    Exit;
  B1261:
    D.Words[D.Global(2)] := 35;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(8)] := v2;
    begin D.Step(1268); goto B1268 end;
  B1268:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 and (3);
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(1268); goto B1268 end else begin D.Step(1284); goto B1284 end;
  B1284:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B1285, B1305, B1324, B1329, B1338, B1340, B1345, B1353, B1369;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1285: goto B1285;
      1305: goto B1305;
      1324: goto B1324;
      1329: goto B1329;
      1338: goto B1338;
      1340: goto B1340;
      1345: goto B1345;
      1353: goto B1353;
      1369: goto B1369;
    else D.Trap('invalid continuation') end;
  B1285:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Words[D.Global(27)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Global(28)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := Ord(v7 = 2147483520);
    if v8=0 then begin D.Step(1324); goto B1324 end else begin D.Step(1305); goto B1305 end;
  B1305:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+67;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (8<0) or (8>v3) then D.Trap('range');
    v4 := LongInt(Int64(8) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v7) then D.Trap('range');
    D.Bytes[D.ByteIndex(v6,1)] := Byte(0);
    D.ReturnFrame();
    Exit;
  B1324:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1338); goto B1338 end else begin D.Step(1329); goto B1329 end;
  B1329:
    v1 := D.Words[D.Global(29)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Abs(v2);
    if (v3<0) or (v3>78) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(1338); goto B1338 end;
  B1338:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1340); goto B1340 end;
  B1340:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1369); goto B1369 end else begin D.Step(1345); goto B1345 end;
  B1345:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(1369); goto B1369 end else begin D.Step(1353); goto B1353 end;
  B1353:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(1340); goto B1340 end;
  B1369:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1376, B1389, B1402, B1418, B1425, B1433, B1436, B1472, B1481, B1483, B1488, B1505, B1509, B1515, B1517;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      1376: goto B1376;
      1389: goto B1389;
      1402: goto B1402;
      1418: goto B1418;
      1425: goto B1425;
      1433: goto B1433;
      1436: goto B1436;
      1472: goto B1472;
      1481: goto B1481;
      1483: goto B1483;
      1488: goto B1488;
      1505: goto B1505;
      1509: goto B1509;
      1515: goto B1515;
      1517: goto B1517;
    else D.Trap('invalid continuation') end;
  B1376:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (2047);
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 1;
    begin D.Step(1389); goto B1389 end;
  B1389:
    v1 := D.Words[D.Global(27)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(28)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1483); goto B1483 end else begin D.Step(1402); goto B1402 end;
  B1402:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := SarLongInt(v2,2 and 31);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(26)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := Ord(v6 > 1023);
    if v7=0 then begin D.Step(1436); goto B1436 end else begin D.Step(1418); goto B1418 end;
  B1418:
    v1 := D.Words[D.Global(25)];
    v2 := D.Words[D.Global(24)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1425;
    D.Invoke(D.Target(2),13);
    Exit;
  B1425:
    v1 := D.Global(24);
    D.ResultWord(v1);
    D.ResultWord(1024);
    PC := 1433;
    D.Invoke(D.Target(2),7);
    Exit;
  B1433:
    D.Words[D.Global(26)] := 0;
    begin D.Step(1436); goto B1436 end;
  B1436:
    v1 := D.Words[D.Global(24)];
    v2 := D.Words[D.Global(26)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Global(27)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Global(28)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+(v5))] := v7;
    v8 := D.Global(26);
    v9 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v8)],v9);
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v10,v11,v12);
    v13 := D.Global(30);
    Inc(D.Words[D.Check(v13)],1);
    v14 := D.Words[D.Global(30)];
    v15 := D.Words[D.Global(31)];
    v16 := Ord(v14 > v15);
    if v16=0 then begin D.Step(1481); goto B1481 end else begin D.Step(1472); goto B1472 end;
  B1472:
    v1 := D.Pool()+70;
    v2 := -(1);
    D.ResultWord(2);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1481;
    D.Enter(7,D.Frame^);
    Exit;
  B1481:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1483:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1509); goto B1509 end else begin D.Step(1488); goto B1488 end;
  B1488:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Abs(v1);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Global(29)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    if (v4<0) or (v4>78) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.CompareText(v5,v6,v7,v8);
    v9 := Ord(v7 = v8);
    if v9=0 then begin D.Step(1517); goto B1517 end else begin D.Step(1505); goto B1505 end;
  B1505:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B1509:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1517); goto B1517 end else begin D.Step(1515); goto B1515 end;
  B1515:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1517:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (v1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := LongInt(Int64(v2) + (v2));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := v5 and (8191);
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := SarLongInt(v8,2 and 31);
    v10 := LongInt(Int64(v7) + (v9));
    v11 := v10 and (2047);
    D.Words[D.Check(D.Frame^+4)] := v11;
    begin D.Step(1389); goto B1389 end;
  end;
  procedure Routine1;
  label B1543, B1557, B1560, B1581, B1599;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1543: goto B1543;
      1557: goto B1557;
      1560: goto B1560;
      1581: goto B1581;
      1599: goto B1599;
    else D.Trap('invalid continuation') end;
  B1543:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,0)];
    D.Words[D.Check(D.Frame^+8)] := v5;
    begin D.Step(1557); goto B1557 end;
  B1557:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(1581); goto B1581 end else begin D.Step(1560); goto B1560 end;
  B1560:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RolDWord(Cardinal(v1),3 and 31));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Cardinal(v3) shl (4 and 31));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := v2 xor (v6);
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    if (v10<0) or (v10>v11) then D.Trap('range');
    v12 := D.Bytes[D.ByteIndex(v9,v10)];
    D.Words[D.Check(D.Frame^+8)] := v12;
    begin D.Step(1557); goto B1557 end;
  B1581:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    v3 := v1 xor (v2);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(RolDWord(Cardinal(v4),8 and 31));
    v6 := v3 xor (v5);
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v9) + (1));
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 1599;
    D.Enter(21,D.Frame^);
    Exit;
  B1599:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1600, B1608;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1600: goto B1600;
      1608: goto B1608;
    else D.Trap('invalid continuation') end;
  B1600:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1608;
    D.Enter(1,D.Frame^);
    Exit;
  B1608:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(29)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>78) then D.Trap('range');
    v4 := D.Words[D.Global(27)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Global(28)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Words[D.Check(Int64(v2)+(v3))] := v7;
    v8 := D.Words[D.Global(27)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Global(28)];
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := -(v11);
    D.Words[D.Check(Int64(v8)+(v9))] := v12;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1633, B1651, B1661, B1666, B1674, B1690, B1697, B1703, B1716, B1722, B1728, B1733, B1735, B1774, B1780, B1804, B1829;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      1633: goto B1633;
      1651: goto B1651;
      1661: goto B1661;
      1666: goto B1666;
      1674: goto B1674;
      1690: goto B1690;
      1697: goto B1697;
      1703: goto B1703;
      1716: goto B1716;
      1722: goto B1722;
      1728: goto B1728;
      1733: goto B1733;
      1735: goto B1735;
      1774: goto B1774;
      1780: goto B1780;
      1804: goto B1804;
      1829: goto B1829;
    else D.Trap('invalid continuation') end;
  B1633:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Words[D.Global(29)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>78) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := Ord(v6 <> 2147483520);
    if v7=0 then begin D.Step(1697); goto B1697 end else begin D.Step(1651); goto B1651 end;
  B1651:
    v1 := D.Words[D.Global(29)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>78) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1661); goto B1661 end;
  B1661:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1690); goto B1690 end else begin D.Step(1666); goto B1666 end;
  B1666:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(1690); goto B1690 end else begin D.Step(1674); goto B1674 end;
  B1674:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(1661); goto B1661 end;
  B1690:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    D.ReturnFrame();
    Exit;
  B1697:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 31);
    if v2=0 then begin D.Step(1716); goto B1716 end else begin D.Step(1703); goto B1703 end;
  B1703:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+96;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (7<0) or (7>v3) then D.Trap('range');
    v4 := LongInt(Int64(7) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B1716:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 47);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1733); goto B1733 end end else begin D.Step(1722); goto B1722 end;
  B1722:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 48);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1733); goto B1733 end end else begin D.Step(1728); goto B1728 end;
  B1728:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(24672) shr (v1 and 31)));
    D.ResultWord(v2);
    begin D.Step(1733); goto B1733 end;
  B1733:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1774); goto B1774 end else begin D.Step(1735); goto B1735 end;
  B1735:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (v1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v4) then D.Trap('range');
    v5 := D.Pool()+71;
    v6 := D.Words[D.Check(D.Frame^+7)];
    if (v6<0) or (v6>97) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v5,v6)];
    D.Bytes[D.ByteIndex(v3,0)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v9) then D.Trap('range');
    v10 := D.Pool()+71;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := LongInt(Int64(v11) + (1));
    if (v12<0) or (v12>97) then D.Trap('range');
    v13 := D.Bytes[D.ByteIndex(v10,v12)];
    D.Bytes[D.ByteIndex(v8,1)] := Byte(v13);
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    if (2<0) or (2>v15) then D.Trap('range');
    D.Bytes[D.ByteIndex(v14,2)] := Byte(0);
    D.ReturnFrame();
    Exit;
  B1774:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 47);
    if v2=0 then begin D.Step(1804); goto B1804 end else begin D.Step(1780); goto B1780 end;
  B1780:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (v1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v4) then D.Trap('range');
    v5 := D.Pool()+71;
    v6 := D.Words[D.Check(D.Frame^+7)];
    if (v6<0) or (v6>97) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v5,v6)];
    D.Bytes[D.ByteIndex(v3,0)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v9) then D.Trap('range');
    D.Bytes[D.ByteIndex(v8,1)] := Byte(0);
    D.ReturnFrame();
    Exit;
  B1804:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+98;
    D.ResultWord(v5);
    D.ResultWord(18);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 1829;
    D.Invoke(D.Target(2),3);
    Exit;
  B1829:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1832, B1841, B1845, B1853, B1862, B1865, B1867, B1868, B1870, B1871, B1874, B1875, B1878, B1879, B1882, B1883, B1887, B1888, B1892, B1893, B1897, B1898, B1902, B1903, B1907, B1908, B1912, B1913, B1917, B1918, B1922, B1923, B1927, B1928, B1932, B1933, B1937, B1938, B1941, B1942, B1945, B1946, B1953, B1954, B1959, B1961, B1964, B1965, B1972, B1973, B1978, B1981, B1982, B1983, B1990, B1991, B1996, B1999, B2000, B2001, B2008, B2009, B2013, B2020, B2021, B2025, B2027, B2028, B2029, B2036, B2037, B2041, B2048, B2049, B2053, B2060, B2061, B2065, B2067, B2068, B2069, B2076, B2077, B2079, B2081, B2085, B2086, B2095, B2151, B2185, B2187, B2196, B2197, B2198, B2200, B2201;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      1832: goto B1832;
      1841: goto B1841;
      1845: goto B1845;
      1853: goto B1853;
      1862: goto B1862;
      1865: goto B1865;
      1867: goto B1867;
      1868: goto B1868;
      1870: goto B1870;
      1871: goto B1871;
      1874: goto B1874;
      1875: goto B1875;
      1878: goto B1878;
      1879: goto B1879;
      1882: goto B1882;
      1883: goto B1883;
      1887: goto B1887;
      1888: goto B1888;
      1892: goto B1892;
      1893: goto B1893;
      1897: goto B1897;
      1898: goto B1898;
      1902: goto B1902;
      1903: goto B1903;
      1907: goto B1907;
      1908: goto B1908;
      1912: goto B1912;
      1913: goto B1913;
      1917: goto B1917;
      1918: goto B1918;
      1922: goto B1922;
      1923: goto B1923;
      1927: goto B1927;
      1928: goto B1928;
      1932: goto B1932;
      1933: goto B1933;
      1937: goto B1937;
      1938: goto B1938;
      1941: goto B1941;
      1942: goto B1942;
      1945: goto B1945;
      1946: goto B1946;
      1953: goto B1953;
      1954: goto B1954;
      1959: goto B1959;
      1961: goto B1961;
      1964: goto B1964;
      1965: goto B1965;
      1972: goto B1972;
      1973: goto B1973;
      1978: goto B1978;
      1981: goto B1981;
      1982: goto B1982;
      1983: goto B1983;
      1990: goto B1990;
      1991: goto B1991;
      1996: goto B1996;
      1999: goto B1999;
      2000: goto B2000;
      2001: goto B2001;
      2008: goto B2008;
      2009: goto B2009;
      2013: goto B2013;
      2020: goto B2020;
      2021: goto B2021;
      2025: goto B2025;
      2027: goto B2027;
      2028: goto B2028;
      2029: goto B2029;
      2036: goto B2036;
      2037: goto B2037;
      2041: goto B2041;
      2048: goto B2048;
      2049: goto B2049;
      2053: goto B2053;
      2060: goto B2060;
      2061: goto B2061;
      2065: goto B2065;
      2067: goto B2067;
      2068: goto B2068;
      2069: goto B2069;
      2076: goto B2076;
      2077: goto B2077;
      2079: goto B2079;
      2081: goto B2081;
      2085: goto B2085;
      2086: goto B2086;
      2095: goto B2095;
      2151: goto B2151;
      2185: goto B2185;
      2187: goto B2187;
      2196: goto B2196;
      2197: goto B2197;
      2198: goto B2198;
      2200: goto B2200;
      2201: goto B2201;
    else D.Trap('invalid continuation') end;
  B1832:
    D.Reserve(1);
    v1 := D.Pool()+104;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(4)];
    if v2=0 then begin D.Step(1845); goto B1845 end else begin D.Step(1841); goto B1841 end;
  B1841:
    D.Words[D.Global(2)] := 29;
    D.ReturnFrame();
    Exit;
  B1845:
    v1 := D.Words[D.Global(22)];
    v2 := LongInt(Int64(v1) - (2));
    D.Words[D.Global(10)] := v2;
    v3 := D.Words[D.Global(23)];
    D.Words[D.Global(9)] := v3;
    begin D.Step(1853); goto B1853 end;
  B1853:
    v1 := D.Words[D.Global(17)];
    v2 := Ord((v1>=0) and (v1<=253));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(2200); goto B2200 end else begin D.Step(1862); goto B1862 end;
  B1862:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1865:
    PC := 1867;
    D.Enter(17,D.Frame^);
    Exit;
  B1867:
    D.ReturnFrame();
    Exit;
  B1868:
    PC := 1870;
    D.Enter(20,D.Frame^);
    Exit;
  B1870:
    D.ReturnFrame();
    Exit;
  B1871:
    D.Words[D.Global(2)] := 12;
    PC := 1874;
    D.Enter(14,D.Frame^);
    Exit;
  B1874:
    D.ReturnFrame();
    Exit;
  B1875:
    D.Words[D.Global(2)] := 7;
    PC := 1878;
    D.Enter(14,D.Frame^);
    Exit;
  B1878:
    D.ReturnFrame();
    Exit;
  B1879:
    D.Words[D.Global(2)] := 10;
    PC := 1882;
    D.Enter(14,D.Frame^);
    Exit;
  B1882:
    D.ReturnFrame();
    Exit;
  B1883:
    D.Words[D.Global(2)] := 40;
    PC := 1887;
    D.Enter(14,D.Frame^);
    Exit;
  B1887:
    D.ReturnFrame();
    Exit;
  B1888:
    D.Words[D.Global(2)] := 41;
    PC := 1892;
    D.Enter(14,D.Frame^);
    Exit;
  B1892:
    D.ReturnFrame();
    Exit;
  B1893:
    D.Words[D.Global(2)] := 44;
    PC := 1897;
    D.Enter(14,D.Frame^);
    Exit;
  B1897:
    D.ReturnFrame();
    Exit;
  B1898:
    D.Words[D.Global(2)] := 45;
    PC := 1902;
    D.Enter(14,D.Frame^);
    Exit;
  B1902:
    D.ReturnFrame();
    Exit;
  B1903:
    D.Words[D.Global(2)] := 37;
    PC := 1907;
    D.Enter(14,D.Frame^);
    Exit;
  B1907:
    D.ReturnFrame();
    Exit;
  B1908:
    D.Words[D.Global(2)] := 55;
    PC := 1912;
    D.Enter(14,D.Frame^);
    Exit;
  B1912:
    D.ReturnFrame();
    Exit;
  B1913:
    D.Words[D.Global(2)] := 36;
    PC := 1917;
    D.Enter(14,D.Frame^);
    Exit;
  B1917:
    D.ReturnFrame();
    Exit;
  B1918:
    D.Words[D.Global(2)] := 30;
    PC := 1922;
    D.Enter(14,D.Frame^);
    Exit;
  B1922:
    D.ReturnFrame();
    Exit;
  B1923:
    D.Words[D.Global(2)] := 25;
    PC := 1927;
    D.Enter(14,D.Frame^);
    Exit;
  B1927:
    D.ReturnFrame();
    Exit;
  B1928:
    D.Words[D.Global(2)] := 46;
    PC := 1932;
    D.Enter(14,D.Frame^);
    Exit;
  B1932:
    D.ReturnFrame();
    Exit;
  B1933:
    D.Words[D.Global(2)] := 43;
    PC := 1937;
    D.Enter(14,D.Frame^);
    Exit;
  B1937:
    D.ReturnFrame();
    Exit;
  B1938:
    D.Words[D.Global(2)] := 0;
    PC := 1941;
    D.Enter(14,D.Frame^);
    Exit;
  B1941:
    D.ReturnFrame();
    Exit;
  B1942:
    D.Words[D.Global(2)] := 1;
    PC := 1945;
    D.Enter(14,D.Frame^);
    Exit;
  B1945:
    D.ReturnFrame();
    Exit;
  B1946:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 = 45);
    if v2=0 then begin D.Step(1961); goto B1961 end else begin D.Step(1953); goto B1953 end;
  B1953:
    PC := 1954;
    D.Enter(14,D.Frame^);
    Exit;
  B1954:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1953); goto B1953 end else begin D.Step(1959); goto B1959 end;
  B1959:
    begin PC := 2203; Exit end;
  B1961:
    D.Words[D.Global(2)] := 11;
    PC := 1964;
    D.Enter(14,D.Frame^);
    Exit;
  B1964:
    D.ReturnFrame();
    Exit;
  B1965:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 = 61);
    if v2=0 then begin D.Step(1978); goto B1978 end else begin D.Step(1972); goto B1972 end;
  B1972:
    PC := 1973;
    D.Enter(14,D.Frame^);
    Exit;
  B1973:
    D.Words[D.Global(2)] := 48;
    begin D.Step(1981); goto B1981 end;
  B1978:
    D.Words[D.Global(2)] := 39;
    begin D.Step(1981); goto B1981 end;
  B1981:
    PC := 1982;
    D.Enter(14,D.Frame^);
    Exit;
  B1982:
    D.ReturnFrame();
    Exit;
  B1983:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 = 46);
    if v2=0 then begin D.Step(1996); goto B1996 end else begin D.Step(1990); goto B1990 end;
  B1990:
    PC := 1991;
    D.Enter(14,D.Frame^);
    Exit;
  B1991:
    D.Words[D.Global(2)] := 47;
    begin D.Step(1999); goto B1999 end;
  B1996:
    D.Words[D.Global(2)] := 38;
    begin D.Step(1999); goto B1999 end;
  B1999:
    PC := 2000;
    D.Enter(14,D.Frame^);
    Exit;
  B2000:
    D.ReturnFrame();
    Exit;
  B2001:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 = 61);
    if v2=0 then begin D.Step(2013); goto B2013 end else begin D.Step(2008); goto B2008 end;
  B2008:
    PC := 2009;
    D.Enter(14,D.Frame^);
    Exit;
  B2009:
    D.Words[D.Global(2)] := 6;
    begin D.Step(2027); goto B2027 end;
  B2013:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 = 62);
    if v2=0 then begin D.Step(2025); goto B2025 end else begin D.Step(2020); goto B2020 end;
  B2020:
    PC := 2021;
    D.Enter(14,D.Frame^);
    Exit;
  B2021:
    D.Words[D.Global(2)] := 14;
    begin D.Step(2027); goto B2027 end;
  B2025:
    D.Words[D.Global(2)] := 4;
    begin D.Step(2027); goto B2027 end;
  B2027:
    PC := 2028;
    D.Enter(14,D.Frame^);
    Exit;
  B2028:
    D.ReturnFrame();
    Exit;
  B2029:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 = 61);
    if v2=0 then begin D.Step(2041); goto B2041 end else begin D.Step(2036); goto B2036 end;
  B2036:
    PC := 2037;
    D.Enter(14,D.Frame^);
    Exit;
  B2037:
    D.Words[D.Global(2)] := 5;
    begin D.Step(2067); goto B2067 end;
  B2041:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 = 62);
    if v2=0 then begin D.Step(2053); goto B2053 end else begin D.Step(2048); goto B2048 end;
  B2048:
    PC := 2049;
    D.Enter(14,D.Frame^);
    Exit;
  B2049:
    D.Words[D.Global(2)] := 1;
    begin D.Step(2067); goto B2067 end;
  B2053:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 = 60);
    if v2=0 then begin D.Step(2065); goto B2065 end else begin D.Step(2060); goto B2060 end;
  B2060:
    PC := 2061;
    D.Enter(14,D.Frame^);
    Exit;
  B2061:
    D.Words[D.Global(2)] := 13;
    begin D.Step(2067); goto B2067 end;
  B2065:
    D.Words[D.Global(2)] := 3;
    begin D.Step(2067); goto B2067 end;
  B2067:
    PC := 2068;
    D.Enter(14,D.Frame^);
    Exit;
  B2068:
    D.ReturnFrame();
    Exit;
  B2069:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 = 42);
    if v2=0 then begin D.Step(2081); goto B2081 end else begin D.Step(2076); goto B2076 end;
  B2076:
    PC := 2077;
    D.Enter(14,D.Frame^);
    Exit;
  B2077:
    PC := 2079;
    D.Enter(19,D.Frame^);
    Exit;
  B2079:
    begin PC := 2203; Exit end;
  B2081:
    D.Words[D.Global(2)] := 42;
    PC := 2085;
    D.Enter(14,D.Frame^);
    Exit;
  B2085:
    D.ReturnFrame();
    Exit;
  B2086:
    D.Words[D.Global(2)] := 31;
    D.Words[D.Global(34)] := 0;
    D.Words[D.Global(33)] := 0;
    begin D.Step(2095); goto B2095 end;
  B2095:
    v1 := D.Words[D.Global(33)];
    v2 := LongInt(RolDWord(Cardinal(v1),3 and 31));
    v3 := D.Words[D.Global(17)];
    v4 := LongInt(Cardinal(v3) shl (4 and 31));
    v5 := D.Words[D.Global(34)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := v2 xor (v6);
    D.Words[D.Global(33)] := v7;
    v8 := D.Words[D.Global(32)];
    v9 := D.Words[D.Global(34)];
    if (v9<0) or (v9>255) then D.Trap('range');
    v10 := D.Words[D.Global(17)];
    D.Bytes[D.ByteIndex(v8,v9)] := Byte(v10);
    v11 := D.Global(34);
    Inc(D.Words[D.Check(v11)],1);
    v12 := D.Words[D.Global(16)];
    D.Words[D.Global(17)] := v12;
    v13 := D.Words[D.Global(18)];
    v14 := D.Words[D.Global(22)];
    v15 := D.Words[D.Global(19)];
    if (v14<0) or (v14>v15) then D.Trap('range');
    v16 := D.Bytes[D.ByteIndex(v13,v14)];
    D.Words[D.Global(16)] := v16;
    v17 := D.Global(22);
    Inc(D.Words[D.Check(v17)],1);
    v18 := D.Pool()+2;
    v19 := D.Words[D.Global(17)];
    if (v19<0) or (v19>255) then D.Trap('range');
    v20 := D.Bytes[D.ByteIndex(v18,v19)];
    v21 := Ord(v20=0);
    if v21=0 then begin D.Step(2095); goto B2095 end else begin D.Step(2151); goto B2151 end;
  B2151:
    v1 := D.Words[D.Global(32)];
    v2 := D.Words[D.Global(34)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Global(33)];
    v4 := LongInt(RorDWord(Cardinal(v3),8 and 31));
    v5 := v3 xor (v4);
    v6 := D.Words[D.Global(33)];
    v7 := LongInt(RolDWord(Cardinal(v6),8 and 31));
    v8 := v5 xor (v7);
    D.Words[D.Global(33)] := v8;
    v9 := D.Words[D.Global(32)];
    v10 := D.Words[D.Global(34)];
    v11 := LongInt(Int64(v10) + (1));
    v12 := D.Words[D.Global(33)];
    D.ResultWord(v9);
    D.ResultWord(255);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 2185;
    D.Enter(21,D.Frame^);
    Exit;
  B2185:
    v1 := D.Argument();
    D.Words[D.Global(5)] := v1;
    D.ReturnFrame();
    Exit;
  B2187:
    v1 := D.Pool()+103;
    v2 := -(1);
    D.ResultWord(4);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2196;
    D.Enter(7,D.Frame^);
    Exit;
  B2196:
    D.ReturnFrame();
    Exit;
  B2197:
    PC := 2198;
    D.Enter(13,D.Frame^);
    Exit;
  B2198:
    begin PC := 2203; Exit end;
  B2200:
    v1 := D.Argument();
    begin D.Step(2201); goto B2201 end;
  B2201:
    D.ResultWord(13);
    PC := 2203;
    D.Enter(4,D.Frame^);
    Exit;
  end;
  procedure Routine3_1;
  label B2203, B2204;
  begin
    case PC of
      2203: goto B2203;
      2204: goto B2204;
    else D.Trap('invalid continuation') end;
  B2203:
    PC := 2204;
    D.Enter(14,D.Frame^);
    Exit;
  B2204:
    begin PC := 1853; Exit end;
  end;
  procedure Routine23;
  label B2207, B2214, B2219;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2207: goto B2207;
      2214: goto B2214;
      2219: goto B2219;
    else D.Trap('invalid continuation') end;
  B2207:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2214;
    D.Enter(22,D.Frame^);
    Exit;
  B2214:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2219;
    D.Enter(22,D.Frame^);
    Exit;
  B2219:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2220, B2235, B2252, B2268, B2285, B2301, B2317, B2334, B2351, B2368, B2385, B2402, B2419, B2436, B2453, B2470, B2487, B2504, B2521, B2538, B2555, B2572, B2589, B2599, B2606;
  var v1, v2: LongInt;
  begin
    case PC of
      2220: goto B2220;
      2235: goto B2235;
      2252: goto B2252;
      2268: goto B2268;
      2285: goto B2285;
      2301: goto B2301;
      2317: goto B2317;
      2334: goto B2334;
      2351: goto B2351;
      2368: goto B2368;
      2385: goto B2385;
      2402: goto B2402;
      2419: goto B2419;
      2436: goto B2436;
      2453: goto B2453;
      2470: goto B2470;
      2487: goto B2487;
      2504: goto B2504;
      2521: goto B2521;
      2538: goto B2538;
      2555: goto B2555;
      2572: goto B2572;
      2589: goto B2589;
      2599: goto B2599;
      2606: goto B2606;
    else D.Trap('invalid continuation') end;
  B2220:
    D.Store(50);
    v1 := D.Pool()+358;
    v2 := D.Pool()+359;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(16);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 2235;
    D.Enter(23,D.Frame^);
    Exit;
  B2235:
    D.Release(1);
    D.Store(51);
    v1 := D.Pool()+360;
    v2 := D.Pool()+361;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(52);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 2252;
    D.Enter(23,D.Frame^);
    Exit;
  B2252:
    D.Release(1);
    D.Store(2);
    v1 := D.Pool()+362;
    v2 := D.Pool()+363;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(54);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 2268;
    D.Enter(23,D.Frame^);
    Exit;
  B2268:
    D.Release(1);
    D.Store(53);
    v1 := D.Pool()+364;
    v2 := D.Pool()+365;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(60);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 2285;
    D.Enter(23,D.Frame^);
    Exit;
  B2285:
    D.Release(1);
    D.Store(17);
    v1 := D.Pool()+367;
    v2 := D.Pool()+368;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 2301;
    D.Enter(23,D.Frame^);
    Exit;
  B2301:
    D.Release(1);
    D.Store(29);
    v1 := D.Pool()+369;
    v2 := D.Pool()+370;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 2317;
    D.Enter(23,D.Frame^);
    Exit;
  B2317:
    D.Release(1);
    D.Store(36);
    v1 := D.Pool()+371;
    v2 := D.Pool()+372;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(56);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 2334;
    D.Enter(23,D.Frame^);
    Exit;
  B2334:
    D.Release(1);
    D.Store(59);
    v1 := D.Pool()+373;
    v2 := D.Pool()+374;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(18);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 2351;
    D.Enter(23,D.Frame^);
    Exit;
  B2351:
    D.Release(1);
    D.Store(26);
    v1 := D.Pool()+376;
    v2 := D.Pool()+378;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(23);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 2368;
    D.Enter(23,D.Frame^);
    Exit;
  B2368:
    D.Release(1);
    D.Store(61);
    v1 := D.Pool()+380;
    v2 := D.Pool()+382;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(22);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 2385;
    D.Enter(23,D.Frame^);
    Exit;
  B2385:
    D.Release(1);
    D.Store(62);
    v1 := D.Pool()+384;
    v2 := D.Pool()+386;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(63);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 2402;
    D.Enter(23,D.Frame^);
    Exit;
  B2402:
    D.Release(1);
    D.Store(24);
    v1 := D.Pool()+388;
    v2 := D.Pool()+390;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(64);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 2419;
    D.Enter(23,D.Frame^);
    Exit;
  B2419:
    D.Release(1);
    D.Store(66);
    v1 := D.Pool()+392;
    v2 := D.Pool()+394;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(67);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 2436;
    D.Enter(23,D.Frame^);
    Exit;
  B2436:
    D.Release(1);
    D.Store(27);
    v1 := D.Pool()+396;
    v2 := D.Pool()+398;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(28);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 2453;
    D.Enter(23,D.Frame^);
    Exit;
  B2453:
    D.Release(1);
    D.Store(21);
    v1 := D.Pool()+400;
    v2 := D.Pool()+402;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(65);
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 2470;
    D.Enter(23,D.Frame^);
    Exit;
  B2470:
    D.Release(1);
    D.Store(68);
    v1 := D.Pool()+404;
    v2 := D.Pool()+406;
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(70);
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 2487;
    D.Enter(23,D.Frame^);
    Exit;
  B2487:
    D.Release(1);
    D.Store(71);
    v1 := D.Pool()+408;
    v2 := D.Pool()+410;
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(20);
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 2504;
    D.Enter(23,D.Frame^);
    Exit;
  B2504:
    D.Release(1);
    D.Store(73);
    v1 := D.Pool()+412;
    v2 := D.Pool()+414;
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(19);
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 2521;
    D.Enter(23,D.Frame^);
    Exit;
  B2521:
    D.Release(1);
    D.Store(74);
    v1 := D.Pool()+416;
    v2 := D.Pool()+419;
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(72);
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 2538;
    D.Enter(23,D.Frame^);
    Exit;
  B2538:
    D.Release(1);
    D.Store(75);
    v1 := D.Pool()+421;
    v2 := D.Pool()+424;
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(76);
    D.ResultWord(v2);
    D.ResultWord(10);
    PC := 2555;
    D.Enter(23,D.Frame^);
    Exit;
  B2555:
    D.Release(1);
    D.Store(55);
    v1 := D.Pool()+427;
    v2 := D.Pool()+428;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(57);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 2572;
    D.Enter(23,D.Frame^);
    Exit;
  B2572:
    D.Release(1);
    D.Store(58);
    v1 := D.Pool()+429;
    v2 := D.Pool()+430;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(77);
    D.ResultWord(v2);
    D.ResultWord(14);
    PC := 2589;
    D.Enter(23,D.Frame^);
    Exit;
  B2589:
    D.Release(1);
    v1 := D.Pool()+434;
    D.ResultWord(78);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 2599;
    D.Enter(22,D.Frame^);
    Exit;
  B2599:
    v1 := D.Pool()+436;
    D.ResultWord(15);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2606;
    D.Enter(22,D.Frame^);
    Exit;
  B2606:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2607, B2619, B2636, B2641, B2658, B2676, B2682, B2696;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2607: goto B2607;
      2619: goto B2619;
      2636: goto B2636;
      2641: goto B2641;
      2658: goto B2658;
      2676: goto B2676;
      2682: goto B2682;
      2696: goto B2696;
    else D.Trap('invalid continuation') end;
  B2607:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(28)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2636); goto B2636 end else begin D.Step(2619); goto B2619 end;
  B2619:
    v1 := D.Words[D.Global(27)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(28)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(2619); goto B2619 end else begin D.Step(2636); goto B2636 end;
  B2636:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 78;
    begin D.Step(2641); goto B2641 end;
  B2641:
    v1 := D.Words[D.Global(29)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>78) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2641); goto B2641 end else begin D.Step(2658); goto B2658 end;
  B2658:
    D.Words[D.Global(26)] := 0;
    D.Words[D.Global(5)] := 0;
    D.Words[D.Global(30)] := 0;
    D.Words[D.Global(31)] := 1755;
    v1 := D.Pool()+437;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 2676;
    D.Enter(1,D.Frame^);
    Exit;
  B2676:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+438;
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 2682;
    D.Enter(1,D.Frame^);
    Exit;
  B2682:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(27)];
    v3 := D.Words[D.Global(28)];
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := D.Words[D.Global(24)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(Int64(v2)+(0))] := v5;
    PC := 2696;
    D.Enter(24,D.Frame^);
    Exit;
  B2696:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2697, B2706, B2732, B2733, B2734;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2697: goto B2697;
      2706: goto B2706;
      2732: goto B2732;
      2733: goto B2733;
      2734: goto B2734;
    else D.Trap('invalid continuation') end;
  B2697:
    D.Words[D.Global(20)] := 0;
    D.Words[D.Global(11)] := 0;
    D.Words[D.Global(4)] := 0;
    PC := 2706;
    D.Enter(25,D.Frame^);
    Exit;
  B2706:
    v1 := D.Global(18);
    v2 := D.Global(19);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v4 := -(1);
    D.Words[D.Global(23)] := v4;
    D.Words[D.Global(22)] := 0;
    D.Words[D.Global(9)] := 0;
    D.Words[D.Global(10)] := 0;
    D.Words[D.Global(16)] := 0;
    PC := 2732;
    D.Enter(13,D.Frame^);
    Exit;
  B2732:
    PC := 2733;
    D.Enter(14,D.Frame^);
    Exit;
  B2733:
    PC := 2734;
    D.Enter(3,D.Frame^);
    Exit;
  B2734:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2735;
  begin
    case PC of
      2735: goto B2735;
    else D.Trap('invalid continuation') end;
  B2735:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B2736, B2763, B2771, B2778, B2780, B2818, B2828, B2840, B2844;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      2736: goto B2736;
      2763: goto B2763;
      2771: goto B2771;
      2778: goto B2778;
      2780: goto B2780;
      2818: goto B2818;
      2828: goto B2828;
      2840: goto B2840;
      2844: goto B2844;
    else D.Trap('invalid continuation') end;
  B2736:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    D.Words[D.Check(Int64(v4)+0)] := 255;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+5)];
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+4)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v13);
    PC := 2763;
    D.Invoke(D.Target(2),3);
    Exit;
  B2763:
    D.Release(2);
    v1 := D.Words[D.Global(22)];
    v2 := Ord(v1 >= 2);
    if v2=0 then begin D.Step(2778); goto B2778 end else begin D.Step(2771); goto B2771 end;
  B2771:
    v1 := D.Words[D.Global(22)];
    v2 := LongInt(Int64(v1) - (2));
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(2780); goto B2780 end;
  B2778:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(2780); goto B2780 end;
  B2780:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(4);
    v3 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v2)+3)] := v5;
    v6 := D.Words[D.Global(19)];
    D.Words[D.Check(Int64(v2)+2)] := v6;
    v7 := D.Pool()+440;
    D.ResultWord(v7);
    D.ResultWord(5);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+1)] := v10;
    D.RestoreValues(v8);
    v11 := D.ExternalWord(D.Target(2),4);
    D.Store(v11);
    D.ResultWord(1);
    PC := 2818;
    D.IndirectCall();
    Exit;
  B2818:
    D.Release(6);
    v1 := D.Global(11);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(3)];
    v3 := Ord((Cardinal(5)<32) and Odd(Cardinal(v2) shr (5 and 31)));
    if v3=0 then begin D.Step(2844); goto B2844 end else begin D.Step(2828); goto B2828 end;
  B2828:
    v1 := D.Pool()+442;
    v2 := -(1);
    v3 := D.ExternalWord(D.Target(2),5);
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2840;
    D.IndirectCall();
    Exit;
  B2840:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2844:
    D.Words[D.Global(20)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B2848, B2861, B2864, B2870, B2871, B2878, B2879, B2886, B2887, B2894, B2895, B2902, B2903, B2910, B2911, B2918, B2919, B2926, B2927, B2934, B2935, B2942, B2943, B2950, B2951, B2958, B2959, B2966, B2967, B2974, B2975, B2981, B2982, B2989, B2990, B2996, B2997, B3003, B3004, B3011, B3012, B3019, B3020, B3027, B3028, B3035, B3036, B3043, B3044, B3051, B3052, B3059, B3060, B3067, B3068, B3075, B3076, B3083, B3084, B3091, B3092, B3099, B3100, B3107, B3108, B3115, B3116, B3123, B3124, B3131, B3132, B3139, B3140, B3147, B3148, B3155, B3156, B3163, B3164, B3170, B3171, B3177, B3178, B3185, B3186, B3193, B3194, B3201, B3202, B3209, B3210, B3217, B3218, B3225, B3226, B3233;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2848: goto B2848;
      2861: goto B2861;
      2864: goto B2864;
      2870: goto B2870;
      2871: goto B2871;
      2878: goto B2878;
      2879: goto B2879;
      2886: goto B2886;
      2887: goto B2887;
      2894: goto B2894;
      2895: goto B2895;
      2902: goto B2902;
      2903: goto B2903;
      2910: goto B2910;
      2911: goto B2911;
      2918: goto B2918;
      2919: goto B2919;
      2926: goto B2926;
      2927: goto B2927;
      2934: goto B2934;
      2935: goto B2935;
      2942: goto B2942;
      2943: goto B2943;
      2950: goto B2950;
      2951: goto B2951;
      2958: goto B2958;
      2959: goto B2959;
      2966: goto B2966;
      2967: goto B2967;
      2974: goto B2974;
      2975: goto B2975;
      2981: goto B2981;
      2982: goto B2982;
      2989: goto B2989;
      2990: goto B2990;
      2996: goto B2996;
      2997: goto B2997;
      3003: goto B3003;
      3004: goto B3004;
      3011: goto B3011;
      3012: goto B3012;
      3019: goto B3019;
      3020: goto B3020;
      3027: goto B3027;
      3028: goto B3028;
      3035: goto B3035;
      3036: goto B3036;
      3043: goto B3043;
      3044: goto B3044;
      3051: goto B3051;
      3052: goto B3052;
      3059: goto B3059;
      3060: goto B3060;
      3067: goto B3067;
      3068: goto B3068;
      3075: goto B3075;
      3076: goto B3076;
      3083: goto B3083;
      3084: goto B3084;
      3091: goto B3091;
      3092: goto B3092;
      3099: goto B3099;
      3100: goto B3100;
      3107: goto B3107;
      3108: goto B3108;
      3115: goto B3115;
      3116: goto B3116;
      3123: goto B3123;
      3124: goto B3124;
      3131: goto B3131;
      3132: goto B3132;
      3139: goto B3139;
      3140: goto B3140;
      3147: goto B3147;
      3148: goto B3148;
      3155: goto B3155;
      3156: goto B3156;
      3163: goto B3163;
      3164: goto B3164;
      3170: goto B3170;
      3171: goto B3171;
      3177: goto B3177;
      3178: goto B3178;
      3185: goto B3185;
      3186: goto B3186;
      3193: goto B3193;
      3194: goto B3194;
      3201: goto B3201;
      3202: goto B3202;
      3209: goto B3209;
      3210: goto B3210;
      3217: goto B3217;
      3218: goto B3218;
      3225: goto B3225;
      3226: goto B3226;
      3233: goto B3233;
    else D.Trap('invalid continuation') end;
  B2848:
    D.SaveValues();
    v1 := D.Pool()+1074;
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord((v2>=0) and (v2<=80));
    D.ResultWord(v2);
    if v3=0 then begin PC := 3474; Exit end else begin D.Step(2861); goto B2861 end;
  B2861:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2864:
    v1 := D.Pool()+445;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2870;
    D.Enter(29,D.Frame^);
    Exit;
  B2870:
    D.ReturnFrame();
    Exit;
  B2871:
    v1 := D.Pool()+446;
    D.ResultWord(v1);
    D.ResultWord(44);
    PC := 2878;
    D.Enter(29,D.Frame^);
    Exit;
  B2878:
    D.ReturnFrame();
    Exit;
  B2879:
    v1 := D.Pool()+458;
    D.ResultWord(v1);
    D.ResultWord(29);
    PC := 2886;
    D.Enter(29,D.Frame^);
    Exit;
  B2886:
    D.ReturnFrame();
    Exit;
  B2887:
    v1 := D.Pool()+466;
    D.ResultWord(v1);
    D.ResultWord(35);
    PC := 2894;
    D.Enter(29,D.Frame^);
    Exit;
  B2894:
    D.ReturnFrame();
    Exit;
  B2895:
    v1 := D.Pool()+475;
    D.ResultWord(v1);
    D.ResultWord(25);
    PC := 2902;
    D.Enter(29,D.Frame^);
    Exit;
  B2902:
    D.ReturnFrame();
    Exit;
  B2903:
    v1 := D.Pool()+482;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 2910;
    D.Enter(29,D.Frame^);
    Exit;
  B2910:
    D.ReturnFrame();
    Exit;
  B2911:
    v1 := D.Pool()+488;
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 2918;
    D.Enter(29,D.Frame^);
    Exit;
  B2918:
    D.ReturnFrame();
    Exit;
  B2919:
    v1 := D.Pool()+494;
    D.ResultWord(v1);
    D.ResultWord(52);
    PC := 2926;
    D.Enter(29,D.Frame^);
    Exit;
  B2926:
    D.ReturnFrame();
    Exit;
  B2927:
    v1 := D.Pool()+508;
    D.ResultWord(v1);
    D.ResultWord(36);
    PC := 2934;
    D.Enter(29,D.Frame^);
    Exit;
  B2934:
    D.ReturnFrame();
    Exit;
  B2935:
    v1 := D.Pool()+518;
    D.ResultWord(v1);
    D.ResultWord(40);
    PC := 2942;
    D.Enter(29,D.Frame^);
    Exit;
  B2942:
    D.ReturnFrame();
    Exit;
  B2943:
    v1 := D.Pool()+529;
    D.ResultWord(v1);
    D.ResultWord(38);
    PC := 2950;
    D.Enter(29,D.Frame^);
    Exit;
  B2950:
    D.ReturnFrame();
    Exit;
  B2951:
    v1 := D.Pool()+539;
    D.ResultWord(v1);
    D.ResultWord(28);
    PC := 2958;
    D.Enter(29,D.Frame^);
    Exit;
  B2958:
    D.ReturnFrame();
    Exit;
  B2959:
    v1 := D.Pool()+547;
    D.ResultWord(v1);
    D.ResultWord(16);
    PC := 2966;
    D.Enter(29,D.Frame^);
    Exit;
  B2966:
    D.ReturnFrame();
    Exit;
  B2967:
    v1 := D.Pool()+552;
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 2974;
    D.Enter(29,D.Frame^);
    Exit;
  B2974:
    D.ReturnFrame();
    Exit;
  B2975:
    v1 := D.Pool()+557;
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 2981;
    D.Enter(29,D.Frame^);
    Exit;
  B2981:
    D.ReturnFrame();
    Exit;
  B2982:
    v1 := D.Pool()+561;
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 2989;
    D.Enter(29,D.Frame^);
    Exit;
  B2989:
    D.ReturnFrame();
    Exit;
  B2990:
    v1 := D.Pool()+569;
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 2996;
    D.Enter(29,D.Frame^);
    Exit;
  B2996:
    D.ReturnFrame();
    Exit;
  B2997:
    v1 := D.Pool()+573;
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 3003;
    D.Enter(29,D.Frame^);
    Exit;
  B3003:
    D.ReturnFrame();
    Exit;
  B3004:
    v1 := D.Pool()+577;
    D.ResultWord(v1);
    D.ResultWord(32);
    PC := 3011;
    D.Enter(29,D.Frame^);
    Exit;
  B3011:
    D.ReturnFrame();
    Exit;
  B3012:
    v1 := D.Pool()+586;
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 3019;
    D.Enter(29,D.Frame^);
    Exit;
  B3019:
    D.ReturnFrame();
    Exit;
  B3020:
    v1 := D.Pool()+591;
    D.ResultWord(v1);
    D.ResultWord(25);
    PC := 3027;
    D.Enter(29,D.Frame^);
    Exit;
  B3027:
    D.ReturnFrame();
    Exit;
  B3028:
    v1 := D.Pool()+598;
    D.ResultWord(v1);
    D.ResultWord(26);
    PC := 3035;
    D.Enter(29,D.Frame^);
    Exit;
  B3035:
    D.ReturnFrame();
    Exit;
  B3036:
    v1 := D.Pool()+605;
    D.ResultWord(v1);
    D.ResultWord(33);
    PC := 3043;
    D.Enter(29,D.Frame^);
    Exit;
  B3043:
    D.ReturnFrame();
    Exit;
  B3044:
    v1 := D.Pool()+614;
    D.ResultWord(v1);
    D.ResultWord(34);
    PC := 3051;
    D.Enter(29,D.Frame^);
    Exit;
  B3051:
    D.ReturnFrame();
    Exit;
  B3052:
    v1 := D.Pool()+623;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 3059;
    D.Enter(29,D.Frame^);
    Exit;
  B3059:
    D.ReturnFrame();
    Exit;
  B3060:
    v1 := D.Pool()+629;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 3067;
    D.Enter(29,D.Frame^);
    Exit;
  B3067:
    D.ReturnFrame();
    Exit;
  B3068:
    v1 := D.Pool()+635;
    D.ResultWord(v1);
    D.ResultWord(18);
    PC := 3075;
    D.Enter(29,D.Frame^);
    Exit;
  B3075:
    D.ReturnFrame();
    Exit;
  B3076:
    v1 := D.Pool()+640;
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 3083;
    D.Enter(29,D.Frame^);
    Exit;
  B3083:
    D.ReturnFrame();
    Exit;
  B3084:
    v1 := D.Pool()+645;
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 3091;
    D.Enter(29,D.Frame^);
    Exit;
  B3091:
    D.ReturnFrame();
    Exit;
  B3092:
    v1 := D.Pool()+651;
    D.ResultWord(v1);
    D.ResultWord(18);
    PC := 3099;
    D.Enter(29,D.Frame^);
    Exit;
  B3099:
    D.ReturnFrame();
    Exit;
  B3100:
    v1 := D.Pool()+656;
    D.ResultWord(v1);
    D.ResultWord(34);
    PC := 3107;
    D.Enter(29,D.Frame^);
    Exit;
  B3107:
    D.ReturnFrame();
    Exit;
  B3108:
    v1 := D.Pool()+665;
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 3115;
    D.Enter(29,D.Frame^);
    Exit;
  B3115:
    D.ReturnFrame();
    Exit;
  B3116:
    v1 := D.Pool()+673;
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 3123;
    D.Enter(29,D.Frame^);
    Exit;
  B3123:
    D.ReturnFrame();
    Exit;
  B3124:
    v1 := D.Pool()+678;
    D.ResultWord(v1);
    D.ResultWord(18);
    PC := 3131;
    D.Enter(29,D.Frame^);
    Exit;
  B3131:
    D.ReturnFrame();
    Exit;
  B3132:
    v1 := D.Pool()+683;
    D.ResultWord(v1);
    D.ResultWord(33);
    PC := 3139;
    D.Enter(29,D.Frame^);
    Exit;
  B3139:
    D.ReturnFrame();
    Exit;
  B3140:
    v1 := D.Pool()+692;
    D.ResultWord(v1);
    D.ResultWord(43);
    PC := 3147;
    D.Enter(29,D.Frame^);
    Exit;
  B3147:
    D.ReturnFrame();
    Exit;
  B3148:
    v1 := D.Pool()+703;
    D.ResultWord(v1);
    D.ResultWord(27);
    PC := 3155;
    D.Enter(29,D.Frame^);
    Exit;
  B3155:
    D.ReturnFrame();
    Exit;
  B3156:
    v1 := D.Pool()+710;
    D.ResultWord(v1);
    D.ResultWord(38);
    PC := 3163;
    D.Enter(29,D.Frame^);
    Exit;
  B3163:
    D.ReturnFrame();
    Exit;
  B3164:
    v1 := D.Pool()+720;
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 3170;
    D.Enter(29,D.Frame^);
    Exit;
  B3170:
    D.ReturnFrame();
    Exit;
  B3171:
    v1 := D.Pool()+724;
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 3177;
    D.Enter(29,D.Frame^);
    Exit;
  B3177:
    D.ReturnFrame();
    Exit;
  B3178:
    v1 := D.Pool()+728;
    D.ResultWord(v1);
    D.ResultWord(18);
    PC := 3185;
    D.Enter(29,D.Frame^);
    Exit;
  B3185:
    D.ReturnFrame();
    Exit;
  B3186:
    v1 := D.Pool()+733;
    D.ResultWord(v1);
    D.ResultWord(26);
    PC := 3193;
    D.Enter(29,D.Frame^);
    Exit;
  B3193:
    D.ReturnFrame();
    Exit;
  B3194:
    v1 := D.Pool()+740;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 3201;
    D.Enter(29,D.Frame^);
    Exit;
  B3201:
    D.ReturnFrame();
    Exit;
  B3202:
    v1 := D.Pool()+746;
    D.ResultWord(v1);
    D.ResultWord(33);
    PC := 3209;
    D.Enter(29,D.Frame^);
    Exit;
  B3209:
    D.ReturnFrame();
    Exit;
  B3210:
    v1 := D.Pool()+755;
    D.ResultWord(v1);
    D.ResultWord(39);
    PC := 3217;
    D.Enter(29,D.Frame^);
    Exit;
  B3217:
    D.ReturnFrame();
    Exit;
  B3218:
    v1 := D.Pool()+765;
    D.ResultWord(v1);
    D.ResultWord(35);
    PC := 3225;
    D.Enter(29,D.Frame^);
    Exit;
  B3225:
    D.ReturnFrame();
    Exit;
  B3226:
    v1 := D.Pool()+774;
    D.ResultWord(v1);
    D.ResultWord(29);
    PC := 3233;
    D.Enter(29,D.Frame^);
    Exit;
  B3233:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28_1;
  label B3234, B3241, B3242, B3249, B3250, B3257, B3258, B3265, B3266, B3273, B3274, B3281, B3282, B3289, B3290, B3297, B3298, B3305, B3306, B3313, B3314, B3321, B3322, B3329, B3330, B3337, B3338, B3345, B3346, B3353, B3354, B3361, B3362, B3369, B3370, B3377, B3378, B3385, B3386, B3393, B3394, B3401, B3402, B3409, B3410, B3417, B3418, B3425, B3426, B3433, B3434, B3441, B3442, B3449, B3450, B3457, B3458, B3465, B3466, B3473, B3474, B3475, B3492;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3234: goto B3234;
      3241: goto B3241;
      3242: goto B3242;
      3249: goto B3249;
      3250: goto B3250;
      3257: goto B3257;
      3258: goto B3258;
      3265: goto B3265;
      3266: goto B3266;
      3273: goto B3273;
      3274: goto B3274;
      3281: goto B3281;
      3282: goto B3282;
      3289: goto B3289;
      3290: goto B3290;
      3297: goto B3297;
      3298: goto B3298;
      3305: goto B3305;
      3306: goto B3306;
      3313: goto B3313;
      3314: goto B3314;
      3321: goto B3321;
      3322: goto B3322;
      3329: goto B3329;
      3330: goto B3330;
      3337: goto B3337;
      3338: goto B3338;
      3345: goto B3345;
      3346: goto B3346;
      3353: goto B3353;
      3354: goto B3354;
      3361: goto B3361;
      3362: goto B3362;
      3369: goto B3369;
      3370: goto B3370;
      3377: goto B3377;
      3378: goto B3378;
      3385: goto B3385;
      3386: goto B3386;
      3393: goto B3393;
      3394: goto B3394;
      3401: goto B3401;
      3402: goto B3402;
      3409: goto B3409;
      3410: goto B3410;
      3417: goto B3417;
      3418: goto B3418;
      3425: goto B3425;
      3426: goto B3426;
      3433: goto B3433;
      3434: goto B3434;
      3441: goto B3441;
      3442: goto B3442;
      3449: goto B3449;
      3450: goto B3450;
      3457: goto B3457;
      3458: goto B3458;
      3465: goto B3465;
      3466: goto B3466;
      3473: goto B3473;
      3474: goto B3474;
      3475: goto B3475;
      3492: goto B3492;
    else D.Trap('invalid continuation') end;
  B3234:
    v1 := D.Pool()+782;
    D.ResultWord(v1);
    D.ResultWord(16);
    PC := 3241;
    D.Enter(29,D.Frame^);
    Exit;
  B3241:
    D.ReturnFrame();
    Exit;
  B3242:
    v1 := D.Pool()+787;
    D.ResultWord(v1);
    D.ResultWord(25);
    PC := 3249;
    D.Enter(29,D.Frame^);
    Exit;
  B3249:
    D.ReturnFrame();
    Exit;
  B3250:
    v1 := D.Pool()+794;
    D.ResultWord(v1);
    D.ResultWord(25);
    PC := 3257;
    D.Enter(29,D.Frame^);
    Exit;
  B3257:
    D.ReturnFrame();
    Exit;
  B3258:
    v1 := D.Pool()+801;
    D.ResultWord(v1);
    D.ResultWord(38);
    PC := 3265;
    D.Enter(29,D.Frame^);
    Exit;
  B3265:
    D.ReturnFrame();
    Exit;
  B3266:
    v1 := D.Pool()+811;
    D.ResultWord(v1);
    D.ResultWord(49);
    PC := 3273;
    D.Enter(29,D.Frame^);
    Exit;
  B3273:
    D.ReturnFrame();
    Exit;
  B3274:
    v1 := D.Pool()+824;
    D.ResultWord(v1);
    D.ResultWord(27);
    PC := 3281;
    D.Enter(29,D.Frame^);
    Exit;
  B3281:
    D.ReturnFrame();
    Exit;
  B3282:
    v1 := D.Pool()+831;
    D.ResultWord(v1);
    D.ResultWord(28);
    PC := 3289;
    D.Enter(29,D.Frame^);
    Exit;
  B3289:
    D.ReturnFrame();
    Exit;
  B3290:
    v1 := D.Pool()+839;
    D.ResultWord(v1);
    D.ResultWord(49);
    PC := 3297;
    D.Enter(29,D.Frame^);
    Exit;
  B3297:
    D.ReturnFrame();
    Exit;
  B3298:
    v1 := D.Pool()+852;
    D.ResultWord(v1);
    D.ResultWord(25);
    PC := 3305;
    D.Enter(29,D.Frame^);
    Exit;
  B3305:
    D.ReturnFrame();
    Exit;
  B3306:
    v1 := D.Pool()+859;
    D.ResultWord(v1);
    D.ResultWord(49);
    PC := 3313;
    D.Enter(29,D.Frame^);
    Exit;
  B3313:
    D.ReturnFrame();
    Exit;
  B3314:
    v1 := D.Pool()+872;
    D.ResultWord(v1);
    D.ResultWord(27);
    PC := 3321;
    D.Enter(29,D.Frame^);
    Exit;
  B3321:
    D.ReturnFrame();
    Exit;
  B3322:
    v1 := D.Pool()+879;
    D.ResultWord(v1);
    D.ResultWord(34);
    PC := 3329;
    D.Enter(29,D.Frame^);
    Exit;
  B3329:
    D.ReturnFrame();
    Exit;
  B3330:
    v1 := D.Pool()+888;
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 3337;
    D.Enter(29,D.Frame^);
    Exit;
  B3337:
    D.ReturnFrame();
    Exit;
  B3338:
    v1 := D.Pool()+901;
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 3345;
    D.Enter(29,D.Frame^);
    Exit;
  B3345:
    D.ReturnFrame();
    Exit;
  B3346:
    v1 := D.Pool()+906;
    D.ResultWord(v1);
    D.ResultWord(25);
    PC := 3353;
    D.Enter(29,D.Frame^);
    Exit;
  B3353:
    D.ReturnFrame();
    Exit;
  B3354:
    v1 := D.Pool()+913;
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 3361;
    D.Enter(29,D.Frame^);
    Exit;
  B3361:
    D.ReturnFrame();
    Exit;
  B3362:
    v1 := D.Pool()+926;
    D.ResultWord(v1);
    D.ResultWord(42);
    PC := 3369;
    D.Enter(29,D.Frame^);
    Exit;
  B3369:
    D.ReturnFrame();
    Exit;
  B3370:
    v1 := D.Pool()+937;
    D.ResultWord(v1);
    D.ResultWord(29);
    PC := 3377;
    D.Enter(29,D.Frame^);
    Exit;
  B3377:
    D.ReturnFrame();
    Exit;
  B3378:
    v1 := D.Pool()+945;
    D.ResultWord(v1);
    D.ResultWord(45);
    PC := 3385;
    D.Enter(29,D.Frame^);
    Exit;
  B3385:
    D.ReturnFrame();
    Exit;
  B3386:
    v1 := D.Pool()+957;
    D.ResultWord(v1);
    D.ResultWord(25);
    PC := 3393;
    D.Enter(29,D.Frame^);
    Exit;
  B3393:
    D.ReturnFrame();
    Exit;
  B3394:
    v1 := D.Pool()+964;
    D.ResultWord(v1);
    D.ResultWord(56);
    PC := 3401;
    D.Enter(29,D.Frame^);
    Exit;
  B3401:
    D.ReturnFrame();
    Exit;
  B3402:
    v1 := D.Pool()+979;
    D.ResultWord(v1);
    D.ResultWord(24);
    PC := 3409;
    D.Enter(29,D.Frame^);
    Exit;
  B3409:
    D.ReturnFrame();
    Exit;
  B3410:
    v1 := D.Pool()+986;
    D.ResultWord(v1);
    D.ResultWord(35);
    PC := 3417;
    D.Enter(29,D.Frame^);
    Exit;
  B3417:
    D.ReturnFrame();
    Exit;
  B3418:
    v1 := D.Pool()+995;
    D.ResultWord(v1);
    D.ResultWord(30);
    PC := 3425;
    D.Enter(29,D.Frame^);
    Exit;
  B3425:
    D.ReturnFrame();
    Exit;
  B3426:
    v1 := D.Pool()+1003;
    D.ResultWord(v1);
    D.ResultWord(45);
    PC := 3433;
    D.Enter(29,D.Frame^);
    Exit;
  B3433:
    D.ReturnFrame();
    Exit;
  B3434:
    v1 := D.Pool()+1015;
    D.ResultWord(v1);
    D.ResultWord(47);
    PC := 3441;
    D.Enter(29,D.Frame^);
    Exit;
  B3441:
    D.ReturnFrame();
    Exit;
  B3442:
    v1 := D.Pool()+1027;
    D.ResultWord(v1);
    D.ResultWord(38);
    PC := 3449;
    D.Enter(29,D.Frame^);
    Exit;
  B3449:
    D.ReturnFrame();
    Exit;
  B3450:
    v1 := D.Pool()+1037;
    D.ResultWord(v1);
    D.ResultWord(39);
    PC := 3457;
    D.Enter(29,D.Frame^);
    Exit;
  B3457:
    D.ReturnFrame();
    Exit;
  B3458:
    v1 := D.Pool()+1047;
    D.ResultWord(v1);
    D.ResultWord(38);
    PC := 3465;
    D.Enter(29,D.Frame^);
    Exit;
  B3465:
    D.ReturnFrame();
    Exit;
  B3466:
    v1 := D.Pool()+1057;
    D.ResultWord(v1);
    D.ResultWord(43);
    PC := 3473;
    D.Enter(29,D.Frame^);
    Exit;
  B3473:
    D.ReturnFrame();
    Exit;
  B3474:
    v1 := D.Argument();
    begin D.Step(3475); goto B3475 end;
  B3475:
    v1 := D.Pool()+1068;
    v2 := D.Reserve(1);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(23);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 3492;
    D.Enter(28,D.Frame^);
    Exit;
  B3492:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B3495, B3506, B3507, B3512, B3517, B3533, B3536, B3546;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3495: goto B3495;
      3506: goto B3506;
      3507: goto B3507;
      3512: goto B3512;
      3517: goto B3517;
      3533: goto B3533;
      3536: goto B3536;
      3546: goto B3546;
    else D.Trap('invalid continuation') end;
  B3495:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(4)];
    if v4=0 then begin D.Step(3507); goto B3507 end else begin D.Step(3506); goto B3506 end;
  B3506:
    D.ReturnFrame();
    Exit;
  B3507:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(3536); goto B3536 end else begin D.Step(3512); goto B3512 end;
  B3512:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 3517;
    D.Enter(2,D.Frame^);
    Exit;
  B3517:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+1155;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(8);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 3533;
    D.Enter(28,D.Frame^);
    Exit;
  B3533:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B3536:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+1158;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3546;
    D.Enter(28,D.Frame^);
    Exit;
  B3546:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B3547, B3553, B3556, B3558, B3563;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3547: goto B3547;
      3553: goto B3553;
      3556: goto B3556;
      3558: goto B3558;
      3563: goto B3563;
    else D.Trap('invalid continuation') end;
  B3547:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(20)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3556); goto B3556 end end else begin D.Step(3553); goto B3553 end;
  B3553:
    v1 := D.Words[D.Global(3)];
    v2 := Ord((Cardinal(0)<32) and Odd(Cardinal(v1) shr (0 and 31)));
    D.ResultWord(v2);
    begin D.Step(3556); goto B3556 end;
  B3556:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3563); goto B3563 end else begin D.Step(3558); goto B3558 end;
  B3558:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3563;
    D.Enter(30,D.Frame^);
    Exit;
  B3563:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B3564, B3573, B3576, B3578, B3582;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3564: goto B3564;
      3573: goto B3573;
      3576: goto B3576;
      3578: goto B3578;
      3582: goto B3582;
    else D.Trap('invalid continuation') end;
  B3564:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(20)];
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(3576); goto B3576 end end else begin D.Step(3573); goto B3573 end;
  B3573:
    v1 := D.Words[D.Global(3)];
    v2 := Ord((Cardinal(0)<32) and Odd(Cardinal(v1) shr (0 and 31)));
    D.ResultWord(v2);
    begin D.Step(3576); goto B3576 end;
  B3576:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3582); goto B3582 end else begin D.Step(3578); goto B3578 end;
  B3578:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3582;
    D.Enter(30,D.Frame^);
    Exit;
  B3582:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B3583, B3593, B3594, B3598, B3604, B3605, B3611, B3621, B3622, B3627, B3644;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3583: goto B3583;
      3593: goto B3593;
      3594: goto B3594;
      3598: goto B3598;
      3604: goto B3604;
      3605: goto B3605;
      3611: goto B3611;
      3621: goto B3621;
      3622: goto B3622;
      3627: goto B3627;
      3644: goto B3644;
    else D.Trap('invalid continuation') end;
  B3583:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(4)];
    if v3=0 then begin D.Step(3594); goto B3594 end else begin D.Step(3593); goto B3593 end;
  B3593:
    D.ReturnFrame();
    Exit;
  B3594:
    v1 := D.Words[D.Global(20)];
    if v1=0 then begin D.Step(3605); goto B3605 end else begin D.Step(3598); goto B3598 end;
  B3598:
    v1 := D.Words[D.Global(3)];
    v2 := Ord((Cardinal(0)<32) and Odd(Cardinal(v1) shr (0 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3605); goto B3605 end else begin D.Step(3604); goto B3604 end;
  B3604:
    D.ReturnFrame();
    Exit;
  B3605:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 31);
    if v2=0 then begin D.Step(3622); goto B3622 end else begin D.Step(3611); goto B3611 end;
  B3611:
    v1 := D.Pool()+1159;
    v2 := -(1);
    D.ResultWord(7);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3621;
    D.Enter(28,D.Frame^);
    Exit;
  B3621:
    D.ReturnFrame();
    Exit;
  B3622:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    PC := 3627;
    D.Enter(9,D.Frame^);
    Exit;
  B3627:
    v1 := D.Pool()+1160;
    v2 := D.Reserve(1);
    D.ResultWord(18);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 3644;
    D.Enter(28,D.Frame^);
    Exit;
  B3644:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B3647, B3651, B3652, B3661, B3674;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3647: goto B3647;
      3651: goto B3651;
      3652: goto B3652;
      3661: goto B3661;
      3674: goto B3674;
    else D.Trap('invalid continuation') end;
  B3647:
    D.SaveValues();
    v1 := D.Words[D.Global(4)];
    if v1=0 then begin D.Step(3652); goto B3652 end else begin D.Step(3651); goto B3651 end;
  B3651:
    D.ReturnFrame();
    Exit;
  B3652:
    D.Words[D.Global(4)] := 1;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3661;
    D.Enter(28,D.Frame^);
    Exit;
  B3661:
    v1 := D.Pool()+1161;
    v2 := -(1);
    v3 := D.ExternalWord(D.Target(2),5);
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3674;
    D.IndirectCall();
    Exit;
  B3674:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B3675, B3682;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3675: goto B3675;
      3682: goto B3682;
    else D.Trap('invalid continuation') end;
  B3675:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3682;
    D.Enter(7,D.Frame^);
    Exit;
  B3682:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B3683, B3706, B3714, B3719, B3723;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3683: goto B3683;
      3706: goto B3706;
      3714: goto B3714;
      3719: goto B3719;
      3723: goto B3723;
    else D.Trap('invalid continuation') end;
  B3683:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(15)] := v2;
    v3 := D.Token(0,8);
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.Global(27);
    v5 := D.Global(28);
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(2048);
    D.ResultWord(4);
    PC := 3706;
    D.Invoke(D.Target(2),9);
    Exit;
  B3706:
    v1 := D.Global(24);
    D.ResultWord(v1);
    D.ResultWord(1024);
    PC := 3714;
    D.Invoke(D.Target(2),7);
    Exit;
  B3714:
    v1 := D.Global(25);
    D.ResultWord(v1);
    PC := 3719;
    D.Invoke(D.Target(2),11);
    Exit;
  B3719:
    D.Words[D.Global(12)] := 0;
    PC := 3723;
    D.Enter(26,D.Frame^);
    Exit;
  B3723:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B3724, B3730, B3731, B3740, B3748, B3755, B3757, B3765, B3767;
  var v1, v2: LongInt;
  begin
    case PC of
      3724: goto B3724;
      3730: goto B3730;
      3731: goto B3731;
      3740: goto B3740;
      3748: goto B3748;
      3755: goto B3755;
      3757: goto B3757;
      3765: goto B3765;
      3767: goto B3767;
    else D.Trap('invalid continuation') end;
  B3724:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    PC := 3730;
    D.Enter(27,D.Frame^);
    Exit;
  B3730:
    PC := 3731;
    D.Enter(12,D.Frame^);
    Exit;
  B3731:
    v1 := D.Global(27);
    v2 := D.Global(28);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 3740;
    D.Invoke(D.Target(2),9);
    Exit;
  B3740:
    v1 := D.Global(24);
    D.ResultWord(v1);
    D.ResultWord(1024);
    PC := 3748;
    D.Invoke(D.Target(2),8);
    Exit;
  B3748:
    v1 := D.Words[D.Global(25)];
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3755;
    D.Invoke(D.Target(2),14);
    Exit;
  B3755:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3767); goto B3767 end else begin D.Step(3757); goto B3757 end;
  B3757:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(1024);
    PC := 3765;
    D.Invoke(D.Target(2),8);
    Exit;
  B3765:
    begin D.Step(3748); goto B3748 end;
  B3767:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B3768, B3805;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3768: goto B3768;
      3805: goto B3805;
    else D.Trap('invalid continuation') end;
  B3768:
    D.Words[D.Global(14)] := 2147483520;
    D.Words[D.Global(15)] := 2147483520;
    D.Words[D.Global(18)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(19)] := v1;
    D.Words[D.Global(24)] := 2147483520;
    D.Words[D.Global(25)] := 2147483520;
    D.Words[D.Global(27)] := 2147483520;
    v2 := -(1);
    D.Words[D.Global(28)] := v2;
    D.Words[D.Global(15)] := 2147483520;
    D.Words[D.Global(9)] := 0;
    D.Words[D.Global(4)] := 0;
    D.Words[D.Global(12)] := 0;
    v3 := D.Global(14);
    D.ResultWord(v3);
    PC := 3805;
    D.Invoke(D.Target(2),10);
    Exit;
  B3805:
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(13)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    124..134: Routine12;
    137..244: Routine13;
    245..257: Routine14;
    263..286: Routine15;
    287..505: Routine16;
    508..809: Routine17;
    810..973: Routine18;
    974..1074: Routine19;
    1076..1284: Routine20;
    1285..1369: Routine2;
    1376..1517: Routine21;
    1543..1599: Routine1;
    1600..1608: Routine22;
    1633..1829: Routine9;
    1832..2201: Routine3;
    2203..2204: Routine3_1;
    2207..2219: Routine23;
    2220..2606: Routine24;
    2607..2696: Routine25;
    2697..2734: Routine26;
    2735..2735: Routine27;
    2736..2844: Routine29;
    2848..3233: Routine28;
    3234..3492: Routine28_1;
    3495..3546: Routine30;
    3547..3563: Routine4;
    3564..3582: Routine6;
    3583..3644: Routine5;
    3647..3674: Routine7;
    3675..3682: Routine8;
    3683..3723: Routine10;
    3724..3767: Routine11;
    3768..3805: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
