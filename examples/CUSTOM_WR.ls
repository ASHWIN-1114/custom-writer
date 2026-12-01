/PROG  CUSTOM_WR
/ATTR
OWNER		= MNEDITOR;
COMMENT		= "                ";
PROG_SIZE	= 0;
CREATE		= DATE 15-11-26  TIME 09:51:27;
MODIFIED	= DATE 15-11-26  TIME 09:51:27;
FILE_NAME	= ;
VERSION		= 0;
LINE_COUNT	= 137;
MEMORY_SIZE	= 0;
PROTECT		= READ_WRITE;
TCD:  STACK_SIZE	= 0,
      TASK_PRIORITY	= 50,
      TIME_SLICE	= 0,
      BUSY_LAMP_OFF	= 0,
      ABORT_REQUEST	= 0,
      PAUSE_REQUEST	= 0;
DEFAULT_GROUP	= 1,*,*,*,*;
CONTROL_CODE	= 00000000 00000000;
LOCAL_REGISTERS	= 0,0,0;
/MN
   1:  UFRAME_NUM=8 ;
   2:  UTOOL_NUM=9 ;
   3:  ! Setup On-The-Fly Z Offset ;
   4:  PR[10]=LPOS ;
   5:  PR[10,1]=0 ;
   6:  PR[10,2]=0 ;
   7:  PR[10,3]=R[10] ;
   8:  PR[10,4]=0 ;
   9:  PR[10,5]=0 ;
  10:  PR[10,6]=0 ;
  11:  ! Trace Outline ;
  12:  J P[1] 30% FINE Offset,PR[10] ;
  13:  L P[2] 500mm/sec FINE Offset,PR[10] ;
  14:  L P[3] 500mm/sec FINE Offset,PR[10] ;
  15:  L P[4] 500mm/sec FINE Offset,PR[10] ;
  16:  L P[5] 500mm/sec FINE Offset,PR[10] ;
  17:  PAUSE ;
  18:  ! Text Block ;
  19:  J P[6] 30% FINE Offset,PR[10] ;
  20:  L P[7] 500mm/sec FINE Offset,PR[10] ;
  21:  L P[8] 50mm/sec FINE Offset,PR[10] ;
  22:  L P[9] 250mm/sec FINE Offset,PR[10] ;
  23:  L P[10] 500mm/sec FINE Offset,PR[10] ;
  24:  J P[11] 30% FINE Offset,PR[10] ;
  25:  L P[12] 500mm/sec FINE Offset,PR[10] ;
  26:  L P[13] 50mm/sec FINE Offset,PR[10] ;
  27:  L P[14] 250mm/sec FINE Offset,PR[10] ;
  28:  L P[15] 500mm/sec FINE Offset,PR[10] ;
  29:  J P[16] 30% FINE Offset,PR[10] ;
  30:  L P[17] 500mm/sec FINE Offset,PR[10] ;
  31:  L P[18] 50mm/sec FINE Offset,PR[10] ;
  32:  L P[19] 250mm/sec FINE Offset,PR[10] ;
  33:  L P[20] 500mm/sec FINE Offset,PR[10] ;
  34:  J P[21] 30% FINE Offset,PR[10] ;
  35:  L P[22] 500mm/sec FINE Offset,PR[10] ;
  36:  L P[23] 50mm/sec FINE Offset,PR[10] ;
  37:  A P[24] 250mm/sec FINE Offset,PR[10] ;
  38:  A P[25] 250mm/sec CNT100 Offset,PR[10] ;
  39:  A P[26] 250mm/sec FINE Offset,PR[10] ;
  40:  A P[27] 250mm/sec CNT100 Offset,PR[10] ;
  41:  A P[28] 250mm/sec FINE Offset,PR[10] ;
  42:  L P[29] 500mm/sec FINE Offset,PR[10] ;
  43:  J P[30] 30% FINE Offset,PR[10] ;
  44:  L P[31] 500mm/sec FINE Offset,PR[10] ;
  45:  L P[32] 50mm/sec FINE Offset,PR[10] ;
  46:  L P[33] 250mm/sec FINE Offset,PR[10] ;
  47:  L P[34] 500mm/sec FINE Offset,PR[10] ;
  48:  J P[35] 30% FINE Offset,PR[10] ;
  49:  L P[36] 500mm/sec FINE Offset,PR[10] ;
  50:  L P[37] 50mm/sec FINE Offset,PR[10] ;
  51:  L P[38] 250mm/sec FINE Offset,PR[10] ;
  52:  L P[39] 500mm/sec FINE Offset,PR[10] ;
  53:  J P[40] 30% FINE Offset,PR[10] ;
  54:  L P[41] 500mm/sec FINE Offset,PR[10] ;
  55:  L P[42] 50mm/sec FINE Offset,PR[10] ;
  56:  C P[44] P[45] 250mm/sec CNT100 Offset,PR[10] ;
  57:  C P[46] P[47] 250mm/sec CNT100 Offset,PR[10] ;
  58:  C P[48] P[49] 250mm/sec CNT100 Offset,PR[10] ;
  59:  C P[50] P[43] 250mm/sec FINE Offset,PR[10] ;
  60:  L P[51] 500mm/sec FINE Offset,PR[10] ;
  61:  J P[52] 30% FINE Offset,PR[10] ;
  62:  L P[53] 500mm/sec FINE Offset,PR[10] ;
  63:  L P[54] 50mm/sec FINE Offset,PR[10] ;
  64:  L P[55] 250mm/sec FINE Offset,PR[10] ;
  65:  A P[56] 250mm/sec FINE Offset,PR[10] ;
  66:  A P[57] 250mm/sec CNT100 Offset,PR[10] ;
  67:  A P[58] 250mm/sec FINE Offset,PR[10] ;
  68:  L P[59] 250mm/sec FINE Offset,PR[10] ;
  69:  L P[60] 500mm/sec FINE Offset,PR[10] ;
  70:  J P[61] 30% FINE Offset,PR[10] ;
  71:  L P[62] 500mm/sec FINE Offset,PR[10] ;
  72:  L P[63] 50mm/sec FINE Offset,PR[10] ;
  73:  L P[64] 250mm/sec FINE Offset,PR[10] ;
  74:  L P[65] 500mm/sec FINE Offset,PR[10] ;
  75:  J P[66] 30% FINE Offset,PR[10] ;
  76:  L P[67] 500mm/sec FINE Offset,PR[10] ;
  77:  L P[68] 50mm/sec FINE Offset,PR[10] ;
  78:  C P[70] P[71] 250mm/sec CNT100 Offset,PR[10] ;
  79:  C P[72] P[73] 250mm/sec CNT100 Offset,PR[10] ;
  80:  C P[74] P[75] 250mm/sec CNT100 Offset,PR[10] ;
  81:  C P[76] P[69] 250mm/sec FINE Offset,PR[10] ;
  82:  L P[77] 500mm/sec FINE Offset,PR[10] ;
  83:  J P[78] 30% FINE Offset,PR[10] ;
  84:  L P[79] 500mm/sec FINE Offset,PR[10] ;
  85:  L P[80] 50mm/sec FINE Offset,PR[10] ;
  86:  L P[81] 250mm/sec FINE Offset,PR[10] ;
  87:  L P[82] 500mm/sec FINE Offset,PR[10] ;
  88:  J P[83] 30% FINE Offset,PR[10] ;
  89:  L P[84] 500mm/sec FINE Offset,PR[10] ;
  90:  L P[85] 50mm/sec FINE Offset,PR[10] ;
  91:  A P[86] 250mm/sec FINE Offset,PR[10] ;
  92:  A P[87] 250mm/sec CNT100 Offset,PR[10] ;
  93:  A P[88] 250mm/sec FINE Offset,PR[10] ;
  94:  L P[89] 250mm/sec FINE Offset,PR[10] ;
  95:  L P[90] 500mm/sec FINE Offset,PR[10] ;
  96:  J P[91] 30% FINE Offset,PR[10] ;
  97:  L P[92] 500mm/sec FINE Offset,PR[10] ;
  98:  L P[93] 50mm/sec FINE Offset,PR[10] ;
  99:  C P[95] P[96] 250mm/sec CNT100 Offset,PR[10] ;
 100:  C P[97] P[98] 250mm/sec CNT100 Offset,PR[10] ;
 101:  C P[99] P[100] 250mm/sec CNT100 Offset,PR[10] ;
 102:  C P[101] P[94] 250mm/sec FINE Offset,PR[10] ;
 103:  L P[102] 500mm/sec FINE Offset,PR[10] ;
 104:  J P[103] 30% FINE Offset,PR[10] ;
 105:  L P[104] 500mm/sec FINE Offset,PR[10] ;
 106:  L P[105] 50mm/sec FINE Offset,PR[10] ;
 107:  A P[106] 250mm/sec FINE Offset,PR[10] ;
 108:  A P[107] 250mm/sec CNT100 Offset,PR[10] ;
 109:  A P[108] 250mm/sec FINE Offset,PR[10] ;
 110:  L P[109] 500mm/sec FINE Offset,PR[10] ;
 111:  J P[110] 30% FINE Offset,PR[10] ;
 112:  L P[111] 500mm/sec FINE Offset,PR[10] ;
 113:  L P[112] 50mm/sec FINE Offset,PR[10] ;
 114:  L P[113] 250mm/sec FINE Offset,PR[10] ;
 115:  L P[114] 500mm/sec FINE Offset,PR[10] ;
 116:  J P[115] 30% FINE Offset,PR[10] ;
 117:  L P[116] 500mm/sec FINE Offset,PR[10] ;
 118:  L P[117] 50mm/sec FINE Offset,PR[10] ;
 119:  L P[118] 250mm/sec FINE Offset,PR[10] ;
 120:  L P[119] 500mm/sec FINE Offset,PR[10] ;
 121:  J P[120] 30% FINE Offset,PR[10] ;
 122:  L P[121] 500mm/sec FINE Offset,PR[10] ;
 123:  L P[122] 50mm/sec FINE Offset,PR[10] ;
 124:  C P[124] P[125] 250mm/sec CNT100 Offset,PR[10] ;
 125:  C P[126] P[127] 250mm/sec CNT100 Offset,PR[10] ;
 126:  C P[128] P[129] 250mm/sec CNT100 Offset,PR[10] ;
 127:  C P[130] P[123] 250mm/sec FINE Offset,PR[10] ;
 128:  L P[131] 500mm/sec FINE Offset,PR[10] ;
 129:  ! Sketch Shapes ;
 130:  J P[132] 30% FINE Offset,PR[10] ;
 131:  L P[133] 500mm/sec FINE Offset,PR[10] ;
 132:  L P[134] 50mm/sec FINE Offset,PR[10] ;
 133:  C P[135] P[136] 250mm/sec CNT100 Offset,PR[10] ;
 134:  C P[137] P[138] 250mm/sec FINE Offset,PR[10] ;
 135:  L P[139] 500mm/sec FINE Offset,PR[10] ;
 136:  ! Retreat ;
 137:  J P[140] 30% FINE Offset,PR[10] ;
