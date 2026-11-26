package pg;

import ag.e0;
import ag.g0;
import ag.h0;
import android.content.Context;
import android.net.Uri;
import android.util.Base64;
import android.util.JsonReader;
import android.util.JsonToken;
import c5.b0;
import c5.t0;
import c7.z;
import com.applovin.sdk.AppLovinMediationProvider;
import com.google.android.exoplayer2.offline.StreamKey;
import com.google.android.exoplayer2.source.dash.DashMediaSource;
import com.google.android.exoplayer2.source.hls.HlsMediaSource;
import com.google.android.exoplayer2.source.rtsp.RtspMediaSource;
import com.google.android.exoplayer2.source.smoothstreaming.SsMediaSource;
import com.huawei.hms.framework.common.ContainerUtils;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import g6.x;
import java.io.EOFException;
import java.io.IOException;
import java.net.CookieHandler;
import java.net.URLDecoder;
import java.nio.charset.Charset;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import kg.g3;
import og.a0;
import og.i0;

/* JADX INFO: loaded from: classes4.dex */
public final class p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final cc.n f31064a = new cc.n(new fh.e(11));

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final cc.n f31065b = new cc.n(new ah.w(16));

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static volatile double f31066c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static volatile Integer f31067d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static volatile String f31068e;

    public static final class a implements com.google.android.exoplayer2.drm.l {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final com.google.android.exoplayer2.drm.j f31069a;

        public a(com.google.android.exoplayer2.drm.j jVar) {
            this.f31069a = jVar;
        }

        @Override // com.google.android.exoplayer2.drm.l
        public final byte[] a(UUID uuid, com.google.android.exoplayer2.drm.h.b bVar) {
            cc.n nVar = g0.f588c;
            return this.f31069a.a(uuid, bVar);
        }

        @Override // com.google.android.exoplayer2.drm.l
        public final byte[] b(UUID uuid, com.google.android.exoplayer2.drm.h.a aVar) {
            cc.n nVar = g0.f588c;
            return this.f31069a.b(uuid, aVar);
        }
    }

    /* JADX WARN: Code duplicated, block: B:101:0x018d A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:102:0x018f  */
    /* JADX WARN: Code duplicated, block: B:103:0x0194  */
    /* JADX WARN: Code duplicated, block: B:109:0x01b3 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:110:0x01b5 A[ADDED_TO_REGION, REMOVE] */
    /* JADX WARN: Code duplicated, block: B:112:0x01ba  */
    /* JADX WARN: Code duplicated, block: B:117:0x01cc  */
    /* JADX WARN: Code duplicated, block: B:118:0x01cf  */
    /* JADX WARN: Code duplicated, block: B:120:0x01d7  */
    /* JADX WARN: Code duplicated, block: B:121:0x01da  */
    /* JADX WARN: Code duplicated, block: B:122:0x01dc A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:124:0x01e1  */
    /* JADX WARN: Code duplicated, block: B:126:0x01e6 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:127:0x01e8  */
    /* JADX WARN: Code duplicated, block: B:152:0x0259 A[Catch: Exception -> 0x021b, TryCatch #15 {Exception -> 0x021b, blocks: (B:129:0x01f5, B:131:0x01fb, B:133:0x0203, B:135:0x0211, B:147:0x0241, B:141:0x0227, B:142:0x022b, B:144:0x0231, B:150:0x0253, B:152:0x0259, B:153:0x0260), top: B:547:0x01f5 }] */
    /* JADX WARN: Code duplicated, block: B:153:0x0260 A[Catch: Exception -> 0x021b, TRY_LEAVE, TryCatch #15 {Exception -> 0x021b, blocks: (B:129:0x01f5, B:131:0x01fb, B:133:0x0203, B:135:0x0211, B:147:0x0241, B:141:0x0227, B:142:0x022b, B:144:0x0231, B:150:0x0253, B:152:0x0259, B:153:0x0260), top: B:547:0x01f5 }] */
    /* JADX WARN: Code duplicated, block: B:159:0x027b A[Catch: all -> 0x02b0, TryCatch #10 {all -> 0x02b0, blocks: (B:156:0x0273, B:157:0x0277, B:159:0x027b, B:160:0x0283, B:161:0x0286, B:163:0x028c), top: B:540:0x0273 }] */
    /* JADX WARN: Code duplicated, block: B:160:0x0283 A[Catch: all -> 0x02b0, TryCatch #10 {all -> 0x02b0, blocks: (B:156:0x0273, B:157:0x0277, B:159:0x027b, B:160:0x0283, B:161:0x0286, B:163:0x028c), top: B:540:0x0273 }] */
    /* JADX WARN: Code duplicated, block: B:163:0x028c A[Catch: all -> 0x02b0, TRY_LEAVE, TryCatch #10 {all -> 0x02b0, blocks: (B:156:0x0273, B:157:0x0277, B:159:0x027b, B:160:0x0283, B:161:0x0286, B:163:0x028c), top: B:540:0x0273 }] */
    /* JADX WARN: Code duplicated, block: B:167:0x029a A[Catch: all -> 0x02c7, TryCatch #5 {all -> 0x02c7, blocks: (B:174:0x02b8, B:165:0x0296, B:167:0x029a, B:169:0x02a0, B:170:0x02aa, B:173:0x02b4, B:156:0x0273), top: B:521:0x026d, inners: #11 }] */
    /* JADX WARN: Code duplicated, block: B:169:0x02a0 A[Catch: all -> 0x02c7, TryCatch #5 {all -> 0x02c7, blocks: (B:174:0x02b8, B:165:0x0296, B:167:0x029a, B:169:0x02a0, B:170:0x02aa, B:173:0x02b4, B:156:0x0273), top: B:521:0x026d, inners: #11 }] */
    /* JADX WARN: Code duplicated, block: B:188:0x02d3  */
    /* JADX WARN: Code duplicated, block: B:194:0x02ee A[Catch: Exception -> 0x02be, LOOP:8: B:192:0x02e8->B:194:0x02ee, LOOP_END, TryCatch #12 {Exception -> 0x02be, blocks: (B:175:0x02ba, B:195:0x0302, B:196:0x031a, B:198:0x0320, B:184:0x02cb, B:185:0x02ce, B:191:0x02de, B:192:0x02e8, B:194:0x02ee, B:182:0x02c9), top: B:542:0x026b, inners: #6 }] */
    /* JADX WARN: Code duplicated, block: B:198:0x0320 A[Catch: Exception -> 0x02be, TRY_LEAVE, TryCatch #12 {Exception -> 0x02be, blocks: (B:175:0x02ba, B:195:0x0302, B:196:0x031a, B:198:0x0320, B:184:0x02cb, B:185:0x02ce, B:191:0x02de, B:192:0x02e8, B:194:0x02ee, B:182:0x02c9), top: B:542:0x026b, inners: #6 }] */
    /* JADX WARN: Code duplicated, block: B:202:0x033c  */
    /* JADX WARN: Code duplicated, block: B:204:0x0341  */
    /* JADX WARN: Code duplicated, block: B:215:0x035e  */
    /* JADX WARN: Code duplicated, block: B:223:0x0386 A[Catch: Exception -> 0x03a8, LOOP:11: B:222:0x0384->B:223:0x0386, LOOP_END, TryCatch #17 {Exception -> 0x03a8, blocks: (B:221:0x0376, B:223:0x0386, B:226:0x03ab), top: B:550:0x0376 }] */
    /* JADX WARN: Code duplicated, block: B:230:0x03c9  */
    /* JADX WARN: Code duplicated, block: B:231:0x03cb  */
    /* JADX WARN: Code duplicated, block: B:241:0x03e4  */
    /* JADX WARN: Code duplicated, block: B:245:0x0409 A[Catch: Exception -> 0x0429, LOOP:13: B:244:0x0407->B:245:0x0409, LOOP_END, TryCatch #3 {Exception -> 0x0429, blocks: (B:242:0x03e6, B:243:0x03f7, B:245:0x0409, B:248:0x042c, B:255:0x0470), top: B:527:0x03e6 }] */
    /* JADX WARN: Code duplicated, block: B:262:0x04a8  */
    /* JADX WARN: Code duplicated, block: B:264:0x04d5 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:265:0x04d7  */
    /* JADX WARN: Code duplicated, block: B:268:0x04e2  */
    /* JADX WARN: Code duplicated, block: B:271:0x04f0  */
    /* JADX WARN: Code duplicated, block: B:274:0x050e  */
    /* JADX WARN: Code duplicated, block: B:280:0x054b A[LOOP:5: B:278:0x0545->B:280:0x054b, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:284:0x056f  */
    /* JADX WARN: Code duplicated, block: B:290:0x058a  */
    /* JADX WARN: Code duplicated, block: B:292:0x0592  */
    /* JADX WARN: Code duplicated, block: B:295:0x05be  */
    /* JADX WARN: Code duplicated, block: B:296:0x05c5  */
    /* JADX WARN: Code duplicated, block: B:299:0x05cb  */
    /* JADX WARN: Code duplicated, block: B:303:0x05d4 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:304:0x05d6  */
    /* JADX WARN: Code duplicated, block: B:305:0x05db  */
    /* JADX WARN: Code duplicated, block: B:307:0x05de A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:308:0x05e0  */
    /* JADX WARN: Code duplicated, block: B:309:0x05e5  */
    /* JADX WARN: Code duplicated, block: B:311:0x05e8 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:312:0x05ea  */
    /* JADX WARN: Code duplicated, block: B:313:0x05ef  */
    /* JADX WARN: Code duplicated, block: B:316:0x05f4  */
    /* JADX WARN: Code duplicated, block: B:318:0x05fb  */
    /* JADX WARN: Code duplicated, block: B:320:0x0603  */
    /* JADX WARN: Code duplicated, block: B:332:0x063a  */
    /* JADX WARN: Code duplicated, block: B:354:0x06c1  */
    /* JADX WARN: Code duplicated, block: B:355:0x06d2  */
    /* JADX WARN: Code duplicated, block: B:357:0x06da  */
    /* JADX WARN: Code duplicated, block: B:362:0x06e5  */
    /* JADX WARN: Code duplicated, block: B:364:0x06ed  */
    /* JADX WARN: Code duplicated, block: B:368:0x06f6  */
    /* JADX WARN: Code duplicated, block: B:376:0x0705  */
    /* JADX WARN: Code duplicated, block: B:381:0x071e A[LOOP:3: B:380:0x071c->B:381:0x071e, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:386:0x074e A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:387:0x0750  */
    /* JADX WARN: Code duplicated, block: B:390:0x075d  */
    /* JADX WARN: Code duplicated, block: B:392:0x0763 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:393:0x0765  */
    /* JADX WARN: Code duplicated, block: B:394:0x076b  */
    /* JADX WARN: Code duplicated, block: B:396:0x076e  */
    /* JADX WARN: Code duplicated, block: B:398:0x0774 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:399:0x0776  */
    /* JADX WARN: Code duplicated, block: B:400:0x077b  */
    /* JADX WARN: Code duplicated, block: B:403:0x0780  */
    /* JADX WARN: Code duplicated, block: B:407:0x0789 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:408:0x078b  */
    /* JADX WARN: Code duplicated, block: B:410:0x0791  */
    /* JADX WARN: Code duplicated, block: B:413:0x079c A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:420:0x07db  */
    /* JADX WARN: Code duplicated, block: B:421:0x07de  */
    /* JADX WARN: Code duplicated, block: B:424:0x07e5  */
    /* JADX WARN: Code duplicated, block: B:427:0x07f1  */
    /* JADX WARN: Code duplicated, block: B:431:0x0824  */
    /* JADX WARN: Code duplicated, block: B:433:0x082f A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:434:0x0831  */
    /* JADX WARN: Code duplicated, block: B:437:0x083a  */
    /* JADX WARN: Code duplicated, block: B:448:0x0878  */
    /* JADX WARN: Code duplicated, block: B:450:0x0880  */
    /* JADX WARN: Code duplicated, block: B:452:0x08a8  */
    /* JADX WARN: Code duplicated, block: B:455:0x08b7  */
    /* JADX WARN: Code duplicated, block: B:456:0x08ba  */
    /* JADX WARN: Code duplicated, block: B:459:0x08c1  */
    /* JADX WARN: Code duplicated, block: B:460:0x08c8  */
    /* JADX WARN: Code duplicated, block: B:463:0x08cf  */
    /* JADX WARN: Code duplicated, block: B:466:0x08d7  */
    /* JADX WARN: Code duplicated, block: B:469:0x08e5  */
    /* JADX WARN: Code duplicated, block: B:472:0x08eb  */
    /* JADX WARN: Code duplicated, block: B:474:0x08ee A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:477:0x08f3  */
    /* JADX WARN: Code duplicated, block: B:479:0x08f9  */
    /* JADX WARN: Code duplicated, block: B:481:0x08fe  */
    /* JADX WARN: Code duplicated, block: B:484:0x0921  */
    /* JADX WARN: Code duplicated, block: B:486:0x0929  */
    /* JADX WARN: Code duplicated, block: B:488:0x094f  */
    /* JADX WARN: Code duplicated, block: B:491:0x095e  */
    /* JADX WARN: Code duplicated, block: B:492:0x0960  */
    /* JADX WARN: Code duplicated, block: B:495:0x0968  */
    /* JADX WARN: Code duplicated, block: B:496:0x096f  */
    /* JADX WARN: Code duplicated, block: B:499:0x0976  */
    /* JADX WARN: Code duplicated, block: B:503:0x09a0  */
    /* JADX WARN: Code duplicated, block: B:505:0x09a8  */
    /* JADX WARN: Code duplicated, block: B:506:0x09c8  */
    /* JADX WARN: Code duplicated, block: B:508:0x09d0  */
    /* JADX WARN: Code duplicated, block: B:509:0x0a11  */
    /* JADX WARN: Code duplicated, block: B:511:0x0a19  */
    /* JADX WARN: Code duplicated, block: B:513:0x0a20  */
    /* JADX WARN: Code duplicated, block: B:518:0x0a58  */
    /* JADX WARN: Code duplicated, block: B:521:0x026d A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:525:0x0842 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:560:0x070c A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:561:0x0744 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:567:0x0523 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:569:0x0508 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:572:0x0585 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:63:0x00d5 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:64:0x00d7  */
    /* JADX WARN: Code duplicated, block: B:65:0x00dc  */
    /* JADX WARN: Code duplicated, block: B:66:0x00de  */
    /* JADX WARN: Code duplicated, block: B:68:0x00e1  */
    /* JADX WARN: Code duplicated, block: B:74:0x011d  */
    /* JADX WARN: Code duplicated, block: B:77:0x0147  */
    /* JADX WARN: Code duplicated, block: B:78:0x0149  */
    /* JADX WARN: Code duplicated, block: B:80:0x0151  */
    /* JADX WARN: Code duplicated, block: B:81:0x0156  */
    /* JADX WARN: Code duplicated, block: B:85:0x015f A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:86:0x0161  */
    /* JADX WARN: Code duplicated, block: B:87:0x0166  */
    /* JADX WARN: Code duplicated, block: B:93:0x0177 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:94:0x0179  */
    /* JADX WARN: Code duplicated, block: B:95:0x017e  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v16, types: [boolean] */
    /* JADX WARN: Type inference failed for: r1v17 */
    /* JADX WARN: Type inference failed for: r1v18, types: [java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r1v20, types: [android.util.JsonReader] */
    public static g6.a a(Context context, String str, String str2, ng.e eVar, String str3, String str4, jh.j jVar, i0 i0Var, int i10) {
        i0 i0Var2;
        qg.c cVar;
        Uri uri;
        String strD;
        String strJ;
        String strA;
        String userInfo;
        cc.n nVar;
        cc.n nVar2;
        String strY;
        int i11;
        String strA2;
        String str5;
        String strA3;
        UUID uuid;
        UUID uuid2;
        String str6;
        String str7;
        int i12;
        String str8;
        String strA4;
        byte[] bytes;
        String strH0;
        HashMap map;
        com.google.android.exoplayer2.drm.j jVar2;
        Iterator it;
        Object next;
        Map.Entry entry;
        String str9;
        com.google.android.exoplayer2.drm.b bVar;
        wc.t tVarY;
        Iterator it2;
        String str10;
        com.google.android.exoplayer2.drm.e eVar2;
        LinkedHashMap linkedHashMap;
        ?? Z;
        String strNextName;
        ArrayList arrayList;
        Iterator it3;
        CharSequence charSequence;
        int length;
        int i13;
        ArrayList arrayList2;
        int i14;
        ArrayList arrayList3;
        int size;
        int i15;
        CharSequence charSequence2;
        int length2;
        int i16;
        ArrayList arrayList4;
        int i17;
        ArrayList arrayList5;
        int size2;
        int i18;
        int i19;
        int i20;
        byte[] bytes2;
        i0 i0Var3;
        String strA5;
        int length3;
        int i21;
        StringBuilder sb2;
        char c10;
        byte[] bArrDecode;
        int length4;
        int i22;
        String strA6;
        char cCharAt;
        ArrayList arrayList6;
        JsonReader jsonReaderF;
        String str11;
        int i23;
        l5.f fVar;
        x xVar;
        SsMediaSource.Factory factory;
        t0 t0VarB;
        z.a bVar2;
        List<StreamKey> list;
        List<StreamKey> list2;
        List<StreamKey> list3;
        z.a cVar2;
        DashMediaSource.Factory factory2;
        t0 t0VarB2;
        long j;
        z.a dVar;
        List<StreamKey> list4;
        List<StreamKey> list5;
        List<StreamKey> list6;
        z.a cVar3;
        boolean z10;
        boolean z11;
        t0.b bVarA;
        l5.f fVar2;
        String str12;
        String strA7;
        String strA8;
        String str13;
        HlsMediaSource.Factory factory3;
        t0 t0VarB3;
        m6.a aVar;
        List<StreamKey> list7;
        List<StreamKey> list8;
        List<StreamKey> list9;
        m6.h cVar4;
        String strA9;
        String strA10;
        String strE;
        ag.z<String, String> zVar;
        ng.e eVar3 = (i10 & 8) != 0 ? null : eVar;
        String str14 = (i10 & 16) != 0 ? null : str3;
        String str15 = (i10 & 32) != 0 ? null : str4;
        jh.j jVar3 = (i10 & 64) != 0 ? null : jVar;
        i0 i0Var4 = (i10 & 128) != 0 ? null : i0Var;
        String str16 = "clearkey";
        String str17 = "d-t";
        String str18 = "d-u";
        cc.n nVar3 = g0.f588c;
        Uri uri2 = Uri.parse(str == null ? "" : str);
        try {
            CookieHandler cookieHandler = CookieHandler.getDefault();
            cc.n nVar4 = f31064a;
            i0Var2 = i0Var4;
            try {
                if (!kotlin.jvm.internal.l.a(cookieHandler, nVar4.getValue())) {
                    CookieHandler.setDefault((CookieHandler) nVar4.getValue());
                }
            } catch (Exception unused) {
                cc.n nVar5 = g0.f588c;
            }
        } catch (Exception unused2) {
            i0Var2 = i0Var4;
        }
        og.m mVarA = a0.a(eVar3);
        if (mVarA == null) {
            mVarA = a0.b(jVar3);
        }
        og.m mVar = mVarA;
        qg.c cVar5 = new qg.c(str2);
        if (str2.equals(aw.f3do)) {
            cVar = null;
        }
        String strA11 = cVar != null ? cVar.f31815a : null;
        if (strA11 == null) {
            cVar = cVar5;
            cVar = cVar5;
            strA11 = ug.c.a(uri2, mVar, eVar3, jVar3);
        }
        cVar = cVar5;
        cVar = cVar5;
        String str19 = strA11;
        HashMap map2 = new HashMap();
        cc.n nVar6 = ag.k.f605a;
        if (mVar != null) {
            uri = uri2;
            a0.a aVar2 = mVar.f30064a;
            if (aVar2 == null) {
                aVar2 = null;
            }
            if (aVar2 != null && (zVar = aVar2.f29897m) != null) {
                str19 = str19;
                strD = zVar.d("http");
            }
            map2.putAll(ag.k.j(strD));
            if (str15 == null) {
                strJ = str15;
            } else if (mVar != null) {
                strJ = mVar.j(eVar3);
            } else {
                strJ = null;
            }
            if (strJ != null) {
                map2.put("Referer", strJ);
            }
            b(eVar3, jVar3, map2);
            strA = qg.e.a(mVar, str14, map2, eVar3, "ExoPlayerLib/2.15.1");
            userInfo = uri.getUserInfo();
            if (userInfo == null && (strE = h0.E(userInfo)) != null) {
                String strDecode = URLDecoder.decode(strE, "UTF-8");
                Charset charset = xc.a.f36811b;
                map2.put("Authorization", "Basic ".concat(new String(Base64.encode(strDecode.getBytes(charset), 0), charset)));
            }
            nVar = new cc.n(new hh.t(context, strA, map2, 4));
            nVar2 = new cc.n(new e0(12));
            strY = g3.f26704l0.y(true);
            if (kotlin.jvm.internal.l.a(strY, "compat")) {
                i11 = 0;
            } else if (kotlin.jvm.internal.l.a(strY, AppLovinMediationProvider.MAX)) {
                i11 = 9;
            } else {
                i11 = 1;
            }
            if (eVar3 != null || (strA2 = eVar3.a("d-t")) == null) {
                if (jVar3 != null) {
                    strA2 = jVar3.a("d-t");
                } else {
                    strA2 = null;
                }
            }
            if (eVar3 == null && (strA = eVar3.a("d-k")) != null) {
                str5 = strA;
            } else if (jVar3 != null) {
                String strA12 = jVar3.a("d-k");
                str5 = strA12;
            } else {
                str5 = null;
            }
            if (eVar3 != null || (strA3 = eVar3.a("d-u")) == null) {
                if (jVar3 != null) {
                    strA3 = jVar3.a("d-u");
                } else {
                    strA3 = null;
                }
            }
            h5.a.f23831b.set(null);
            if (strA2 != null && str5 == null && strA3 == null) {
                eVar2 = com.google.android.exoplayer2.drm.e.f9533a;
                str6 = "d-t";
                str7 = "d-u";
                i12 = i11;
                str8 = "clearkey";
                strA4 = null;
            } else {
                if (strA2 != null || xc.n.y(strA2, "widevine", false)) {
                    uuid = c5.f.f4988d;
                } else if (xc.n.y(strA2, "clearkey", false)) {
                    uuid = c5.f.f4987c;
                } else if (xc.n.y(strA2, "playready", false)) {
                    uuid = c5.f.f4989e;
                } else if (strA3 == null || str5 == null) {
                    uuid = c5.f.f4988d;
                } else {
                    uuid = c5.f.f4987c;
                }
                uuid2 = uuid;
                if (strA3 == null || str5 == null) {
                    str6 = "d-t";
                    str7 = "d-u";
                    i12 = i11;
                    str8 = "clearkey";
                    strA4 = null;
                } else {
                    try {
                        if (xc.n.Z(str5, '{') && xc.n.B(str5, '}')) {
                            List listAsList = Arrays.asList("kty", "keys", "kid");
                            if (!(listAsList instanceof Collection) || !listAsList.isEmpty()) {
                                Iterator it4 = listAsList.iterator();
                                while (true) {
                                    if (it4.hasNext()) {
                                        if (!xc.n.y(str5, (String) it4.next(), false)) {
                                            if (xc.n.z(str5, ':')) {
                                                linkedHashMap = new LinkedHashMap();
                                                Z = xc.n.Z(str5, '{');
                                                if (Z != 0) {
                                                    cc.n nVar7 = ag.k.f605a;
                                                    Z = ag.k.f(str5);
                                                    if (Z.peek() != JsonToken.BEGIN_OBJECT) {
                                                        cc.n nVar8 = g0.f588c;
                                                        Z.skipValue();
                                                        str8 = "clearkey";
                                                    } else {
                                                        Z.beginObject();
                                                        while (Z.hasNext()) {
                                                            strNextName = Z.nextName();
                                                            String str20 = str16;
                                                            if (Z.peek() == JsonToken.NULL) {
                                                                Z.nextNull();
                                                            } else {
                                                                linkedHashMap.put(strNextName, Z.nextString());
                                                                cc.r rVar = cc.r.f5602a;
                                                            }
                                                            str16 = str20;
                                                        }
                                                        str8 = str16;
                                                        Z.endObject();
                                                    }
                                                    cc.r rVar2 = cc.r.f5602a;
                                                    Z.close();
                                                } else {
                                                    str8 = "clearkey";
                                                    for (String str21 : xc.n.W(str5, new char[]{','}, 6)) {
                                                        linkedHashMap.put(xc.n.h0(str21, ':'), xc.n.c0(':', str21, str21));
                                                    }
                                                }
                                                StringBuilder sb3 = new StringBuilder("{\"keys\":[");
                                                arrayList = new ArrayList(linkedHashMap.size());
                                                it3 = linkedHashMap.entrySet().iterator();
                                                while (it3.hasNext()) {
                                                    Map.Entry entry2 = (Map.Entry) it3.next();
                                                    charSequence = (CharSequence) entry2.getKey();
                                                    b5.i.a(2, 2);
                                                    length = charSequence.length();
                                                    int i24 = length / 2;
                                                    if (length % 2 == 0) {
                                                        i13 = 0;
                                                    } else {
                                                        i13 = 1;
                                                    }
                                                    Iterator it5 = it3;
                                                    str7 = str18;
                                                    arrayList2 = new ArrayList(i24 + i13);
                                                    i14 = 0;
                                                    while (i14 >= 0) {
                                                        str6 = str17;
                                                        i20 = i14 + 2;
                                                        if (i20 >= 0) {
                                                            i20 = length;
                                                        } else {
                                                            i20 = length;
                                                        }
                                                        arrayList2.add(charSequence.subSequence(i14, i20).toString());
                                                        i14 = i20;
                                                        str17 = str6;
                                                    }
                                                    str6 = str17;
                                                    arrayList3 = new ArrayList(dc.m.O(arrayList2));
                                                    i15 = 0;
                                                    for (size = arrayList2.size(); i15 < size; size = size) {
                                                        Object obj = arrayList2.get(i15);
                                                        i15++;
                                                        a4.c.e(16);
                                                        arrayList3.add(Byte.valueOf((byte) Integer.parseInt((String) obj, 16)));
                                                    }
                                                    String strEncodeToString = Base64.encodeToString(dc.s.u0(arrayList3), 11);
                                                    charSequence2 = (CharSequence) entry2.getValue();
                                                    b5.i.a(2, 2);
                                                    length2 = charSequence2.length();
                                                    int i25 = length2 / 2;
                                                    if (length2 % 2 == 0) {
                                                        i16 = 0;
                                                    } else {
                                                        i16 = 1;
                                                    }
                                                    arrayList4 = new ArrayList(i25 + i16);
                                                    i17 = 0;
                                                    while (i17 >= 0) {
                                                        i12 = i11;
                                                        i19 = i17 + 2;
                                                        if (i19 < 0) {
                                                        }
                                                        arrayList4.add(charSequence2.subSequence(i17, length2).toString());
                                                        i17 = i19;
                                                        length2 = length2;
                                                        i11 = i12;
                                                    }
                                                    int i26 = i11;
                                                    arrayList5 = new ArrayList(dc.m.O(arrayList4));
                                                    i18 = 0;
                                                    for (size2 = arrayList4.size(); i18 < size2; size2 = size2) {
                                                        Object obj2 = arrayList4.get(i18);
                                                        i18++;
                                                        a4.c.e(16);
                                                        arrayList5.add(Byte.valueOf((byte) Integer.parseInt((String) obj2, 16)));
                                                    }
                                                    arrayList.add("{\"kty\":\"oct\",\"k\":\"" + Base64.encodeToString(dc.s.u0(arrayList5), 11) + "\",\"kid\":\"" + strEncodeToString + "\"}");
                                                    it3 = it5;
                                                    str18 = str7;
                                                    str17 = str6;
                                                    i11 = i26;
                                                }
                                                str6 = str17;
                                                str7 = str18;
                                                i12 = i11;
                                                sb3.append(dc.s.h0(arrayList, ",", null, null, null, 62));
                                                sb3.append("],\"type\":\"temporary\"}");
                                                bytes = sb3.toString().getBytes(xc.a.f36811b);
                                            } else {
                                                bytes2 = str5.getBytes(xc.a.f36811b);
                                                bytes = bytes2;
                                                str6 = "d-t";
                                                str7 = "d-u";
                                                i12 = i11;
                                                str8 = "clearkey";
                                            }
                                            strA4 = null;
                                            if (bytes != null) {
                                                h5.a.f23831b.set(bytes);
                                                HashMap map3 = new HashMap();
                                                UUID uuid3 = c5.f.f4985a;
                                                c7.s sVar = new c7.s();
                                                uuid2.getClass();
                                                bVar = new com.google.android.exoplayer2.drm.b(uuid2, new com.google.android.exoplayer2.drm.k(bytes), map3, true, new int[0], true, sVar);
                                            } else {
                                                if (strA3 == null) {
                                                    strA3 = "http://localhost/";
                                                }
                                                strH0 = strA3;
                                                map = new HashMap();
                                                if (str15 != null) {
                                                    map.put("Referer", str15);
                                                }
                                                b(eVar3, jVar3, map);
                                                if (xc.n.z(strH0, '|')) {
                                                    String strC0 = xc.n.c0('|', strH0, strH0);
                                                    strH0 = xc.n.h0(strH0, '|');
                                                    tVarY = xc.n.Y(strC0, new char[]{'&', '|'});
                                                    it2 = tVarY.f36277a.iterator();
                                                    while (it2.hasNext()) {
                                                        str10 = (String) tVarY.f36278b.invoke(it2.next());
                                                        if (xc.n.y(str10, ContainerUtils.KEY_VALUE_DELIMITER, false)) {
                                                            map.put(xc.n.h0(str10, '='), xc.n.c0('=', str10, str10));
                                                        }
                                                    }
                                                }
                                                cc.n nVar9 = g0.f588c;
                                                c7.r.a aVar3 = new c7.r.a();
                                                jVar2 = new com.google.android.exoplayer2.drm.j(strH0, aVar3);
                                                for (Map.Entry entry3 : map.entrySet()) {
                                                    jVar2.d((String) entry3.getKey(), (String) entry3.getValue());
                                                }
                                                it = map.entrySet().iterator();
                                                do {
                                                    if (it.hasNext()) {
                                                        next = strA4;
                                                        break;
                                                    }
                                                    next = it.next();
                                                } while (!xc.l.r((String) ((Map.Entry) next).getKey(), "User-Agent"));
                                                entry = (Map.Entry) next;
                                                if (entry != null) {
                                                    str9 = strA;
                                                } else {
                                                    str9 = strA;
                                                }
                                                aVar3.f5488c = str9;
                                                a aVar4 = new a(jVar2);
                                                HashMap map4 = new HashMap();
                                                UUID uuid4 = c5.f.f4985a;
                                                c7.s sVar2 = new c7.s();
                                                uuid2.getClass();
                                                bVar = new com.google.android.exoplayer2.drm.b(uuid2, aVar4, map4, false, new int[0], true, sVar2);
                                            }
                                            eVar2 = bVar;
                                        }
                                    }
                                }
                            }
                            bytes2 = str5.getBytes(xc.a.f36811b);
                            bytes = bytes2;
                            str6 = "d-t";
                            str7 = "d-u";
                            i12 = i11;
                            str8 = "clearkey";
                            strA4 = null;
                            if (bytes != null) {
                                h5.a.f23831b.set(bytes);
                                HashMap map5 = new HashMap();
                                UUID uuid5 = c5.f.f4985a;
                                c7.s sVar3 = new c7.s();
                                uuid2.getClass();
                                bVar = new com.google.android.exoplayer2.drm.b(uuid2, new com.google.android.exoplayer2.drm.k(bytes), map5, true, new int[0], true, sVar3);
                            } else {
                                if (strA3 == null) {
                                    strA3 = "http://localhost/";
                                }
                                strH0 = strA3;
                                map = new HashMap();
                                if (str15 != null) {
                                    map.put("Referer", str15);
                                }
                                b(eVar3, jVar3, map);
                                if (xc.n.z(strH0, '|')) {
                                    String strC1 = xc.n.c0('|', strH0, strH0);
                                    strH0 = xc.n.h0(strH0, '|');
                                    tVarY = xc.n.Y(strC1, new char[]{'&', '|'});
                                    it2 = tVarY.f36277a.iterator();
                                    while (it2.hasNext()) {
                                        str10 = (String) tVarY.f36278b.invoke(it2.next());
                                        if (xc.n.y(str10, ContainerUtils.KEY_VALUE_DELIMITER, false)) {
                                            map.put(xc.n.h0(str10, '='), xc.n.c0('=', str10, str10));
                                        }
                                    }
                                }
                                cc.n nVar10 = g0.f588c;
                                c7.r.a aVar5 = new c7.r.a();
                                jVar2 = new com.google.android.exoplayer2.drm.j(strH0, aVar5);
                                while (r0.hasNext()) {
                                    jVar2.d((String) entry3.getKey(), (String) entry3.getValue());
                                }
                                it = map.entrySet().iterator();
                                do {
                                    if (it.hasNext()) {
                                        next = strA4;
                                        break;
                                    }
                                    next = it.next();
                                } while (!xc.l.r((String) ((Map.Entry) next).getKey(), "User-Agent"));
                                entry = (Map.Entry) next;
                                if (entry != null) {
                                    str9 = strA;
                                } else {
                                    str9 = strA;
                                }
                                aVar5.f5488c = str9;
                                a aVar6 = new a(jVar2);
                                HashMap map6 = new HashMap();
                                UUID uuid6 = c5.f.f4985a;
                                c7.s sVar4 = new c7.s();
                                uuid2.getClass();
                                bVar = new com.google.android.exoplayer2.drm.b(uuid2, aVar6, map6, false, new int[0], true, sVar4);
                            }
                            eVar2 = bVar;
                        } else {
                            if (xc.n.z(str5, ':')) {
                                bytes2 = str5.getBytes(xc.a.f36811b);
                                bytes = bytes2;
                                str6 = "d-t";
                                str7 = "d-u";
                                i12 = i11;
                                str8 = "clearkey";
                            } else {
                                linkedHashMap = new LinkedHashMap();
                                Z = xc.n.Z(str5, '{');
                                try {
                                    if (Z != 0) {
                                        try {
                                            try {
                                                cc.n nVar11 = ag.k.f605a;
                                                Z = ag.k.f(str5);
                                                try {
                                                    try {
                                                        if (Z.peek() != JsonToken.BEGIN_OBJECT) {
                                                            cc.n nVar12 = g0.f588c;
                                                            Z.skipValue();
                                                            str8 = "clearkey";
                                                        } else {
                                                            Z.beginObject();
                                                            while (Z.hasNext()) {
                                                                strNextName = Z.nextName();
                                                                String str22 = str16;
                                                                if (Z.peek() == JsonToken.NULL) {
                                                                    Z.nextNull();
                                                                } else {
                                                                    linkedHashMap.put(strNextName, Z.nextString());
                                                                    cc.r rVar3 = cc.r.f5602a;
                                                                }
                                                                str16 = str22;
                                                            }
                                                            str8 = str16;
                                                            Z.endObject();
                                                        }
                                                    } catch (Throwable th2) {
                                                        th = th2;
                                                        str8 = "clearkey";
                                                        Throwable th3 = th;
                                                        try {
                                                            throw th3;
                                                        } catch (Throwable th4) {
                                                            jd.a.c(Z, th3);
                                                            throw th4;
                                                        }
                                                    }
                                                } catch (EOFException unused3) {
                                                    str8 = "clearkey";
                                                    cc.n nVar13 = g0.f588c;
                                                }
                                                cc.r rVar4 = cc.r.f5602a;
                                                Z.close();
                                            } catch (Exception e10) {
                                                e = e10;
                                                str8 = "clearkey";
                                                str6 = "d-t";
                                                str7 = "d-u";
                                                i12 = i11;
                                                strA4 = null;
                                                g0.b(e, null);
                                                bytes = strA4;
                                                if (bytes != null) {
                                                    h5.a.f23831b.set(bytes);
                                                    HashMap map7 = new HashMap();
                                                    UUID uuid7 = c5.f.f4985a;
                                                    c7.s sVar5 = new c7.s();
                                                    uuid2.getClass();
                                                    bVar = new com.google.android.exoplayer2.drm.b(uuid2, new com.google.android.exoplayer2.drm.k(bytes), map7, true, new int[0], true, sVar5);
                                                } else {
                                                    if (strA3 == null) {
                                                        strA3 = "http://localhost/";
                                                    }
                                                    strH0 = strA3;
                                                    map = new HashMap();
                                                    if (str15 != null) {
                                                        map.put("Referer", str15);
                                                    }
                                                    b(eVar3, jVar3, map);
                                                    if (xc.n.z(strH0, '|')) {
                                                        String strC2 = xc.n.c0('|', strH0, strH0);
                                                        strH0 = xc.n.h0(strH0, '|');
                                                        tVarY = xc.n.Y(strC2, new char[]{'&', '|'});
                                                        it2 = tVarY.f36277a.iterator();
                                                        while (it2.hasNext()) {
                                                            str10 = (String) tVarY.f36278b.invoke(it2.next());
                                                            if (xc.n.y(str10, ContainerUtils.KEY_VALUE_DELIMITER, false)) {
                                                                map.put(xc.n.h0(str10, '='), xc.n.c0('=', str10, str10));
                                                            }
                                                        }
                                                    }
                                                    cc.n nVar14 = g0.f588c;
                                                    c7.r.a aVar7 = new c7.r.a();
                                                    jVar2 = new com.google.android.exoplayer2.drm.j(strH0, aVar7);
                                                    while (r0.hasNext()) {
                                                        jVar2.d((String) entry3.getKey(), (String) entry3.getValue());
                                                    }
                                                    it = map.entrySet().iterator();
                                                    do {
                                                        if (it.hasNext()) {
                                                            next = strA4;
                                                            break;
                                                        }
                                                        next = it.next();
                                                    } while (!xc.l.r((String) ((Map.Entry) next).getKey(), "User-Agent"));
                                                    entry = (Map.Entry) next;
                                                    if (entry != null) {
                                                        str9 = strA;
                                                    } else {
                                                        str9 = strA;
                                                    }
                                                    aVar7.f5488c = str9;
                                                    a aVar8 = new a(jVar2);
                                                    HashMap map8 = new HashMap();
                                                    UUID uuid8 = c5.f.f4985a;
                                                    c7.s sVar6 = new c7.s();
                                                    uuid2.getClass();
                                                    bVar = new com.google.android.exoplayer2.drm.b(uuid2, aVar8, map8, false, new int[0], true, sVar6);
                                                }
                                                eVar2 = bVar;
                                                if (i0Var2 != null) {
                                                    i0Var3 = i0Var2;
                                                    i0Var3.f30007m = "unknown";
                                                } else {
                                                    i0Var3 = i0Var2;
                                                }
                                                if (eVar3 != null) {
                                                    if (jVar3 != null) {
                                                        strA5 = jVar3.a("d-d");
                                                    } else {
                                                        strA5 = strA4;
                                                    }
                                                    if (strA5 == null) {
                                                        if (eVar3 != null) {
                                                            strA5 = eVar3.a("d-k");
                                                        } else {
                                                            strA5 = strA4;
                                                        }
                                                        if (strA5 == null) {
                                                            if (jVar3 != null) {
                                                                strA5 = jVar3.a("d-k");
                                                            } else {
                                                                strA5 = strA4;
                                                            }
                                                        }
                                                    }
                                                } else {
                                                    if (jVar3 != null) {
                                                        strA5 = jVar3.a("d-d");
                                                    } else {
                                                        strA5 = strA4;
                                                    }
                                                    if (strA5 == null) {
                                                        if (eVar3 != null) {
                                                            strA5 = eVar3.a("d-k");
                                                        } else {
                                                            strA5 = strA4;
                                                        }
                                                        if (strA5 == null) {
                                                            if (jVar3 != null) {
                                                                strA5 = jVar3.a("d-k");
                                                            } else {
                                                                strA5 = strA4;
                                                            }
                                                        }
                                                    }
                                                }
                                                if (strA5 != null) {
                                                    strA6 = strA4;
                                                } else if (!xc.n.Z(strA5, '{')) {
                                                    if (xc.n.z(strA5, ':')) {
                                                        cc.n nVar15 = g0.f588c;
                                                        strA6 = vh.q.a(xc.o.s0(32, xc.n.h0(strA5, ':')));
                                                    } else {
                                                        length3 = strA5.length();
                                                        if (20 <= length3) {
                                                            i21 = 0;
                                                            while (true) {
                                                                if (i21 < strA5.length()) {
                                                                    cCharAt = strA5.charAt(i21);
                                                                    if ('A' <= cCharAt) {
                                                                        if ('0' <= cCharAt) {
                                                                        }
                                                                    } else if ('0' <= cCharAt) {
                                                                    }
                                                                } else {
                                                                    cc.n nVar16 = g0.f588c;
                                                                    sb2 = new StringBuilder(128);
                                                                    c10 = 0;
                                                                    bArrDecode = Base64.decode(strA5, 0);
                                                                    length4 = bArrDecode.length;
                                                                    i22 = 0;
                                                                    while (i22 < length4) {
                                                                        Object[] objArr = new Object[1];
                                                                        objArr[c10] = Byte.valueOf(bArrDecode[i22]);
                                                                        sb2.append(String.format("%02x", Arrays.copyOf(objArr, 1)));
                                                                        i22++;
                                                                        c10 = 0;
                                                                    }
                                                                    strA6 = vh.q.a(sb2.toString());
                                                                    cc.n nVar17 = g0.f588c;
                                                                }
                                                                i21++;
                                                            }
                                                        }
                                                        cc.n nVar18 = g0.f588c;
                                                        strA6 = strA4;
                                                    }
                                                } else if (xc.n.z(strA5, ':')) {
                                                    cc.n nVar19 = g0.f588c;
                                                    strA6 = vh.q.a(xc.o.s0(32, xc.n.h0(strA5, ':')));
                                                } else {
                                                    length3 = strA5.length();
                                                    if (20 <= length3) {
                                                        i21 = 0;
                                                        while (true) {
                                                            if (i21 < strA5.length()) {
                                                                cCharAt = strA5.charAt(i21);
                                                                if ('A' <= cCharAt) {
                                                                    if ('0' <= cCharAt) {
                                                                    }
                                                                } else if ('0' <= cCharAt) {
                                                                }
                                                            } else {
                                                                cc.n nVar110 = g0.f588c;
                                                                sb2 = new StringBuilder(128);
                                                                c10 = 0;
                                                                bArrDecode = Base64.decode(strA5, 0);
                                                                length4 = bArrDecode.length;
                                                                i22 = 0;
                                                                while (i22 < length4) {
                                                                    Object[] objArr2 = new Object[1];
                                                                    objArr2[c10] = Byte.valueOf(bArrDecode[i22]);
                                                                    sb2.append(String.format("%02x", Arrays.copyOf(objArr2, 1)));
                                                                    i22++;
                                                                    c10 = 0;
                                                                }
                                                                strA6 = vh.q.a(sb2.toString());
                                                                cc.n nVar111 = g0.f588c;
                                                            }
                                                            i21++;
                                                        }
                                                    }
                                                    cc.n nVar112 = g0.f588c;
                                                    strA6 = strA4;
                                                }
                                                str11 = str19;
                                                if (str11.equals("hls")) {
                                                    if (i0Var3 != null) {
                                                        i0Var3.f30007m = "hls";
                                                    }
                                                    l6.d dVar2 = new l6.d(i12);
                                                    str12 = str6;
                                                    if (eVar3 != null) {
                                                        if (jVar3 != null) {
                                                            strA7 = jVar3.a(str12);
                                                        } else {
                                                            strA7 = strA4;
                                                        }
                                                    } else if (jVar3 != null) {
                                                        strA7 = jVar3.a(str12);
                                                    } else {
                                                        strA7 = strA4;
                                                    }
                                                    if (eVar3 != null) {
                                                        if (jVar3 != null) {
                                                            strA8 = jVar3.a("d-k");
                                                        } else {
                                                            strA8 = strA4;
                                                        }
                                                    } else if (jVar3 != null) {
                                                        strA8 = jVar3.a("d-k");
                                                    } else {
                                                        strA8 = strA4;
                                                    }
                                                    str13 = str7;
                                                    if (eVar3 == null) {
                                                        if (jVar3 != null) {
                                                            strA4 = jVar3.a(str13);
                                                        }
                                                    } else if (jVar3 != null) {
                                                        strA4 = jVar3.a(str13);
                                                    }
                                                    factory3 = new HlsMediaSource.Factory(((!(strA7 == null && xc.n.y(strA7, str8, false)) && (strA4 != null || strA8 == null)) || strA6 == null) ? (c7.q) nVar.getValue() : new j((c7.q) nVar.getValue(), strA6));
                                                    factory3.f9819f = new com.applovin.impl.sdk.nativeAd.c(eVar2);
                                                    factory3.f9815b = dVar2;
                                                    t0VarB3 = t0.b(uri);
                                                    l6.c cVar6 = factory3.f9814a;
                                                    t0VarB3.f5244b.getClass();
                                                    aVar = factory3.f9816c;
                                                    t0.f fVar3 = t0VarB3.f5244b;
                                                    list7 = fVar3.f5269c;
                                                    list8 = fVar3.f5269c;
                                                    if (list7.isEmpty()) {
                                                        list9 = factory3.f9822i;
                                                    } else {
                                                        list9 = list8;
                                                    }
                                                    cVar4 = aVar;
                                                    if (!list9.isEmpty()) {
                                                        cVar4 = new m6.c(aVar, list9);
                                                    }
                                                    if (list8.isEmpty()) {
                                                        t0.b bVarA2 = t0VarB3.a();
                                                        bVarA2.b(list9);
                                                        t0VarB3 = bVarA2.a();
                                                    }
                                                    t0 t0Var = t0VarB3;
                                                    l6.h hVar = factory3.f9815b;
                                                    a1.h hVar2 = factory3.f9818e;
                                                    com.google.android.exoplayer2.drm.e eVarA = factory3.f9819f.a(t0Var);
                                                    c7.s sVar7 = factory3.f9820g;
                                                    factory3.f9817d.getClass();
                                                    return new HlsMediaSource(t0Var, cVar6, hVar, hVar2, eVarA, sVar7, new m6.b(cVar6, sVar7, cVar4), factory3.j, factory3.f9821h);
                                                }
                                                i23 = i12;
                                                if (str11.equals("ts")) {
                                                    if (i0Var3 != null) {
                                                        i0Var3.f30007m = "ts";
                                                    }
                                                    fVar2 = new l5.f();
                                                    if (mVar != null) {
                                                        synchronized (fVar2) {
                                                            fVar2.f27336a = true;
                                                        }
                                                    }
                                                    fVar2.d(i23);
                                                    c7.q qVar = (c7.q) nVar.getValue();
                                                    b0 b0Var = new b0(fVar2);
                                                    c7.s sVar8 = new c7.s();
                                                    t0 t0VarB4 = t0.b(uri);
                                                    t0VarB4.f5244b.getClass();
                                                    xVar = new x(t0VarB4, qVar, b0Var, eVar2, sVar8, 1048576);
                                                } else {
                                                    if (str11.equals("mpd")) {
                                                        factory2 = new DashMediaSource.Factory((c7.q) nVar.getValue());
                                                        factory2.f9715c = new com.applovin.impl.sdk.nativeAd.c(eVar2);
                                                        factory2.f9720h = new b(strA6);
                                                        t0VarB2 = t0.b(uri);
                                                        j = factory2.f9718f;
                                                        t0.f fVar4 = t0VarB2.f5244b;
                                                        fVar4.getClass();
                                                        dVar = factory2.f9720h;
                                                        if (dVar == null) {
                                                            dVar = new k6.d();
                                                        }
                                                        list4 = fVar4.f5269c;
                                                        list5 = fVar4.f5269c;
                                                        if (list4.isEmpty()) {
                                                            list6 = factory2.f9721i;
                                                        } else {
                                                            list6 = list5;
                                                        }
                                                        if (list6.isEmpty()) {
                                                            cVar3 = dVar;
                                                        } else {
                                                            cVar3 = new e6.c(dVar, list6);
                                                        }
                                                        if (list5.isEmpty()) {
                                                            z10 = false;
                                                        } else {
                                                            z10 = false;
                                                        }
                                                        if (t0VarB2.f5245c.f5262a == -9223372036854775807L) {
                                                            z11 = false;
                                                        } else {
                                                            z11 = false;
                                                        }
                                                        if (z10) {
                                                            bVarA = t0VarB2.a();
                                                            if (z10) {
                                                                bVarA.b(list6);
                                                            }
                                                            if (z11) {
                                                                bVarA.j = j;
                                                            }
                                                            t0VarB2 = bVarA.a();
                                                        } else {
                                                            bVarA = t0VarB2.a();
                                                            if (z10) {
                                                                bVarA.b(list6);
                                                            }
                                                            if (z11) {
                                                                bVarA.j = j;
                                                            }
                                                            t0VarB2 = bVarA.a();
                                                        }
                                                        t0 t0Var2 = t0VarB2;
                                                        return new DashMediaSource(t0Var2, factory2.f9714b, cVar3, factory2.f9713a, factory2.f9716d, factory2.f9715c.a(t0Var2), factory2.f9717e, factory2.f9719g);
                                                    }
                                                    if (str11.equals("ss")) {
                                                        factory = new SsMediaSource.Factory((c7.q) nVar.getValue());
                                                        factory.f9962d = new com.applovin.impl.sdk.nativeAd.c(eVar2);
                                                        factory.f9965g = new l(strA6);
                                                        t0VarB = t0.b(uri);
                                                        t0.f fVar5 = t0VarB.f5244b;
                                                        fVar5.getClass();
                                                        bVar2 = factory.f9965g;
                                                        if (bVar2 == null) {
                                                            bVar2 = new q6.b();
                                                        }
                                                        list = fVar5.f5269c;
                                                        list2 = fVar5.f5269c;
                                                        if (list.isEmpty()) {
                                                            list3 = factory.f9966h;
                                                        } else {
                                                            list3 = list2;
                                                        }
                                                        if (list3.isEmpty()) {
                                                            cVar2 = bVar2;
                                                        } else {
                                                            cVar2 = new e6.c(bVar2, list3);
                                                        }
                                                        if (list2.isEmpty()) {
                                                            t0.b bVarA3 = t0VarB.a();
                                                            bVarA3.b(list3);
                                                            t0VarB = bVarA3.a();
                                                        }
                                                        t0 t0Var3 = t0VarB;
                                                        return new SsMediaSource(t0Var3, factory.f9960b, cVar2, factory.f9959a, factory.f9961c, factory.f9962d.a(t0Var3), factory.f9963e, factory.f9964f);
                                                    }
                                                    if (str11.equals("rtsp")) {
                                                        RtspMediaSource.Factory factory4 = new RtspMediaSource.Factory();
                                                        factory4.f9839a = strA;
                                                        t0 t0VarB5 = t0.b(uri);
                                                        t0VarB5.f5244b.getClass();
                                                        return new RtspMediaSource(t0VarB5, new com.google.android.exoplayer2.source.rtsp.l(), factory4.f9839a);
                                                    }
                                                    if (str11.equals("rtp")) {
                                                        c7.i.a aVar9 = (c7.i.a) nVar2.getValue();
                                                        b0 b0Var2 = new b0(new androidx.transition.j(11));
                                                        h5.c cVar7 = new h5.c();
                                                        c7.s sVar9 = new c7.s();
                                                        t0 t0VarB6 = t0.b(uri);
                                                        t0VarB6.f5244b.getClass();
                                                        return new x(t0VarB6, aVar9, b0Var2, cVar7.a(t0VarB6), sVar9, 1048576);
                                                    }
                                                    if (str11.equals("udp")) {
                                                        throw new IllegalArgumentException(a9.a.e("sourceType ", qg.c.a(str2), " ", qg.c.a(str11)));
                                                    }
                                                    fVar = new l5.f();
                                                    if (mVar != null) {
                                                        fVar.c();
                                                    }
                                                    fVar.d(i23);
                                                    c7.i.a aVar10 = (c7.i.a) nVar2.getValue();
                                                    b0 b0Var3 = new b0(fVar);
                                                    c7.s sVar10 = new c7.s();
                                                    t0 t0VarB7 = t0.b(uri);
                                                    t0VarB7.f5244b.getClass();
                                                    xVar = new x(t0VarB7, aVar10, b0Var3, eVar2, sVar10, 1048576);
                                                }
                                                return xVar;
                                            }
                                        } catch (Throwable th5) {
                                            th = th5;
                                        }
                                    } else {
                                        str8 = "clearkey";
                                        try {
                                            while (r1.hasNext()) {
                                                linkedHashMap.put(xc.n.h0(str21, ':'), xc.n.c0(':', str21, str21));
                                            }
                                        } catch (Exception e11) {
                                            e = e11;
                                            str6 = "d-t";
                                            str7 = "d-u";
                                            i12 = i11;
                                            strA4 = null;
                                            g0.b(e, null);
                                            bytes = strA4;
                                            if (bytes != null) {
                                                h5.a.f23831b.set(bytes);
                                                HashMap map9 = new HashMap();
                                                UUID uuid9 = c5.f.f4985a;
                                                c7.s sVar11 = new c7.s();
                                                uuid2.getClass();
                                                bVar = new com.google.android.exoplayer2.drm.b(uuid2, new com.google.android.exoplayer2.drm.k(bytes), map9, true, new int[0], true, sVar11);
                                            } else {
                                                if (strA3 == null) {
                                                    strA3 = "http://localhost/";
                                                }
                                                strH0 = strA3;
                                                map = new HashMap();
                                                if (str15 != null) {
                                                    map.put("Referer", str15);
                                                }
                                                b(eVar3, jVar3, map);
                                                if (xc.n.z(strH0, '|')) {
                                                    String strC3 = xc.n.c0('|', strH0, strH0);
                                                    strH0 = xc.n.h0(strH0, '|');
                                                    tVarY = xc.n.Y(strC3, new char[]{'&', '|'});
                                                    it2 = tVarY.f36277a.iterator();
                                                    while (it2.hasNext()) {
                                                        str10 = (String) tVarY.f36278b.invoke(it2.next());
                                                        if (xc.n.y(str10, ContainerUtils.KEY_VALUE_DELIMITER, false)) {
                                                            map.put(xc.n.h0(str10, '='), xc.n.c0('=', str10, str10));
                                                        }
                                                    }
                                                }
                                                cc.n nVar113 = g0.f588c;
                                                c7.r.a aVar11 = new c7.r.a();
                                                jVar2 = new com.google.android.exoplayer2.drm.j(strH0, aVar11);
                                                while (r0.hasNext()) {
                                                    jVar2.d((String) entry3.getKey(), (String) entry3.getValue());
                                                }
                                                it = map.entrySet().iterator();
                                                do {
                                                    if (it.hasNext()) {
                                                        next = strA4;
                                                        break;
                                                    }
                                                    next = it.next();
                                                } while (!xc.l.r((String) ((Map.Entry) next).getKey(), "User-Agent"));
                                                entry = (Map.Entry) next;
                                                if (entry != null) {
                                                    str9 = strA;
                                                } else {
                                                    str9 = strA;
                                                }
                                                aVar11.f5488c = str9;
                                                a aVar12 = new a(jVar2);
                                                HashMap map10 = new HashMap();
                                                UUID uuid10 = c5.f.f4985a;
                                                c7.s sVar12 = new c7.s();
                                                uuid2.getClass();
                                                bVar = new com.google.android.exoplayer2.drm.b(uuid2, aVar12, map10, false, new int[0], true, sVar12);
                                            }
                                            eVar2 = bVar;
                                            if (i0Var2 != null) {
                                                i0Var3 = i0Var2;
                                                i0Var3.f30007m = "unknown";
                                            } else {
                                                i0Var3 = i0Var2;
                                            }
                                            if (eVar3 != null) {
                                                if (jVar3 != null) {
                                                    strA5 = jVar3.a("d-d");
                                                } else {
                                                    strA5 = strA4;
                                                }
                                                if (strA5 == null) {
                                                    if (eVar3 != null) {
                                                        strA5 = eVar3.a("d-k");
                                                    } else {
                                                        strA5 = strA4;
                                                    }
                                                    if (strA5 == null) {
                                                        if (jVar3 != null) {
                                                            strA5 = jVar3.a("d-k");
                                                        } else {
                                                            strA5 = strA4;
                                                        }
                                                    }
                                                }
                                            } else {
                                                if (jVar3 != null) {
                                                    strA5 = jVar3.a("d-d");
                                                } else {
                                                    strA5 = strA4;
                                                }
                                                if (strA5 == null) {
                                                    if (eVar3 != null) {
                                                        strA5 = eVar3.a("d-k");
                                                    } else {
                                                        strA5 = strA4;
                                                    }
                                                    if (strA5 == null) {
                                                        if (jVar3 != null) {
                                                            strA5 = jVar3.a("d-k");
                                                        } else {
                                                            strA5 = strA4;
                                                        }
                                                    }
                                                }
                                            }
                                            if (strA5 != null) {
                                                strA6 = strA4;
                                            } else if (!xc.n.Z(strA5, '{')) {
                                                if (xc.n.z(strA5, ':')) {
                                                    cc.n nVar114 = g0.f588c;
                                                    strA6 = vh.q.a(xc.o.s0(32, xc.n.h0(strA5, ':')));
                                                } else {
                                                    length3 = strA5.length();
                                                    if (20 <= length3) {
                                                        i21 = 0;
                                                        while (true) {
                                                            if (i21 < strA5.length()) {
                                                                cCharAt = strA5.charAt(i21);
                                                                if ('A' <= cCharAt) {
                                                                    if ('0' <= cCharAt) {
                                                                    }
                                                                } else if ('0' <= cCharAt) {
                                                                }
                                                            } else {
                                                                cc.n nVar115 = g0.f588c;
                                                                sb2 = new StringBuilder(128);
                                                                c10 = 0;
                                                                bArrDecode = Base64.decode(strA5, 0);
                                                                length4 = bArrDecode.length;
                                                                i22 = 0;
                                                                while (i22 < length4) {
                                                                    Object[] objArr3 = new Object[1];
                                                                    objArr3[c10] = Byte.valueOf(bArrDecode[i22]);
                                                                    sb2.append(String.format("%02x", Arrays.copyOf(objArr3, 1)));
                                                                    i22++;
                                                                    c10 = 0;
                                                                }
                                                                strA6 = vh.q.a(sb2.toString());
                                                                cc.n nVar116 = g0.f588c;
                                                            }
                                                            i21++;
                                                        }
                                                    }
                                                    cc.n nVar117 = g0.f588c;
                                                    strA6 = strA4;
                                                }
                                            } else if (xc.n.z(strA5, ':')) {
                                                cc.n nVar118 = g0.f588c;
                                                strA6 = vh.q.a(xc.o.s0(32, xc.n.h0(strA5, ':')));
                                            } else {
                                                length3 = strA5.length();
                                                if (20 <= length3) {
                                                    i21 = 0;
                                                    while (true) {
                                                        if (i21 < strA5.length()) {
                                                            cCharAt = strA5.charAt(i21);
                                                            if ('A' <= cCharAt) {
                                                                if ('0' <= cCharAt) {
                                                                }
                                                            } else if ('0' <= cCharAt) {
                                                            }
                                                        } else {
                                                            cc.n nVar119 = g0.f588c;
                                                            sb2 = new StringBuilder(128);
                                                            c10 = 0;
                                                            bArrDecode = Base64.decode(strA5, 0);
                                                            length4 = bArrDecode.length;
                                                            i22 = 0;
                                                            while (i22 < length4) {
                                                                Object[] objArr4 = new Object[1];
                                                                objArr4[c10] = Byte.valueOf(bArrDecode[i22]);
                                                                sb2.append(String.format("%02x", Arrays.copyOf(objArr4, 1)));
                                                                i22++;
                                                                c10 = 0;
                                                            }
                                                            strA6 = vh.q.a(sb2.toString());
                                                            cc.n nVar1110 = g0.f588c;
                                                        }
                                                        i21++;
                                                    }
                                                }
                                                cc.n nVar1111 = g0.f588c;
                                                strA6 = strA4;
                                            }
                                            str11 = str19;
                                            if (str11.equals("hls")) {
                                                if (i0Var3 != null) {
                                                    i0Var3.f30007m = "hls";
                                                }
                                                l6.d dVar3 = new l6.d(i12);
                                                str12 = str6;
                                                if (eVar3 != null) {
                                                    if (jVar3 != null) {
                                                        strA7 = jVar3.a(str12);
                                                    } else {
                                                        strA7 = strA4;
                                                    }
                                                } else if (jVar3 != null) {
                                                    strA7 = jVar3.a(str12);
                                                } else {
                                                    strA7 = strA4;
                                                }
                                                if (eVar3 != null) {
                                                    if (jVar3 != null) {
                                                        strA8 = jVar3.a("d-k");
                                                    } else {
                                                        strA8 = strA4;
                                                    }
                                                } else if (jVar3 != null) {
                                                    strA8 = jVar3.a("d-k");
                                                } else {
                                                    strA8 = strA4;
                                                }
                                                str13 = str7;
                                                if (eVar3 == null) {
                                                    if (jVar3 != null) {
                                                        strA4 = jVar3.a(str13);
                                                    }
                                                } else if (jVar3 != null) {
                                                    strA4 = jVar3.a(str13);
                                                }
                                                factory3 = new HlsMediaSource.Factory(((!(strA7 == null && xc.n.y(strA7, str8, false)) && (strA4 != null || strA8 == null)) || strA6 == null) ? (c7.q) nVar.getValue() : new j((c7.q) nVar.getValue(), strA6));
                                                factory3.f9819f = new com.applovin.impl.sdk.nativeAd.c(eVar2);
                                                factory3.f9815b = dVar3;
                                                t0VarB3 = t0.b(uri);
                                                l6.c cVar8 = factory3.f9814a;
                                                t0VarB3.f5244b.getClass();
                                                aVar = factory3.f9816c;
                                                t0.f fVar6 = t0VarB3.f5244b;
                                                list7 = fVar6.f5269c;
                                                list8 = fVar6.f5269c;
                                                if (list7.isEmpty()) {
                                                    list9 = factory3.f9822i;
                                                } else {
                                                    list9 = list8;
                                                }
                                                cVar4 = aVar;
                                                if (!list9.isEmpty()) {
                                                    cVar4 = new m6.c(aVar, list9);
                                                }
                                                if (list8.isEmpty()) {
                                                    t0.b bVarA4 = t0VarB3.a();
                                                    bVarA4.b(list9);
                                                    t0VarB3 = bVarA4.a();
                                                }
                                                t0 t0Var4 = t0VarB3;
                                                l6.h hVar3 = factory3.f9815b;
                                                a1.h hVar4 = factory3.f9818e;
                                                com.google.android.exoplayer2.drm.e eVarA2 = factory3.f9819f.a(t0Var4);
                                                c7.s sVar13 = factory3.f9820g;
                                                factory3.f9817d.getClass();
                                                return new HlsMediaSource(t0Var4, cVar8, hVar3, hVar4, eVarA2, sVar13, new m6.b(cVar8, sVar13, cVar4), factory3.j, factory3.f9821h);
                                            }
                                            i23 = i12;
                                            if (str11.equals("ts")) {
                                                if (i0Var3 != null) {
                                                    i0Var3.f30007m = "ts";
                                                }
                                                fVar2 = new l5.f();
                                                if (mVar != null) {
                                                    synchronized (fVar2) {
                                                        fVar2.f27336a = true;
                                                    }
                                                }
                                                fVar2.d(i23);
                                                c7.q qVar2 = (c7.q) nVar.getValue();
                                                b0 b0Var4 = new b0(fVar2);
                                                c7.s sVar14 = new c7.s();
                                                t0 t0VarB8 = t0.b(uri);
                                                t0VarB8.f5244b.getClass();
                                                xVar = new x(t0VarB8, qVar2, b0Var4, eVar2, sVar14, 1048576);
                                            } else {
                                                if (str11.equals("mpd")) {
                                                    factory2 = new DashMediaSource.Factory((c7.q) nVar.getValue());
                                                    factory2.f9715c = new com.applovin.impl.sdk.nativeAd.c(eVar2);
                                                    factory2.f9720h = new b(strA6);
                                                    t0VarB2 = t0.b(uri);
                                                    j = factory2.f9718f;
                                                    t0.f fVar7 = t0VarB2.f5244b;
                                                    fVar7.getClass();
                                                    dVar = factory2.f9720h;
                                                    if (dVar == null) {
                                                        dVar = new k6.d();
                                                    }
                                                    list4 = fVar7.f5269c;
                                                    list5 = fVar7.f5269c;
                                                    if (list4.isEmpty()) {
                                                        list6 = factory2.f9721i;
                                                    } else {
                                                        list6 = list5;
                                                    }
                                                    if (list6.isEmpty()) {
                                                        cVar3 = new e6.c(dVar, list6);
                                                    } else {
                                                        cVar3 = dVar;
                                                    }
                                                    if (list5.isEmpty()) {
                                                        z10 = false;
                                                    } else {
                                                        z10 = false;
                                                    }
                                                    if (t0VarB2.f5245c.f5262a == -9223372036854775807L) {
                                                        z11 = false;
                                                    } else {
                                                        z11 = false;
                                                    }
                                                    if (z10) {
                                                        bVarA = t0VarB2.a();
                                                        if (z10) {
                                                            bVarA.b(list6);
                                                        }
                                                        if (z11) {
                                                            bVarA.j = j;
                                                        }
                                                        t0VarB2 = bVarA.a();
                                                    } else {
                                                        bVarA = t0VarB2.a();
                                                        if (z10) {
                                                            bVarA.b(list6);
                                                        }
                                                        if (z11) {
                                                            bVarA.j = j;
                                                        }
                                                        t0VarB2 = bVarA.a();
                                                    }
                                                    t0 t0Var5 = t0VarB2;
                                                    return new DashMediaSource(t0Var5, factory2.f9714b, cVar3, factory2.f9713a, factory2.f9716d, factory2.f9715c.a(t0Var5), factory2.f9717e, factory2.f9719g);
                                                }
                                                if (str11.equals("ss")) {
                                                    factory = new SsMediaSource.Factory((c7.q) nVar.getValue());
                                                    factory.f9962d = new com.applovin.impl.sdk.nativeAd.c(eVar2);
                                                    factory.f9965g = new l(strA6);
                                                    t0VarB = t0.b(uri);
                                                    t0.f fVar8 = t0VarB.f5244b;
                                                    fVar8.getClass();
                                                    bVar2 = factory.f9965g;
                                                    if (bVar2 == null) {
                                                        bVar2 = new q6.b();
                                                    }
                                                    list = fVar8.f5269c;
                                                    list2 = fVar8.f5269c;
                                                    if (list.isEmpty()) {
                                                        list3 = list2;
                                                    } else {
                                                        list3 = factory.f9966h;
                                                    }
                                                    if (list3.isEmpty()) {
                                                        cVar2 = new e6.c(bVar2, list3);
                                                    } else {
                                                        cVar2 = bVar2;
                                                    }
                                                    if (list2.isEmpty()) {
                                                        t0.b bVarA5 = t0VarB.a();
                                                        bVarA5.b(list3);
                                                        t0VarB = bVarA5.a();
                                                    }
                                                    t0 t0Var6 = t0VarB;
                                                    return new SsMediaSource(t0Var6, factory.f9960b, cVar2, factory.f9959a, factory.f9961c, factory.f9962d.a(t0Var6), factory.f9963e, factory.f9964f);
                                                }
                                                if (str11.equals("rtsp")) {
                                                    RtspMediaSource.Factory factory5 = new RtspMediaSource.Factory();
                                                    factory5.f9839a = strA;
                                                    t0 t0VarB9 = t0.b(uri);
                                                    t0VarB9.f5244b.getClass();
                                                    return new RtspMediaSource(t0VarB9, new com.google.android.exoplayer2.source.rtsp.l(), factory5.f9839a);
                                                }
                                                if (str11.equals("rtp")) {
                                                    c7.i.a aVar13 = (c7.i.a) nVar2.getValue();
                                                    b0 b0Var5 = new b0(new androidx.transition.j(11));
                                                    h5.c cVar9 = new h5.c();
                                                    c7.s sVar15 = new c7.s();
                                                    t0 t0VarB10 = t0.b(uri);
                                                    t0VarB10.f5244b.getClass();
                                                    return new x(t0VarB10, aVar13, b0Var5, cVar9.a(t0VarB10), sVar15, 1048576);
                                                }
                                                if (str11.equals("udp")) {
                                                    throw new IllegalArgumentException(a9.a.e("sourceType ", qg.c.a(str2), " ", qg.c.a(str11)));
                                                }
                                                fVar = new l5.f();
                                                if (mVar != null) {
                                                    fVar.c();
                                                }
                                                fVar.d(i23);
                                                c7.i.a aVar14 = (c7.i.a) nVar2.getValue();
                                                b0 b0Var6 = new b0(fVar);
                                                c7.s sVar16 = new c7.s();
                                                t0 t0VarB11 = t0.b(uri);
                                                t0VarB11.f5244b.getClass();
                                                xVar = new x(t0VarB11, aVar14, b0Var6, eVar2, sVar16, 1048576);
                                            }
                                            return xVar;
                                        }
                                    }
                                    StringBuilder sb4 = new StringBuilder("{\"keys\":[");
                                    arrayList = new ArrayList(linkedHashMap.size());
                                    it3 = linkedHashMap.entrySet().iterator();
                                    while (it3.hasNext()) {
                                        Map.Entry entry4 = (Map.Entry) it3.next();
                                        charSequence = (CharSequence) entry4.getKey();
                                        try {
                                            b5.i.a(2, 2);
                                            length = charSequence.length();
                                            int i27 = length / 2;
                                            if (length % 2 == 0) {
                                                i13 = 0;
                                            } else {
                                                i13 = 1;
                                            }
                                            Iterator it6 = it3;
                                            str7 = str18;
                                            try {
                                                arrayList2 = new ArrayList(i27 + i13);
                                                i14 = 0;
                                                while (i14 >= 0 && i14 < length) {
                                                    str6 = str17;
                                                    i20 = i14 + 2;
                                                    if (i20 >= 0 || i20 > length) {
                                                        i20 = length;
                                                    }
                                                    try {
                                                        arrayList2.add(charSequence.subSequence(i14, i20).toString());
                                                        i14 = i20;
                                                        str17 = str6;
                                                    } catch (Exception e12) {
                                                        e = e12;
                                                        i12 = i11;
                                                        strA4 = null;
                                                        g0.b(e, null);
                                                        bytes = strA4;
                                                        if (bytes != null) {
                                                            h5.a.f23831b.set(bytes);
                                                            HashMap map11 = new HashMap();
                                                            UUID uuid11 = c5.f.f4985a;
                                                            c7.s sVar17 = new c7.s();
                                                            uuid2.getClass();
                                                            bVar = new com.google.android.exoplayer2.drm.b(uuid2, new com.google.android.exoplayer2.drm.k(bytes), map11, true, new int[0], true, sVar17);
                                                        } else {
                                                            if (strA3 == null) {
                                                                strA3 = "http://localhost/";
                                                            }
                                                            strH0 = strA3;
                                                            map = new HashMap();
                                                            if (str15 != null) {
                                                                map.put("Referer", str15);
                                                            }
                                                            b(eVar3, jVar3, map);
                                                            if (xc.n.z(strH0, '|')) {
                                                                String strC4 = xc.n.c0('|', strH0, strH0);
                                                                strH0 = xc.n.h0(strH0, '|');
                                                                tVarY = xc.n.Y(strC4, new char[]{'&', '|'});
                                                                it2 = tVarY.f36277a.iterator();
                                                                while (it2.hasNext()) {
                                                                    str10 = (String) tVarY.f36278b.invoke(it2.next());
                                                                    if (xc.n.y(str10, ContainerUtils.KEY_VALUE_DELIMITER, false)) {
                                                                        map.put(xc.n.h0(str10, '='), xc.n.c0('=', str10, str10));
                                                                    }
                                                                }
                                                            }
                                                            cc.n nVar1112 = g0.f588c;
                                                            c7.r.a aVar15 = new c7.r.a();
                                                            jVar2 = new com.google.android.exoplayer2.drm.j(strH0, aVar15);
                                                            while (r0.hasNext()) {
                                                                jVar2.d((String) entry3.getKey(), (String) entry3.getValue());
                                                            }
                                                            it = map.entrySet().iterator();
                                                            do {
                                                                if (it.hasNext()) {
                                                                    next = strA4;
                                                                    break;
                                                                }
                                                                next = it.next();
                                                            } while (!xc.l.r((String) ((Map.Entry) next).getKey(), "User-Agent"));
                                                            entry = (Map.Entry) next;
                                                            if (entry != null) {
                                                                str9 = strA;
                                                            } else {
                                                                str9 = strA;
                                                            }
                                                            aVar15.f5488c = str9;
                                                            a aVar16 = new a(jVar2);
                                                            HashMap map12 = new HashMap();
                                                            UUID uuid12 = c5.f.f4985a;
                                                            c7.s sVar18 = new c7.s();
                                                            uuid2.getClass();
                                                            bVar = new com.google.android.exoplayer2.drm.b(uuid2, aVar16, map12, false, new int[0], true, sVar18);
                                                        }
                                                        eVar2 = bVar;
                                                        if (i0Var2 != null) {
                                                            i0Var3 = i0Var2;
                                                            i0Var3.f30007m = "unknown";
                                                        } else {
                                                            i0Var3 = i0Var2;
                                                        }
                                                        if (eVar3 != null) {
                                                            if (jVar3 != null) {
                                                                strA5 = jVar3.a("d-d");
                                                            } else {
                                                                strA5 = strA4;
                                                            }
                                                            if (strA5 == null) {
                                                                if (eVar3 != null) {
                                                                    strA5 = eVar3.a("d-k");
                                                                } else {
                                                                    strA5 = strA4;
                                                                }
                                                                if (strA5 == null) {
                                                                    if (jVar3 != null) {
                                                                        strA5 = jVar3.a("d-k");
                                                                    } else {
                                                                        strA5 = strA4;
                                                                    }
                                                                }
                                                            }
                                                        } else {
                                                            if (jVar3 != null) {
                                                                strA5 = jVar3.a("d-d");
                                                            } else {
                                                                strA5 = strA4;
                                                            }
                                                            if (strA5 == null) {
                                                                if (eVar3 != null) {
                                                                    strA5 = eVar3.a("d-k");
                                                                } else {
                                                                    strA5 = strA4;
                                                                }
                                                                if (strA5 == null) {
                                                                    if (jVar3 != null) {
                                                                        strA5 = jVar3.a("d-k");
                                                                    } else {
                                                                        strA5 = strA4;
                                                                    }
                                                                }
                                                            }
                                                        }
                                                        if (strA5 != null) {
                                                            strA6 = strA4;
                                                        } else if (!xc.n.Z(strA5, '{')) {
                                                            if (xc.n.z(strA5, ':')) {
                                                                cc.n nVar1113 = g0.f588c;
                                                                strA6 = vh.q.a(xc.o.s0(32, xc.n.h0(strA5, ':')));
                                                            } else {
                                                                length3 = strA5.length();
                                                                if (20 <= length3) {
                                                                    i21 = 0;
                                                                    while (true) {
                                                                        if (i21 < strA5.length()) {
                                                                            cCharAt = strA5.charAt(i21);
                                                                            if ('A' <= cCharAt) {
                                                                                if ('0' <= cCharAt) {
                                                                                }
                                                                            } else if ('0' <= cCharAt) {
                                                                            }
                                                                        } else {
                                                                            cc.n nVar1114 = g0.f588c;
                                                                            sb2 = new StringBuilder(128);
                                                                            c10 = 0;
                                                                            bArrDecode = Base64.decode(strA5, 0);
                                                                            length4 = bArrDecode.length;
                                                                            i22 = 0;
                                                                            while (i22 < length4) {
                                                                                Object[] objArr5 = new Object[1];
                                                                                objArr5[c10] = Byte.valueOf(bArrDecode[i22]);
                                                                                sb2.append(String.format("%02x", Arrays.copyOf(objArr5, 1)));
                                                                                i22++;
                                                                                c10 = 0;
                                                                            }
                                                                            strA6 = vh.q.a(sb2.toString());
                                                                            cc.n nVar1115 = g0.f588c;
                                                                        }
                                                                        i21++;
                                                                    }
                                                                }
                                                                cc.n nVar1116 = g0.f588c;
                                                                strA6 = strA4;
                                                            }
                                                        } else if (xc.n.z(strA5, ':')) {
                                                            cc.n nVar1117 = g0.f588c;
                                                            strA6 = vh.q.a(xc.o.s0(32, xc.n.h0(strA5, ':')));
                                                        } else {
                                                            length3 = strA5.length();
                                                            if (20 <= length3) {
                                                                i21 = 0;
                                                                while (true) {
                                                                    if (i21 < strA5.length()) {
                                                                        cCharAt = strA5.charAt(i21);
                                                                        if ('A' <= cCharAt) {
                                                                            if ('0' <= cCharAt) {
                                                                            }
                                                                        } else if ('0' <= cCharAt) {
                                                                        }
                                                                    } else {
                                                                        cc.n nVar1118 = g0.f588c;
                                                                        sb2 = new StringBuilder(128);
                                                                        c10 = 0;
                                                                        bArrDecode = Base64.decode(strA5, 0);
                                                                        length4 = bArrDecode.length;
                                                                        i22 = 0;
                                                                        while (i22 < length4) {
                                                                            Object[] objArr6 = new Object[1];
                                                                            objArr6[c10] = Byte.valueOf(bArrDecode[i22]);
                                                                            sb2.append(String.format("%02x", Arrays.copyOf(objArr6, 1)));
                                                                            i22++;
                                                                            c10 = 0;
                                                                        }
                                                                        strA6 = vh.q.a(sb2.toString());
                                                                        cc.n nVar1119 = g0.f588c;
                                                                    }
                                                                    i21++;
                                                                }
                                                            }
                                                            cc.n nVar11110 = g0.f588c;
                                                            strA6 = strA4;
                                                        }
                                                        str11 = str19;
                                                        if (str11.equals("hls")) {
                                                            if (i0Var3 != null) {
                                                                i0Var3.f30007m = "hls";
                                                            }
                                                            l6.d dVar4 = new l6.d(i12);
                                                            str12 = str6;
                                                            if (eVar3 != null) {
                                                                if (jVar3 != null) {
                                                                    strA7 = jVar3.a(str12);
                                                                } else {
                                                                    strA7 = strA4;
                                                                }
                                                            } else if (jVar3 != null) {
                                                                strA7 = jVar3.a(str12);
                                                            } else {
                                                                strA7 = strA4;
                                                            }
                                                            if (eVar3 != null) {
                                                                if (jVar3 != null) {
                                                                    strA8 = jVar3.a("d-k");
                                                                } else {
                                                                    strA8 = strA4;
                                                                }
                                                            } else if (jVar3 != null) {
                                                                strA8 = jVar3.a("d-k");
                                                            } else {
                                                                strA8 = strA4;
                                                            }
                                                            str13 = str7;
                                                            if (eVar3 == null) {
                                                                if (jVar3 != null) {
                                                                    strA4 = jVar3.a(str13);
                                                                }
                                                            } else if (jVar3 != null) {
                                                                strA4 = jVar3.a(str13);
                                                            }
                                                            factory3 = new HlsMediaSource.Factory(((!(strA7 == null && xc.n.y(strA7, str8, false)) && (strA4 != null || strA8 == null)) || strA6 == null) ? (c7.q) nVar.getValue() : new j((c7.q) nVar.getValue(), strA6));
                                                            factory3.f9819f = new com.applovin.impl.sdk.nativeAd.c(eVar2);
                                                            factory3.f9815b = dVar4;
                                                            t0VarB3 = t0.b(uri);
                                                            l6.c cVar10 = factory3.f9814a;
                                                            t0VarB3.f5244b.getClass();
                                                            aVar = factory3.f9816c;
                                                            t0.f fVar9 = t0VarB3.f5244b;
                                                            list7 = fVar9.f5269c;
                                                            list8 = fVar9.f5269c;
                                                            if (list7.isEmpty()) {
                                                                list9 = factory3.f9822i;
                                                            } else {
                                                                list9 = list8;
                                                            }
                                                            cVar4 = aVar;
                                                            if (!list9.isEmpty()) {
                                                                cVar4 = new m6.c(aVar, list9);
                                                            }
                                                            if (list8.isEmpty()) {
                                                                t0.b bVarA6 = t0VarB3.a();
                                                                bVarA6.b(list9);
                                                                t0VarB3 = bVarA6.a();
                                                            }
                                                            t0 t0Var7 = t0VarB3;
                                                            l6.h hVar5 = factory3.f9815b;
                                                            a1.h hVar6 = factory3.f9818e;
                                                            com.google.android.exoplayer2.drm.e eVarA3 = factory3.f9819f.a(t0Var7);
                                                            c7.s sVar19 = factory3.f9820g;
                                                            factory3.f9817d.getClass();
                                                            return new HlsMediaSource(t0Var7, cVar10, hVar5, hVar6, eVarA3, sVar19, new m6.b(cVar10, sVar19, cVar4), factory3.j, factory3.f9821h);
                                                        }
                                                        i23 = i12;
                                                        if (str11.equals("ts")) {
                                                            if (i0Var3 != null) {
                                                                i0Var3.f30007m = "ts";
                                                            }
                                                            fVar2 = new l5.f();
                                                            if (mVar != null) {
                                                                synchronized (fVar2) {
                                                                    fVar2.f27336a = true;
                                                                }
                                                            }
                                                            fVar2.d(i23);
                                                            c7.q qVar3 = (c7.q) nVar.getValue();
                                                            b0 b0Var7 = new b0(fVar2);
                                                            c7.s sVar110 = new c7.s();
                                                            t0 t0VarB12 = t0.b(uri);
                                                            t0VarB12.f5244b.getClass();
                                                            xVar = new x(t0VarB12, qVar3, b0Var7, eVar2, sVar110, 1048576);
                                                        } else {
                                                            if (str11.equals("mpd")) {
                                                                factory2 = new DashMediaSource.Factory((c7.q) nVar.getValue());
                                                                factory2.f9715c = new com.applovin.impl.sdk.nativeAd.c(eVar2);
                                                                factory2.f9720h = new b(strA6);
                                                                t0VarB2 = t0.b(uri);
                                                                j = factory2.f9718f;
                                                                t0.f fVar10 = t0VarB2.f5244b;
                                                                fVar10.getClass();
                                                                dVar = factory2.f9720h;
                                                                if (dVar == null) {
                                                                    dVar = new k6.d();
                                                                }
                                                                list4 = fVar10.f5269c;
                                                                list5 = fVar10.f5269c;
                                                                if (list4.isEmpty()) {
                                                                    list6 = factory2.f9721i;
                                                                } else {
                                                                    list6 = list5;
                                                                }
                                                                if (list6.isEmpty()) {
                                                                    cVar3 = new e6.c(dVar, list6);
                                                                } else {
                                                                    cVar3 = dVar;
                                                                }
                                                                if (list5.isEmpty()) {
                                                                    z10 = false;
                                                                } else {
                                                                    z10 = false;
                                                                }
                                                                if (t0VarB2.f5245c.f5262a == -9223372036854775807L) {
                                                                    z11 = false;
                                                                } else {
                                                                    z11 = false;
                                                                }
                                                                if (z10) {
                                                                    bVarA = t0VarB2.a();
                                                                    if (z10) {
                                                                        bVarA.b(list6);
                                                                    }
                                                                    if (z11) {
                                                                        bVarA.j = j;
                                                                    }
                                                                    t0VarB2 = bVarA.a();
                                                                } else {
                                                                    bVarA = t0VarB2.a();
                                                                    if (z10) {
                                                                        bVarA.b(list6);
                                                                    }
                                                                    if (z11) {
                                                                        bVarA.j = j;
                                                                    }
                                                                    t0VarB2 = bVarA.a();
                                                                }
                                                                t0 t0Var8 = t0VarB2;
                                                                return new DashMediaSource(t0Var8, factory2.f9714b, cVar3, factory2.f9713a, factory2.f9716d, factory2.f9715c.a(t0Var8), factory2.f9717e, factory2.f9719g);
                                                            }
                                                            if (str11.equals("ss")) {
                                                                factory = new SsMediaSource.Factory((c7.q) nVar.getValue());
                                                                factory.f9962d = new com.applovin.impl.sdk.nativeAd.c(eVar2);
                                                                factory.f9965g = new l(strA6);
                                                                t0VarB = t0.b(uri);
                                                                t0.f fVar11 = t0VarB.f5244b;
                                                                fVar11.getClass();
                                                                bVar2 = factory.f9965g;
                                                                if (bVar2 == null) {
                                                                    bVar2 = new q6.b();
                                                                }
                                                                list = fVar11.f5269c;
                                                                list2 = fVar11.f5269c;
                                                                if (list.isEmpty()) {
                                                                    list3 = list2;
                                                                } else {
                                                                    list3 = factory.f9966h;
                                                                }
                                                                if (list3.isEmpty()) {
                                                                    cVar2 = new e6.c(bVar2, list3);
                                                                } else {
                                                                    cVar2 = bVar2;
                                                                }
                                                                if (list2.isEmpty()) {
                                                                    t0.b bVarA7 = t0VarB.a();
                                                                    bVarA7.b(list3);
                                                                    t0VarB = bVarA7.a();
                                                                }
                                                                t0 t0Var9 = t0VarB;
                                                                return new SsMediaSource(t0Var9, factory.f9960b, cVar2, factory.f9959a, factory.f9961c, factory.f9962d.a(t0Var9), factory.f9963e, factory.f9964f);
                                                            }
                                                            if (str11.equals("rtsp")) {
                                                                RtspMediaSource.Factory factory6 = new RtspMediaSource.Factory();
                                                                factory6.f9839a = strA;
                                                                t0 t0VarB13 = t0.b(uri);
                                                                t0VarB13.f5244b.getClass();
                                                                return new RtspMediaSource(t0VarB13, new com.google.android.exoplayer2.source.rtsp.l(), factory6.f9839a);
                                                            }
                                                            if (str11.equals("rtp")) {
                                                                c7.i.a aVar17 = (c7.i.a) nVar2.getValue();
                                                                b0 b0Var8 = new b0(new androidx.transition.j(11));
                                                                h5.c cVar11 = new h5.c();
                                                                c7.s sVar111 = new c7.s();
                                                                t0 t0VarB14 = t0.b(uri);
                                                                t0VarB14.f5244b.getClass();
                                                                return new x(t0VarB14, aVar17, b0Var8, cVar11.a(t0VarB14), sVar111, 1048576);
                                                            }
                                                            if (str11.equals("udp")) {
                                                                throw new IllegalArgumentException(a9.a.e("sourceType ", qg.c.a(str2), " ", qg.c.a(str11)));
                                                            }
                                                            fVar = new l5.f();
                                                            if (mVar != null) {
                                                                fVar.c();
                                                            }
                                                            fVar.d(i23);
                                                            c7.i.a aVar18 = (c7.i.a) nVar2.getValue();
                                                            b0 b0Var9 = new b0(fVar);
                                                            c7.s sVar112 = new c7.s();
                                                            t0 t0VarB15 = t0.b(uri);
                                                            t0VarB15.f5244b.getClass();
                                                            xVar = new x(t0VarB15, aVar18, b0Var9, eVar2, sVar112, 1048576);
                                                        }
                                                        return xVar;
                                                    }
                                                }
                                                str6 = str17;
                                                try {
                                                    arrayList3 = new ArrayList(dc.m.O(arrayList2));
                                                    i15 = 0;
                                                    while (i15 < size) {
                                                        Object obj3 = arrayList2.get(i15);
                                                        i15++;
                                                        a4.c.e(16);
                                                        arrayList3.add(Byte.valueOf((byte) Integer.parseInt((String) obj3, 16)));
                                                    }
                                                    String strEncodeToString2 = Base64.encodeToString(dc.s.u0(arrayList3), 11);
                                                    charSequence2 = (CharSequence) entry4.getValue();
                                                    try {
                                                        b5.i.a(2, 2);
                                                        length2 = charSequence2.length();
                                                        int i28 = length2 / 2;
                                                        if (length2 % 2 == 0) {
                                                            i16 = 0;
                                                        } else {
                                                            i16 = 1;
                                                        }
                                                        arrayList4 = new ArrayList(i28 + i16);
                                                        i17 = 0;
                                                        while (i17 >= 0 && i17 < length2) {
                                                            i12 = i11;
                                                            i19 = i17 + 2;
                                                            if (i19 < 0 && i19 <= length2) {
                                                                length2 = i19;
                                                            }
                                                            try {
                                                                arrayList4.add(charSequence2.subSequence(i17, length2).toString());
                                                                i17 = i19;
                                                                length2 = length2;
                                                                i11 = i12;
                                                            } catch (Exception e13) {
                                                                e = e13;
                                                                strA4 = null;
                                                                g0.b(e, null);
                                                                bytes = strA4;
                                                                if (bytes != null) {
                                                                    h5.a.f23831b.set(bytes);
                                                                    HashMap map13 = new HashMap();
                                                                    UUID uuid13 = c5.f.f4985a;
                                                                    c7.s sVar113 = new c7.s();
                                                                    uuid2.getClass();
                                                                    bVar = new com.google.android.exoplayer2.drm.b(uuid2, new com.google.android.exoplayer2.drm.k(bytes), map13, true, new int[0], true, sVar113);
                                                                } else {
                                                                    if (strA3 == null) {
                                                                        strA3 = "http://localhost/";
                                                                    }
                                                                    strH0 = strA3;
                                                                    map = new HashMap();
                                                                    if (str15 != null) {
                                                                        map.put("Referer", str15);
                                                                    }
                                                                    b(eVar3, jVar3, map);
                                                                    if (xc.n.z(strH0, '|')) {
                                                                        String strC5 = xc.n.c0('|', strH0, strH0);
                                                                        strH0 = xc.n.h0(strH0, '|');
                                                                        tVarY = xc.n.Y(strC5, new char[]{'&', '|'});
                                                                        it2 = tVarY.f36277a.iterator();
                                                                        while (it2.hasNext()) {
                                                                            str10 = (String) tVarY.f36278b.invoke(it2.next());
                                                                            if (xc.n.y(str10, ContainerUtils.KEY_VALUE_DELIMITER, false)) {
                                                                                map.put(xc.n.h0(str10, '='), xc.n.c0('=', str10, str10));
                                                                            }
                                                                        }
                                                                    }
                                                                    cc.n nVar11111 = g0.f588c;
                                                                    c7.r.a aVar19 = new c7.r.a();
                                                                    jVar2 = new com.google.android.exoplayer2.drm.j(strH0, aVar19);
                                                                    while (r0.hasNext()) {
                                                                        jVar2.d((String) entry3.getKey(), (String) entry3.getValue());
                                                                    }
                                                                    it = map.entrySet().iterator();
                                                                    do {
                                                                        if (it.hasNext()) {
                                                                            next = strA4;
                                                                            break;
                                                                        }
                                                                        next = it.next();
                                                                    } while (!xc.l.r((String) ((Map.Entry) next).getKey(), "User-Agent"));
                                                                    entry = (Map.Entry) next;
                                                                    if (entry != null) {
                                                                        str9 = strA;
                                                                    } else {
                                                                        str9 = strA;
                                                                    }
                                                                    aVar19.f5488c = str9;
                                                                    a aVar110 = new a(jVar2);
                                                                    HashMap map14 = new HashMap();
                                                                    UUID uuid14 = c5.f.f4985a;
                                                                    c7.s sVar114 = new c7.s();
                                                                    uuid2.getClass();
                                                                    bVar = new com.google.android.exoplayer2.drm.b(uuid2, aVar110, map14, false, new int[0], true, sVar114);
                                                                }
                                                                eVar2 = bVar;
                                                                if (i0Var2 != null) {
                                                                    i0Var3 = i0Var2;
                                                                    i0Var3.f30007m = "unknown";
                                                                } else {
                                                                    i0Var3 = i0Var2;
                                                                }
                                                                if (eVar3 != null) {
                                                                    if (jVar3 != null) {
                                                                        strA5 = jVar3.a("d-d");
                                                                    } else {
                                                                        strA5 = strA4;
                                                                    }
                                                                    if (strA5 == null) {
                                                                        if (eVar3 != null) {
                                                                            strA5 = eVar3.a("d-k");
                                                                        } else {
                                                                            strA5 = strA4;
                                                                        }
                                                                        if (strA5 == null) {
                                                                            if (jVar3 != null) {
                                                                                strA5 = jVar3.a("d-k");
                                                                            } else {
                                                                                strA5 = strA4;
                                                                            }
                                                                        }
                                                                    }
                                                                } else {
                                                                    if (jVar3 != null) {
                                                                        strA5 = jVar3.a("d-d");
                                                                    } else {
                                                                        strA5 = strA4;
                                                                    }
                                                                    if (strA5 == null) {
                                                                        if (eVar3 != null) {
                                                                            strA5 = eVar3.a("d-k");
                                                                        } else {
                                                                            strA5 = strA4;
                                                                        }
                                                                        if (strA5 == null) {
                                                                            if (jVar3 != null) {
                                                                                strA5 = jVar3.a("d-k");
                                                                            } else {
                                                                                strA5 = strA4;
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                if (strA5 != null) {
                                                                    strA6 = strA4;
                                                                } else if (!xc.n.Z(strA5, '{')) {
                                                                    if (xc.n.z(strA5, ':')) {
                                                                        cc.n nVar11112 = g0.f588c;
                                                                        strA6 = vh.q.a(xc.o.s0(32, xc.n.h0(strA5, ':')));
                                                                    } else {
                                                                        length3 = strA5.length();
                                                                        if (20 <= length3) {
                                                                            i21 = 0;
                                                                            while (true) {
                                                                                if (i21 < strA5.length()) {
                                                                                    cCharAt = strA5.charAt(i21);
                                                                                    if ('A' <= cCharAt) {
                                                                                        if ('0' <= cCharAt) {
                                                                                        }
                                                                                    } else if ('0' <= cCharAt) {
                                                                                    }
                                                                                } else {
                                                                                    cc.n nVar11113 = g0.f588c;
                                                                                    sb2 = new StringBuilder(128);
                                                                                    c10 = 0;
                                                                                    bArrDecode = Base64.decode(strA5, 0);
                                                                                    length4 = bArrDecode.length;
                                                                                    i22 = 0;
                                                                                    while (i22 < length4) {
                                                                                        Object[] objArr7 = new Object[1];
                                                                                        objArr7[c10] = Byte.valueOf(bArrDecode[i22]);
                                                                                        sb2.append(String.format("%02x", Arrays.copyOf(objArr7, 1)));
                                                                                        i22++;
                                                                                        c10 = 0;
                                                                                    }
                                                                                    strA6 = vh.q.a(sb2.toString());
                                                                                    cc.n nVar11114 = g0.f588c;
                                                                                }
                                                                                i21++;
                                                                            }
                                                                        }
                                                                        cc.n nVar11115 = g0.f588c;
                                                                        strA6 = strA4;
                                                                    }
                                                                } else if (xc.n.z(strA5, ':')) {
                                                                    cc.n nVar11116 = g0.f588c;
                                                                    strA6 = vh.q.a(xc.o.s0(32, xc.n.h0(strA5, ':')));
                                                                } else {
                                                                    length3 = strA5.length();
                                                                    if (20 <= length3) {
                                                                        i21 = 0;
                                                                        while (true) {
                                                                            if (i21 < strA5.length()) {
                                                                                cCharAt = strA5.charAt(i21);
                                                                                if ('A' <= cCharAt) {
                                                                                    if ('0' <= cCharAt) {
                                                                                    }
                                                                                } else if ('0' <= cCharAt) {
                                                                                }
                                                                            } else {
                                                                                cc.n nVar11117 = g0.f588c;
                                                                                sb2 = new StringBuilder(128);
                                                                                c10 = 0;
                                                                                bArrDecode = Base64.decode(strA5, 0);
                                                                                length4 = bArrDecode.length;
                                                                                i22 = 0;
                                                                                while (i22 < length4) {
                                                                                    Object[] objArr8 = new Object[1];
                                                                                    objArr8[c10] = Byte.valueOf(bArrDecode[i22]);
                                                                                    sb2.append(String.format("%02x", Arrays.copyOf(objArr8, 1)));
                                                                                    i22++;
                                                                                    c10 = 0;
                                                                                }
                                                                                strA6 = vh.q.a(sb2.toString());
                                                                                cc.n nVar11118 = g0.f588c;
                                                                            }
                                                                            i21++;
                                                                        }
                                                                    }
                                                                    cc.n nVar11119 = g0.f588c;
                                                                    strA6 = strA4;
                                                                }
                                                                str11 = str19;
                                                                if (str11.equals("hls")) {
                                                                    if (i0Var3 != null) {
                                                                        i0Var3.f30007m = "hls";
                                                                    }
                                                                    l6.d dVar5 = new l6.d(i12);
                                                                    str12 = str6;
                                                                    if (eVar3 != null) {
                                                                        if (jVar3 != null) {
                                                                            strA7 = jVar3.a(str12);
                                                                        } else {
                                                                            strA7 = strA4;
                                                                        }
                                                                    } else if (jVar3 != null) {
                                                                        strA7 = jVar3.a(str12);
                                                                    } else {
                                                                        strA7 = strA4;
                                                                    }
                                                                    if (eVar3 != null) {
                                                                        if (jVar3 != null) {
                                                                            strA8 = jVar3.a("d-k");
                                                                        } else {
                                                                            strA8 = strA4;
                                                                        }
                                                                    } else if (jVar3 != null) {
                                                                        strA8 = jVar3.a("d-k");
                                                                    } else {
                                                                        strA8 = strA4;
                                                                    }
                                                                    str13 = str7;
                                                                    if (eVar3 == null) {
                                                                        if (jVar3 != null) {
                                                                            strA4 = jVar3.a(str13);
                                                                        }
                                                                    } else if (jVar3 != null) {
                                                                        strA4 = jVar3.a(str13);
                                                                    }
                                                                    factory3 = new HlsMediaSource.Factory(((!(strA7 == null && xc.n.y(strA7, str8, false)) && (strA4 != null || strA8 == null)) || strA6 == null) ? (c7.q) nVar.getValue() : new j((c7.q) nVar.getValue(), strA6));
                                                                    factory3.f9819f = new com.applovin.impl.sdk.nativeAd.c(eVar2);
                                                                    factory3.f9815b = dVar5;
                                                                    t0VarB3 = t0.b(uri);
                                                                    l6.c cVar12 = factory3.f9814a;
                                                                    t0VarB3.f5244b.getClass();
                                                                    aVar = factory3.f9816c;
                                                                    t0.f fVar12 = t0VarB3.f5244b;
                                                                    list7 = fVar12.f5269c;
                                                                    list8 = fVar12.f5269c;
                                                                    if (list7.isEmpty()) {
                                                                        list9 = factory3.f9822i;
                                                                    } else {
                                                                        list9 = list8;
                                                                    }
                                                                    cVar4 = aVar;
                                                                    if (!list9.isEmpty()) {
                                                                        cVar4 = new m6.c(aVar, list9);
                                                                    }
                                                                    if (list8.isEmpty()) {
                                                                        t0.b bVarA8 = t0VarB3.a();
                                                                        bVarA8.b(list9);
                                                                        t0VarB3 = bVarA8.a();
                                                                    }
                                                                    t0 t0Var10 = t0VarB3;
                                                                    l6.h hVar7 = factory3.f9815b;
                                                                    a1.h hVar8 = factory3.f9818e;
                                                                    com.google.android.exoplayer2.drm.e eVarA4 = factory3.f9819f.a(t0Var10);
                                                                    c7.s sVar115 = factory3.f9820g;
                                                                    factory3.f9817d.getClass();
                                                                    return new HlsMediaSource(t0Var10, cVar12, hVar7, hVar8, eVarA4, sVar115, new m6.b(cVar12, sVar115, cVar4), factory3.j, factory3.f9821h);
                                                                }
                                                                i23 = i12;
                                                                if (str11.equals("ts")) {
                                                                    if (i0Var3 != null) {
                                                                        i0Var3.f30007m = "ts";
                                                                    }
                                                                    fVar2 = new l5.f();
                                                                    if (mVar != null) {
                                                                        synchronized (fVar2) {
                                                                            fVar2.f27336a = true;
                                                                        }
                                                                    }
                                                                    fVar2.d(i23);
                                                                    c7.q qVar4 = (c7.q) nVar.getValue();
                                                                    b0 b0Var10 = new b0(fVar2);
                                                                    c7.s sVar116 = new c7.s();
                                                                    t0 t0VarB16 = t0.b(uri);
                                                                    t0VarB16.f5244b.getClass();
                                                                    xVar = new x(t0VarB16, qVar4, b0Var10, eVar2, sVar116, 1048576);
                                                                } else {
                                                                    if (str11.equals("mpd")) {
                                                                        factory2 = new DashMediaSource.Factory((c7.q) nVar.getValue());
                                                                        factory2.f9715c = new com.applovin.impl.sdk.nativeAd.c(eVar2);
                                                                        factory2.f9720h = new b(strA6);
                                                                        t0VarB2 = t0.b(uri);
                                                                        j = factory2.f9718f;
                                                                        t0.f fVar13 = t0VarB2.f5244b;
                                                                        fVar13.getClass();
                                                                        dVar = factory2.f9720h;
                                                                        if (dVar == null) {
                                                                            dVar = new k6.d();
                                                                        }
                                                                        list4 = fVar13.f5269c;
                                                                        list5 = fVar13.f5269c;
                                                                        if (list4.isEmpty()) {
                                                                            list6 = factory2.f9721i;
                                                                        } else {
                                                                            list6 = list5;
                                                                        }
                                                                        if (list6.isEmpty()) {
                                                                            cVar3 = new e6.c(dVar, list6);
                                                                        } else {
                                                                            cVar3 = dVar;
                                                                        }
                                                                        if (list5.isEmpty()) {
                                                                            z10 = false;
                                                                        } else {
                                                                            z10 = false;
                                                                        }
                                                                        if (t0VarB2.f5245c.f5262a == -9223372036854775807L) {
                                                                            z11 = false;
                                                                        } else {
                                                                            z11 = false;
                                                                        }
                                                                        if (z10) {
                                                                            bVarA = t0VarB2.a();
                                                                            if (z10) {
                                                                                bVarA.b(list6);
                                                                            }
                                                                            if (z11) {
                                                                                bVarA.j = j;
                                                                            }
                                                                            t0VarB2 = bVarA.a();
                                                                        } else {
                                                                            bVarA = t0VarB2.a();
                                                                            if (z10) {
                                                                                bVarA.b(list6);
                                                                            }
                                                                            if (z11) {
                                                                                bVarA.j = j;
                                                                            }
                                                                            t0VarB2 = bVarA.a();
                                                                        }
                                                                        t0 t0Var11 = t0VarB2;
                                                                        return new DashMediaSource(t0Var11, factory2.f9714b, cVar3, factory2.f9713a, factory2.f9716d, factory2.f9715c.a(t0Var11), factory2.f9717e, factory2.f9719g);
                                                                    }
                                                                    if (str11.equals("ss")) {
                                                                        factory = new SsMediaSource.Factory((c7.q) nVar.getValue());
                                                                        factory.f9962d = new com.applovin.impl.sdk.nativeAd.c(eVar2);
                                                                        factory.f9965g = new l(strA6);
                                                                        t0VarB = t0.b(uri);
                                                                        t0.f fVar14 = t0VarB.f5244b;
                                                                        fVar14.getClass();
                                                                        bVar2 = factory.f9965g;
                                                                        if (bVar2 == null) {
                                                                            bVar2 = new q6.b();
                                                                        }
                                                                        list = fVar14.f5269c;
                                                                        list2 = fVar14.f5269c;
                                                                        if (list.isEmpty()) {
                                                                            list3 = list2;
                                                                        } else {
                                                                            list3 = factory.f9966h;
                                                                        }
                                                                        if (list3.isEmpty()) {
                                                                            cVar2 = new e6.c(bVar2, list3);
                                                                        } else {
                                                                            cVar2 = bVar2;
                                                                        }
                                                                        if (list2.isEmpty()) {
                                                                            t0.b bVarA9 = t0VarB.a();
                                                                            bVarA9.b(list3);
                                                                            t0VarB = bVarA9.a();
                                                                        }
                                                                        t0 t0Var12 = t0VarB;
                                                                        return new SsMediaSource(t0Var12, factory.f9960b, cVar2, factory.f9959a, factory.f9961c, factory.f9962d.a(t0Var12), factory.f9963e, factory.f9964f);
                                                                    }
                                                                    if (str11.equals("rtsp")) {
                                                                        RtspMediaSource.Factory factory7 = new RtspMediaSource.Factory();
                                                                        factory7.f9839a = strA;
                                                                        t0 t0VarB17 = t0.b(uri);
                                                                        t0VarB17.f5244b.getClass();
                                                                        return new RtspMediaSource(t0VarB17, new com.google.android.exoplayer2.source.rtsp.l(), factory7.f9839a);
                                                                    }
                                                                    if (str11.equals("rtp")) {
                                                                        c7.i.a aVar111 = (c7.i.a) nVar2.getValue();
                                                                        b0 b0Var11 = new b0(new androidx.transition.j(11));
                                                                        h5.c cVar13 = new h5.c();
                                                                        c7.s sVar117 = new c7.s();
                                                                        t0 t0VarB18 = t0.b(uri);
                                                                        t0VarB18.f5244b.getClass();
                                                                        return new x(t0VarB18, aVar111, b0Var11, cVar13.a(t0VarB18), sVar117, 1048576);
                                                                    }
                                                                    if (str11.equals("udp")) {
                                                                        throw new IllegalArgumentException(a9.a.e("sourceType ", qg.c.a(str2), " ", qg.c.a(str11)));
                                                                    }
                                                                    fVar = new l5.f();
                                                                    if (mVar != null) {
                                                                        fVar.c();
                                                                    }
                                                                    fVar.d(i23);
                                                                    c7.i.a aVar112 = (c7.i.a) nVar2.getValue();
                                                                    b0 b0Var12 = new b0(fVar);
                                                                    c7.s sVar118 = new c7.s();
                                                                    t0 t0VarB19 = t0.b(uri);
                                                                    t0VarB19.f5244b.getClass();
                                                                    xVar = new x(t0VarB19, aVar112, b0Var12, eVar2, sVar118, 1048576);
                                                                }
                                                                return xVar;
                                                            }
                                                        }
                                                        int i29 = i11;
                                                        arrayList5 = new ArrayList(dc.m.O(arrayList4));
                                                        i18 = 0;
                                                        while (i18 < size2) {
                                                            Object obj4 = arrayList4.get(i18);
                                                            i18++;
                                                            a4.c.e(16);
                                                            arrayList5.add(Byte.valueOf((byte) Integer.parseInt((String) obj4, 16)));
                                                        }
                                                        arrayList.add("{\"kty\":\"oct\",\"k\":\"" + Base64.encodeToString(dc.s.u0(arrayList5), 11) + "\",\"kid\":\"" + strEncodeToString2 + "\"}");
                                                        it3 = it6;
                                                        str18 = str7;
                                                        str17 = str6;
                                                        i11 = i29;
                                                    } catch (Exception e14) {
                                                        e = e14;
                                                        i12 = i11;
                                                        strA4 = null;
                                                        g0.b(e, null);
                                                        bytes = strA4;
                                                        if (bytes != null) {
                                                            h5.a.f23831b.set(bytes);
                                                            HashMap map15 = new HashMap();
                                                            UUID uuid15 = c5.f.f4985a;
                                                            c7.s sVar119 = new c7.s();
                                                            uuid2.getClass();
                                                            bVar = new com.google.android.exoplayer2.drm.b(uuid2, new com.google.android.exoplayer2.drm.k(bytes), map15, true, new int[0], true, sVar119);
                                                        } else {
                                                            if (strA3 == null) {
                                                                strA3 = "http://localhost/";
                                                            }
                                                            strH0 = strA3;
                                                            map = new HashMap();
                                                            if (str15 != null) {
                                                                map.put("Referer", str15);
                                                            }
                                                            b(eVar3, jVar3, map);
                                                            if (xc.n.z(strH0, '|')) {
                                                                String strC6 = xc.n.c0('|', strH0, strH0);
                                                                strH0 = xc.n.h0(strH0, '|');
                                                                tVarY = xc.n.Y(strC6, new char[]{'&', '|'});
                                                                it2 = tVarY.f36277a.iterator();
                                                                while (it2.hasNext()) {
                                                                    str10 = (String) tVarY.f36278b.invoke(it2.next());
                                                                    if (xc.n.y(str10, ContainerUtils.KEY_VALUE_DELIMITER, false)) {
                                                                        map.put(xc.n.h0(str10, '='), xc.n.c0('=', str10, str10));
                                                                    }
                                                                }
                                                            }
                                                            cc.n nVar111110 = g0.f588c;
                                                            c7.r.a aVar113 = new c7.r.a();
                                                            jVar2 = new com.google.android.exoplayer2.drm.j(strH0, aVar113);
                                                            while (r0.hasNext()) {
                                                                jVar2.d((String) entry3.getKey(), (String) entry3.getValue());
                                                            }
                                                            it = map.entrySet().iterator();
                                                            do {
                                                                if (it.hasNext()) {
                                                                    next = strA4;
                                                                    break;
                                                                }
                                                                next = it.next();
                                                            } while (!xc.l.r((String) ((Map.Entry) next).getKey(), "User-Agent"));
                                                            entry = (Map.Entry) next;
                                                            if (entry != null) {
                                                                str9 = strA;
                                                            } else {
                                                                str9 = strA;
                                                            }
                                                            aVar113.f5488c = str9;
                                                            a aVar114 = new a(jVar2);
                                                            HashMap map16 = new HashMap();
                                                            UUID uuid16 = c5.f.f4985a;
                                                            c7.s sVar1110 = new c7.s();
                                                            uuid2.getClass();
                                                            bVar = new com.google.android.exoplayer2.drm.b(uuid2, aVar114, map16, false, new int[0], true, sVar1110);
                                                        }
                                                        eVar2 = bVar;
                                                        if (i0Var2 != null) {
                                                            i0Var3 = i0Var2;
                                                            i0Var3.f30007m = "unknown";
                                                        } else {
                                                            i0Var3 = i0Var2;
                                                        }
                                                        if (eVar3 != null) {
                                                            if (jVar3 != null) {
                                                                strA5 = jVar3.a("d-d");
                                                            } else {
                                                                strA5 = strA4;
                                                            }
                                                            if (strA5 == null) {
                                                                if (eVar3 != null) {
                                                                    strA5 = eVar3.a("d-k");
                                                                } else {
                                                                    strA5 = strA4;
                                                                }
                                                                if (strA5 == null) {
                                                                    if (jVar3 != null) {
                                                                        strA5 = jVar3.a("d-k");
                                                                    } else {
                                                                        strA5 = strA4;
                                                                    }
                                                                }
                                                            }
                                                        } else {
                                                            if (jVar3 != null) {
                                                                strA5 = jVar3.a("d-d");
                                                            } else {
                                                                strA5 = strA4;
                                                            }
                                                            if (strA5 == null) {
                                                                if (eVar3 != null) {
                                                                    strA5 = eVar3.a("d-k");
                                                                } else {
                                                                    strA5 = strA4;
                                                                }
                                                                if (strA5 == null) {
                                                                    if (jVar3 != null) {
                                                                        strA5 = jVar3.a("d-k");
                                                                    } else {
                                                                        strA5 = strA4;
                                                                    }
                                                                }
                                                            }
                                                        }
                                                        if (strA5 != null) {
                                                            strA6 = strA4;
                                                        } else if (!xc.n.Z(strA5, '{')) {
                                                            if (xc.n.z(strA5, ':')) {
                                                                cc.n nVar111111 = g0.f588c;
                                                                strA6 = vh.q.a(xc.o.s0(32, xc.n.h0(strA5, ':')));
                                                            } else {
                                                                length3 = strA5.length();
                                                                if (20 <= length3) {
                                                                    i21 = 0;
                                                                    while (true) {
                                                                        if (i21 < strA5.length()) {
                                                                            cCharAt = strA5.charAt(i21);
                                                                            if ('A' <= cCharAt) {
                                                                                if ('0' <= cCharAt) {
                                                                                }
                                                                            } else if ('0' <= cCharAt) {
                                                                            }
                                                                        } else {
                                                                            cc.n nVar111112 = g0.f588c;
                                                                            sb2 = new StringBuilder(128);
                                                                            c10 = 0;
                                                                            bArrDecode = Base64.decode(strA5, 0);
                                                                            length4 = bArrDecode.length;
                                                                            i22 = 0;
                                                                            while (i22 < length4) {
                                                                                Object[] objArr9 = new Object[1];
                                                                                objArr9[c10] = Byte.valueOf(bArrDecode[i22]);
                                                                                sb2.append(String.format("%02x", Arrays.copyOf(objArr9, 1)));
                                                                                i22++;
                                                                                c10 = 0;
                                                                            }
                                                                            strA6 = vh.q.a(sb2.toString());
                                                                            cc.n nVar111113 = g0.f588c;
                                                                        }
                                                                        i21++;
                                                                    }
                                                                }
                                                                cc.n nVar111114 = g0.f588c;
                                                                strA6 = strA4;
                                                            }
                                                        } else if (xc.n.z(strA5, ':')) {
                                                            cc.n nVar111115 = g0.f588c;
                                                            strA6 = vh.q.a(xc.o.s0(32, xc.n.h0(strA5, ':')));
                                                        } else {
                                                            length3 = strA5.length();
                                                            if (20 <= length3) {
                                                                i21 = 0;
                                                                while (true) {
                                                                    if (i21 < strA5.length()) {
                                                                        cCharAt = strA5.charAt(i21);
                                                                        if ('A' <= cCharAt) {
                                                                            if ('0' <= cCharAt) {
                                                                            }
                                                                        } else if ('0' <= cCharAt) {
                                                                        }
                                                                    } else {
                                                                        cc.n nVar111116 = g0.f588c;
                                                                        sb2 = new StringBuilder(128);
                                                                        c10 = 0;
                                                                        bArrDecode = Base64.decode(strA5, 0);
                                                                        length4 = bArrDecode.length;
                                                                        i22 = 0;
                                                                        while (i22 < length4) {
                                                                            Object[] objArr10 = new Object[1];
                                                                            objArr10[c10] = Byte.valueOf(bArrDecode[i22]);
                                                                            sb2.append(String.format("%02x", Arrays.copyOf(objArr10, 1)));
                                                                            i22++;
                                                                            c10 = 0;
                                                                        }
                                                                        strA6 = vh.q.a(sb2.toString());
                                                                        cc.n nVar111117 = g0.f588c;
                                                                    }
                                                                    i21++;
                                                                }
                                                            }
                                                            cc.n nVar111118 = g0.f588c;
                                                            strA6 = strA4;
                                                        }
                                                        str11 = str19;
                                                        if (str11.equals("hls")) {
                                                            if (i0Var3 != null) {
                                                                i0Var3.f30007m = "hls";
                                                            }
                                                            l6.d dVar6 = new l6.d(i12);
                                                            str12 = str6;
                                                            if (eVar3 != null) {
                                                                if (jVar3 != null) {
                                                                    strA7 = jVar3.a(str12);
                                                                } else {
                                                                    strA7 = strA4;
                                                                }
                                                            } else if (jVar3 != null) {
                                                                strA7 = jVar3.a(str12);
                                                            } else {
                                                                strA7 = strA4;
                                                            }
                                                            if (eVar3 != null) {
                                                                if (jVar3 != null) {
                                                                    strA8 = jVar3.a("d-k");
                                                                } else {
                                                                    strA8 = strA4;
                                                                }
                                                            } else if (jVar3 != null) {
                                                                strA8 = jVar3.a("d-k");
                                                            } else {
                                                                strA8 = strA4;
                                                            }
                                                            str13 = str7;
                                                            if (eVar3 == null) {
                                                                if (jVar3 != null) {
                                                                    strA4 = jVar3.a(str13);
                                                                }
                                                            } else if (jVar3 != null) {
                                                                strA4 = jVar3.a(str13);
                                                            }
                                                            factory3 = new HlsMediaSource.Factory(((!(strA7 == null && xc.n.y(strA7, str8, false)) && (strA4 != null || strA8 == null)) || strA6 == null) ? (c7.q) nVar.getValue() : new j((c7.q) nVar.getValue(), strA6));
                                                            factory3.f9819f = new com.applovin.impl.sdk.nativeAd.c(eVar2);
                                                            factory3.f9815b = dVar6;
                                                            t0VarB3 = t0.b(uri);
                                                            l6.c cVar14 = factory3.f9814a;
                                                            t0VarB3.f5244b.getClass();
                                                            aVar = factory3.f9816c;
                                                            t0.f fVar15 = t0VarB3.f5244b;
                                                            list7 = fVar15.f5269c;
                                                            list8 = fVar15.f5269c;
                                                            if (list7.isEmpty()) {
                                                                list9 = factory3.f9822i;
                                                            } else {
                                                                list9 = list8;
                                                            }
                                                            cVar4 = aVar;
                                                            if (!list9.isEmpty()) {
                                                                cVar4 = new m6.c(aVar, list9);
                                                            }
                                                            if (list8.isEmpty()) {
                                                                t0.b bVarA10 = t0VarB3.a();
                                                                bVarA10.b(list9);
                                                                t0VarB3 = bVarA10.a();
                                                            }
                                                            t0 t0Var13 = t0VarB3;
                                                            l6.h hVar9 = factory3.f9815b;
                                                            a1.h hVar10 = factory3.f9818e;
                                                            com.google.android.exoplayer2.drm.e eVarA5 = factory3.f9819f.a(t0Var13);
                                                            c7.s sVar1111 = factory3.f9820g;
                                                            factory3.f9817d.getClass();
                                                            return new HlsMediaSource(t0Var13, cVar14, hVar9, hVar10, eVarA5, sVar1111, new m6.b(cVar14, sVar1111, cVar4), factory3.j, factory3.f9821h);
                                                        }
                                                        i23 = i12;
                                                        if (str11.equals("ts")) {
                                                            if (i0Var3 != null) {
                                                                i0Var3.f30007m = "ts";
                                                            }
                                                            fVar2 = new l5.f();
                                                            if (mVar != null) {
                                                                synchronized (fVar2) {
                                                                    fVar2.f27336a = true;
                                                                }
                                                            }
                                                            fVar2.d(i23);
                                                            c7.q qVar5 = (c7.q) nVar.getValue();
                                                            b0 b0Var13 = new b0(fVar2);
                                                            c7.s sVar1112 = new c7.s();
                                                            t0 t0VarB110 = t0.b(uri);
                                                            t0VarB110.f5244b.getClass();
                                                            xVar = new x(t0VarB110, qVar5, b0Var13, eVar2, sVar1112, 1048576);
                                                        } else {
                                                            if (str11.equals("mpd")) {
                                                                factory2 = new DashMediaSource.Factory((c7.q) nVar.getValue());
                                                                factory2.f9715c = new com.applovin.impl.sdk.nativeAd.c(eVar2);
                                                                factory2.f9720h = new b(strA6);
                                                                t0VarB2 = t0.b(uri);
                                                                j = factory2.f9718f;
                                                                t0.f fVar16 = t0VarB2.f5244b;
                                                                fVar16.getClass();
                                                                dVar = factory2.f9720h;
                                                                if (dVar == null) {
                                                                    dVar = new k6.d();
                                                                }
                                                                list4 = fVar16.f5269c;
                                                                list5 = fVar16.f5269c;
                                                                if (list4.isEmpty()) {
                                                                    list6 = factory2.f9721i;
                                                                } else {
                                                                    list6 = list5;
                                                                }
                                                                if (list6.isEmpty()) {
                                                                    cVar3 = new e6.c(dVar, list6);
                                                                } else {
                                                                    cVar3 = dVar;
                                                                }
                                                                if (list5.isEmpty()) {
                                                                    z10 = false;
                                                                } else {
                                                                    z10 = false;
                                                                }
                                                                if (t0VarB2.f5245c.f5262a == -9223372036854775807L) {
                                                                    z11 = false;
                                                                } else {
                                                                    z11 = false;
                                                                }
                                                                if (z10) {
                                                                    bVarA = t0VarB2.a();
                                                                    if (z10) {
                                                                        bVarA.b(list6);
                                                                    }
                                                                    if (z11) {
                                                                        bVarA.j = j;
                                                                    }
                                                                    t0VarB2 = bVarA.a();
                                                                } else {
                                                                    bVarA = t0VarB2.a();
                                                                    if (z10) {
                                                                        bVarA.b(list6);
                                                                    }
                                                                    if (z11) {
                                                                        bVarA.j = j;
                                                                    }
                                                                    t0VarB2 = bVarA.a();
                                                                }
                                                                t0 t0Var14 = t0VarB2;
                                                                return new DashMediaSource(t0Var14, factory2.f9714b, cVar3, factory2.f9713a, factory2.f9716d, factory2.f9715c.a(t0Var14), factory2.f9717e, factory2.f9719g);
                                                            }
                                                            if (str11.equals("ss")) {
                                                                factory = new SsMediaSource.Factory((c7.q) nVar.getValue());
                                                                factory.f9962d = new com.applovin.impl.sdk.nativeAd.c(eVar2);
                                                                factory.f9965g = new l(strA6);
                                                                t0VarB = t0.b(uri);
                                                                t0.f fVar17 = t0VarB.f5244b;
                                                                fVar17.getClass();
                                                                bVar2 = factory.f9965g;
                                                                if (bVar2 == null) {
                                                                    bVar2 = new q6.b();
                                                                }
                                                                list = fVar17.f5269c;
                                                                list2 = fVar17.f5269c;
                                                                if (list.isEmpty()) {
                                                                    list3 = list2;
                                                                } else {
                                                                    list3 = factory.f9966h;
                                                                }
                                                                if (list3.isEmpty()) {
                                                                    cVar2 = new e6.c(bVar2, list3);
                                                                } else {
                                                                    cVar2 = bVar2;
                                                                }
                                                                if (list2.isEmpty()) {
                                                                    t0.b bVarA11 = t0VarB.a();
                                                                    bVarA11.b(list3);
                                                                    t0VarB = bVarA11.a();
                                                                }
                                                                t0 t0Var15 = t0VarB;
                                                                return new SsMediaSource(t0Var15, factory.f9960b, cVar2, factory.f9959a, factory.f9961c, factory.f9962d.a(t0Var15), factory.f9963e, factory.f9964f);
                                                            }
                                                            if (str11.equals("rtsp")) {
                                                                RtspMediaSource.Factory factory8 = new RtspMediaSource.Factory();
                                                                factory8.f9839a = strA;
                                                                t0 t0VarB111 = t0.b(uri);
                                                                t0VarB111.f5244b.getClass();
                                                                return new RtspMediaSource(t0VarB111, new com.google.android.exoplayer2.source.rtsp.l(), factory8.f9839a);
                                                            }
                                                            if (str11.equals("rtp")) {
                                                                c7.i.a aVar115 = (c7.i.a) nVar2.getValue();
                                                                b0 b0Var14 = new b0(new androidx.transition.j(11));
                                                                h5.c cVar15 = new h5.c();
                                                                c7.s sVar1113 = new c7.s();
                                                                t0 t0VarB112 = t0.b(uri);
                                                                t0VarB112.f5244b.getClass();
                                                                return new x(t0VarB112, aVar115, b0Var14, cVar15.a(t0VarB112), sVar1113, 1048576);
                                                            }
                                                            if (str11.equals("udp")) {
                                                                throw new IllegalArgumentException(a9.a.e("sourceType ", qg.c.a(str2), " ", qg.c.a(str11)));
                                                            }
                                                            fVar = new l5.f();
                                                            if (mVar != null) {
                                                                fVar.c();
                                                            }
                                                            fVar.d(i23);
                                                            c7.i.a aVar116 = (c7.i.a) nVar2.getValue();
                                                            b0 b0Var15 = new b0(fVar);
                                                            c7.s sVar1114 = new c7.s();
                                                            t0 t0VarB113 = t0.b(uri);
                                                            t0VarB113.f5244b.getClass();
                                                            xVar = new x(t0VarB113, aVar116, b0Var15, eVar2, sVar1114, 1048576);
                                                        }
                                                        return xVar;
                                                    }
                                                } catch (Exception e15) {
                                                    e = e15;
                                                }
                                            } catch (Exception e16) {
                                                e = e16;
                                                str6 = str17;
                                            }
                                        } catch (Exception e17) {
                                            e = e17;
                                            str6 = str17;
                                            str7 = str18;
                                        }
                                    }
                                    str6 = str17;
                                    str7 = str18;
                                    i12 = i11;
                                    sb4.append(dc.s.h0(arrayList, ",", null, null, null, 62));
                                    sb4.append("],\"type\":\"temporary\"}");
                                    bytes = sb4.toString().getBytes(xc.a.f36811b);
                                } catch (Exception e18) {
                                    e = e18;
                                    str6 = "d-t";
                                    str7 = "d-u";
                                    i12 = i11;
                                    strA4 = null;
                                    g0.b(e, null);
                                    bytes = strA4;
                                    if (bytes != null) {
                                        h5.a.f23831b.set(bytes);
                                        HashMap map17 = new HashMap();
                                        UUID uuid17 = c5.f.f4985a;
                                        c7.s sVar1115 = new c7.s();
                                        uuid2.getClass();
                                        bVar = new com.google.android.exoplayer2.drm.b(uuid2, new com.google.android.exoplayer2.drm.k(bytes), map17, true, new int[0], true, sVar1115);
                                    } else {
                                        if (strA3 == null) {
                                            strA3 = "http://localhost/";
                                        }
                                        strH0 = strA3;
                                        map = new HashMap();
                                        if (str15 != null) {
                                            map.put("Referer", str15);
                                        }
                                        b(eVar3, jVar3, map);
                                        if (xc.n.z(strH0, '|')) {
                                            String strC7 = xc.n.c0('|', strH0, strH0);
                                            strH0 = xc.n.h0(strH0, '|');
                                            tVarY = xc.n.Y(strC7, new char[]{'&', '|'});
                                            it2 = tVarY.f36277a.iterator();
                                            while (it2.hasNext()) {
                                                str10 = (String) tVarY.f36278b.invoke(it2.next());
                                                if (xc.n.y(str10, ContainerUtils.KEY_VALUE_DELIMITER, false)) {
                                                    map.put(xc.n.h0(str10, '='), xc.n.c0('=', str10, str10));
                                                }
                                            }
                                        }
                                        cc.n nVar111119 = g0.f588c;
                                        c7.r.a aVar117 = new c7.r.a();
                                        jVar2 = new com.google.android.exoplayer2.drm.j(strH0, aVar117);
                                        while (r0.hasNext()) {
                                            jVar2.d((String) entry3.getKey(), (String) entry3.getValue());
                                        }
                                        it = map.entrySet().iterator();
                                        do {
                                            if (it.hasNext()) {
                                                next = strA4;
                                                break;
                                            }
                                            next = it.next();
                                        } while (!xc.l.r((String) ((Map.Entry) next).getKey(), "User-Agent"));
                                        entry = (Map.Entry) next;
                                        if (entry != null) {
                                            str9 = strA;
                                        } else {
                                            str9 = strA;
                                        }
                                        aVar117.f5488c = str9;
                                        a aVar118 = new a(jVar2);
                                        HashMap map18 = new HashMap();
                                        UUID uuid18 = c5.f.f4985a;
                                        c7.s sVar1116 = new c7.s();
                                        uuid2.getClass();
                                        bVar = new com.google.android.exoplayer2.drm.b(uuid2, aVar118, map18, false, new int[0], true, sVar1116);
                                    }
                                    eVar2 = bVar;
                                    if (i0Var2 != null) {
                                        i0Var3 = i0Var2;
                                        i0Var3.f30007m = "unknown";
                                    } else {
                                        i0Var3 = i0Var2;
                                    }
                                    if (eVar3 != null) {
                                        if (jVar3 != null) {
                                            strA5 = jVar3.a("d-d");
                                        } else {
                                            strA5 = strA4;
                                        }
                                        if (strA5 == null) {
                                            if (eVar3 != null) {
                                                strA5 = eVar3.a("d-k");
                                            } else {
                                                strA5 = strA4;
                                            }
                                            if (strA5 == null) {
                                                if (jVar3 != null) {
                                                    strA5 = jVar3.a("d-k");
                                                } else {
                                                    strA5 = strA4;
                                                }
                                            }
                                        }
                                    } else {
                                        if (jVar3 != null) {
                                            strA5 = jVar3.a("d-d");
                                        } else {
                                            strA5 = strA4;
                                        }
                                        if (strA5 == null) {
                                            if (eVar3 != null) {
                                                strA5 = eVar3.a("d-k");
                                            } else {
                                                strA5 = strA4;
                                            }
                                            if (strA5 == null) {
                                                if (jVar3 != null) {
                                                    strA5 = jVar3.a("d-k");
                                                } else {
                                                    strA5 = strA4;
                                                }
                                            }
                                        }
                                    }
                                    if (strA5 != null) {
                                        strA6 = strA4;
                                    } else if (!xc.n.Z(strA5, '{')) {
                                        if (xc.n.z(strA5, ':')) {
                                            cc.n nVar1111110 = g0.f588c;
                                            strA6 = vh.q.a(xc.o.s0(32, xc.n.h0(strA5, ':')));
                                        } else {
                                            length3 = strA5.length();
                                            if (20 <= length3) {
                                                i21 = 0;
                                                while (true) {
                                                    if (i21 < strA5.length()) {
                                                        cCharAt = strA5.charAt(i21);
                                                        if ('A' <= cCharAt) {
                                                            if ('0' <= cCharAt) {
                                                            }
                                                        } else if ('0' <= cCharAt) {
                                                        }
                                                    } else {
                                                        cc.n nVar1111111 = g0.f588c;
                                                        sb2 = new StringBuilder(128);
                                                        c10 = 0;
                                                        bArrDecode = Base64.decode(strA5, 0);
                                                        length4 = bArrDecode.length;
                                                        i22 = 0;
                                                        while (i22 < length4) {
                                                            Object[] objArr11 = new Object[1];
                                                            objArr11[c10] = Byte.valueOf(bArrDecode[i22]);
                                                            sb2.append(String.format("%02x", Arrays.copyOf(objArr11, 1)));
                                                            i22++;
                                                            c10 = 0;
                                                        }
                                                        strA6 = vh.q.a(sb2.toString());
                                                        cc.n nVar1111112 = g0.f588c;
                                                    }
                                                    i21++;
                                                }
                                            }
                                            cc.n nVar1111113 = g0.f588c;
                                            strA6 = strA4;
                                        }
                                    } else if (xc.n.z(strA5, ':')) {
                                        cc.n nVar1111114 = g0.f588c;
                                        strA6 = vh.q.a(xc.o.s0(32, xc.n.h0(strA5, ':')));
                                    } else {
                                        length3 = strA5.length();
                                        if (20 <= length3) {
                                            i21 = 0;
                                            while (true) {
                                                if (i21 < strA5.length()) {
                                                    cCharAt = strA5.charAt(i21);
                                                    if ('A' <= cCharAt) {
                                                        if ('0' <= cCharAt) {
                                                        }
                                                    } else if ('0' <= cCharAt) {
                                                    }
                                                } else {
                                                    cc.n nVar1111115 = g0.f588c;
                                                    sb2 = new StringBuilder(128);
                                                    c10 = 0;
                                                    bArrDecode = Base64.decode(strA5, 0);
                                                    length4 = bArrDecode.length;
                                                    i22 = 0;
                                                    while (i22 < length4) {
                                                        Object[] objArr12 = new Object[1];
                                                        objArr12[c10] = Byte.valueOf(bArrDecode[i22]);
                                                        sb2.append(String.format("%02x", Arrays.copyOf(objArr12, 1)));
                                                        i22++;
                                                        c10 = 0;
                                                    }
                                                    strA6 = vh.q.a(sb2.toString());
                                                    cc.n nVar1111116 = g0.f588c;
                                                }
                                                i21++;
                                            }
                                        }
                                        cc.n nVar1111117 = g0.f588c;
                                        strA6 = strA4;
                                    }
                                    str11 = str19;
                                    if (str11.equals("hls")) {
                                        if (i0Var3 != null) {
                                            i0Var3.f30007m = "hls";
                                        }
                                        l6.d dVar7 = new l6.d(i12);
                                        str12 = str6;
                                        if (eVar3 != null) {
                                            if (jVar3 != null) {
                                                strA7 = jVar3.a(str12);
                                            } else {
                                                strA7 = strA4;
                                            }
                                        } else if (jVar3 != null) {
                                            strA7 = jVar3.a(str12);
                                        } else {
                                            strA7 = strA4;
                                        }
                                        if (eVar3 != null) {
                                            if (jVar3 != null) {
                                                strA8 = jVar3.a("d-k");
                                            } else {
                                                strA8 = strA4;
                                            }
                                        } else if (jVar3 != null) {
                                            strA8 = jVar3.a("d-k");
                                        } else {
                                            strA8 = strA4;
                                        }
                                        str13 = str7;
                                        if (eVar3 == null) {
                                            if (jVar3 != null) {
                                                strA4 = jVar3.a(str13);
                                            }
                                        } else if (jVar3 != null) {
                                            strA4 = jVar3.a(str13);
                                        }
                                        factory3 = new HlsMediaSource.Factory(((!(strA7 == null && xc.n.y(strA7, str8, false)) && (strA4 != null || strA8 == null)) || strA6 == null) ? (c7.q) nVar.getValue() : new j((c7.q) nVar.getValue(), strA6));
                                        factory3.f9819f = new com.applovin.impl.sdk.nativeAd.c(eVar2);
                                        factory3.f9815b = dVar7;
                                        t0VarB3 = t0.b(uri);
                                        l6.c cVar16 = factory3.f9814a;
                                        t0VarB3.f5244b.getClass();
                                        aVar = factory3.f9816c;
                                        t0.f fVar18 = t0VarB3.f5244b;
                                        list7 = fVar18.f5269c;
                                        list8 = fVar18.f5269c;
                                        if (list7.isEmpty()) {
                                            list9 = factory3.f9822i;
                                        } else {
                                            list9 = list8;
                                        }
                                        cVar4 = aVar;
                                        if (!list9.isEmpty()) {
                                            cVar4 = new m6.c(aVar, list9);
                                        }
                                        if (list8.isEmpty()) {
                                            t0.b bVarA12 = t0VarB3.a();
                                            bVarA12.b(list9);
                                            t0VarB3 = bVarA12.a();
                                        }
                                        t0 t0Var16 = t0VarB3;
                                        l6.h hVar11 = factory3.f9815b;
                                        a1.h hVar12 = factory3.f9818e;
                                        com.google.android.exoplayer2.drm.e eVarA6 = factory3.f9819f.a(t0Var16);
                                        c7.s sVar1117 = factory3.f9820g;
                                        factory3.f9817d.getClass();
                                        return new HlsMediaSource(t0Var16, cVar16, hVar11, hVar12, eVarA6, sVar1117, new m6.b(cVar16, sVar1117, cVar4), factory3.j, factory3.f9821h);
                                    }
                                    i23 = i12;
                                    if (str11.equals("ts")) {
                                        if (i0Var3 != null) {
                                            i0Var3.f30007m = "ts";
                                        }
                                        fVar2 = new l5.f();
                                        if (mVar != null) {
                                            synchronized (fVar2) {
                                                fVar2.f27336a = true;
                                            }
                                        }
                                        fVar2.d(i23);
                                        c7.q qVar6 = (c7.q) nVar.getValue();
                                        b0 b0Var16 = new b0(fVar2);
                                        c7.s sVar1118 = new c7.s();
                                        t0 t0VarB114 = t0.b(uri);
                                        t0VarB114.f5244b.getClass();
                                        xVar = new x(t0VarB114, qVar6, b0Var16, eVar2, sVar1118, 1048576);
                                    } else {
                                        if (str11.equals("mpd")) {
                                            factory2 = new DashMediaSource.Factory((c7.q) nVar.getValue());
                                            factory2.f9715c = new com.applovin.impl.sdk.nativeAd.c(eVar2);
                                            factory2.f9720h = new b(strA6);
                                            t0VarB2 = t0.b(uri);
                                            j = factory2.f9718f;
                                            t0.f fVar19 = t0VarB2.f5244b;
                                            fVar19.getClass();
                                            dVar = factory2.f9720h;
                                            if (dVar == null) {
                                                dVar = new k6.d();
                                            }
                                            list4 = fVar19.f5269c;
                                            list5 = fVar19.f5269c;
                                            if (list4.isEmpty()) {
                                                list6 = factory2.f9721i;
                                            } else {
                                                list6 = list5;
                                            }
                                            if (list6.isEmpty()) {
                                                cVar3 = new e6.c(dVar, list6);
                                            } else {
                                                cVar3 = dVar;
                                            }
                                            if (list5.isEmpty()) {
                                                z10 = false;
                                            } else {
                                                z10 = false;
                                            }
                                            if (t0VarB2.f5245c.f5262a == -9223372036854775807L) {
                                                z11 = false;
                                            } else {
                                                z11 = false;
                                            }
                                            if (z10) {
                                                bVarA = t0VarB2.a();
                                                if (z10) {
                                                    bVarA.b(list6);
                                                }
                                                if (z11) {
                                                    bVarA.j = j;
                                                }
                                                t0VarB2 = bVarA.a();
                                            } else {
                                                bVarA = t0VarB2.a();
                                                if (z10) {
                                                    bVarA.b(list6);
                                                }
                                                if (z11) {
                                                    bVarA.j = j;
                                                }
                                                t0VarB2 = bVarA.a();
                                            }
                                            t0 t0Var17 = t0VarB2;
                                            return new DashMediaSource(t0Var17, factory2.f9714b, cVar3, factory2.f9713a, factory2.f9716d, factory2.f9715c.a(t0Var17), factory2.f9717e, factory2.f9719g);
                                        }
                                        if (str11.equals("ss")) {
                                            factory = new SsMediaSource.Factory((c7.q) nVar.getValue());
                                            factory.f9962d = new com.applovin.impl.sdk.nativeAd.c(eVar2);
                                            factory.f9965g = new l(strA6);
                                            t0VarB = t0.b(uri);
                                            t0.f fVar110 = t0VarB.f5244b;
                                            fVar110.getClass();
                                            bVar2 = factory.f9965g;
                                            if (bVar2 == null) {
                                                bVar2 = new q6.b();
                                            }
                                            list = fVar110.f5269c;
                                            list2 = fVar110.f5269c;
                                            if (list.isEmpty()) {
                                                list3 = list2;
                                            } else {
                                                list3 = factory.f9966h;
                                            }
                                            if (list3.isEmpty()) {
                                                cVar2 = new e6.c(bVar2, list3);
                                            } else {
                                                cVar2 = bVar2;
                                            }
                                            if (list2.isEmpty()) {
                                                t0.b bVarA13 = t0VarB.a();
                                                bVarA13.b(list3);
                                                t0VarB = bVarA13.a();
                                            }
                                            t0 t0Var18 = t0VarB;
                                            return new SsMediaSource(t0Var18, factory.f9960b, cVar2, factory.f9959a, factory.f9961c, factory.f9962d.a(t0Var18), factory.f9963e, factory.f9964f);
                                        }
                                        if (str11.equals("rtsp")) {
                                            RtspMediaSource.Factory factory9 = new RtspMediaSource.Factory();
                                            factory9.f9839a = strA;
                                            t0 t0VarB115 = t0.b(uri);
                                            t0VarB115.f5244b.getClass();
                                            return new RtspMediaSource(t0VarB115, new com.google.android.exoplayer2.source.rtsp.l(), factory9.f9839a);
                                        }
                                        if (str11.equals("rtp")) {
                                            c7.i.a aVar119 = (c7.i.a) nVar2.getValue();
                                            b0 b0Var17 = new b0(new androidx.transition.j(11));
                                            h5.c cVar17 = new h5.c();
                                            c7.s sVar1119 = new c7.s();
                                            t0 t0VarB116 = t0.b(uri);
                                            t0VarB116.f5244b.getClass();
                                            return new x(t0VarB116, aVar119, b0Var17, cVar17.a(t0VarB116), sVar1119, 1048576);
                                        }
                                        if (str11.equals("udp")) {
                                            throw new IllegalArgumentException(a9.a.e("sourceType ", qg.c.a(str2), " ", qg.c.a(str11)));
                                        }
                                        fVar = new l5.f();
                                        if (mVar != null) {
                                            fVar.c();
                                        }
                                        fVar.d(i23);
                                        c7.i.a aVar1110 = (c7.i.a) nVar2.getValue();
                                        b0 b0Var18 = new b0(fVar);
                                        c7.s sVar11110 = new c7.s();
                                        t0 t0VarB117 = t0.b(uri);
                                        t0VarB117.f5244b.getClass();
                                        xVar = new x(t0VarB117, aVar1110, b0Var18, eVar2, sVar11110, 1048576);
                                    }
                                    return xVar;
                                }
                            }
                            strA4 = null;
                            if (bytes != null) {
                                h5.a.f23831b.set(bytes);
                                HashMap map19 = new HashMap();
                                UUID uuid19 = c5.f.f4985a;
                                c7.s sVar11111 = new c7.s();
                                uuid2.getClass();
                                bVar = new com.google.android.exoplayer2.drm.b(uuid2, new com.google.android.exoplayer2.drm.k(bytes), map19, true, new int[0], true, sVar11111);
                            } else {
                                if (strA3 == null) {
                                    strA3 = "http://localhost/";
                                }
                                strH0 = strA3;
                                map = new HashMap();
                                if (str15 != null) {
                                    map.put("Referer", str15);
                                }
                                b(eVar3, jVar3, map);
                                if (xc.n.z(strH0, '|')) {
                                    String strC8 = xc.n.c0('|', strH0, strH0);
                                    strH0 = xc.n.h0(strH0, '|');
                                    tVarY = xc.n.Y(strC8, new char[]{'&', '|'});
                                    it2 = tVarY.f36277a.iterator();
                                    while (it2.hasNext()) {
                                        str10 = (String) tVarY.f36278b.invoke(it2.next());
                                        if (xc.n.y(str10, ContainerUtils.KEY_VALUE_DELIMITER, false)) {
                                            map.put(xc.n.h0(str10, '='), xc.n.c0('=', str10, str10));
                                        }
                                    }
                                }
                                cc.n nVar1111118 = g0.f588c;
                                c7.r.a aVar1111 = new c7.r.a();
                                jVar2 = new com.google.android.exoplayer2.drm.j(strH0, aVar1111);
                                while (r0.hasNext()) {
                                    jVar2.d((String) entry3.getKey(), (String) entry3.getValue());
                                }
                                it = map.entrySet().iterator();
                                do {
                                    if (it.hasNext()) {
                                        next = strA4;
                                        break;
                                    }
                                    next = it.next();
                                } while (!xc.l.r((String) ((Map.Entry) next).getKey(), "User-Agent"));
                                entry = (Map.Entry) next;
                                if (entry != null || (str9 = (String) entry.getValue()) == null) {
                                    str9 = strA;
                                }
                                aVar1111.f5488c = str9;
                                a aVar1112 = new a(jVar2);
                                HashMap map110 = new HashMap();
                                UUID uuid110 = c5.f.f4985a;
                                c7.s sVar11112 = new c7.s();
                                uuid2.getClass();
                                bVar = new com.google.android.exoplayer2.drm.b(uuid2, aVar1112, map110, false, new int[0], true, sVar11112);
                            }
                            eVar2 = bVar;
                        }
                    } catch (Exception e19) {
                        e = e19;
                        str6 = "d-t";
                        str7 = "d-u";
                        i12 = i11;
                        str8 = "clearkey";
                    }
                }
                bytes = strA4;
                if (bytes != null) {
                    h5.a.f23831b.set(bytes);
                    HashMap map111 = new HashMap();
                    UUID uuid111 = c5.f.f4985a;
                    c7.s sVar11113 = new c7.s();
                    uuid2.getClass();
                    bVar = new com.google.android.exoplayer2.drm.b(uuid2, new com.google.android.exoplayer2.drm.k(bytes), map111, true, new int[0], true, sVar11113);
                } else {
                    if (strA3 == null) {
                        strA3 = "http://localhost/";
                    }
                    strH0 = strA3;
                    map = new HashMap();
                    if (str15 != null) {
                        map.put("Referer", str15);
                    }
                    b(eVar3, jVar3, map);
                    if (xc.n.z(strH0, '|')) {
                        String strC9 = xc.n.c0('|', strH0, strH0);
                        strH0 = xc.n.h0(strH0, '|');
                        tVarY = xc.n.Y(strC9, new char[]{'&', '|'});
                        it2 = tVarY.f36277a.iterator();
                        while (it2.hasNext()) {
                            str10 = (String) tVarY.f36278b.invoke(it2.next());
                            if (xc.n.y(str10, ContainerUtils.KEY_VALUE_DELIMITER, false)) {
                                map.put(xc.n.h0(str10, '='), xc.n.c0('=', str10, str10));
                            }
                        }
                    }
                    cc.n nVar1111119 = g0.f588c;
                    c7.r.a aVar1113 = new c7.r.a();
                    jVar2 = new com.google.android.exoplayer2.drm.j(strH0, aVar1113);
                    while (r0.hasNext()) {
                        jVar2.d((String) entry3.getKey(), (String) entry3.getValue());
                    }
                    it = map.entrySet().iterator();
                    do {
                        if (it.hasNext()) {
                            next = strA4;
                            break;
                        }
                        next = it.next();
                    } while (!xc.l.r((String) ((Map.Entry) next).getKey(), "User-Agent"));
                    entry = (Map.Entry) next;
                    if (entry != null) {
                        str9 = strA;
                    } else {
                        str9 = strA;
                    }
                    aVar1113.f5488c = str9;
                    a aVar1114 = new a(jVar2);
                    HashMap map112 = new HashMap();
                    UUID uuid112 = c5.f.f4985a;
                    c7.s sVar11114 = new c7.s();
                    uuid2.getClass();
                    bVar = new com.google.android.exoplayer2.drm.b(uuid2, aVar1114, map112, false, new int[0], true, sVar11114);
                }
                eVar2 = bVar;
            }
            if (i0Var2 != null) {
                i0Var3 = i0Var2;
                i0Var3.f30007m = "unknown";
            } else {
                i0Var3 = i0Var2;
            }
            if (eVar3 != null || (strA10 = eVar3.a("d-d")) == null) {
                if (jVar3 != null) {
                    strA5 = jVar3.a("d-d");
                } else {
                    strA5 = strA4;
                }
                if (strA5 == null) {
                    if (eVar3 != null) {
                        strA5 = eVar3.a("d-k");
                    } else {
                        strA5 = strA4;
                    }
                    if (strA5 == null) {
                        if (jVar3 != null) {
                            strA5 = jVar3.a("d-k");
                        } else {
                            strA5 = strA4;
                        }
                    }
                }
            } else {
                strA5 = strA10;
            }
            if (strA5 != null) {
                strA6 = strA4;
            } else if (!xc.n.Z(strA5, '{') && xc.n.B(strA5, '}')) {
                List listAsList2 = Arrays.asList("kty", "keys", "kid");
                try {
                    if (!(listAsList2 instanceof Collection) || !listAsList2.isEmpty()) {
                        Iterator it7 = listAsList2.iterator();
                        while (true) {
                            if (it7.hasNext()) {
                                if (!xc.n.y(strA5, (String) it7.next(), false)) {
                                    if (xc.n.z(strA5, ':')) {
                                        cc.n nVar11111110 = g0.f588c;
                                        strA6 = vh.q.a(xc.o.s0(32, xc.n.h0(strA5, ':')));
                                    } else {
                                        length3 = strA5.length();
                                        if (20 <= length3) {
                                            i21 = 0;
                                            while (true) {
                                                if (i21 < strA5.length()) {
                                                    cCharAt = strA5.charAt(i21);
                                                    if ('A' <= cCharAt) {
                                                        if ('0' <= cCharAt) {
                                                        }
                                                    } else if ('0' <= cCharAt) {
                                                    }
                                                } else {
                                                    cc.n nVar11111111 = g0.f588c;
                                                    sb2 = new StringBuilder(128);
                                                    c10 = 0;
                                                    bArrDecode = Base64.decode(strA5, 0);
                                                    length4 = bArrDecode.length;
                                                    i22 = 0;
                                                    while (i22 < length4) {
                                                        Object[] objArr13 = new Object[1];
                                                        objArr13[c10] = Byte.valueOf(bArrDecode[i22]);
                                                        sb2.append(String.format("%02x", Arrays.copyOf(objArr13, 1)));
                                                        i22++;
                                                        c10 = 0;
                                                    }
                                                    strA6 = vh.q.a(sb2.toString());
                                                    cc.n nVar11111112 = g0.f588c;
                                                }
                                                i21++;
                                            }
                                        }
                                        cc.n nVar11111113 = g0.f588c;
                                        strA6 = strA4;
                                    }
                                }
                            }
                        }
                    }
                    ag.k.d(jsonReaderF, new ag.j(6, jsonReaderF, arrayList6));
                    cc.r rVar5 = cc.r.f5602a;
                    jsonReaderF.close();
                    if (arrayList6.size() == 1) {
                        String strReplace = ((String) dc.s.b0(arrayList6)).replace('-', '+').replace('_', '/');
                        StringBuilder sb5 = new StringBuilder(128);
                        try {
                            for (byte b10 : Base64.decode(strReplace, 0)) {
                                sb5.append(String.format("%02x", Arrays.copyOf(new Object[]{Byte.valueOf(b10)}, 1)));
                            }
                            strA6 = vh.q.a(sb5.toString());
                            cc.n nVar20 = g0.f588c;
                        } catch (Exception unused4) {
                            cc.n nVar21 = g0.f588c;
                            strA6 = strA4;
                        }
                    }
                    strA6 = strA4;
                } catch (Throwable th6) {
                    try {
                        throw th6;
                    } catch (Throwable th7) {
                        jd.a.c(jsonReaderF, th6);
                        throw th7;
                    }
                }
                cc.n nVar22 = g0.f588c;
                arrayList6 = new ArrayList();
                cc.n nVar23 = ag.k.f605a;
                jsonReaderF = ag.k.f(strA5);
            } else if (xc.n.z(strA5, ':')) {
                cc.n nVar11111114 = g0.f588c;
                strA6 = vh.q.a(xc.o.s0(32, xc.n.h0(strA5, ':')));
            } else {
                length3 = strA5.length();
                if (20 <= length3 && length3 < 31) {
                    i21 = 0;
                    while (true) {
                        if (i21 < strA5.length()) {
                            cCharAt = strA5.charAt(i21);
                            if (('A' <= cCharAt || cCharAt >= '[') && ('a' > cCharAt || cCharAt >= '{')) {
                                if ('0' <= cCharAt || cCharAt >= ':') {
                                }
                            }
                            i21++;
                        } else {
                            cc.n nVar11111115 = g0.f588c;
                            sb2 = new StringBuilder(128);
                            c10 = 0;
                            bArrDecode = Base64.decode(strA5, 0);
                            length4 = bArrDecode.length;
                            i22 = 0;
                            while (i22 < length4) {
                                Object[] objArr14 = new Object[1];
                                objArr14[c10] = Byte.valueOf(bArrDecode[i22]);
                                sb2.append(String.format("%02x", Arrays.copyOf(objArr14, 1)));
                                i22++;
                                c10 = 0;
                            }
                            strA6 = vh.q.a(sb2.toString());
                            cc.n nVar11111116 = g0.f588c;
                        }
                    }
                }
                cc.n nVar11111117 = g0.f588c;
                strA6 = strA4;
            }
            str11 = str19;
            if (str11.equals("hls")) {
                if (i0Var3 != null) {
                    i0Var3.f30007m = "hls";
                }
                l6.d dVar8 = new l6.d(i12);
                str12 = str6;
                if (eVar3 != null || (strA7 = eVar3.a(str12)) == null) {
                    if (jVar3 != null) {
                        strA7 = jVar3.a(str12);
                    } else {
                        strA7 = strA4;
                    }
                }
                if (eVar3 != null || (strA8 = eVar3.a("d-k")) == null) {
                    if (jVar3 != null) {
                        strA8 = jVar3.a("d-k");
                    } else {
                        strA8 = strA4;
                    }
                }
                str13 = str7;
                if (eVar3 == null && (strA9 = eVar3.a(str13)) != null) {
                    strA4 = strA9;
                } else if (jVar3 != null) {
                    strA4 = jVar3.a(str13);
                }
                factory3 = new HlsMediaSource.Factory(((!(strA7 == null && xc.n.y(strA7, str8, false)) && (strA4 != null || strA8 == null)) || strA6 == null) ? (c7.q) nVar.getValue() : new j((c7.q) nVar.getValue(), strA6));
                factory3.f9819f = new com.applovin.impl.sdk.nativeAd.c(eVar2);
                factory3.f9815b = dVar8;
                t0VarB3 = t0.b(uri);
                l6.c cVar18 = factory3.f9814a;
                t0VarB3.f5244b.getClass();
                aVar = factory3.f9816c;
                t0.f fVar111 = t0VarB3.f5244b;
                list7 = fVar111.f5269c;
                list8 = fVar111.f5269c;
                if (list7.isEmpty()) {
                    list9 = factory3.f9822i;
                } else {
                    list9 = list8;
                }
                cVar4 = aVar;
                if (!list9.isEmpty()) {
                    cVar4 = new m6.c(aVar, list9);
                }
                if (list8.isEmpty() && !list9.isEmpty()) {
                    t0.b bVarA14 = t0VarB3.a();
                    bVarA14.b(list9);
                    t0VarB3 = bVarA14.a();
                }
                t0 t0Var19 = t0VarB3;
                l6.h hVar13 = factory3.f9815b;
                a1.h hVar14 = factory3.f9818e;
                com.google.android.exoplayer2.drm.e eVarA7 = factory3.f9819f.a(t0Var19);
                c7.s sVar11115 = factory3.f9820g;
                factory3.f9817d.getClass();
                return new HlsMediaSource(t0Var19, cVar18, hVar13, hVar14, eVarA7, sVar11115, new m6.b(cVar18, sVar11115, cVar4), factory3.j, factory3.f9821h);
            }
            i23 = i12;
            if (str11.equals("ts")) {
                if (i0Var3 != null) {
                    i0Var3.f30007m = "ts";
                }
                fVar2 = new l5.f();
                if (mVar != null && mVar.s()) {
                    synchronized (fVar2) {
                        fVar2.f27336a = true;
                    }
                }
                fVar2.d(i23);
                c7.q qVar7 = (c7.q) nVar.getValue();
                b0 b0Var19 = new b0(fVar2);
                c7.s sVar11116 = new c7.s();
                t0 t0VarB118 = t0.b(uri);
                t0VarB118.f5244b.getClass();
                xVar = new x(t0VarB118, qVar7, b0Var19, eVar2, sVar11116, 1048576);
            } else {
                if (str11.equals("mpd")) {
                    factory2 = new DashMediaSource.Factory((c7.q) nVar.getValue());
                    factory2.f9715c = new com.applovin.impl.sdk.nativeAd.c(eVar2);
                    factory2.f9720h = new b(strA6);
                    t0VarB2 = t0.b(uri);
                    j = factory2.f9718f;
                    t0.f fVar112 = t0VarB2.f5244b;
                    fVar112.getClass();
                    dVar = factory2.f9720h;
                    if (dVar == null) {
                        dVar = new k6.d();
                    }
                    list4 = fVar112.f5269c;
                    list5 = fVar112.f5269c;
                    if (list4.isEmpty()) {
                        list6 = factory2.f9721i;
                    } else {
                        list6 = list5;
                    }
                    if (list6.isEmpty()) {
                        cVar3 = new e6.c(dVar, list6);
                    } else {
                        cVar3 = dVar;
                    }
                    if (list5.isEmpty() || list6.isEmpty()) {
                        z10 = false;
                    } else {
                        z10 = true;
                    }
                    if (t0VarB2.f5245c.f5262a == -9223372036854775807L || j == -9223372036854775807L) {
                        z11 = false;
                    } else {
                        z11 = true;
                    }
                    if (z10 || z11) {
                        bVarA = t0VarB2.a();
                        if (z10) {
                            bVarA.b(list6);
                        }
                        if (z11) {
                            bVarA.j = j;
                        }
                        t0VarB2 = bVarA.a();
                    }
                    t0 t0Var110 = t0VarB2;
                    return new DashMediaSource(t0Var110, factory2.f9714b, cVar3, factory2.f9713a, factory2.f9716d, factory2.f9715c.a(t0Var110), factory2.f9717e, factory2.f9719g);
                }
                if (str11.equals("ss")) {
                    factory = new SsMediaSource.Factory((c7.q) nVar.getValue());
                    factory.f9962d = new com.applovin.impl.sdk.nativeAd.c(eVar2);
                    factory.f9965g = new l(strA6);
                    t0VarB = t0.b(uri);
                    t0.f fVar113 = t0VarB.f5244b;
                    fVar113.getClass();
                    bVar2 = factory.f9965g;
                    if (bVar2 == null) {
                        bVar2 = new q6.b();
                    }
                    list = fVar113.f5269c;
                    list2 = fVar113.f5269c;
                    if (list.isEmpty()) {
                        list3 = list2;
                    } else {
                        list3 = factory.f9966h;
                    }
                    if (list3.isEmpty()) {
                        cVar2 = new e6.c(bVar2, list3);
                    } else {
                        cVar2 = bVar2;
                    }
                    if (list2.isEmpty() && !list3.isEmpty()) {
                        t0.b bVarA15 = t0VarB.a();
                        bVarA15.b(list3);
                        t0VarB = bVarA15.a();
                    }
                    t0 t0Var111 = t0VarB;
                    return new SsMediaSource(t0Var111, factory.f9960b, cVar2, factory.f9959a, factory.f9961c, factory.f9962d.a(t0Var111), factory.f9963e, factory.f9964f);
                }
                if (str11.equals("rtsp")) {
                    RtspMediaSource.Factory factory10 = new RtspMediaSource.Factory();
                    factory10.f9839a = strA;
                    t0 t0VarB119 = t0.b(uri);
                    t0VarB119.f5244b.getClass();
                    return new RtspMediaSource(t0VarB119, new com.google.android.exoplayer2.source.rtsp.l(), factory10.f9839a);
                }
                if (str11.equals("rtp")) {
                    c7.i.a aVar1115 = (c7.i.a) nVar2.getValue();
                    b0 b0Var110 = new b0(new androidx.transition.j(11));
                    h5.c cVar19 = new h5.c();
                    c7.s sVar11117 = new c7.s();
                    t0 t0VarB1110 = t0.b(uri);
                    t0VarB1110.f5244b.getClass();
                    return new x(t0VarB1110, aVar1115, b0Var110, cVar19.a(t0VarB1110), sVar11117, 1048576);
                }
                if (str11.equals("udp")) {
                    throw new IllegalArgumentException(a9.a.e("sourceType ", qg.c.a(str2), " ", qg.c.a(str11)));
                }
                fVar = new l5.f();
                if (mVar != null && mVar.s()) {
                    fVar.c();
                }
                fVar.d(i23);
                c7.i.a aVar1116 = (c7.i.a) nVar2.getValue();
                b0 b0Var111 = new b0(fVar);
                c7.s sVar11118 = new c7.s();
                t0 t0VarB1111 = t0.b(uri);
                t0VarB1111.f5244b.getClass();
                xVar = new x(t0VarB1111, aVar1116, b0Var111, eVar2, sVar11118, 1048576);
            }
            return xVar;
        }
        uri = uri2;
        strD = null;
        map2.putAll(ag.k.j(strD));
        if (str15 == null) {
            strJ = str15;
        } else if (mVar != null) {
            strJ = mVar.j(eVar3);
        } else {
            strJ = null;
        }
        if (strJ != null) {
            map2.put("Referer", strJ);
        }
        b(eVar3, jVar3, map2);
        strA = qg.e.a(mVar, str14, map2, eVar3, "ExoPlayerLib/2.15.1");
        userInfo = uri.getUserInfo();
        if (userInfo == null) {
        }
        nVar = new cc.n(new hh.t(context, strA, map2, 4));
        nVar2 = new cc.n(new e0(12));
        strY = g3.f26704l0.y(true);
        if (kotlin.jvm.internal.l.a(strY, "compat")) {
            i11 = 0;
        } else if (kotlin.jvm.internal.l.a(strY, AppLovinMediationProvider.MAX)) {
            i11 = 9;
        } else {
            i11 = 1;
        }
        if (eVar3 != null) {
            if (jVar3 != null) {
                strA2 = jVar3.a("d-t");
            } else {
                strA2 = null;
            }
        } else if (jVar3 != null) {
            strA2 = jVar3.a("d-t");
        } else {
            strA2 = null;
        }
        if (eVar3 == null) {
            if (jVar3 != null) {
                String strA13 = jVar3.a("d-k");
                str5 = strA13;
            } else {
                str5 = null;
            }
        } else if (jVar3 != null) {
            String strA14 = jVar3.a("d-k");
            str5 = strA14;
        } else {
            str5 = null;
        }
        if (eVar3 != null) {
            if (jVar3 != null) {
                strA3 = jVar3.a("d-u");
            } else {
                strA3 = null;
            }
        } else if (jVar3 != null) {
            strA3 = jVar3.a("d-u");
        } else {
            strA3 = null;
        }
        h5.a.f23831b.set(null);
        if (strA2 != null) {
            if (strA2 != null) {
                uuid = c5.f.f4988d;
            } else if (xc.n.y(strA2, "clearkey", false)) {
                uuid = c5.f.f4987c;
            } else if (xc.n.y(strA2, "playready", false)) {
                uuid = c5.f.f4989e;
            } else if (strA3 == null) {
                uuid = c5.f.f4988d;
            } else {
                uuid = c5.f.f4988d;
            }
            uuid2 = uuid;
            if (strA3 == null) {
                str6 = "d-t";
                str7 = "d-u";
                i12 = i11;
                str8 = "clearkey";
                strA4 = null;
                bytes = strA4;
            } else {
                str6 = "d-t";
                str7 = "d-u";
                i12 = i11;
                str8 = "clearkey";
                strA4 = null;
                bytes = strA4;
            }
            if (bytes != null) {
                h5.a.f23831b.set(bytes);
                HashMap map113 = new HashMap();
                UUID uuid113 = c5.f.f4985a;
                c7.s sVar11119 = new c7.s();
                uuid2.getClass();
                bVar = new com.google.android.exoplayer2.drm.b(uuid2, new com.google.android.exoplayer2.drm.k(bytes), map113, true, new int[0], true, sVar11119);
            } else {
                if (strA3 == null) {
                    strA3 = "http://localhost/";
                }
                strH0 = strA3;
                map = new HashMap();
                if (str15 != null) {
                    map.put("Referer", str15);
                }
                b(eVar3, jVar3, map);
                if (xc.n.z(strH0, '|')) {
                    String strC10 = xc.n.c0('|', strH0, strH0);
                    strH0 = xc.n.h0(strH0, '|');
                    tVarY = xc.n.Y(strC10, new char[]{'&', '|'});
                    it2 = tVarY.f36277a.iterator();
                    while (it2.hasNext()) {
                        str10 = (String) tVarY.f36278b.invoke(it2.next());
                        if (xc.n.y(str10, ContainerUtils.KEY_VALUE_DELIMITER, false)) {
                            map.put(xc.n.h0(str10, '='), xc.n.c0('=', str10, str10));
                        }
                    }
                }
                cc.n nVar11111118 = g0.f588c;
                c7.r.a aVar1117 = new c7.r.a();
                jVar2 = new com.google.android.exoplayer2.drm.j(strH0, aVar1117);
                while (r0.hasNext()) {
                    jVar2.d((String) entry3.getKey(), (String) entry3.getValue());
                }
                it = map.entrySet().iterator();
                do {
                    if (it.hasNext()) {
                        next = strA4;
                        break;
                    }
                    next = it.next();
                } while (!xc.l.r((String) ((Map.Entry) next).getKey(), "User-Agent"));
                entry = (Map.Entry) next;
                if (entry != null) {
                    str9 = strA;
                } else {
                    str9 = strA;
                }
                aVar1117.f5488c = str9;
                a aVar1118 = new a(jVar2);
                HashMap map114 = new HashMap();
                UUID uuid114 = c5.f.f4985a;
                c7.s sVar111110 = new c7.s();
                uuid2.getClass();
                bVar = new com.google.android.exoplayer2.drm.b(uuid2, aVar1118, map114, false, new int[0], true, sVar111110);
            }
            eVar2 = bVar;
        } else {
            if (strA2 != null) {
                uuid = c5.f.f4988d;
            } else if (xc.n.y(strA2, "clearkey", false)) {
                uuid = c5.f.f4987c;
            } else if (xc.n.y(strA2, "playready", false)) {
                uuid = c5.f.f4989e;
            } else if (strA3 == null) {
                uuid = c5.f.f4988d;
            } else {
                uuid = c5.f.f4988d;
            }
            uuid2 = uuid;
            if (strA3 == null) {
                str6 = "d-t";
                str7 = "d-u";
                i12 = i11;
                str8 = "clearkey";
                strA4 = null;
                bytes = strA4;
            } else {
                str6 = "d-t";
                str7 = "d-u";
                i12 = i11;
                str8 = "clearkey";
                strA4 = null;
                bytes = strA4;
            }
            if (bytes != null) {
                h5.a.f23831b.set(bytes);
                HashMap map115 = new HashMap();
                UUID uuid115 = c5.f.f4985a;
                c7.s sVar111111 = new c7.s();
                uuid2.getClass();
                bVar = new com.google.android.exoplayer2.drm.b(uuid2, new com.google.android.exoplayer2.drm.k(bytes), map115, true, new int[0], true, sVar111111);
            } else {
                if (strA3 == null) {
                    strA3 = "http://localhost/";
                }
                strH0 = strA3;
                map = new HashMap();
                if (str15 != null) {
                    map.put("Referer", str15);
                }
                b(eVar3, jVar3, map);
                if (xc.n.z(strH0, '|')) {
                    String strC11 = xc.n.c0('|', strH0, strH0);
                    strH0 = xc.n.h0(strH0, '|');
                    tVarY = xc.n.Y(strC11, new char[]{'&', '|'});
                    it2 = tVarY.f36277a.iterator();
                    while (it2.hasNext()) {
                        str10 = (String) tVarY.f36278b.invoke(it2.next());
                        if (xc.n.y(str10, ContainerUtils.KEY_VALUE_DELIMITER, false)) {
                            map.put(xc.n.h0(str10, '='), xc.n.c0('=', str10, str10));
                        }
                    }
                }
                cc.n nVar11111119 = g0.f588c;
                c7.r.a aVar1119 = new c7.r.a();
                jVar2 = new com.google.android.exoplayer2.drm.j(strH0, aVar1119);
                while (r0.hasNext()) {
                    jVar2.d((String) entry3.getKey(), (String) entry3.getValue());
                }
                it = map.entrySet().iterator();
                do {
                    if (it.hasNext()) {
                        next = strA4;
                        break;
                    }
                    next = it.next();
                } while (!xc.l.r((String) ((Map.Entry) next).getKey(), "User-Agent"));
                entry = (Map.Entry) next;
                if (entry != null) {
                    str9 = strA;
                } else {
                    str9 = strA;
                }
                aVar1119.f5488c = str9;
                a aVar11110 = new a(jVar2);
                HashMap map116 = new HashMap();
                UUID uuid116 = c5.f.f4985a;
                c7.s sVar111112 = new c7.s();
                uuid2.getClass();
                bVar = new com.google.android.exoplayer2.drm.b(uuid2, aVar11110, map116, false, new int[0], true, sVar111112);
            }
            eVar2 = bVar;
        }
        if (i0Var2 != null) {
            i0Var3 = i0Var2;
            i0Var3.f30007m = "unknown";
        } else {
            i0Var3 = i0Var2;
        }
        if (eVar3 != null) {
            if (jVar3 != null) {
                strA5 = jVar3.a("d-d");
            } else {
                strA5 = strA4;
            }
            if (strA5 == null) {
                if (eVar3 != null) {
                    strA5 = eVar3.a("d-k");
                } else {
                    strA5 = strA4;
                }
                if (strA5 == null) {
                    if (jVar3 != null) {
                        strA5 = jVar3.a("d-k");
                    } else {
                        strA5 = strA4;
                    }
                }
            }
        } else {
            if (jVar3 != null) {
                strA5 = jVar3.a("d-d");
            } else {
                strA5 = strA4;
            }
            if (strA5 == null) {
                if (eVar3 != null) {
                    strA5 = eVar3.a("d-k");
                } else {
                    strA5 = strA4;
                }
                if (strA5 == null) {
                    if (jVar3 != null) {
                        strA5 = jVar3.a("d-k");
                    } else {
                        strA5 = strA4;
                    }
                }
            }
        }
        if (strA5 != null) {
            strA6 = strA4;
        } else if (!xc.n.Z(strA5, '{')) {
            if (xc.n.z(strA5, ':')) {
                cc.n nVar111111110 = g0.f588c;
                strA6 = vh.q.a(xc.o.s0(32, xc.n.h0(strA5, ':')));
            } else {
                length3 = strA5.length();
                if (20 <= length3) {
                    i21 = 0;
                    while (true) {
                        if (i21 < strA5.length()) {
                            cCharAt = strA5.charAt(i21);
                            if ('A' <= cCharAt) {
                                if ('0' <= cCharAt) {
                                }
                            } else if ('0' <= cCharAt) {
                            }
                        } else {
                            cc.n nVar111111111 = g0.f588c;
                            sb2 = new StringBuilder(128);
                            c10 = 0;
                            bArrDecode = Base64.decode(strA5, 0);
                            length4 = bArrDecode.length;
                            i22 = 0;
                            while (i22 < length4) {
                                Object[] objArr15 = new Object[1];
                                objArr15[c10] = Byte.valueOf(bArrDecode[i22]);
                                sb2.append(String.format("%02x", Arrays.copyOf(objArr15, 1)));
                                i22++;
                                c10 = 0;
                            }
                            strA6 = vh.q.a(sb2.toString());
                            cc.n nVar111111112 = g0.f588c;
                        }
                        i21++;
                    }
                }
                cc.n nVar111111113 = g0.f588c;
                strA6 = strA4;
            }
        } else if (xc.n.z(strA5, ':')) {
            cc.n nVar111111114 = g0.f588c;
            strA6 = vh.q.a(xc.o.s0(32, xc.n.h0(strA5, ':')));
        } else {
            length3 = strA5.length();
            if (20 <= length3) {
                i21 = 0;
                while (true) {
                    if (i21 < strA5.length()) {
                        cCharAt = strA5.charAt(i21);
                        if ('A' <= cCharAt) {
                            if ('0' <= cCharAt) {
                            }
                        } else if ('0' <= cCharAt) {
                        }
                    } else {
                        cc.n nVar111111115 = g0.f588c;
                        sb2 = new StringBuilder(128);
                        c10 = 0;
                        bArrDecode = Base64.decode(strA5, 0);
                        length4 = bArrDecode.length;
                        i22 = 0;
                        while (i22 < length4) {
                            Object[] objArr16 = new Object[1];
                            objArr16[c10] = Byte.valueOf(bArrDecode[i22]);
                            sb2.append(String.format("%02x", Arrays.copyOf(objArr16, 1)));
                            i22++;
                            c10 = 0;
                        }
                        strA6 = vh.q.a(sb2.toString());
                        cc.n nVar111111116 = g0.f588c;
                    }
                    i21++;
                }
            }
            cc.n nVar111111117 = g0.f588c;
            strA6 = strA4;
        }
        str11 = str19;
        if (str11.equals("hls")) {
            if (i0Var3 != null) {
                i0Var3.f30007m = "hls";
            }
            l6.d dVar9 = new l6.d(i12);
            str12 = str6;
            if (eVar3 != null) {
                if (jVar3 != null) {
                    strA7 = jVar3.a(str12);
                } else {
                    strA7 = strA4;
                }
            } else if (jVar3 != null) {
                strA7 = jVar3.a(str12);
            } else {
                strA7 = strA4;
            }
            if (eVar3 != null) {
                if (jVar3 != null) {
                    strA8 = jVar3.a("d-k");
                } else {
                    strA8 = strA4;
                }
            } else if (jVar3 != null) {
                strA8 = jVar3.a("d-k");
            } else {
                strA8 = strA4;
            }
            str13 = str7;
            if (eVar3 == null) {
                if (jVar3 != null) {
                    strA4 = jVar3.a(str13);
                }
            } else if (jVar3 != null) {
                strA4 = jVar3.a(str13);
            }
            factory3 = new HlsMediaSource.Factory(((!(strA7 == null && xc.n.y(strA7, str8, false)) && (strA4 != null || strA8 == null)) || strA6 == null) ? (c7.q) nVar.getValue() : new j((c7.q) nVar.getValue(), strA6));
            factory3.f9819f = new com.applovin.impl.sdk.nativeAd.c(eVar2);
            factory3.f9815b = dVar9;
            t0VarB3 = t0.b(uri);
            l6.c cVar110 = factory3.f9814a;
            t0VarB3.f5244b.getClass();
            aVar = factory3.f9816c;
            t0.f fVar114 = t0VarB3.f5244b;
            list7 = fVar114.f5269c;
            list8 = fVar114.f5269c;
            if (list7.isEmpty()) {
                list9 = factory3.f9822i;
            } else {
                list9 = list8;
            }
            cVar4 = aVar;
            if (!list9.isEmpty()) {
                cVar4 = new m6.c(aVar, list9);
            }
            if (list8.isEmpty()) {
                t0.b bVarA16 = t0VarB3.a();
                bVarA16.b(list9);
                t0VarB3 = bVarA16.a();
            }
            t0 t0Var112 = t0VarB3;
            l6.h hVar15 = factory3.f9815b;
            a1.h hVar16 = factory3.f9818e;
            com.google.android.exoplayer2.drm.e eVarA8 = factory3.f9819f.a(t0Var112);
            c7.s sVar111113 = factory3.f9820g;
            factory3.f9817d.getClass();
            return new HlsMediaSource(t0Var112, cVar110, hVar15, hVar16, eVarA8, sVar111113, new m6.b(cVar110, sVar111113, cVar4), factory3.j, factory3.f9821h);
        }
        i23 = i12;
        if (str11.equals("ts")) {
            if (i0Var3 != null) {
                i0Var3.f30007m = "ts";
            }
            fVar2 = new l5.f();
            if (mVar != null) {
                synchronized (fVar2) {
                    fVar2.f27336a = true;
                }
            }
            fVar2.d(i23);
            c7.q qVar8 = (c7.q) nVar.getValue();
            b0 b0Var112 = new b0(fVar2);
            c7.s sVar111114 = new c7.s();
            t0 t0VarB1112 = t0.b(uri);
            t0VarB1112.f5244b.getClass();
            xVar = new x(t0VarB1112, qVar8, b0Var112, eVar2, sVar111114, 1048576);
        } else {
            if (str11.equals("mpd")) {
                factory2 = new DashMediaSource.Factory((c7.q) nVar.getValue());
                factory2.f9715c = new com.applovin.impl.sdk.nativeAd.c(eVar2);
                factory2.f9720h = new b(strA6);
                t0VarB2 = t0.b(uri);
                j = factory2.f9718f;
                t0.f fVar115 = t0VarB2.f5244b;
                fVar115.getClass();
                dVar = factory2.f9720h;
                if (dVar == null) {
                    dVar = new k6.d();
                }
                list4 = fVar115.f5269c;
                list5 = fVar115.f5269c;
                if (list4.isEmpty()) {
                    list6 = factory2.f9721i;
                } else {
                    list6 = list5;
                }
                if (list6.isEmpty()) {
                    cVar3 = new e6.c(dVar, list6);
                } else {
                    cVar3 = dVar;
                }
                if (list5.isEmpty()) {
                    z10 = false;
                } else {
                    z10 = false;
                }
                if (t0VarB2.f5245c.f5262a == -9223372036854775807L) {
                    z11 = false;
                } else {
                    z11 = false;
                }
                if (z10) {
                    bVarA = t0VarB2.a();
                    if (z10) {
                        bVarA.b(list6);
                    }
                    if (z11) {
                        bVarA.j = j;
                    }
                    t0VarB2 = bVarA.a();
                } else {
                    bVarA = t0VarB2.a();
                    if (z10) {
                        bVarA.b(list6);
                    }
                    if (z11) {
                        bVarA.j = j;
                    }
                    t0VarB2 = bVarA.a();
                }
                t0 t0Var113 = t0VarB2;
                return new DashMediaSource(t0Var113, factory2.f9714b, cVar3, factory2.f9713a, factory2.f9716d, factory2.f9715c.a(t0Var113), factory2.f9717e, factory2.f9719g);
            }
            if (str11.equals("ss")) {
                factory = new SsMediaSource.Factory((c7.q) nVar.getValue());
                factory.f9962d = new com.applovin.impl.sdk.nativeAd.c(eVar2);
                factory.f9965g = new l(strA6);
                t0VarB = t0.b(uri);
                t0.f fVar116 = t0VarB.f5244b;
                fVar116.getClass();
                bVar2 = factory.f9965g;
                if (bVar2 == null) {
                    bVar2 = new q6.b();
                }
                list = fVar116.f5269c;
                list2 = fVar116.f5269c;
                if (list.isEmpty()) {
                    list3 = list2;
                } else {
                    list3 = factory.f9966h;
                }
                if (list3.isEmpty()) {
                    cVar2 = new e6.c(bVar2, list3);
                } else {
                    cVar2 = bVar2;
                }
                if (list2.isEmpty()) {
                    t0.b bVarA17 = t0VarB.a();
                    bVarA17.b(list3);
                    t0VarB = bVarA17.a();
                }
                t0 t0Var114 = t0VarB;
                return new SsMediaSource(t0Var114, factory.f9960b, cVar2, factory.f9959a, factory.f9961c, factory.f9962d.a(t0Var114), factory.f9963e, factory.f9964f);
            }
            if (str11.equals("rtsp")) {
                RtspMediaSource.Factory factory11 = new RtspMediaSource.Factory();
                factory11.f9839a = strA;
                t0 t0VarB1113 = t0.b(uri);
                t0VarB1113.f5244b.getClass();
                return new RtspMediaSource(t0VarB1113, new com.google.android.exoplayer2.source.rtsp.l(), factory11.f9839a);
            }
            if (str11.equals("rtp")) {
                c7.i.a aVar11111 = (c7.i.a) nVar2.getValue();
                b0 b0Var113 = new b0(new androidx.transition.j(11));
                h5.c cVar111 = new h5.c();
                c7.s sVar111115 = new c7.s();
                t0 t0VarB1114 = t0.b(uri);
                t0VarB1114.f5244b.getClass();
                return new x(t0VarB1114, aVar11111, b0Var113, cVar111.a(t0VarB1114), sVar111115, 1048576);
            }
            if (str11.equals("udp")) {
                throw new IllegalArgumentException(a9.a.e("sourceType ", qg.c.a(str2), " ", qg.c.a(str11)));
            }
            fVar = new l5.f();
            if (mVar != null) {
                fVar.c();
            }
            fVar.d(i23);
            c7.i.a aVar11112 = (c7.i.a) nVar2.getValue();
            b0 b0Var114 = new b0(fVar);
            c7.s sVar111116 = new c7.s();
            t0 t0VarB1115 = t0.b(uri);
            t0VarB1115.f5244b.getClass();
            xVar = new x(t0VarB1115, aVar11112, b0Var114, eVar2, sVar111116, 1048576);
        }
        return xVar;
    }

    public static void b(ng.e eVar, jh.j jVar, HashMap map) throws IOException {
        String strA;
        if (eVar == null || (strA = eVar.a("http-h")) == null) {
            strA = jVar != null ? jVar.a("http-h") : null;
        }
        if (strA != null) {
            if (!xc.n.Z(strA, '{')) {
                for (String str : xc.n.W(strA, new char[]{'&'}, 6)) {
                    if (xc.n.z(str, '=')) {
                        List listW = xc.n.W(str, new char[]{'='}, 2);
                        map.put((String) listW.get(0), (String) listW.get(1));
                    }
                }
                return;
            }
            cc.n nVar = ag.k.f605a;
            JsonReader jsonReaderF = ag.k.f(strA);
            try {
                if (jsonReaderF.peek() != JsonToken.BEGIN_OBJECT) {
                    cc.n nVar2 = g0.f588c;
                    jsonReaderF.skipValue();
                    return;
                }
                jsonReaderF.beginObject();
                while (jsonReaderF.hasNext()) {
                    String strNextName = jsonReaderF.nextName();
                    if (jsonReaderF.peek() == JsonToken.NULL) {
                        jsonReaderF.nextNull();
                    } else {
                        map.put(strNextName, jsonReaderF.nextString());
                        cc.r rVar = cc.r.f5602a;
                    }
                }
                jsonReaderF.endObject();
            } catch (EOFException unused) {
                cc.n nVar3 = g0.f588c;
            }
        }
    }
}
