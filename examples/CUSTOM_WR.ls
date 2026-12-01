/PROG  CUSTOM_WR
/ATTR
OWNER		= MNEDITOR;
COMMENT		= "                ";
PROG_SIZE	= 0;
CREATE		= DATE 01-12-26  TIME 19:47:40;
MODIFIED	= DATE 01-12-26  TIME 19:47:40;
FILE_NAME	= ;
VERSION		= 0;
LINE_COUNT	= 344;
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
  22:  A P[9] 250mm/sec FINE Offset,PR[10] ;
  23:  A P[10] 250mm/sec CNT100 Offset,PR[10] ;
  24:  A P[11] 250mm/sec FINE Offset,PR[10] ;
  25:  L P[12] 250mm/sec FINE Offset,PR[10] ;
  26:  L P[13] 500mm/sec FINE Offset,PR[10] ;
  27:  J P[14] 30% FINE Offset,PR[10] ;
  28:  L P[15] 500mm/sec FINE Offset,PR[10] ;
  29:  L P[16] 50mm/sec FINE Offset,PR[10] ;
  30:  A P[17] 250mm/sec FINE Offset,PR[10] ;
  31:  A P[18] 250mm/sec CNT100 Offset,PR[10] ;
  32:  A P[19] 250mm/sec FINE Offset,PR[10] ;
  33:  L P[20] 250mm/sec FINE Offset,PR[10] ;
  34:  L P[21] 500mm/sec FINE Offset,PR[10] ;
  35:  J P[22] 30% FINE Offset,PR[10] ;
  36:  L P[23] 500mm/sec FINE Offset,PR[10] ;
  37:  A P[24] 50mm/sec FINE Offset,PR[10] ;
  38:  A P[25] 250mm/sec CNT100 Offset,PR[10] ;
  39:  A P[26] 250mm/sec FINE Offset,PR[10] ;
  40:  A P[27] 250mm/sec FINE Offset,PR[10] ;
  41:  A P[28] 250mm/sec CNT100 Offset,PR[10] ;
  42:  A P[29] 250mm/sec FINE Offset,PR[10] ;
  43:  L P[30] 500mm/sec FINE Offset,PR[10] ;
  44:  J P[31] 30% FINE Offset,PR[10] ;
  45:  L P[32] 500mm/sec FINE Offset,PR[10] ;
  46:  L P[33] 50mm/sec FINE Offset,PR[10] ;
  47:  A P[34] 250mm/sec FINE Offset,PR[10] ;
  48:  A P[35] 250mm/sec CNT100 Offset,PR[10] ;
  49:  A P[36] 250mm/sec FINE Offset,PR[10] ;
  50:  L P[37] 500mm/sec FINE Offset,PR[10] ;
  51:  J P[38] 30% FINE Offset,PR[10] ;
  52:  L P[39] 500mm/sec FINE Offset,PR[10] ;
  53:  L P[40] 50mm/sec FINE Offset,PR[10] ;
  54:  L P[41] 250mm/sec FINE Offset,PR[10] ;
  55:  L P[42] 500mm/sec FINE Offset,PR[10] ;
  56:  J P[43] 30% FINE Offset,PR[10] ;
  57:  L P[44] 500mm/sec FINE Offset,PR[10] ;
  58:  L P[45] 50mm/sec FINE Offset,PR[10] ;
  59:  C P[47] P[48] 250mm/sec CNT100 Offset,PR[10] ;
  60:  C P[49] P[50] 250mm/sec CNT100 Offset,PR[10] ;
  61:  C P[51] P[52] 250mm/sec CNT100 Offset,PR[10] ;
  62:  C P[53] P[46] 250mm/sec FINE Offset,PR[10] ;
  63:  L P[54] 500mm/sec FINE Offset,PR[10] ;
  64:  J P[55] 30% FINE Offset,PR[10] ;
  65:  L P[56] 500mm/sec FINE Offset,PR[10] ;
  66:  L P[57] 50mm/sec FINE Offset,PR[10] ;
  67:  L P[58] 250mm/sec FINE Offset,PR[10] ;
  68:  L P[59] 500mm/sec FINE Offset,PR[10] ;
  69:  J P[60] 30% FINE Offset,PR[10] ;
  70:  L P[61] 500mm/sec FINE Offset,PR[10] ;
  71:  A P[62] 50mm/sec FINE Offset,PR[10] ;
  72:  A P[63] 250mm/sec CNT100 Offset,PR[10] ;
  73:  A P[64] 250mm/sec FINE Offset,PR[10] ;
  74:  L P[65] 250mm/sec FINE Offset,PR[10] ;
  75:  L P[66] 500mm/sec FINE Offset,PR[10] ;
  76:  J P[67] 30% FINE Offset,PR[10] ;
  77:  L P[68] 500mm/sec FINE Offset,PR[10] ;
  78:  A P[69] 50mm/sec FINE Offset,PR[10] ;
  79:  A P[70] 250mm/sec CNT100 Offset,PR[10] ;
  80:  A P[71] 250mm/sec FINE Offset,PR[10] ;
  81:  L P[72] 250mm/sec FINE Offset,PR[10] ;
  82:  L P[73] 500mm/sec FINE Offset,PR[10] ;
  83:  J P[74] 30% FINE Offset,PR[10] ;
  84:  L P[75] 500mm/sec FINE Offset,PR[10] ;
  85:  L P[76] 50mm/sec FINE Offset,PR[10] ;
  86:  L P[77] 250mm/sec FINE Offset,PR[10] ;
  87:  L P[78] 250mm/sec FINE Offset,PR[10] ;
  88:  L P[79] 250mm/sec FINE Offset,PR[10] ;
  89:  L P[80] 250mm/sec FINE Offset,PR[10] ;
  90:  L P[81] 500mm/sec FINE Offset,PR[10] ;
  91:  J P[82] 30% FINE Offset,PR[10] ;
  92:  L P[83] 500mm/sec FINE Offset,PR[10] ;
  93:  L P[84] 50mm/sec FINE Offset,PR[10] ;
  94:  L P[85] 250mm/sec FINE Offset,PR[10] ;
  95:  L P[86] 500mm/sec FINE Offset,PR[10] ;
  96:  J P[87] 30% FINE Offset,PR[10] ;
  97:  L P[88] 500mm/sec FINE Offset,PR[10] ;
  98:  A P[89] 50mm/sec FINE Offset,PR[10] ;
  99:  A P[90] 250mm/sec CNT100 Offset,PR[10] ;
 100:  A P[91] 250mm/sec FINE Offset,PR[10] ;
 101:  L P[92] 500mm/sec FINE Offset,PR[10] ;
 102:  J P[93] 30% FINE Offset,PR[10] ;
 103:  L P[94] 500mm/sec FINE Offset,PR[10] ;
 104:  L P[95] 50mm/sec FINE Offset,PR[10] ;
 105:  L P[96] 250mm/sec FINE Offset,PR[10] ;
 106:  L P[97] 500mm/sec FINE Offset,PR[10] ;
 107:  J P[98] 30% FINE Offset,PR[10] ;
 108:  L P[99] 500mm/sec FINE Offset,PR[10] ;
 109:  L P[100] 50mm/sec FINE Offset,PR[10] ;
 110:  C P[102] P[103] 250mm/sec CNT100 Offset,PR[10] ;
 111:  C P[104] P[105] 250mm/sec CNT100 Offset,PR[10] ;
 112:  C P[106] P[107] 250mm/sec CNT100 Offset,PR[10] ;
 113:  C P[108] P[101] 250mm/sec FINE Offset,PR[10] ;
 114:  L P[109] 500mm/sec FINE Offset,PR[10] ;
 115:  J P[110] 30% FINE Offset,PR[10] ;
 116:  L P[111] 500mm/sec FINE Offset,PR[10] ;
 117:  L P[112] 50mm/sec FINE Offset,PR[10] ;
 118:  A P[113] 250mm/sec FINE Offset,PR[10] ;
 119:  A P[114] 250mm/sec CNT100 Offset,PR[10] ;
 120:  A P[115] 250mm/sec FINE Offset,PR[10] ;
 121:  L P[116] 500mm/sec FINE Offset,PR[10] ;
 122:  J P[117] 30% FINE Offset,PR[10] ;
 123:  L P[118] 500mm/sec FINE Offset,PR[10] ;
 124:  L P[119] 50mm/sec FINE Offset,PR[10] ;
 125:  L P[120] 250mm/sec FINE Offset,PR[10] ;
 126:  L P[121] 500mm/sec FINE Offset,PR[10] ;
 127:  J P[122] 30% FINE Offset,PR[10] ;
 128:  L P[123] 500mm/sec FINE Offset,PR[10] ;
 129:  L P[124] 50mm/sec FINE Offset,PR[10] ;
 130:  A P[125] 250mm/sec FINE Offset,PR[10] ;
 131:  A P[126] 250mm/sec CNT100 Offset,PR[10] ;
 132:  A P[127] 250mm/sec FINE Offset,PR[10] ;
 133:  A P[128] 250mm/sec CNT100 Offset,PR[10] ;
 134:  A P[129] 250mm/sec FINE Offset,PR[10] ;
 135:  L P[130] 500mm/sec FINE Offset,PR[10] ;
 136:  J P[131] 30% FINE Offset,PR[10] ;
 137:  L P[132] 500mm/sec FINE Offset,PR[10] ;
 138:  L P[133] 50mm/sec FINE Offset,PR[10] ;
 139:  L P[134] 250mm/sec FINE Offset,PR[10] ;
 140:  L P[135] 500mm/sec FINE Offset,PR[10] ;
 141:  J P[136] 30% FINE Offset,PR[10] ;
 142:  L P[137] 500mm/sec FINE Offset,PR[10] ;
 143:  A P[138] 50mm/sec FINE Offset,PR[10] ;
 144:  A P[139] 250mm/sec CNT100 Offset,PR[10] ;
 145:  A P[140] 250mm/sec FINE Offset,PR[10] ;
 146:  L P[141] 500mm/sec FINE Offset,PR[10] ;
 147:  ! Text Block ;
 148:  J P[142] 30% FINE Offset,PR[10] ;
 149:  L P[143] 500mm/sec FINE Offset,PR[10] ;
 150:  L P[144] 50mm/sec FINE Offset,PR[10] ;
 151:  L P[145] 250mm/sec FINE Offset,PR[10] ;
 152:  L P[146] 500mm/sec FINE Offset,PR[10] ;
 153:  J P[147] 30% FINE Offset,PR[10] ;
 154:  L P[148] 500mm/sec FINE Offset,PR[10] ;
 155:  L P[149] 50mm/sec FINE Offset,PR[10] ;
 156:  L P[150] 250mm/sec FINE Offset,PR[10] ;
 157:  L P[151] 500mm/sec FINE Offset,PR[10] ;
 158:  J P[152] 30% FINE Offset,PR[10] ;
 159:  L P[153] 500mm/sec FINE Offset,PR[10] ;
 160:  L P[154] 50mm/sec FINE Offset,PR[10] ;
 161:  L P[155] 250mm/sec FINE Offset,PR[10] ;
 162:  L P[156] 500mm/sec FINE Offset,PR[10] ;
 163:  J P[157] 30% FINE Offset,PR[10] ;
 164:  L P[158] 500mm/sec FINE Offset,PR[10] ;
 165:  L P[159] 50mm/sec FINE Offset,PR[10] ;
 166:  A P[160] 250mm/sec FINE Offset,PR[10] ;
 167:  A P[161] 250mm/sec CNT100 Offset,PR[10] ;
 168:  A P[162] 250mm/sec FINE Offset,PR[10] ;
 169:  A P[163] 250mm/sec CNT100 Offset,PR[10] ;
 170:  A P[164] 250mm/sec FINE Offset,PR[10] ;
 171:  L P[165] 500mm/sec FINE Offset,PR[10] ;
 172:  J P[166] 30% FINE Offset,PR[10] ;
 173:  L P[167] 500mm/sec FINE Offset,PR[10] ;
 174:  L P[168] 50mm/sec FINE Offset,PR[10] ;
 175:  L P[169] 250mm/sec FINE Offset,PR[10] ;
 176:  L P[170] 500mm/sec FINE Offset,PR[10] ;
 177:  J P[171] 30% FINE Offset,PR[10] ;
 178:  L P[172] 500mm/sec FINE Offset,PR[10] ;
 179:  L P[173] 50mm/sec FINE Offset,PR[10] ;
 180:  L P[174] 250mm/sec FINE Offset,PR[10] ;
 181:  L P[175] 500mm/sec FINE Offset,PR[10] ;
 182:  J P[176] 30% FINE Offset,PR[10] ;
 183:  L P[177] 500mm/sec FINE Offset,PR[10] ;
 184:  L P[178] 50mm/sec FINE Offset,PR[10] ;
 185:  C P[180] P[181] 250mm/sec CNT100 Offset,PR[10] ;
 186:  C P[182] P[183] 250mm/sec CNT100 Offset,PR[10] ;
 187:  C P[184] P[185] 250mm/sec CNT100 Offset,PR[10] ;
 188:  C P[186] P[179] 250mm/sec FINE Offset,PR[10] ;
 189:  L P[187] 500mm/sec FINE Offset,PR[10] ;
 190:  J P[188] 30% FINE Offset,PR[10] ;
 191:  L P[189] 500mm/sec FINE Offset,PR[10] ;
 192:  L P[190] 50mm/sec FINE Offset,PR[10] ;
 193:  L P[191] 250mm/sec FINE Offset,PR[10] ;
 194:  L P[192] 500mm/sec FINE Offset,PR[10] ;
 195:  J P[193] 30% FINE Offset,PR[10] ;
 196:  L P[194] 500mm/sec FINE Offset,PR[10] ;
 197:  A P[195] 50mm/sec FINE Offset,PR[10] ;
 198:  A P[196] 250mm/sec CNT100 Offset,PR[10] ;
 199:  A P[197] 250mm/sec FINE Offset,PR[10] ;
 200:  L P[198] 500mm/sec FINE Offset,PR[10] ;
 201:  J P[199] 30% FINE Offset,PR[10] ;
 202:  L P[200] 500mm/sec FINE Offset,PR[10] ;
 203:  L P[201] 50mm/sec FINE Offset,PR[10] ;
 204:  C P[203] P[204] 250mm/sec CNT100 Offset,PR[10] ;
 205:  C P[205] P[206] 250mm/sec CNT100 Offset,PR[10] ;
 206:  C P[207] P[208] 250mm/sec CNT100 Offset,PR[10] ;
 207:  C P[209] P[202] 250mm/sec FINE Offset,PR[10] ;
 208:  L P[210] 500mm/sec FINE Offset,PR[10] ;
 209:  J P[211] 30% FINE Offset,PR[10] ;
 210:  L P[212] 500mm/sec FINE Offset,PR[10] ;
 211:  L P[213] 50mm/sec FINE Offset,PR[10] ;
 212:  L P[214] 250mm/sec FINE Offset,PR[10] ;
 213:  L P[215] 500mm/sec FINE Offset,PR[10] ;
 214:  J P[216] 30% FINE Offset,PR[10] ;
 215:  L P[217] 500mm/sec FINE Offset,PR[10] ;
 216:  L P[218] 50mm/sec FINE Offset,PR[10] ;
 217:  A P[219] 250mm/sec FINE Offset,PR[10] ;
 218:  A P[220] 250mm/sec CNT100 Offset,PR[10] ;
 219:  A P[221] 250mm/sec FINE Offset,PR[10] ;
 220:  L P[222] 250mm/sec FINE Offset,PR[10] ;
 221:  L P[223] 500mm/sec FINE Offset,PR[10] ;
 222:  J P[224] 30% FINE Offset,PR[10] ;
 223:  L P[225] 500mm/sec FINE Offset,PR[10] ;
 224:  L P[226] 50mm/sec FINE Offset,PR[10] ;
 225:  C P[228] P[229] 250mm/sec CNT100 Offset,PR[10] ;
 226:  C P[230] P[231] 250mm/sec CNT100 Offset,PR[10] ;
 227:  C P[232] P[233] 250mm/sec CNT100 Offset,PR[10] ;
 228:  C P[234] P[227] 250mm/sec FINE Offset,PR[10] ;
 229:  L P[235] 500mm/sec FINE Offset,PR[10] ;
 230:  J P[236] 30% FINE Offset,PR[10] ;
 231:  L P[237] 500mm/sec FINE Offset,PR[10] ;
 232:  L P[238] 50mm/sec FINE Offset,PR[10] ;
 233:  A P[239] 250mm/sec FINE Offset,PR[10] ;
 234:  A P[240] 250mm/sec CNT100 Offset,PR[10] ;
 235:  A P[241] 250mm/sec FINE Offset,PR[10] ;
 236:  L P[242] 500mm/sec FINE Offset,PR[10] ;
 237:  J P[243] 30% FINE Offset,PR[10] ;
 238:  L P[244] 500mm/sec FINE Offset,PR[10] ;
 239:  L P[245] 50mm/sec FINE Offset,PR[10] ;
 240:  L P[246] 250mm/sec FINE Offset,PR[10] ;
 241:  L P[247] 500mm/sec FINE Offset,PR[10] ;
 242:  J P[248] 30% FINE Offset,PR[10] ;
 243:  L P[249] 500mm/sec FINE Offset,PR[10] ;
 244:  L P[250] 50mm/sec FINE Offset,PR[10] ;
 245:  L P[251] 250mm/sec FINE Offset,PR[10] ;
 246:  L P[252] 500mm/sec FINE Offset,PR[10] ;
 247:  J P[253] 30% FINE Offset,PR[10] ;
 248:  L P[254] 500mm/sec FINE Offset,PR[10] ;
 249:  L P[255] 50mm/sec FINE Offset,PR[10] ;
 250:  C P[257] P[258] 250mm/sec CNT100 Offset,PR[10] ;
 251:  C P[259] P[260] 250mm/sec CNT100 Offset,PR[10] ;
 252:  C P[261] P[262] 250mm/sec CNT100 Offset,PR[10] ;
 253:  C P[263] P[256] 250mm/sec FINE Offset,PR[10] ;
 254:  L P[264] 500mm/sec FINE Offset,PR[10] ;
 255:  ! Text Block ;
 256:  J P[265] 30% FINE Offset,PR[10] ;
 257:  L P[266] 500mm/sec FINE Offset,PR[10] ;
 258:  A P[267] 50mm/sec FINE Offset,PR[10] ;
 259:  A P[268] 250mm/sec CNT100 Offset,PR[10] ;
 260:  A P[269] 250mm/sec FINE Offset,PR[10] ;
 261:  A P[270] 250mm/sec CNT100 Offset,PR[10] ;
 262:  A P[271] 250mm/sec FINE Offset,PR[10] ;
 263:  L P[272] 250mm/sec FINE Offset,PR[10] ;
 264:  L P[273] 500mm/sec FINE Offset,PR[10] ;
 265:  J P[274] 30% FINE Offset,PR[10] ;
 266:  L P[275] 500mm/sec FINE Offset,PR[10] ;
 267:  L P[276] 50mm/sec FINE Offset,PR[10] ;
 268:  C P[278] P[279] 250mm/sec CNT100 Offset,PR[10] ;
 269:  C P[280] P[281] 250mm/sec CNT100 Offset,PR[10] ;
 270:  C P[282] P[283] 250mm/sec CNT100 Offset,PR[10] ;
 271:  C P[284] P[277] 250mm/sec FINE Offset,PR[10] ;
 272:  L P[285] 500mm/sec FINE Offset,PR[10] ;
 273:  J P[286] 30% FINE Offset,PR[10] ;
 274:  L P[287] 500mm/sec FINE Offset,PR[10] ;
 275:  L P[288] 50mm/sec FINE Offset,PR[10] ;
 276:  L P[289] 250mm/sec FINE Offset,PR[10] ;
 277:  L P[290] 500mm/sec FINE Offset,PR[10] ;
 278:  J P[291] 30% FINE Offset,PR[10] ;
 279:  L P[292] 500mm/sec FINE Offset,PR[10] ;
 280:  A P[293] 50mm/sec FINE Offset,PR[10] ;
 281:  A P[294] 250mm/sec CNT100 Offset,PR[10] ;
 282:  A P[295] 250mm/sec FINE Offset,PR[10] ;
 283:  A P[296] 250mm/sec CNT100 Offset,PR[10] ;
 284:  A P[297] 250mm/sec FINE Offset,PR[10] ;
 285:  L P[298] 250mm/sec FINE Offset,PR[10] ;
 286:  L P[299] 500mm/sec FINE Offset,PR[10] ;
 287:  J P[300] 30% FINE Offset,PR[10] ;
 288:  L P[301] 500mm/sec FINE Offset,PR[10] ;
 289:  A P[302] 50mm/sec FINE Offset,PR[10] ;
 290:  A P[303] 250mm/sec CNT100 Offset,PR[10] ;
 291:  A P[304] 250mm/sec FINE Offset,PR[10] ;
 292:  L P[305] 500mm/sec FINE Offset,PR[10] ;
 293:  J P[306] 30% FINE Offset,PR[10] ;
 294:  L P[307] 500mm/sec FINE Offset,PR[10] ;
 295:  L P[308] 50mm/sec FINE Offset,PR[10] ;
 296:  C P[310] P[311] 250mm/sec CNT100 Offset,PR[10] ;
 297:  C P[312] P[313] 250mm/sec CNT100 Offset,PR[10] ;
 298:  C P[314] P[315] 250mm/sec CNT100 Offset,PR[10] ;
 299:  C P[316] P[309] 250mm/sec FINE Offset,PR[10] ;
 300:  L P[317] 500mm/sec FINE Offset,PR[10] ;
 301:  ! Sketch Shapes ;
 302:  J P[318] 30% FINE Offset,PR[10] ;
 303:  L P[319] 500mm/sec FINE Offset,PR[10] ;
 304:  L P[320] 50mm/sec FINE Offset,PR[10] ;
 305:  L P[321] 250mm/sec FINE Offset,PR[10] ;
 306:  L P[322] 500mm/sec FINE Offset,PR[10] ;
 307:  J P[323] 30% FINE Offset,PR[10] ;
 308:  L P[324] 500mm/sec FINE Offset,PR[10] ;
 309:  L P[325] 50mm/sec FINE Offset,PR[10] ;
 310:  L P[326] 250mm/sec CNT100 Offset,PR[10] ;
 311:  L P[327] 250mm/sec CNT100 Offset,PR[10] ;
 312:  L P[328] 250mm/sec CNT100 Offset,PR[10] ;
 313:  L P[329] 250mm/sec CNT100 Offset,PR[10] ;
 314:  L P[330] 250mm/sec CNT100 Offset,PR[10] ;
 315:  L P[331] 250mm/sec CNT100 Offset,PR[10] ;
 316:  L P[332] 250mm/sec CNT100 Offset,PR[10] ;
 317:  L P[333] 250mm/sec CNT100 Offset,PR[10] ;
 318:  L P[334] 250mm/sec CNT100 Offset,PR[10] ;
 319:  L P[335] 250mm/sec CNT100 Offset,PR[10] ;
 320:  L P[336] 250mm/sec CNT100 Offset,PR[10] ;
 321:  L P[337] 250mm/sec CNT100 Offset,PR[10] ;
 322:  L P[338] 250mm/sec CNT100 Offset,PR[10] ;
 323:  L P[339] 250mm/sec CNT100 Offset,PR[10] ;
 324:  L P[340] 250mm/sec CNT100 Offset,PR[10] ;
 325:  L P[341] 250mm/sec CNT100 Offset,PR[10] ;
 326:  L P[342] 250mm/sec CNT100 Offset,PR[10] ;
 327:  L P[343] 250mm/sec CNT100 Offset,PR[10] ;
 328:  L P[344] 250mm/sec CNT100 Offset,PR[10] ;
 329:  L P[345] 250mm/sec FINE Offset,PR[10] ;
 330:  L P[346] 500mm/sec FINE Offset,PR[10] ;
 331:  J P[347] 30% FINE Offset,PR[10] ;
 332:  L P[348] 500mm/sec FINE Offset,PR[10] ;
 333:  L P[349] 50mm/sec FINE Offset,PR[10] ;
 334:  C P[350] P[351] 250mm/sec CNT100 Offset,PR[10] ;
 335:  C P[352] P[353] 250mm/sec FINE Offset,PR[10] ;
 336:  L P[354] 500mm/sec FINE Offset,PR[10] ;
 337:  J P[355] 30% FINE Offset,PR[10] ;
 338:  L P[356] 500mm/sec FINE Offset,PR[10] ;
 339:  A P[357] 50mm/sec FINE Offset,PR[10] ;
 340:  A P[358] 250mm/sec CNT100 Offset,PR[10] ;
 341:  A P[359] 250mm/sec FINE Offset,PR[10] ;
 342:  L P[360] 500mm/sec FINE Offset,PR[10] ;
 343:  ! Retreat ;
 344:  J P[361] 30% FINE Offset,PR[10] ;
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
    X =    29.700  mm,   Y =   182.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[7]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    29.700  mm,   Y =   182.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[8]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    29.700  mm,   Y =   182.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[9]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    24.500  mm,   Y =   182.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[10]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    19.300  mm,   Y =   171.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[11]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    24.500  mm,   Y =   160.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[12]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    29.700  mm,   Y =   160.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[13]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    29.700  mm,   Y =   160.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[14]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    36.300  mm,   Y =   171.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[15]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    36.300  mm,   Y =   171.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[16]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    36.300  mm,   Y =   171.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[17]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    36.300  mm,   Y =   162.200  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[18]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    40.200  mm,   Y =   160.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[19]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    44.100  mm,   Y =   162.200  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[20]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    44.100  mm,   Y =   171.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[21]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    44.100  mm,   Y =   171.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[22]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    57.200  mm,   Y =   167.700  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[23]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    57.200  mm,   Y =   167.700  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[24]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    57.200  mm,   Y =   167.700  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[25]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    54.600  mm,   Y =   171.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[26]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    52.000  mm,   Y =   167.700  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[27]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    57.200  mm,   Y =   163.300  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[28]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    54.600  mm,   Y =   160.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[29]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    52.000  mm,   Y =   163.300  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[30]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    52.000  mm,   Y =   163.300  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[31]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    67.700  mm,   Y =   177.600  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[32]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    67.700  mm,   Y =   177.600  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[33]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    67.700  mm,   Y =   177.600  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[34]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    67.700  mm,   Y =   162.200  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[35]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    69.000  mm,   Y =   160.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[36]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    71.600  mm,   Y =   162.200  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[37]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    71.600  mm,   Y =   162.200  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[38]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    63.800  mm,   Y =   171.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[39]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    63.800  mm,   Y =   171.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[40]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    63.800  mm,   Y =   171.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[41]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    71.600  mm,   Y =   171.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[42]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    71.600  mm,   Y =   171.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[43]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    82.100  mm,   Y =   171.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[44]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    82.100  mm,   Y =   171.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[45]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    82.100  mm,   Y =   171.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[46]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    82.100  mm,   Y =   171.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[47]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    85.317  mm,   Y =   169.388  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[48]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    86.650  mm,   Y =   165.500  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[49]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    85.317  mm,   Y =   161.612  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[50]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    82.100  mm,   Y =   160.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[51]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    78.883  mm,   Y =   161.612  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[52]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    77.550  mm,   Y =   165.500  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[53]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    78.883  mm,   Y =   169.388  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[54]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    82.100  mm,   Y =   171.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[55]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    91.950  mm,   Y =   171.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[56]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    91.950  mm,   Y =   171.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[57]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    91.950  mm,   Y =   171.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[58]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    91.950  mm,   Y =   160.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[59]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    91.950  mm,   Y =   160.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[60]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    91.950  mm,   Y =   168.800  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[61]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    91.950  mm,   Y =   168.800  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[62]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    91.950  mm,   Y =   168.800  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[63]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    94.550  mm,   Y =   171.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[64]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    97.150  mm,   Y =   168.800  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[65]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    97.150  mm,   Y =   160.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[66]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    97.150  mm,   Y =   160.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[67]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    97.150  mm,   Y =   168.800  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[68]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    97.150  mm,   Y =   168.800  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[69]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    97.150  mm,   Y =   168.800  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[70]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    99.750  mm,   Y =   171.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[71]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   102.350  mm,   Y =   168.800  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[72]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   102.350  mm,   Y =   160.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[73]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   102.350  mm,   Y =   160.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[74]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   116.850  mm,   Y =   182.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[75]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   116.850  mm,   Y =   182.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[76]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   116.850  mm,   Y =   182.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[77]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   119.450  mm,   Y =   160.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[78]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   122.050  mm,   Y =   171.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[79]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   124.650  mm,   Y =   160.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[80]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   127.250  mm,   Y =   182.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[81]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   127.250  mm,   Y =   182.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[82]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   133.850  mm,   Y =   171.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[83]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   133.850  mm,   Y =   171.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[84]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   133.850  mm,   Y =   171.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[85]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   133.850  mm,   Y =   160.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[86]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   133.850  mm,   Y =   160.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[87]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   133.850  mm,   Y =   166.600  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[88]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   133.850  mm,   Y =   166.600  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[89]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   133.850  mm,   Y =   166.600  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[90]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   137.750  mm,   Y =   171.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[91]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   141.650  mm,   Y =   168.800  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[92]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   141.650  mm,   Y =   168.800  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[93]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   152.150  mm,   Y =   171.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[94]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   152.150  mm,   Y =   171.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[95]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   152.150  mm,   Y =   171.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[96]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   152.150  mm,   Y =   160.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[97]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   152.150  mm,   Y =   160.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[98]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   152.150  mm,   Y =   176.500  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[99]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   152.150  mm,   Y =   176.500  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[100]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   152.150  mm,   Y =   176.500  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[101]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   152.150  mm,   Y =   176.500  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[102]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   152.610  mm,   Y =   176.178  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[103]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   152.800  mm,   Y =   175.400  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[104]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   152.610  mm,   Y =   174.622  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[105]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   152.150  mm,   Y =   174.300  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[106]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   151.690  mm,   Y =   174.622  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[107]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   151.500  mm,   Y =   175.400  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[108]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   151.690  mm,   Y =   176.178  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[109]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   152.150  mm,   Y =   176.500  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[110]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   163.300  mm,   Y =   177.600  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[111]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   163.300  mm,   Y =   177.600  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[112]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   163.300  mm,   Y =   177.600  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[113]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   163.300  mm,   Y =   162.200  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[114]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   164.600  mm,   Y =   160.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[115]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   167.200  mm,   Y =   162.200  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[116]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   167.200  mm,   Y =   162.200  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[117]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   159.400  mm,   Y =   171.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[118]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   159.400  mm,   Y =   171.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[119]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   159.400  mm,   Y =   171.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[120]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   167.200  mm,   Y =   171.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[121]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   167.200  mm,   Y =   171.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[122]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   173.800  mm,   Y =   165.500  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[123]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   173.800  mm,   Y =   165.500  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[124]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   173.800  mm,   Y =   165.500  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[125]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   181.600  mm,   Y =   165.500  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[126]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   177.700  mm,   Y =   171.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[127]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   173.800  mm,   Y =   165.500  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[128]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   177.700  mm,   Y =   160.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[129]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   181.600  mm,   Y =   162.200  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[130]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   181.600  mm,   Y =   162.200  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[131]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   188.200  mm,   Y =   171.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[132]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   188.200  mm,   Y =   171.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[133]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   188.200  mm,   Y =   171.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[134]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   188.200  mm,   Y =   160.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[135]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   188.200  mm,   Y =   160.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[136]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   188.200  mm,   Y =   166.600  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[137]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   188.200  mm,   Y =   166.600  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[138]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   188.200  mm,   Y =   166.600  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[139]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   192.100  mm,   Y =   171.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[140]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   196.000  mm,   Y =   168.800  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[141]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   196.000  mm,   Y =   168.800  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[142]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    18.900  mm,   Y =   130.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[143]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    18.900  mm,   Y =   130.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[144]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    18.900  mm,   Y =   130.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[145]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    18.900  mm,   Y =   115.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[146]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    18.900  mm,   Y =   115.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[147]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    26.100  mm,   Y =   130.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[148]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    26.100  mm,   Y =   130.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[149]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    26.100  mm,   Y =   130.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[150]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    26.100  mm,   Y =   115.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[151]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    26.100  mm,   Y =   115.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[152]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    18.900  mm,   Y =   122.500  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[153]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    18.900  mm,   Y =   122.500  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[154]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    18.900  mm,   Y =   122.500  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[155]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    26.100  mm,   Y =   122.500  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[156]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    26.100  mm,   Y =   122.500  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[157]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    31.900  mm,   Y =   118.750  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[158]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    31.900  mm,   Y =   118.750  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[159]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    31.900  mm,   Y =   118.750  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[160]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    37.300  mm,   Y =   118.750  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[161]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    34.600  mm,   Y =   122.500  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[162]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    31.900  mm,   Y =   118.750  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[163]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    34.600  mm,   Y =   115.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[164]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    37.300  mm,   Y =   116.500  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[165]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    37.300  mm,   Y =   116.500  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[166]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    45.800  mm,   Y =   130.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[167]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    45.800  mm,   Y =   130.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[168]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    45.800  mm,   Y =   130.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[169]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    45.800  mm,   Y =   115.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[170]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    45.800  mm,   Y =   115.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[171]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    54.300  mm,   Y =   130.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[172]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    54.300  mm,   Y =   130.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[173]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    54.300  mm,   Y =   130.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[174]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    54.300  mm,   Y =   115.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[175]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    54.300  mm,   Y =   115.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[176]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    62.800  mm,   Y =   122.500  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[177]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    62.800  mm,   Y =   122.500  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[178]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    62.800  mm,   Y =   122.500  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[179]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    62.800  mm,   Y =   122.500  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[180]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    65.027  mm,   Y =   121.401  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[181]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    65.950  mm,   Y =   118.750  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[182]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    65.027  mm,   Y =   116.099  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[183]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    62.800  mm,   Y =   115.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[184]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    60.573  mm,   Y =   116.099  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[185]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    59.650  mm,   Y =   118.750  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[186]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    60.573  mm,   Y =   121.401  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[187]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    62.800  mm,   Y =   122.500  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[188]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    79.350  mm,   Y =   122.500  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[189]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    79.350  mm,   Y =   122.500  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[190]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    79.350  mm,   Y =   122.500  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[191]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    79.350  mm,   Y =   115.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[192]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    79.350  mm,   Y =   115.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[193]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    79.350  mm,   Y =   119.500  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[194]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    79.350  mm,   Y =   119.500  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[195]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    79.350  mm,   Y =   119.500  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[196]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    82.050  mm,   Y =   122.500  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[197]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    84.750  mm,   Y =   121.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[198]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    84.750  mm,   Y =   121.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[199]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    93.250  mm,   Y =   122.500  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[200]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    93.250  mm,   Y =   122.500  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[201]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    93.250  mm,   Y =   122.500  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[202]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    93.250  mm,   Y =   122.500  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[203]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    95.477  mm,   Y =   121.401  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[204]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    96.400  mm,   Y =   118.750  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[205]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    95.477  mm,   Y =   116.099  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[206]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    93.250  mm,   Y =   115.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[207]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    91.023  mm,   Y =   116.099  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[208]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    90.100  mm,   Y =   118.750  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[209]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    91.023  mm,   Y =   121.401  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[210]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    93.250  mm,   Y =   122.500  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[211]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   102.200  mm,   Y =   130.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[212]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   102.200  mm,   Y =   130.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[213]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   102.200  mm,   Y =   130.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[214]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   102.200  mm,   Y =   115.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[215]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   102.200  mm,   Y =   115.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[216]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   102.200  mm,   Y =   122.500  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[217]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   102.200  mm,   Y =   122.500  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[218]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   102.200  mm,   Y =   122.500  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[219]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   104.900  mm,   Y =   122.500  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[220]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   107.600  mm,   Y =   118.750  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[221]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   104.900  mm,   Y =   115.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[222]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   102.200  mm,   Y =   115.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[223]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   102.200  mm,   Y =   115.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[224]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   116.100  mm,   Y =   122.500  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[225]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   116.100  mm,   Y =   122.500  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[226]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   116.100  mm,   Y =   122.500  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[227]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   116.100  mm,   Y =   122.500  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[228]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   118.327  mm,   Y =   121.401  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[229]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   119.250  mm,   Y =   118.750  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[230]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   118.327  mm,   Y =   116.099  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[231]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   116.100  mm,   Y =   115.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[232]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   113.873  mm,   Y =   116.099  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[233]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   112.950  mm,   Y =   118.750  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[234]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   113.873  mm,   Y =   121.401  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[235]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   116.100  mm,   Y =   122.500  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[236]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   127.750  mm,   Y =   127.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[237]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   127.750  mm,   Y =   127.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[238]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   127.750  mm,   Y =   127.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[239]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   127.750  mm,   Y =   116.500  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[240]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   128.650  mm,   Y =   115.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[241]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   130.450  mm,   Y =   116.500  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[242]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   130.450  mm,   Y =   116.500  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[243]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   125.050  mm,   Y =   122.500  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[244]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   125.050  mm,   Y =   122.500  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[245]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   125.050  mm,   Y =   122.500  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[246]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   130.450  mm,   Y =   122.500  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[247]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   130.450  mm,   Y =   122.500  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[248]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   138.950  mm,   Y =   130.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[249]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   138.950  mm,   Y =   130.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[250]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   138.950  mm,   Y =   130.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[251]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   138.950  mm,   Y =   118.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[252]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   138.950  mm,   Y =   118.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[253]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   138.950  mm,   Y =   115.750  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[254]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   138.950  mm,   Y =   115.750  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[255]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   138.950  mm,   Y =   115.750  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[256]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   138.950  mm,   Y =   115.750  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[257]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   139.268  mm,   Y =   115.530  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[258]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   139.400  mm,   Y =   115.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[259]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   139.268  mm,   Y =   114.470  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[260]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   138.950  mm,   Y =   114.250  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[261]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   138.632  mm,   Y =   114.470  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[262]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   138.500  mm,   Y =   115.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[263]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   138.632  mm,   Y =   115.530  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[264]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   138.950  mm,   Y =   115.750  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[265]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   176.800  mm,   Y =    32.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[266]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   176.800  mm,   Y =    32.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[267]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   176.800  mm,   Y =    32.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[268]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   179.500  mm,   Y =    35.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[269]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   182.200  mm,   Y =    32.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[270]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   182.200  mm,   Y =    29.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[271]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   176.800  mm,   Y =    20.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[272]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   182.200  mm,   Y =    20.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[273]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   182.200  mm,   Y =    20.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[274]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   189.700  mm,   Y =    35.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[275]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   189.700  mm,   Y =    35.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[276]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   189.700  mm,   Y =    35.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[277]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   189.700  mm,   Y =    35.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[278]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   191.927  mm,   Y =    32.803  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[279]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   192.850  mm,   Y =    27.500  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[280]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   191.927  mm,   Y =    22.198  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[281]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   189.700  mm,   Y =    20.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[282]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   187.473  mm,   Y =    22.198  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[283]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   186.550  mm,   Y =    27.500  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[284]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   187.473  mm,   Y =    32.803  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[285]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   189.700  mm,   Y =    35.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[286]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   192.400  mm,   Y =    33.500  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[287]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   192.400  mm,   Y =    33.500  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[288]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   192.400  mm,   Y =    33.500  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[289]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   187.000  mm,   Y =    21.500  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[290]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   187.000  mm,   Y =    21.500  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[291]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   197.650  mm,   Y =    32.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[292]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   197.650  mm,   Y =    32.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[293]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   197.650  mm,   Y =    32.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[294]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   200.350  mm,   Y =    35.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[295]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   203.050  mm,   Y =    32.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[296]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   203.050  mm,   Y =    29.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[297]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   197.650  mm,   Y =    20.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[298]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   203.050  mm,   Y =    20.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[299]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   203.050  mm,   Y =    20.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[300]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   213.070  mm,   Y =    35.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[301]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   213.070  mm,   Y =    35.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[302]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   213.070  mm,   Y =    35.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[303]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   209.200  mm,   Y =    32.450  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[304]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   206.950  mm,   Y =    27.500  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[305]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   206.950  mm,   Y =    27.500  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[306]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   209.830  mm,   Y =    29.600  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[307]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   209.830  mm,   Y =    29.600  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[308]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   209.830  mm,   Y =    29.600  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[309]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   209.830  mm,   Y =    29.600  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[310]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   211.866  mm,   Y =    28.194  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[311]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   212.710  mm,   Y =    24.800  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[312]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   211.866  mm,   Y =    21.406  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[313]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   209.830  mm,   Y =    20.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[314]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   207.794  mm,   Y =    21.406  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[315]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   206.950  mm,   Y =    24.800  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[316]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   207.794  mm,   Y =    28.194  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[317]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   209.830  mm,   Y =    29.600  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[318]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    18.000  mm,   Y =   148.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[319]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    18.000  mm,   Y =   148.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[320]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    18.000  mm,   Y =   148.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[321]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   232.000  mm,   Y =   148.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[322]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   232.000  mm,   Y =   148.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[323]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    18.000  mm,   Y =    75.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[324]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    18.000  mm,   Y =    75.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[325]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    18.000  mm,   Y =    75.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[326]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    26.800  mm,   Y =    83.918  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[327]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    31.200  mm,   Y =    86.413  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[328]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    35.600  mm,   Y =    86.934  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[329]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    40.000  mm,   Y =    85.392  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[330]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    44.400  mm,   Y =    82.053  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[331]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    59.800  mm,   Y =    66.082  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[332]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    66.400  mm,   Y =    63.066  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[333]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    70.800  mm,   Y =    63.587  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[334]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    75.200  mm,   Y =    66.082  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[335]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    90.600  mm,   Y =    82.053  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[336]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    95.000  mm,   Y =    85.392  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[337]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    99.400  mm,   Y =    86.934  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[338]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   103.800  mm,   Y =    86.413  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[339]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   108.200  mm,   Y =    83.918  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[340]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   123.600  mm,   Y =    67.947  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[341]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   128.000  mm,   Y =    64.608  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[342]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   132.400  mm,   Y =    63.066  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[343]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   136.800  mm,   Y =    63.587  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[344]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   141.200  mm,   Y =    66.082  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[345]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   150.000  mm,   Y =    75.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[346]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   150.000  mm,   Y =    75.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[347]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   221.000  mm,   Y =    85.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[348]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   221.000  mm,   Y =    85.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[349]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   221.000  mm,   Y =    85.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[350]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   195.000  mm,   Y =   111.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[351]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   169.000  mm,   Y =    85.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[352]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   195.000  mm,   Y =    59.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[353]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   221.000  mm,   Y =    85.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[354]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   221.000  mm,   Y =    85.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[355]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    30.000  mm,   Y =    30.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[356]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    30.000  mm,   Y =    30.000  mm,   Z =     0.300  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[357]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    30.000  mm,   Y =    30.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[358]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    80.000  mm,   Y =    52.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[359]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   130.000  mm,   Y =    30.000  mm,   Z =     0.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[360]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =   130.000  mm,   Y =    30.000  mm,   Z =    30.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
P[361]{
   GP1:
    UF : 8, UT : 9,      CONFIG : 'N U T, 0, 0, 0',
    X =    18.000  mm,   Y =   160.000  mm,   Z =   130.000  mm,
    W =     0.000 deg,   P =     0.000 deg,   R =     0.000 deg
};
/END
