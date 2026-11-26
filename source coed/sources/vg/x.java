package vg;

import ah.d5;
import ah.e4;
import ah.m3;
import android.net.Uri;
import android.util.JsonReader;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.constant.et;
import com.huawei.openalliance.ad.ppskit.constant.fr;
import java.io.BufferedReader;
import java.io.IOException;
import java.net.ProtocolException;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.EnumMap;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.CopyOnWriteArrayList;
import kg.g3;
import vh.h1;

/* JADX INFO: loaded from: classes4.dex */
public class x extends og.m {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Integer f35748b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final List<String> f35749c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Integer f35750d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final pc.a<Uri> f35751e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f35752f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public Double f35753g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public List<String> f35754h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public fh.a f35755i;
    public String j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public String f35756k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Integer f35757l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public Integer f35758m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public String f35759n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f35760o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public String f35761p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public Integer f35762q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f35763r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public String f35764s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public long f35765t;

    public x() {
        this(null, null, null, 15);
    }

    public x(Integer num, Integer num2, pc.a aVar, int i10) {
        num = (i10 & 1) != 0 ? null : num;
        num2 = (i10 & 4) != 0 ? 1 : num2;
        aVar = (i10 & 8) != 0 ? null : aVar;
        this.f35748b = num;
        this.f35749c = null;
        this.f35750d = num2;
        this.f35751e = aVar;
        this.f35763r = -1;
        this.f35765t = -1L;
    }