/POS
P[1]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =     0.000  mm,   Y =     0.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[2]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   250.000  mm,   Y =     0.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[3]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   250.000  mm,   Y =   200.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[4]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =     0.000  mm,   Y =   200.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[5]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =     0.000  mm,   Y =     0.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[6]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    30.400  mm,   Y =   170.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[7]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    30.400  mm,   Y =   170.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[8]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    30.400  mm,   Y =   170.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[9]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    30.400  mm,   Y =   150.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[10]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    30.400  mm,   Y =   150.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[11]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    40.000  mm,   Y =   170.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[12]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    40.000  mm,   Y =   170.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[13]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    40.000  mm,   Y =   170.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[14]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    40.000  mm,   Y =   150.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[15]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    40.000  mm,   Y =   150.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[16]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    30.400  mm,   Y =   160.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[17]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    30.400  mm,   Y =   160.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[18]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    30.400  mm,   Y =   160.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[19]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    40.000  mm,   Y =   160.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[20]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    40.000  mm,   Y =   160.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[21]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    46.400  mm,   Y =   155.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[22]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    46.400  mm,   Y =   155.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[23]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    46.400  mm,   Y =   155.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[24]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    53.600  mm,   Y =   155.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[25]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    50.000  mm,   Y =   160.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[26]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    46.400  mm,   Y =   155.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[27]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    50.000  mm,   Y =   150.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[28]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    53.600  mm,   Y =   152.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[29]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    53.600  mm,   Y =   152.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[30]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    63.600  mm,   Y =   170.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[31]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    63.600  mm,   Y =   170.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[32]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    63.600  mm,   Y =   170.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[33]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    63.600  mm,   Y =   150.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[34]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    63.600  mm,   Y =   150.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[35]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    73.600  mm,   Y =   170.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[36]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    73.600  mm,   Y =   170.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[37]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    73.600  mm,   Y =   170.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[38]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    73.600  mm,   Y =   150.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[39]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    73.600  mm,   Y =   150.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[40]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    83.600  mm,   Y =   160.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[41]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    83.600  mm,   Y =   160.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[42]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    83.600  mm,   Y =   160.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[43]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    83.600  mm,   Y =   160.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[44]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    86.569  mm,   Y =   158.535  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[45]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    87.800  mm,   Y =   155.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[46]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    86.569  mm,   Y =   151.465  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[47]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    83.600  mm,   Y =   150.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[48]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    80.631  mm,   Y =   151.465  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[49]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    79.400  mm,   Y =   155.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[50]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    80.631  mm,   Y =   158.535  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[51]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    83.600  mm,   Y =   160.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[52]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    21.200  mm,   Y =   118.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[53]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    21.200  mm,   Y =   118.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[54]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    21.200  mm,   Y =   118.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[55]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    21.200  mm,   Y =   138.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[56]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    26.000  mm,   Y =   138.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[57]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    30.800  mm,   Y =   133.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[58]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    26.000  mm,   Y =   128.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[59]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    21.200  mm,   Y =   128.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[60]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    21.200  mm,   Y =   128.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[61]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    24.800  mm,   Y =   128.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[62]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    24.800  mm,   Y =   128.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[63]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    24.800  mm,   Y =   128.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[64]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    30.800  mm,   Y =   118.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[65]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    30.800  mm,   Y =   118.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[66]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    40.800  mm,   Y =   128.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[67]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    40.800  mm,   Y =   128.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[68]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    40.800  mm,   Y =   128.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[69]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    40.800  mm,   Y =   128.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[70]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    43.769  mm,   Y =   126.535  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[71]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    45.000  mm,   Y =   123.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[72]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    43.769  mm,   Y =   119.465  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[73]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    40.800  mm,   Y =   118.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[74]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    37.831  mm,   Y =   119.465  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[75]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    36.600  mm,   Y =   123.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[76]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    37.831  mm,   Y =   126.535  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[77]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    40.800  mm,   Y =   128.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[78]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    51.400  mm,   Y =   138.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[79]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    51.400  mm,   Y =   138.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[80]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    51.400  mm,   Y =   138.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[81]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    51.400  mm,   Y =   118.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[82]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    51.400  mm,   Y =   118.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[83]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    51.400  mm,   Y =   128.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[84]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    51.400  mm,   Y =   128.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[85]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    51.400  mm,   Y =   128.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[86]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    55.000  mm,   Y =   128.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[87]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    58.600  mm,   Y =   123.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[88]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    55.000  mm,   Y =   118.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[89]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    51.400  mm,   Y =   118.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[90]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    51.400  mm,   Y =   118.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[91]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    68.600  mm,   Y =   128.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[92]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    68.600  mm,   Y =   128.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[93]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    68.600  mm,   Y =   128.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[94]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    68.600  mm,   Y =   128.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[95]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    71.569  mm,   Y =   126.535  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[96]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    72.800  mm,   Y =   123.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[97]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    71.569  mm,   Y =   119.465  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[98]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    68.600  mm,   Y =   118.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[99]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    65.631  mm,   Y =   119.465  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[100]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    64.400  mm,   Y =   123.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[101]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    65.631  mm,   Y =   126.535  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[102]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    68.600  mm,   Y =   128.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[103]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    82.800  mm,   Y =   134.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[104]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    82.800  mm,   Y =   134.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[105]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    82.800  mm,   Y =   134.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[106]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    82.800  mm,   Y =   120.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[107]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    84.000  mm,   Y =   118.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[108]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    86.400  mm,   Y =   120.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[109]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    86.400  mm,   Y =   120.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[110]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    79.200  mm,   Y =   128.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[111]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    79.200  mm,   Y =   128.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[112]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    79.200  mm,   Y =   128.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[113]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    86.400  mm,   Y =   128.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[114]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    86.400  mm,   Y =   128.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[115]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    96.400  mm,   Y =   138.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[116]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    96.400  mm,   Y =   138.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[117]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    96.400  mm,   Y =   138.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[118]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    96.400  mm,   Y =   122.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[119]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    96.400  mm,   Y =   122.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[120]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    96.400  mm,   Y =   119.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[121]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    96.400  mm,   Y =   119.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[122]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    96.400  mm,   Y =   119.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[123]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    96.400  mm,   Y =   119.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[124]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    96.824  mm,   Y =   118.707  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[125]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    97.000  mm,   Y =   118.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[126]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    96.824  mm,   Y =   117.293  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[127]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    96.400  mm,   Y =   117.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[128]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    95.976  mm,   Y =   117.293  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[129]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    95.800  mm,   Y =   118.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[130]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    95.976  mm,   Y =   118.707  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[131]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    96.400  mm,   Y =   119.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[132]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   215.000  mm,   Y =   130.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[133]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   215.000  mm,   Y =   130.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[134]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   215.000  mm,   Y =   130.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[135]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   190.000  mm,   Y =   155.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[136]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   165.000  mm,   Y =   130.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[137]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   190.000  mm,   Y =   105.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[138]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   215.000  mm,   Y =   130.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[139]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   215.000  mm,   Y =   130.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[140]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    20.000  mm,   Y =   150.000  mm,   Z =   130.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
/END