    /* JADX WARN: Code duplicated, block: B:162:0x02da  */
    /* JADX WARN: Code duplicated, block: B:238:0x0438 A[Catch: Exception -> 0x0021, TryCatch #10 {Exception -> 0x0021, blocks: (B:3:0x0007, B:5:0x000d, B:8:0x0015, B:10:0x001b, B:14:0x0024, B:16:0x0050, B:18:0x0058, B:23:0x0079, B:26:0x0083, B:87:0x0182, B:90:0x01b7, B:236:0x0431, B:238:0x0438, B:240:0x043c, B:242:0x0443, B:243:0x044f, B:245:0x0455, B:247:0x0459, B:251:0x045f, B:92:0x01c3, B:111:0x01f4, B:110:0x01f1, B:112:0x01f7, B:113:0x01fd, B:115:0x020b, B:122:0x0216, B:127:0x0220, B:128:0x0239, B:129:0x023c, B:130:0x023d, B:131:0x0242, B:134:0x024c, B:137:0x0253, B:139:0x0259, B:141:0x026b, B:143:0x028a, B:145:0x0292, B:148:0x029c, B:149:0x02a0, B:151:0x02a6, B:153:0x02b3, B:156:0x02c4, B:157:0x02ca, B:160:0x02d4, B:163:0x02dd, B:166:0x02e6, B:168:0x02f6, B:170:0x0302, B:171:0x0317, B:173:0x031e, B:175:0x032a, B:176:0x0336, B:180:0x0340, B:182:0x034d, B:184:0x035a, B:186:0x0361, B:188:0x0368, B:190:0x0379, B:192:0x0380, B:194:0x0396, B:196:0x03a0, B:198:0x03aa, B:201:0x03b5, B:202:0x03b9, B:204:0x03bf, B:206:0x03d4, B:208:0x03d9, B:209:0x03de, B:211:0x03e5, B:212:0x03ea, B:193:0x038b, B:215:0x03f9, B:222:0x040a, B:223:0x040e, B:224:0x0411, B:225:0x0412, B:232:0x0423, B:233:0x0427, B:234:0x042a, B:235:0x042b, B:27:0x008a, B:29:0x0092, B:31:0x009a, B:34:0x00a4, B:36:0x00ae, B:38:0x00b6, B:41:0x00c2, B:44:0x00cb, B:46:0x00d3, B:50:0x00de, B:52:0x00e6, B:56:0x00f3, B:58:0x00fb, B:61:0x0106, B:63:0x010e, B:65:0x0116, B:69:0x0121, B:70:0x0135, B:72:0x013b, B:76:0x0161, B:79:0x016b, B:81:0x0173, B:21:0x005f, B:253:0x0469, B:216:0x0400, B:221:0x0407, B:93:0x01c8, B:100:0x01e3, B:108:0x01ed, B:109:0x01f0, B:94:0x01cc, B:99:0x01e1, B:98:0x01d8, B:106:0x01eb, B:226:0x0419, B:231:0x0420, B:114:0x0208, B:120:0x0212), top: B:276:0x0007, inners: #1, #4, #7, #9 }] */
    /* JADX WARN: Code duplicated, block: B:242:0x0443 A[Catch: Exception -> 0x0021, LOOP:0: B:241:0x0441->B:242:0x0443, LOOP_END, TryCatch #10 {Exception -> 0x0021, blocks: (B:3:0x0007, B:5:0x000d, B:8:0x0015, B:10:0x001b, B:14:0x0024, B:16:0x0050, B:18:0x0058, B:23:0x0079, B:26:0x0083, B:87:0x0182, B:90:0x01b7, B:236:0x0431, B:238:0x0438, B:240:0x043c, B:242:0x0443, B:243:0x044f, B:245:0x0455, B:247:0x0459, B:251:0x045f, B:92:0x01c3, B:111:0x01f4, B:110:0x01f1, B:112:0x01f7, B:113:0x01fd, B:115:0x020b, B:122:0x0216, B:127:0x0220, B:128:0x0239, B:129:0x023c, B:130:0x023d, B:131:0x0242, B:134:0x024c, B:137:0x0253, B:139:0x0259, B:141:0x026b, B:143:0x028a, B:145:0x0292, B:148:0x029c, B:149:0x02a0, B:151:0x02a6, B:153:0x02b3, B:156:0x02c4, B:157:0x02ca, B:160:0x02d4, B:163:0x02dd, B:166:0x02e6, B:168:0x02f6, B:170:0x0302, B:171:0x0317, B:173:0x031e, B:175:0x032a, B:176:0x0336, B:180:0x0340, B:182:0x034d, B:184:0x035a, B:186:0x0361, B:188:0x0368, B:190:0x0379, B:192:0x0380, B:194:0x0396, B:196:0x03a0, B:198:0x03aa, B:201:0x03b5, B:202:0x03b9, B:204:0x03bf, B:206:0x03d4, B:208:0x03d9, B:209:0x03de, B:211:0x03e5, B:212:0x03ea, B:193:0x038b, B:215:0x03f9, B:222:0x040a, B:223:0x040e, B:224:0x0411, B:225:0x0412, B:232:0x0423, B:233:0x0427, B:234:0x042a, B:235:0x042b, B:27:0x008a, B:29:0x0092, B:31:0x009a, B:34:0x00a4, B:36:0x00ae, B:38:0x00b6, B:41:0x00c2, B:44:0x00cb, B:46:0x00d3, B:50:0x00de, B:52:0x00e6, B:56:0x00f3, B:58:0x00fb, B:61:0x0106, B:63:0x010e, B:65:0x0116, B:69:0x0121, B:70:0x0135, B:72:0x013b, B:76:0x0161, B:79:0x016b, B:81:0x0173, B:21:0x005f, B:253:0x0469, B:216:0x0400, B:221:0x0407, B:93:0x01c8, B:100:0x01e3, B:108:0x01ed, B:109:0x01f0, B:94:0x01cc, B:99:0x01e1, B:98:0x01d8, B:106:0x01eb, B:226:0x0419, B:231:0x0420, B:114:0x0208, B:120:0x0212), top: B:276:0x0007, inners: #1, #4, #7, #9 }] */
    /* JADX WARN: Code duplicated, block: B:245:0x0455 A[Catch: Exception -> 0x0021, TryCatch #10 {Exception -> 0x0021, blocks: (B:3:0x0007, B:5:0x000d, B:8:0x0015, B:10:0x001b, B:14:0x0024, B:16:0x0050, B:18:0x0058, B:23:0x0079, B:26:0x0083, B:87:0x0182, B:90:0x01b7, B:236:0x0431, B:238:0x0438, B:240:0x043c, B:242:0x0443, B:243:0x044f, B:245:0x0455, B:247:0x0459, B:251:0x045f, B:92:0x01c3, B:111:0x01f4, B:110:0x01f1, B:112:0x01f7, B:113:0x01fd, B:115:0x020b, B:122:0x0216, B:127:0x0220, B:128:0x0239, B:129:0x023c, B:130:0x023d, B:131:0x0242, B:134:0x024c, B:137:0x0253, B:139:0x0259, B:141:0x026b, B:143:0x028a, B:145:0x0292, B:148:0x029c, B:149:0x02a0, B:151:0x02a6, B:153:0x02b3, B:156:0x02c4, B:157:0x02ca, B:160:0x02d4, B:163:0x02dd, B:166:0x02e6, B:168:0x02f6, B:170:0x0302, B:171:0x0317, B:173:0x031e, B:175:0x032a, B:176:0x0336, B:180:0x0340, B:182:0x034d, B:184:0x035a, B:186:0x0361, B:188:0x0368, B:190:0x0379, B:192:0x0380, B:194:0x0396, B:196:0x03a0, B:198:0x03aa, B:201:0x03b5, B:202:0x03b9, B:204:0x03bf, B:206:0x03d4, B:208:0x03d9, B:209:0x03de, B:211:0x03e5, B:212:0x03ea, B:193:0x038b, B:215:0x03f9, B:222:0x040a, B:223:0x040e, B:224:0x0411, B:225:0x0412, B:232:0x0423, B:233:0x0427, B:234:0x042a, B:235:0x042b, B:27:0x008a, B:29:0x0092, B:31:0x009a, B:34:0x00a4, B:36:0x00ae, B:38:0x00b6, B:41:0x00c2, B:44:0x00cb, B:46:0x00d3, B:50:0x00de, B:52:0x00e6, B:56:0x00f3, B:58:0x00fb, B:61:0x0106, B:63:0x010e, B:65:0x0116, B:69:0x0121, B:70:0x0135, B:72:0x013b, B:76:0x0161, B:79:0x016b, B:81:0x0173, B:21:0x005f, B:253:0x0469, B:216:0x0400, B:221:0x0407, B:93:0x01c8, B:100:0x01e3, B:108:0x01ed, B:109:0x01f0, B:94:0x01cc, B:99:0x01e1, B:98:0x01d8, B:106:0x01eb, B:226:0x0419, B:231:0x0420, B:114:0x0208, B:120:0x0212), top: B:276:0x0007, inners: #1, #4, #7, #9 }] */
    /* JADX WARN: Code duplicated, block: B:249:0x045d  */
    /* JADX WARN: Code duplicated, block: B:250:0x045e  */
    /* JADX WARN: Code duplicated, block: B:78:0x0169  */
    /* JADX WARN: Code duplicated, block: B:79:0x016b A[Catch: Exception -> 0x0021, TryCatch #10 {Exception -> 0x0021, blocks: (B:3:0x0007, B:5:0x000d, B:8:0x0015, B:10:0x001b, B:14:0x0024, B:16:0x0050, B:18:0x0058, B:23:0x0079, B:26:0x0083, B:87:0x0182, B:90:0x01b7, B:236:0x0431, B:238:0x0438, B:240:0x043c, B:242:0x0443, B:243:0x044f, B:245:0x0455, B:247:0x0459, B:251:0x045f, B:92:0x01c3, B:111:0x01f4, B:110:0x01f1, B:112:0x01f7, B:113:0x01fd, B:115:0x020b, B:122:0x0216, B:127:0x0220, B:128:0x0239, B:129:0x023c, B:130:0x023d, B:131:0x0242, B:134:0x024c, B:137:0x0253, B:139:0x0259, B:141:0x026b, B:143:0x028a, B:145:0x0292, B:148:0x029c, B:149:0x02a0, B:151:0x02a6, B:153:0x02b3, B:156:0x02c4, B:157:0x02ca, B:160:0x02d4, B:163:0x02dd, B:166:0x02e6, B:168:0x02f6, B:170:0x0302, B:171:0x0317, B:173:0x031e, B:175:0x032a, B:176:0x0336, B:180:0x0340, B:182:0x034d, B:184:0x035a, B:186:0x0361, B:188:0x0368, B:190:0x0379, B:192:0x0380, B:194:0x0396, B:196:0x03a0, B:198:0x03aa, B:201:0x03b5, B:202:0x03b9, B:204:0x03bf, B:206:0x03d4, B:208:0x03d9, B:209:0x03de, B:211:0x03e5, B:212:0x03ea, B:193:0x038b, B:215:0x03f9, B:222:0x040a, B:223:0x040e, B:224:0x0411, B:225:0x0412, B:232:0x0423, B:233:0x0427, B:234:0x042a, B:235:0x042b, B:27:0x008a, B:29:0x0092, B:31:0x009a, B:34:0x00a4, B:36:0x00ae, B:38:0x00b6, B:41:0x00c2, B:44:0x00cb, B:46:0x00d3, B:50:0x00de, B:52:0x00e6, B:56:0x00f3, B:58:0x00fb, B:61:0x0106, B:63:0x010e, B:65:0x0116, B:69:0x0121, B:70:0x0135, B:72:0x013b, B:76:0x0161, B:79:0x016b, B:81:0x0173, B:21:0x005f, B:253:0x0469, B:216:0x0400, B:221:0x0407, B:93:0x01c8, B:100:0x01e3, B:108:0x01ed, B:109:0x01f0, B:94:0x01cc, B:99:0x01e1, B:98:0x01d8, B:106:0x01eb, B:226:0x0419, B:231:0x0420, B:114:0x0208, B:120:0x0212), top: B:276:0x0007, inners: #1, #4, #7, #9 }] */
    /* JADX WARN: Code duplicated, block: B:84:0x017a  */
    @Override // og.m
    public List<ng.e> F() {
        String str;
        String string;
        String strE0;
        int iO;
        og.a0.a aVar;
        int size;
        int i10;
        String str2 = null;
        try {
            Uri uriR = R();
            if (uriR != null && (string = uriR.toString()) != null) {
                BufferedReader bufferedReaderQ = Q(string);
                if (bufferedReaderQ == null) {
                    return new ArrayList();
                }
                bufferedReaderQ.mark(1024);
                char[] cArr = new char[1000];
                bufferedReaderQ.read(cArr);
                String str3 = new String(cArr);
                bufferedReaderQ.reset();
                int i11 = 1;
                boolean zW = xc.l.w(str3, "<?xml", true);
                String[] strArr = xa.k.f36809a;
                String strI0 = xc.n.i0(string, ah.a.f(12545599471616L, strArr));
                if (strI0 == null || (strE0 = xc.n.e0('.', strI0, strI0)) == null) {
                    strE0 = null;
                } else if (strE0.length() != 0) {
                    Locale locale = Locale.getDefault();
                    ah.a.f(12554189406208L, strArr);
                    strE0 = strE0.toLowerCase(locale);
                    ah.a.f(12622908882944L, strArr);
                }
                int i12 = 2;
                if (O() > 0) {
                    iO = O();
                } else if (xc.l.w(str3, "#EXTM3U", false) || kotlin.jvm.internal.l.a(strE0, "m3u") || kotlin.jvm.internal.l.a(strE0, "m3u8")) {
                    iO = 1;
                } else if ((xc.l.w(str3, "{", false) && xc.n.y(str3, "provider", false) && xc.n.y(str3, "categories", false)) || kotlin.jvm.internal.l.a(strE0, "otc") || (kotlin.jvm.internal.l.a(strE0, "json") && xc.n.y(string, "otc.json", false))) {
                    iO = 9;
                } else if (zW && xc.n.y(str3, "<items>", true) && xc.n.y(str3, "<category>", true)) {
                    iO = 2;
                } else if (zW && xc.n.y(str3, "<webtvs>", true) && xc.n.y(str3, "<webtv ", true)) {
                    iO = 3;
                } else if (kotlin.jvm.internal.l.a(strE0, "xspf") || (xc.n.y(str3, "<trackList>", false) && xc.n.y(str3, "<track>", false))) {
                    iO = 8;
                } else if (zW) {
                    Iterator it = wc.m.y("list", "item", "key", "value").iterator();
                    while (true) {
                        if (it.hasNext()) {
                            if (!xc.n.y(str3, "<" + ((String) it.next()) + ">", false)) {
                                if (kotlin.jvm.internal.l.a(strE0, "txt")) {
                                    iO = 4;
                                } else if (!kotlin.jvm.internal.l.a(strE0, "tv") || xc.n.y(str3, "#SERVICE ", false)) {
                                    iO = 6;
                                } else {
                                    iO = 1;
                                }
                            }
                        } else {
                            iO = 7;
                        }
                    }
                } else if (kotlin.jvm.internal.l.a(strE0, "txt")) {
                    iO = 4;
                } else {
                    if (kotlin.jvm.internal.l.a(strE0, "tv")) {
                    }
                    iO = 6;
                }
                final HashMap map = new HashMap();
                final ArrayList arrayList = new ArrayList();
                final kotlin.jvm.internal.w wVar = new kotlin.jvm.internal.w();
                final kotlin.jvm.internal.a0 a0Var = new kotlin.jvm.internal.a0();
                char c10 = 0;
                e4 e4Var = new e4(this, i12);
                jg.w wVar2 = new jg.w(a0Var, 5);
                pc.p pVar = new pc.p() { // from class: vg.w
                    /* JADX WARN: Code duplicated, block: B:180:0x02f1  */
                    /* JADX WARN: Code duplicated, block: B:32:0x0090  */
                    @Override // pc.p
                    public final Object invoke(Object obj, Object obj2) {
                        boolean z10;
                        Integer numValueOf;
                        String str4;
                        ng.c cVarD;
                        String str5;
                        String strValueOf;
                        String str6;
                        String strE;
                        ng.d dVarB;
                        String str7;
                        og.i iVar;
                        String str8;
                        Map<fh.g.b, String> map2 = (Map) obj;
                        String str9 = (String) obj2;
                        String str10 = map2.get(fh.g.b.f22925e);
                        if (str10 == null) {
                            return cc.r.f5602a;
                        }
                        cc.n nVar = fh.g.f22922a;
                        String strA = fh.g.a.a(str9, map2);
                        fh.g.b bVar = fh.g.b.f22939t;
                        if (kotlin.jvm.internal.l.a(map2.get(bVar), "0")) {
                            z10 = false;
                        } else {
                            fh.g.b bVar2 = fh.g.b.f22933n;
                            if (kotlin.jvm.internal.l.a(map2.get(bVar2), "0")) {
                                z10 = false;
                            } else {
                                fh.g.b bVar3 = fh.g.b.f22935p;
                                if (kotlin.jvm.internal.l.a(map2.get(bVar3), "0")) {
                                    z10 = false;
                                } else {
                                    fh.g.b bVar4 = fh.g.b.f22940v;
                                    if (!kotlin.jvm.internal.l.a(map2.get(bVar4), "0") && (map2.containsKey(fh.g.b.f22934o) || map2.containsKey(fh.g.b.f22936q) || map2.containsKey(bVar) || map2.containsKey(fh.g.b.f22937r) || map2.containsKey(fh.g.b.f22938s) || map2.containsKey(bVar2) || kotlin.jvm.internal.l.a(map2.get(bVar3), "1") || map2.containsKey(bVar4))) {
                                        z10 = true;
                                    } else {
                                        z10 = false;
                                    }
                                }
                            }
                        }
                        x xVar = this.f35740a;
                        kotlin.jvm.internal.w wVar3 = wVar;
                        if (z10) {
                            xVar.f35752f = true;
                            wVar3.f27027a = true;
                            String str11 = map2.get(bVar);
                            if (str11 == null && (str11 = map2.get(fh.g.b.f22940v)) == null && ((str11 = map2.get(fh.g.b.f22933n)) == null || str11.equals("1"))) {
                                str11 = null;
                            }
                            numValueOf = Integer.valueOf(xVar.U(str11, map2.get(fh.g.b.f22938s)));
                        } else {
                            numValueOf = null;
                        }
                        if ((xVar instanceof s) || (str4 = map2.get(fh.g.b.f22931l)) == null || str4.equals(str10)) {
                            str4 = null;
                        }
                        kotlin.jvm.internal.a0 a0Var2 = a0Var;
                        T t10 = a0Var2.f27018a;
                        HashMap map3 = map;
                        if (t10 != 0) {
                            String str12 = map2.get(fh.g.b.f22927g);
                            if (str12 == null) {
                                str12 = "Unsorted";
                            }
                            cVarD = (ng.c) map3.get(str12);
                            if (cVarD == null) {
                                gh.e eVar = (gh.e) ((Map) a0Var2.f27018a).get(str12);
                                if (eVar != null && eVar.f23552d) {
                                    dVarB = ng.d.ADULT;
                                } else if ((eVar != null ? eVar.f23553e : null) != null) {
                                    dVarB = eVar.f23553e;
                                } else if (map2.get(fh.g.b.f22929i) != null || kotlin.jvm.internal.l.a(map2.get(fh.g.b.f22942x), "1")) {
                                    dVarB = ng.d.ADULT;
                                } else {
                                    ng.d.a aVar2 = ng.d.f29025f;
                                    if (eVar == null || (str7 = eVar.f23550b) == null) {
                                        str7 = str12;
                                    }
                                    dVarB = ng.d.a.b(aVar2, str7);
                                }
                                if (dVarB == null || (iVar = dVarB.f29038a) == null) {
                                    iVar = og.i.Generic;
                                }
                                if (eVar == null || (str8 = eVar.f23550b) == null) {
                                    str8 = str12;
                                }
                                ng.c cVar = new ng.c(iVar, str12, str8);
                                cVar.f29020d = eVar != null ? eVar.f23551c : null;
                                map3.put(str12, cVar);
                                cVarD = cVar;
                            }
                        } else {
                            cVarD = og.m.D(map2, map3);
                        }
                        ng.c cVar2 = cVarD;
                        String strE2 = ag.h0.E(map2.get(fh.g.b.f22932m));
                        if (strE2 == null || xc.n.B(strE2, '/')) {
                            strE2 = null;
                        } else if (xVar.f35756k != null && !xc.n.y(strE2, "://", false)) {
                            strE2 = a9.a.d(xVar.f35756k, strE2);
                        }
                        ng.e eVar2 = new ng.e();
                        fh.g.b bVar5 = fh.g.b.j;
                        eVar2.w(map2.get(bVar5), str10);
                        eVar2.f29045c = str10;
                        eVar2.x(str4);
                        eVar2.f29048f = cVar2;
                        eVar2.f29049g = strA;
                        String str13 = map2.get(fh.g.b.f22930k);
                        if (str13 == null) {
                            str13 = map2.get(bVar5);
                        }
                        eVar2.f29050h = str13;
                        if (strE2 != null && !xc.n.J(strE2) && xc.n.y(strE2, "://", false) && xc.l.w(strE2, "http", false) && (strE = ag.h0.E(strE2)) != null) {
                            eVar2.f29047e = strE;
                        }
                        eVar2.f29052k = z10;
                        fh.a.c cVar3 = fh.a.f22888b;
                        String str14 = map2.get(fh.g.b.f22936q);
                        cVar3.getClass();
                        fh.a aVarA = fh.a.c.a(str14);
                        fh.a aVarA2 = fh.a.c.a(map2.get(fh.g.b.f22934o));
                        String str15 = map2.get(fh.g.b.f22940v);
                        if (aVarA != null) {
                            str5 = aVarA.f22898a.get(0);
                        } else if (aVarA2 != null) {
                            str5 = aVarA2.f22898a.get(0);
                        } else {
                            str5 = (str15 == null || xVar.f35755i != null) ? null : fh.a.f22896k.f22898a.get(0);
                        }
                        eVar2.b("c", str5);
                        String str16 = map2.get(fh.g.b.f22929i);
                        if (str16 != null) {
                            if (str16.equals("0000")) {
                                str16 = null;
                            }
                            if (str16 != null) {
                                eVar2.b("p_k", str16);
                            }
                        }
                        if (numValueOf != null) {
                            eVar2.f29053l = ag.h0.s(numValueOf);
                        }
                        String str17 = map2.get(fh.g.b.f22926f);
                        if (str17 != null) {
                            eVar2.f29057p = androidx.lifecycle.s.t(0, str17);
                        }
                        for (fh.g.b bVar6 : fh.g.b.W) {
                            if (bVar6.f22947c != null && (str6 = map2.get(bVar6)) != null) {
                                eVar2.b(bVar6.f22947c, str6);
                            }
                        }
                        String str18 = map2.get(fh.g.b.f22943y);
                        if (str18 == null || xc.n.J(str18) || str18.equals("0")) {
                            strValueOf = null;
                        } else if (xc.n.Z(str18, '-')) {
                            strValueOf = androidx.appcompat.view.menu.r.f(androidx.lifecycle.s.t(0, str18.substring(1)), aw.ky);
                        } else if (xc.n.Z(str18, '+')) {
                            strValueOf = String.valueOf(androidx.lifecycle.s.t(0, str18.substring(1)));
                        } else if (androidx.lifecycle.s.l(str18)) {
                            strValueOf = String.valueOf(androidx.lifecycle.s.t(0, str18));
                        } else {
                            strValueOf = null;
                        }
                        eVar2.b("sh", strValueOf);
                        if (kotlin.jvm.internal.l.a(map2.get(fh.g.b.f22941w), "radio")) {
                            eVar2.b("type", "radio");
                        }
                        if (xVar.S(eVar2, map2)) {
                            if (!wVar3.f27027a && eVar2.f29052k) {
                                wVar3.f27027a = true;
                            }
                            arrayList.add(eVar2);
                        }
                        return cc.r.f5602a;
                    }
                };
                gh.f fVar = new gh.f(e4Var, wVar2, pVar, T());
                switch (iO) {
                    case 1:
                        new fh.g(bufferedReaderQ, fVar);
                        bufferedReaderQ.close();
                        if (this.f35752f && !wVar.f27027a) {
                            size = arrayList.size();
                            i10 = 0;
                            while (i10 < size) {
                                Object obj = arrayList.get(i10);
                                i10++;
                                ((ng.e) obj).f29052k = true;
                            }
                        }
                        if (arrayList.isEmpty() && this.f35760o) {
                            aVar = this.f30064a;
                            if (aVar == null) {
                                aVar = null;
                            }
                            aVar.f29897m.i("womlv", "1");
                        }
                        return arrayList;
                    case 2:
                        kh.b bVarD = h1.d(h1.f35887a, bufferedReaderQ);
                        try {
                            try {
                                fh.s.a(bVarD, fVar);
                                break;
                            } catch (Exception e10) {
                                og.b0.b(e10);
                                break;
                            }
                            bVarD.close();
                            bufferedReaderQ.close();
                            if (this.f35752f) {
                                size = arrayList.size();
                                i10 = 0;
                                while (i10 < size) {
                                    Object obj2 = arrayList.get(i10);
                                    i10++;
                                    ((ng.e) obj2).f29052k = true;
                                }
                            }
                            if (arrayList.isEmpty()) {
                                aVar = this.f30064a;
                                if (aVar == null) {
                                    aVar = null;
                                }
                                aVar.f29897m.i("womlv", "1");
                            }
                            return arrayList;
                        } catch (Throwable th2) {
                            bVarD.close();
                            throw th2;
                        }
                    case 3:
                        kh.b bVarD2 = h1.d(h1.f35887a, bufferedReaderQ);
                        try {
                            try {
                                fh.j0.a(bVarD2, fVar);
                            } catch (Throwable th3) {
                                bVarD2.close();
                                throw th3;
                            }
                            break;
                        } catch (Exception e11) {
                            og.b0.b(e11);
                        }
                        bVarD2.close();
                        bufferedReaderQ.close();
                        if (this.f35752f) {
                            size = arrayList.size();
                            i10 = 0;
                            while (i10 < size) {
                                Object obj3 = arrayList.get(i10);
                                i10++;
                                ((ng.e) obj3).f29052k = true;
                            }
                        }
                        if (arrayList.isEmpty()) {
                            aVar = this.f30064a;
                            if (aVar == null) {
                                aVar = null;
                            }
                            aVar.f29897m.i("womlv", "1");
                        }
                        return arrayList;
                    case 4:
                        EnumMap enumMap = new EnumMap(fh.g.b.class);
                        String strE = null;
                        while (true) {
                            cc.n nVar = fh.g.f22922a;
                            String strC = fh.g.a.c(bufferedReaderQ);
                            if (strC == null) {
                                break;
                            }
                            if (strC.length() != 0 && xc.n.z(strC, ',')) {
                                char[] cArr2 = new char[i11];
                                cArr2[0] = ',';
                                List listW = xc.n.W(strC, cArr2, 6);
                                if (listW.size() == i11 && xc.l.w((String) listW.get(0), "$c_start", false)) {
                                    strE = ag.h0.E(xc.l.t(xc.l.t((String) listW.get(0), "$c_start", "", false), "$c_end", "", false));
                                } else if (listW.size() == 2 && kotlin.jvm.internal.l.a(listW.get(i11), "#group#")) {
                                    strE = ag.h0.E((String) listW.get(0));
                                } else {
                                    int size2 = listW.size();
                                    if (2 > size2 || size2 >= 4 || !kotlin.jvm.internal.l.a(listW.get(0), "group")) {
                                        if (listW.size() >= 2) {
                                            String string2 = listW.size() >= 3 ? xc.n.l0((String) listW.get(0)).toString() : str2;
                                            String string3 = (listW.size() >= 3 ? xc.n.l0((String) listW.get(i11)) : xc.n.l0((String) listW.get(0))).toString();
                                            if (string3.length() > 0) {
                                                List<String> list = z.f35769a;
                                                if (!(list instanceof Collection) || !list.isEmpty()) {
                                                    Iterator<T> it2 = list.iterator();
                                                    while (true) {
                                                        if (it2.hasNext()) {
                                                            if (xc.l.w((String) dc.s.i0(listW), (String) it2.next(), false)) {
                                                                enumMap.clear();
                                                                if (string2 != null) {
                                                                    enumMap.put(fh.g.b.j, string2);
                                                                }
                                                                enumMap.put(fh.g.b.f22925e, string3);
                                                                if (strE != null) {
                                                                    enumMap.put(fh.g.b.f22927g, strE);
                                                                }
                                                                pVar.invoke(enumMap, dc.s.i0(listW));
                                                                break;
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                        str2 = null;
                                        i11 = 1;
                                    } else {
                                        strE = ag.h0.E((String) listW.get(i11));
                                    }
                                }
                            } else {
                                str2 = null;
                                i11 = 1;
                            }
                        }
                        bufferedReaderQ.close();
                        if (this.f35752f) {
                            size = arrayList.size();
                            i10 = 0;
                            while (i10 < size) {
                                Object obj4 = arrayList.get(i10);
                                i10++;
                                ((ng.e) obj4).f29052k = true;
                            }
                        }
                        if (arrayList.isEmpty()) {
                            aVar = this.f30064a;
                            if (aVar == null) {
                                aVar = null;
                            }
                            aVar.f29897m.i("womlv", "1");
                        }
                        return arrayList;
                    case 5:
                    default:
                        cc.n nVar2 = ag.g0.f588c;
                        new Throwable();
                        cc.r rVar = cc.r.f5602a;
                        bufferedReaderQ.close();
                        if (this.f35752f) {
                            size = arrayList.size();
                            i10 = 0;
                            while (i10 < size) {
                                Object obj5 = arrayList.get(i10);
                                i10++;
                                ((ng.e) obj5).f29052k = true;
                            }
                        }
                        if (arrayList.isEmpty()) {
                            aVar = this.f30064a;
                            if (aVar == null) {
                                aVar = null;
                            }
                            aVar.f29897m.i("womlv", "1");
                        }
                        return arrayList;
                    case 6:
                        EnumMap enumMap2 = new EnumMap(fh.g.b.class);
                        while (true) {
                            cc.n nVar3 = fh.g.f22922a;
                            String strC2 = fh.g.a.c(bufferedReaderQ);
                            if (strC2 == null) {
                                break;
                            }
                            if (strC2.length() != 0) {
                                if (xc.l.w(strC2, "#SERVICE ", true)) {
                                    char[] cArr3 = new char[1];
                                    cArr3[c10] = ':';
                                    List listW2 = xc.n.W(strC2, cArr3, 6);
                                    if (listW2.size() >= 2) {
                                        String str4 = (String) dc.s.i0(listW2);
                                        String strT = xc.l.t((String) listW2.get(listW2.size() - 2), "%3a", ":", true);
                                        if (str4.length() > 0) {
                                            List<String> list2 = z.f35769a;
                                            if (!(list2 instanceof Collection) || !list2.isEmpty()) {
                                                Iterator<T> it3 = list2.iterator();
                                                while (it3.hasNext()) {
                                                    if (xc.l.w(strT, (String) it3.next(), false)) {
                                                        enumMap2.clear();
                                                        enumMap2.put(fh.g.b.f22925e, str4);
                                                        pVar.invoke(enumMap2, strT);
                                                        break;
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                                c10 = 0;
                            }
                        }
                        bufferedReaderQ.close();
                        if (this.f35752f) {
                            size = arrayList.size();
                            i10 = 0;
                            while (i10 < size) {
                                Object obj6 = arrayList.get(i10);
                                i10++;
                                ((ng.e) obj6).f29052k = true;
                            }
                        }
                        if (arrayList.isEmpty()) {
                            aVar = this.f30064a;
                            if (aVar == null) {
                                aVar = null;
                            }
                            aVar.f29897m.i("womlv", "1");
                        }
                        return arrayList;
                    case 7:
                        LinkedHashMap linkedHashMap = new LinkedHashMap();
                        kh.b bVarD3 = h1.d(h1.f35887a, bufferedReaderQ);
                        try {
                            try {
                                com.google.android.gms.common.api.internal.n.f(bVarD3, linkedHashMap);
                                break;
                            } catch (Exception e12) {
                                ag.g0.b(e12, null);
                                break;
                            }
                            bVarD3.close();
                            if (linkedHashMap.isEmpty()) {
                                linkedHashMap = null;
                            }
                            if (linkedHashMap != null) {
                                cc.n nVar4 = ag.g0.f588c;
                                Integer num = 500;
                                ag.g0.c(num.longValue(), new lh.r(10, this, linkedHashMap));
                                cc.r rVar2 = cc.r.f5602a;
                            }
                            bufferedReaderQ.close();
                            if (this.f35752f) {
                                size = arrayList.size();
                                i10 = 0;
                                while (i10 < size) {
                                    Object obj7 = arrayList.get(i10);
                                    i10++;
                                    ((ng.e) obj7).f29052k = true;
                                }
                            }
                            if (arrayList.isEmpty()) {
                                aVar = this.f30064a;
                                if (aVar == null) {
                                    aVar = null;
                                }
                                aVar.f29897m.i("womlv", "1");
                            }
                            return arrayList;
                        } catch (Throwable th4) {
                            bVarD3.close();
                            throw th4;
                        }
                    case 8:
                        z.a(bufferedReaderQ, fVar);
                        cc.r rVar3 = cc.r.f5602a;
                        bufferedReaderQ.close();
                        if (this.f35752f) {
                            size = arrayList.size();
                            i10 = 0;
                            while (i10 < size) {
                                Object obj8 = arrayList.get(i10);
                                i10++;
                                ((ng.e) obj8).f29052k = true;
                            }
                        }
                        if (arrayList.isEmpty()) {
                            aVar = this.f30064a;
                            if (aVar == null) {
                                aVar = null;
                            }
                            aVar.f29897m.i("womlv", "1");
                        }
                        return arrayList;
                    case 9:
                        gh.d dVar = new gh.d(fVar);
                        try {
                            JsonReader jsonReaderE = ag.k.e(bufferedReaderQ);
                            try {
                                try {
                                    ag.k.d(jsonReaderE, new m3(i11, dVar, jsonReaderE));
                                } catch (Exception e13) {
                                    cc.n nVar5 = ag.g0.f588c;
                                    ag.g0.b(e13, jsonReaderE.toString());
                                }
                                cc.r rVar4 = cc.r.f5602a;
                                jsonReaderE.close();
                                break;
                            } catch (Throwable th5) {
                                try {
                                    throw th5;
                                } catch (Throwable th6) {
                                    jd.a.c(jsonReaderE, th5);
                                    throw th6;
                                }
                            }
                        } catch (Exception e14) {
                            ag.g0.b(e14, null);
                        }
                        cc.r rVar5 = cc.r.f5602a;
                        bufferedReaderQ.close();
                        if (this.f35752f) {
                            size = arrayList.size();
                            i10 = 0;
                            while (i10 < size) {
                                Object obj9 = arrayList.get(i10);
                                i10++;
                                ((ng.e) obj9).f29052k = true;
                            }
                        }
                        if (arrayList.isEmpty()) {
                            aVar = this.f30064a;
                            if (aVar == null) {
                                aVar = null;
                            }
                            aVar.f29897m.i("womlv", "1");
                        }
                        return arrayList;
                }
            }
            return new ArrayList();
        } catch (Exception e15) {
            cc.n nVar6 = ag.g0.f588c;
            if (e15 instanceof ProtocolException) {
                str = null;
            } else {
                str = null;
                ag.g0.b(e15, null);
            }
            ag.g0.b(e15, str);
            return new ArrayList();
        }
    }

    @Override // og.m
    public List<jh.j> G(jh.j jVar, d5.a aVar) throws IOException {
        List<jh.j> listB;
        Object obj;
        ag.y<jh.j> yVar;
        boolean z10 = this.f35760o;
        dc.u uVar = dc.u.f21755a;
        if (!z10) {
            og.a0.a aVar2 = this.f30064a;
            if (aVar2 == null) {
                aVar2 = null;
            }
            if (!kotlin.jvm.internal.l.a(aVar2.f29897m.d("womlv"), "1")) {
                return uVar;
            }
        }
        ArrayList arrayList = new ArrayList();
        String str = this.f35761p;
        for (String str2 : str != null ? xc.n.X(str, new String[]{","}, 0, 6) : Collections.singletonList(String.valueOf(R()))) {
            BufferedReader bufferedReaderP = P(str2);
            if (bufferedReaderP != null) {
                try {
                    bufferedReaderP.mark(1024);
                    char[] cArr = new char[1000];
                    bufferedReaderP.read(cArr);
                    bufferedReaderP.reset();
                    CopyOnWriteArrayList<cc.j<String, Integer>> copyOnWriteArrayList = jh.b.f25881g;
                    int iA = jh.b.a.a(str2, new String(cArr));
                    this.f35762q = Integer.valueOf(iA);
                    if (iA == 1) {
                        listB = this.f35761p != null ? new jh.n(bufferedReaderP).b() : jh.m.a(bufferedReaderP);
                    } else if (iA == 2) {
                        og.a0.a aVar3 = this.f30064a;
                        if (aVar3 == null) {
                            aVar3 = null;
                        }
                        listB = new jh.a0(aVar3, aVar).f(null, bufferedReaderP);
                    } else if (iA != 3) {
                        listB = iA != 4 ? uVar : new jh.t().a(str2, null, aVar, 0);
                    } else {
                        listB = new jh.f0(null).e(str2, aVar);
                    }
                    if (arrayList.isEmpty()) {
                        arrayList.addAll(listB);
                    } else {
                        ArrayList arrayList2 = new ArrayList(dc.m.O(arrayList));
                        int size = arrayList.size();
                        int i10 = 0;
                        while (i10 < size) {
                            Object obj2 = arrayList.get(i10);
                            i10++;
                            arrayList2.add(((jh.j) obj2).f25967c.f22868a);
                        }
                        Set setA0 = dc.s.A0(arrayList2);
                        for (jh.j jVar2 : listB) {
                            if (setA0.contains(jVar2.f25967c.f22868a)) {
                                int size2 = arrayList.size();
                                int i11 = 0;
                                do {
                                    if (i11 >= size2) {
                                        obj = null;
                                        break;
                                    }
                                    obj = arrayList.get(i11);
                                    i11++;
                                } while (!kotlin.jvm.internal.l.a(((jh.j) obj).f25967c.f22868a, jVar2.f25967c.f22868a));
                                jh.j jVar3 = (jh.j) obj;
                                if (jVar3 != null && (yVar = jVar3.f25968d) != null) {
                                    yVar.addAll(jVar2.f25968d);
                                }
                            } else {
                                arrayList.add(jVar2);
                            }
                        }
                    }
                    cc.r rVar = cc.r.f5602a;
                    bufferedReaderP.close();
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        jd.a.c(bufferedReaderP, th2);
                        throw th3;
                    }
                }
            }
        }
        return arrayList;
    }

    @Override // og.m
    public int J() {
        Integer num = this.f35757l;
        if (num != null) {
            return num.intValue();
        }
        Integer num2 = this.f35748b;
        if (num2 != null) {
            return num2.intValue();
        }
        return 1;
    }

    @Override // og.m
    public final boolean K() {
        cc.n nVar = ag.g0.f588c;
        long jCurrentTimeMillis = System.currentTimeMillis() + ag.g0.f586a;
        long j = this.f35765t;
        return 1 <= j && j <= jCurrentTimeMillis;
    }

    public List<String> N() {
        return dc.u.f21755a;
    }

    public int O() {
        Integer num;
        if (getClass().equals(x.class) || (num = this.f35750d) == null) {
            return 0;
        }
        return num.intValue();
    }

    public BufferedReader P(String str) {
        return bg.f.o(str, null, null, 14);
    }

    public BufferedReader Q(String str) {
        ArrayList arrayListF = dc.l.F(str);
        List<String> listN = N();
        if (listN.isEmpty()) {
            listN = null;
        }
        int i10 = 0;
        if (listN != null) {
            for (String str2 : listN) {
                String strI0 = xc.n.i0(str, "://");
                String strC0 = xc.n.c0('/', xc.n.d0(str, "://"), "");
                arrayListF.add(xc.n.y(str2, "://", false) ? a9.b.c(str2, "/", strC0) : androidx.appcompat.app.s.f(strI0, "://", str2, "/", strC0));
            }
            cc.n nVar = ag.g0.f588c;
        }
        List listY0 = dc.s.y0(arrayListF);
        Collections.shuffle(listY0);
        ArrayList arrayList = (ArrayList) listY0;
        int size = arrayList.size();
        BufferedReader bufferedReader = null;
        while (i10 < size) {
            Object obj = arrayList.get(i10);
            i10++;
            String str3 = (String) obj;
            try {
                HashMap map = new HashMap();
                og.a0.a aVar = this.f30064a;
                if (aVar == null) {
                    aVar = null;
                }
                String strD = aVar.f29897m.d(fr.f15004a);
                if (strD != null) {
                    map.put("User-Agent", strD);
                }
                bg.f fVar = bg.f.f4679a;
                int iT = (int) g3.f26752t1.t(true);
                Integer numValueOf = Integer.valueOf(iT);
                if (iT <= 0) {
                    numValueOf = null;
                }
                BufferedReader bufferedReaderO = bg.f.o(str3, map, numValueOf, 4);
                this.f35764s = xc.n.i0(xc.n.d0(str3, "://"), "/");
                bufferedReader = bufferedReaderO;
            } catch (Exception unused) {
                bufferedReader = null;
            }
            if (bufferedReader != null) {
                break;
            }
            cc.n nVar2 = ag.g0.f588c;
        }
        return bufferedReader;
    }

    public Uri R() {
        pc.a<Uri> aVar = this.f35751e;
        if (aVar != null) {
            return (Uri) aVar.invoke();
        }
        og.a0.a aVar2 = this.f30064a;
        if (aVar2 == null) {
            aVar2 = null;
        }
        String strE = aVar2.f29890e;
        if (strE == null) {
            return null;
        }
        String[] strArr = xa.k.f36809a;
        ah.a.f(11901354377216L, strArr);
        if (!xc.n.y(strE, ah.a.f(11918534246400L, strArr), false)) {
            strE = androidx.appcompat.widget.y.e(et.f14871a, strE);
        }
        return Uri.parse(strE);
    }

    /* JADX WARN: Code duplicated, block: B:31:0x008b  */
    public boolean S(ng.e eVar, Map<fh.g.b, String> map) {
        boolean zU;
        String strE0;
        String str = eVar.f29049g;
        if (str != null && this.f35761p == null) {
            if (xc.n.y(str, "/movie/", false) || xc.n.y(str, "/movies/", false) || xc.n.y(str, "/series/", false)) {
                zU = true;
            } else {
                fh.g.b bVar = fh.g.b.f22941w;
                if (kotlin.jvm.internal.l.a(map.get(bVar), "movie") || kotlin.jvm.internal.l.a(map.get(bVar), "series") || kotlin.jvm.internal.l.a(map.get(bVar), "series")) {
                    zU = true;
                } else {
                    Set<String> set = z.f35772d;
                    String[] strArr = xa.k.f36809a;
                    String strI0 = xc.n.i0(str, ah.a.f(12545599471616L, strArr));
                    if (strI0 == null || (strE0 = xc.n.e0('.', strI0, strI0)) == null) {
                        strE0 = null;
                    } else if (strE0.length() != 0) {
                        Locale locale = Locale.getDefault();
                        ah.a.f(12554189406208L, strArr);
                        strE0 = strE0.toLowerCase(locale);
                        ah.a.f(12622908882944L, strArr);
                    }
                    zU = dc.s.U(set, strE0);
                }
            }
            if (zU) {
                this.f35760o = true;
                return false;
            }
        }
        return true;
    }

    public c4.a0 T() {
        return null;
    }

    public final int U(String str, String str2) {
        Double d10 = this.f35753g;
        double dDoubleValue = d10 != null ? d10.doubleValue() : 0.0d;
        int iMax = Math.max(ag.h0.A(0, str) * 24, (ag.h0.A(0, str2) / 60) / 60);
        this.f35753g = Double.valueOf(Math.max(dDoubleValue, iMax));
        return iMax;
    }

    @Override // og.m
    public final og.m.a a() {
        Integer num = this.f35758m;
        return new og.m.a((num != null ? num.intValue() : 0) != 0 ? this.f35758m : null, this.f35759n, 5);
    }

    @Override // og.m
    public final double d() {
        og.a0.a aVar = this.f30064a;
        if (aVar == null) {
            aVar = null;
        }
        if (aVar.f29897m.d("a:d") != null) {
            double d10 = 24;
            og.a0.a aVar2 = this.f30064a;
            String strD = (aVar2 != null ? aVar2 : null).f29897m.d("a:d");
            return d10 * (strD != null ? Double.parseDouble(strD) : 0.0d);
        }
        Double d11 = this.f35753g;
        if (d11 != null) {
            return d11.doubleValue();
        }
        return 72.0d;
    }

    @Override // og.m
    public final int e() {
        return this.f35763r;
    }

    @Override // og.m
    public String f(ng.e eVar) {
        ug.b.a(eVar, null, null, 6);
        String str = eVar.f29049g;
        og.a0.a aVar = this.f30064a;
        if (aVar == null) {
            aVar = null;
        }
        fh.i0.b bVar = new fh.i0.b(aVar, 0, 0);
        if (str == null) {
            return null;
        }
        fh.i0.f22972e.getClass();
        return fh.i0.a.b(str, bVar);
    }

    @Override // og.m
    public List<String> h(hh.o oVar) {
        HashSet hashSet = new HashSet();
        List<String> list = dc.u.f21755a;
        List<String> list2 = this.f35749c;
        hashSet.addAll(list2 != null ? list2 : list);
        List<String> list3 = this.f35754h;
        if (list3 != null) {
            list = list3;
        }
        hashSet.addAll(list);
        return dc.s.x0(hashSet);
    }

    @Override // og.m
    public final String l(long j, ng.e eVar) {
        String strA = eVar.a("s-p");
        if (strA == null) {
            return null;
        }
        og.a0.a aVar = this.f30064a;
        int i10 = (int) (j / 1000);
        fh.i0.b bVar = new fh.i0.b(aVar != null ? aVar : null, i10, i10);
        fh.i0.f22972e.getClass();
        return fh.i0.a.b(strA, bVar);
    }

    @Override // og.m
    public String m(ng.e eVar, ng.h hVar, int i10) {
        String strB;
        ug.b.a(eVar, Integer.valueOf(hVar.f29066c), null, 4);
        fh.a.c cVar = fh.a.f22888b;
        String strA = eVar.a("c");
        cVar.getClass();
        fh.a aVarA = fh.a.c.a(strA);
        if (aVarA == null) {
            og.a0.a aVar = this.f30064a;
            if (aVar == null) {
                aVar = null;
            }
            aVarA = fh.a.c.a(aVar.f29897m.d("a:t"));
            if (aVarA == null) {
                aVarA = this.f35755i;
            }
        }
        String strA2 = eVar.a("c-s");
        if (strA2 == null) {
            strA2 = this.j;
        }
        if (strA2 != null && !xc.n.z(strA2, '/') && aVarA != fh.a.j) {
            strA2 = null;
        }
        String strD = eVar.f29049g;
        long j = ((long) hVar.f29066c) + ((long) i10);
        long j10 = hVar.f29067d;
        og.a0.a aVar2 = this.f30064a;
        if (aVar2 == null) {
            aVar2 = null;
        }
        int i11 = (int) j;
        fh.i0.b bVar = new fh.i0.b(aVar2, i11, (int) j10);
        fh.a aVar3 = aVarA == null ? fh.a.f22890d : aVarA;
        if ((aVarA == null ? -1 : og.m.b.f30069a[aVarA.ordinal()]) == 1) {
            strD = a9.a.d(strD, strA2);
        } else if (strA2 != null) {
            strD = strA2;
        }
        if (aVar3 == fh.a.f22890d && strA2 == null) {
            aVar3 = fh.a.f22895i;
        }
        if (strD == null) {
            strB = null;
        } else {
            fh.i0.f22972e.getClass();
            strB = fh.i0.a.b(strD, bVar);
        }
        if (strB == null) {
            return null;
        }
        if (og.m.b.f30069a[aVar3.ordinal()] != 1) {
            og.a0.a aVar4 = this.f30064a;
            if (aVar4 == null) {
                aVar4 = null;
            }
            strB = aVar3.a(strB, new fh.a.d(strA2, aVar4, i11));
        }
        if (strB == null) {
            return null;
        }
        fh.i0.f22972e.getClass();
        return fh.i0.a.b(strB, bVar);
    }

    @Override // og.m
    public boolean n() {
        Integer num = this.f35762q;
        return num != null && num.intValue() == 2;
    }

    @Override // og.m
    public boolean o() {
        Integer num = this.f35762q;
        return num != null && num.intValue() == 2;
    }

    @Override // og.m
    public String q(jh.j jVar) {
        ug.b.a(null, null, jVar, 3);
        return jVar.j;
    }

    @Override // og.m
    public boolean r() {
        return this instanceof g;
    }

    @Override // og.m
    public final boolean s() {
        return this.f35752f;
    }

    @Override // og.m
    public boolean t() {
        return R() != null;
    }
}
