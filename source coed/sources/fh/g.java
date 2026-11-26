package fh;

import ah.k1;
import ah.r1;
import ah.u1;
import ah.y0;
import android.util.JsonReader;
import android.util.JsonToken;
import com.huawei.hms.framework.common.ContainerUtils;
import com.huawei.openalliance.ad.ppskit.beans.metadata.LocalChannelInfo;
import com.huawei.openalliance.ad.ppskit.constant.et;
import com.huawei.openalliance.ad.ppskit.constant.fr;
import com.huawei.openalliance.ad.ppskit.constant.fv;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.StringReader;
import java.util.ArrayList;
import java.util.Collection;
import java.util.EnumMap;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentLinkedQueue;
import org.json.JSONObject;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final cc.n f22922a = new cc.n(new r1(1));

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final cc.n f22923b = new cc.n(new e(0));

    public static final class a {

        /* JADX INFO: renamed from: fh.g$a$a, reason: collision with other inner class name */
        public static final /* synthetic */ class C0229a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public static final /* synthetic */ int[] f22924a;

            static {
                int[] iArr = new int[JsonToken.values().length];
                try {
                    iArr[JsonToken.STRING.ordinal()] = 1;
                } catch (NoSuchFieldError unused) {
                }
                try {
                    iArr[JsonToken.BEGIN_OBJECT.ordinal()] = 2;
                } catch (NoSuchFieldError unused2) {
                }
                f22924a = iArr;
            }
        }

        public static String a(String str, Map map) {
            int iIntValue;
            if (str != null && !xc.n.J(str)) {
                int iG = xc.n.G(str, '|', 0, 6);
                Integer numValueOf = Integer.valueOf(iG);
                if (iG < 0) {
                    numValueOf = null;
                }
                if (numValueOf != null) {
                    iIntValue = numValueOf.intValue();
                } else {
                    int iG2 = xc.n.G(str, '#', 0, 6);
                    Integer numValueOf2 = iG2 >= 0 ? Integer.valueOf(iG2) : null;
                    if (numValueOf2 != null) {
                        iIntValue = numValueOf2.intValue();
                    }
                }
                String strSubstring = str.substring(0, iIntValue);
                String strSubstring2 = str.substring(iIntValue + 1);
                LinkedHashMap linkedHashMap = new LinkedHashMap();
                ArrayList arrayList = new ArrayList();
                StringBuilder sb2 = new StringBuilder();
                int length = strSubstring2.length();
                boolean z10 = false;
                for (int i10 = 0; i10 < length; i10++) {
                    char cCharAt = strSubstring2.charAt(i10);
                    if (cCharAt == '\"') {
                        z10 = !z10;
                        sb2.append(cCharAt);
                    } else if (cCharAt != '&' || z10) {
                        sb2.append(cCharAt);
                    } else {
                        if (sb2.length() > 0) {
                            arrayList.add(sb2.toString());
                            sb2.setLength(0);
                        }
                        cc.r rVar = cc.r.f5602a;
                    }
                }
                if (sb2.length() > 0) {
                    arrayList.add(sb2.toString());
                }
                int size = arrayList.size();
                int i11 = 0;
                while (i11 < size) {
                    Object obj = arrayList.get(i11);
                    i11++;
                    String str2 = (String) obj;
                    if (xc.n.z(str2, '=')) {
                        List listW = xc.n.W(str2, new char[]{'='}, 2);
                        String str3 = (String) listW.get(0);
                        String strU = androidx.lifecycle.s.u((String) listW.get(1));
                        if (strU != null) {
                            String lowerCase = str3.length() == 0 ? str3 : str3.toLowerCase(Locale.getDefault());
                            int iHashCode = lowerCase.hashCode();
                            if (iHashCode != -722568161) {
                                if (iHashCode != 486342275) {
                                    if (iHashCode == 1085069613 && lowerCase.equals("referer")) {
                                        map.put(b.A, strU);
                                    }
                                } else if (lowerCase.equals("user-agent")) {
                                    map.put(b.f22944z, strU);
                                }
                                linkedHashMap.put(str3, strU);
                            } else if (lowerCase.equals(LocalChannelInfo.KEY_REFERRER)) {
                                map.put(b.A, strU);
                            } else {
                                linkedHashMap.put(str3, strU);
                            }
                        }
                    }
                }
                if (!linkedHashMap.isEmpty()) {
                    b bVar = b.K;
                    cc.n nVar = ag.k.f605a;
                    map.put(bVar, new JSONObject(linkedHashMap).toString());
                }
                return strSubstring;
            }
            return str;
        }

        public static HashMap b(JsonReader jsonReader, String str, Set set) throws IOException {
            String strE;
            JsonToken jsonTokenPeek = jsonReader.peek();
            int i10 = jsonTokenPeek == null ? -1 : C0229a.f22924a[jsonTokenPeek.ordinal()];
            int i11 = 0;
            if (i10 == 1) {
                HashMap map = new HashMap();
                cc.n nVar = ag.k.f605a;
                for (String str2 : xc.n.X(ag.k.b(jsonReader, str, set), new String[]{"&"}, 0, 6)) {
                    if (xc.n.z(str2, '=')) {
                        List listW = xc.n.W(str2, new char[]{'='}, 6);
                        String str3 = (String) listW.get(0);
                        String str4 = (String) listW.get(1);
                        String strE2 = ag.h0.E(str3);
                        if (strE2 != null && (strE = ag.h0.E(str4)) != null) {
                            map.put(strE2, strE);
                        }
                    }
                }
                if (!map.isEmpty()) {
                    return map;
                }
            } else {
                if (i10 != 2) {
                    jsonReader.skipValue();
                    return null;
                }
                HashMap map2 = new HashMap();
                cc.n nVar2 = ag.k.f605a;
                ag.k.d(jsonReader, new f(jsonReader, set, map2, i11));
                if (!map2.isEmpty()) {
                    return map2;
                }
            }
            return null;
        }

        public static String c(BufferedReader bufferedReader) throws IOException {
            StringBuilder sb2 = new StringBuilder();
            int i10 = 0;
            while (true) {
                int i11 = bufferedReader.read();
                if (i11 == -1) {
                    if (sb2.length() == 0) {
                        return null;
                    }
                    return sb2.toString();
                }
                if (i11 == 10) {
                    return sb2.toString();
                }
                if (i11 == 13) {
                    bufferedReader.mark(1);
                    int i12 = bufferedReader.read();
                    if (i12 != 10 && i12 != -1) {
                        bufferedReader.reset();
                    }
                    return sb2.toString();
                }
                i10++;
                if (i10 > 100000) {
                    cc.n nVar = ag.g0.f588c;
                    return null;
                }
                sb2.append((char) i11);
            }
        }
    }

    /* JADX WARN: Enum visitor error
    jadx.core.utils.exceptions.JadxRuntimeException: Can't remove SSA var: r0v2 fh.g$b[], still in use, count: 1, list:
      (r0v2 fh.g$b[]) from 0x037c: CONSTRUCTOR (r0v2 fh.g$b[]) A[MD:(java.lang.Enum[]):void (m), WRAPPED] call: jc.a.<init>(java.lang.Enum[]):void type: CONSTRUCTOR
    	at jadx.core.utils.InsnRemover.removeSsaVar(InsnRemover.java:164)
    	at jadx.core.utils.InsnRemover.unbindResult(InsnRemover.java:129)
    	at jadx.core.utils.InsnRemover.lambda$unbindInsns$1(InsnRemover.java:101)
    	at java.base/java.util.ArrayList.forEach(ArrayList.java:1596)
    	at jadx.core.utils.InsnRemover.unbindInsns(InsnRemover.java:100)
    	at jadx.core.utils.InsnRemover.removeAllAndUnbind(InsnRemover.java:257)
    	at jadx.core.dex.visitors.EnumVisitor.convertToEnum(EnumVisitor.java:187)
    	at jadx.core.dex.visitors.EnumVisitor.visit(EnumVisitor.java:102)
     */
    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    public static final class b {
        f22925e("NAME", null, null, null),
        f22926f("CH_NUMBER", "ch-number", null, null),
        f22927g("GROUP_TITLE", "group-title", null, null),
        f22928h("GROUP_LOGO", "group-logo", null, null),
        f22929i("PARENT_CODE", "parent-code", null, null),
        j("CH_ID", "ch-id", null, null),
        f22930k("TVG_ID", "tvg-id", null, null),
        f22931l("TVG_NAME", "tvg-name", null, null),
        f22932m("TVG_LOGO", "tvg-logo", "logo", null),
        f22933n("TVG_REC", "tvg-rec", null, null),
        f22934o("CATCHUP", "catchup", null, null),
        f22935p("CATCHUP_ENABLE", "catchup-enable", null, null),
        f22936q("CATCHUP_TYPE", "catchup-type", null, null),
        f22937r("CATCHUP_SOURCE", "catchup-source", null, "c-s"),
        f22938s("CATCHUP_TIME", "catchup-time", null, null),
        f22939t("CATCHUP_DAYS", "catchup-days", null, null),
        u("CONTENT_TYPE", "content-type", null, null),
        f22940v("TIMESHIFT", "timeshift", null, null),
        f22941w("TYPE", "type", "tvg-type", null),
        f22942x("ADULT", "adult", null, "a"),
        f22943y("TVG_SHIFT", "tvg-shift", null, null),
        f22944z("USER_AGENT", null, null, fr.f15004a),
        A("REFERRER", null, null, "ref"),
        B("AUDIO_TRACK", "audio-track", null, "at"),
        C("VIDEO_TRACK", "video-track", null, "vt"),
        D("BL_AUDIO_TRACK", "bl-audio-track", null, "bl-at"),
        E("BL_VIDEO_TRACK", "bl-video-track", null, "bl-vt"),
        F("DRM_TYPE", null, null, "d-t"),
        G("DRM_KEY", null, null, "d-k"),
        H("DRM_URL", null, null, "d-u"),
        I("DRM_DATA", null, null, "d-d"),
        J("HTTP_HEADERS", null, null, "http-h"),
        K("EXT_HTTP", null, null, "http-h"),
        L("LAZY_ATTRS_URL", null, null, "lz-at-ur"),
        M("CODEC", fv.f15036e, null, "cdc"),
        N("SOURCE_FORMAT", null, null, "sfl"),
        O("TVG_SERIE", "tvg-serie", null, null),
        P("SERIE_TITLE", "serie-title", null, null),
        Q("TVG_SEASON", "tvg-season", null, null),
        R("TVG_EPISODE", "tvg-episode", null, null),
        S("TVG_TMDB", "tvg-tmdb", null, null),
        T("TVG_IMDB", "tvg-imdb", null, null),
        U("SEEK_PREVIEW", "seek_preview", null, "s-p");

        public static final /* synthetic */ jc.a W;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f22945a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f22946b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final String f22947c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final cc.n f22948d;

        static {
            W = new jc.a(bVarArr);
        }

        public b() {
            throw null;
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public b(String str, String str2, String str3, String str4) {
            super(str, i);
            str3 = (i & 2) != 0 ? null : str3;
            str4 = (i & 4) != 0 ? null : str4;
            this.f22945a = str2;
            this.f22946b = str3;
            this.f22947c = str4;
            this.f22948d = new cc.n(new u1(this, 1));
        }

        public static b valueOf(String str) {
            return (b) Enum.valueOf(b.class, str);
        }

        public static b[] values() {
            return (b[]) V.clone();
        }
    }

    /* JADX WARN: Enum visitor error
    jadx.core.utils.exceptions.JadxRuntimeException: Can't remove SSA var: r0v4 fh.g$c[], still in use, count: 1, list:
      (r0v4 fh.g$c[]) from 0x00f3: CONSTRUCTOR (r0v4 fh.g$c[]) A[MD:(java.lang.Enum[]):void (m), WRAPPED] call: jc.a.<init>(java.lang.Enum[]):void type: CONSTRUCTOR
    	at jadx.core.utils.InsnRemover.removeSsaVar(InsnRemover.java:164)
    	at jadx.core.utils.InsnRemover.unbindResult(InsnRemover.java:129)
    	at jadx.core.utils.InsnRemover.lambda$unbindInsns$1(InsnRemover.java:101)
    	at java.base/java.util.ArrayList.forEach(ArrayList.java:1596)
    	at jadx.core.utils.InsnRemover.unbindInsns(InsnRemover.java:100)
    	at jadx.core.utils.InsnRemover.removeAllAndUnbind(InsnRemover.java:257)
    	at jadx.core.dex.visitors.EnumVisitor.convertToEnum(EnumVisitor.java:187)
    	at jadx.core.dex.visitors.EnumVisitor.visit(EnumVisitor.java:102)
     */
    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    public static final class c {
        URL_EPG("url-epg", null),
        URL_TVG("url-tvg", "x-tvg-url"),
        URL_LOGO("url-logo", null),
        CATCHUP("catchup", null),
        CATCHUP_TYPE("catchup-type", null),
        CATCHUP_TIME("catchup-time", null),
        CATCHUP_DAYS("catchup-days", null),
        CATCHUP_SOURCE("catchup-source", null),
        REFRESH("refresh", null),
        REFRESH_AT("refresh_at", null),
        MAX_CONN("max-conn", null),
        BILLED_TILL("billed-till", null),
        BILLED_MSG("billed-msg", null),
        VOD_LIBRARY("vod_library", null);


        /* JADX INFO: renamed from: s, reason: collision with root package name */
        public static final /* synthetic */ jc.a f22963s;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f22964a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f22965b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final cc.n f22966c;

        static {
            f22963s = new jc.a(cVarArr);
        }

        public c(String str, String str2) {
            super(str, i);
            this.f22964a = str;
            this.f22965b = str2;
            this.f22966c = new cc.n(new y0(this, 3));
        }

        public static c valueOf(String str) {
            return (c) Enum.valueOf(c.class, str);
        }

        public static c[] values() {
            return (c[]) f22962r.clone();
        }
    }

    /* JADX WARN: Code duplicated, block: B:128:0x0296  */
    /* JADX WARN: Code duplicated, block: B:131:0x02a0  */
    /* JADX WARN: Code duplicated, block: B:135:0x02b5  */
    /* JADX WARN: Code duplicated, block: B:137:0x02bb  */
    /* JADX WARN: Code duplicated, block: B:139:0x02c5  */
    /* JADX WARN: Code duplicated, block: B:147:0x02fa A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:148:0x02fc  */
    /* JADX WARN: Code duplicated, block: B:150:0x0304 A[LOOP:6: B:129:0x029a->B:150:0x0304, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:178:0x02ad A[SYNTHETIC] */
    public g(BufferedReader bufferedReader, gh.f fVar) throws IOException {
        String string;
        List<String> list;
        Iterator<T> it;
        String str;
        String strE;
        BufferedReader bufferedReader2 = bufferedReader;
        pc.p<Map<b, String>, String, cc.r> pVar = fVar.f23556c;
        ConcurrentLinkedQueue concurrentLinkedQueue = new ConcurrentLinkedQueue();
        concurrentLinkedQueue.add(bufferedReader2);
        while (true) {
            BufferedReader bufferedReader3 = (BufferedReader) concurrentLinkedQueue.poll();
            if (bufferedReader3 == null) {
                return;
            }
            boolean zEquals = bufferedReader3.equals(bufferedReader2);
            EnumMap enumMap = new EnumMap(b.class);
            while (true) {
                String strC = a.c(bufferedReader3);
                if (strC == null || (string = xc.n.l0(strC).toString()) == null) {
                    break;
                }
                if (string.length() != 0) {
                    if (string.charAt(0) != '#') {
                        List<String> list2 = vg.z.f35770b;
                        if ((list2 instanceof Collection) && list2.isEmpty()) {
                            list = vg.z.f35769a;
                            if (list instanceof Collection) {
                                it = list.iterator();
                                while (it.hasNext()) {
                                    if (xc.l.w(string, (String) it.next(), false)) {
                                        if (!enumMap.containsKey(b.f22925e)) {
                                            break;
                                        }
                                        if (!enumMap.isEmpty()) {
                                            str = (String) enumMap.get(b.f22927g);
                                            if (str == null) {
                                                if (pVar != null) {
                                                    pVar.invoke(enumMap, string);
                                                }
                                            } else if (pVar != null) {
                                                pVar.invoke(enumMap, string);
                                            }
                                        }
                                        enumMap.clear();
                                        break;
                                    }
                                }
                            } else {
                                it = list.iterator();
                                while (it.hasNext()) {
                                    if (xc.l.w(string, (String) it.next(), false)) {
                                        if (!enumMap.containsKey(b.f22925e)) {
                                            break;
                                        }
                                        if (!enumMap.isEmpty()) {
                                            str = (String) enumMap.get(b.f22927g);
                                            if (str == null) {
                                                if (pVar != null) {
                                                    pVar.invoke(enumMap, string);
                                                }
                                            } else if (pVar != null) {
                                                pVar.invoke(enumMap, string);
                                            }
                                        }
                                        enumMap.clear();
                                        break;
                                    }
                                }
                            }
                        } else {
                            Iterator<T> it2 = list2.iterator();
                            while (true) {
                                if (it2.hasNext()) {
                                    if (xc.l.w(string, (String) it2.next(), false)) {
                                        b bVar = b.u;
                                        if (kotlin.jvm.internal.l.a(enumMap.get(bVar), "playlist") || kotlin.jvm.internal.l.a(enumMap.get(b.f22941w), "playlist") || (!enumMap.containsKey(b.f22932m) && !enumMap.containsKey(b.f22925e))) {
                                            if (kotlin.jvm.internal.l.a(enumMap.get(bVar), "playlist") || kotlin.jvm.internal.l.a(enumMap.get(b.f22941w), "playlist")) {
                                                cc.n nVar = ag.g0.f588c;
                                                try {
                                                    String strN = bg.f.f4679a.n(string, new bg.f.b(1, 11));
                                                    if (xc.l.w(strN, "#EXTM3U", false)) {
                                                        concurrentLinkedQueue.add(new BufferedReader(new StringReader(strN)));
                                                    } else {
                                                        boolean z10 = m1.f35931a;
                                                        m1.B(null, "Incorrect include " + enumMap.values(), null);
                                                    }
                                                } catch (IOException unused) {
                                                } catch (Exception e10) {
                                                    ag.g0.b(e10, null);
                                                }
                                                enumMap.clear();
                                            } else {
                                                enumMap.clear();
                                            }
                                        }
                                    }
                                }
                                list = vg.z.f35769a;
                                if ((list instanceof Collection) || !list.isEmpty()) {
                                    it = list.iterator();
                                    while (it.hasNext()) {
                                        if (xc.l.w(string, (String) it.next(), false)) {
                                            if (!enumMap.containsKey(b.f22925e)) {
                                                break;
                                            }
                                            if (!enumMap.isEmpty()) {
                                                str = (String) enumMap.get(b.f22927g);
                                                if (str == null && xc.n.z(str, ';')) {
                                                    wc.t tVarY = xc.n.Y(str, new char[]{';'});
                                                    Iterator it3 = tVarY.f36277a.iterator();
                                                    while (it3.hasNext()) {
                                                        enumMap.put(b.f22927g, (String) tVarY.f36278b.invoke(it3.next()));
                                                        if (pVar != null) {
                                                            pVar.invoke(enumMap, string);
                                                        }
                                                    }
                                                } else if (pVar != null) {
                                                    pVar.invoke(enumMap, string);
                                                }
                                            }
                                            enumMap.clear();
                                            break;
                                        }
                                    }
                                }
                            }
                        }
                    } else if (xc.l.w(string, "#EXTM3U", false)) {
                        if (zEquals) {
                            EnumMap enumMap2 = new EnumMap(c.class);
                            wc.t tVarY2 = xc.n.Y(string.length() == 0 ? string : string.toLowerCase(Locale.getDefault()), new char[]{' ', '='});
                            Iterator it4 = tVarY2.f36277a.iterator();
                            while (it4.hasNext()) {
                                ArrayList arrayList = (ArrayList) ((Map) f22923b.getValue()).get((String) tVarY2.f36278b.invoke(it4.next()));
                                if (arrayList != null) {
                                    Iterator it5 = ((Iterable) ((c) dc.s.b0(arrayList)).f22966c.getValue()).iterator();
                                    while (it5.hasNext()) {
                                        String strE2 = e((String) it5.next(), string);
                                        if (strE2 != null) {
                                            int size = arrayList.size();
                                            int i10 = 0;
                                            while (i10 < size) {
                                                Object obj = arrayList.get(i10);
                                                i10++;
                                                enumMap2.put((c) obj, strE2);
                                            }
                                        }
                                    }
                                }
                            }
                            pc.l<Map<c, String>, cc.r> lVar = fVar.f23554a;
                            if (lVar != null) {
                                lVar.invoke(enumMap2);
                            }
                            c4.a0 a0Var = fVar.f23557d;
                            if (a0Var != null) {
                                k1 k1Var = (k1) a0Var.f4746b;
                                List list3 = (List) a0Var.f4745a;
                                if (!list3.isEmpty()) {
                                    wc.t tVarY3 = xc.n.Y(string.length() == 0 ? string : string.toLowerCase(Locale.getDefault()), new char[]{' ', '='});
                                    Iterator it6 = tVarY3.f36277a.iterator();
                                    while (it6.hasNext()) {
                                        String str2 = (String) tVarY3.f36278b.invoke(it6.next());
                                        if (list3.contains(str2)) {
                                            String strE3 = e(" " + str2 + ContainerUtils.KEY_VALUE_DELIMITER, string);
                                            if (strE3 != null) {
                                                k1Var.invoke(str2, strE3);
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    } else if (xc.l.w(string, "#EXTINF", false)) {
                        b(string, enumMap);
                    } else if (xc.l.w(string, "#EXTGRP", false)) {
                        String strE4 = ag.h0.E(xc.n.c0(':', string, string));
                        if (strE4 != null) {
                            enumMap.put(b.f22927g, strE4);
                        }
                    } else if (xc.l.w(string, "#EXTVLCOPT:", false)) {
                        c(string, enumMap);
                    } else if (xc.l.w(string, "#KODIPROP:", false)) {
                        d(string, enumMap);
                    } else if (xc.l.w(string, "#EXTHTTP:", false)) {
                        String strE5 = ag.h0.E(xc.n.d0(string, "#EXTHTTP:"));
                        if (strE5 != null) {
                            enumMap.put(b.K, strE5);
                        }
                    } else if (xc.l.w(string, "#EXTATTRFROMURL", false) && (strE = ag.h0.E(xc.n.c0(':', string, string))) != null) {
                        enumMap.put(b.L, strE);
                    }
                }
            }
            bufferedReader2 = bufferedReader;
        }
    }

    public static void a(String str, EnumMap enumMap) {
        String strE;
        if (xc.l.w(str, "#EXTINF", false)) {
            b(str, enumMap);
            return;
        }
        if (xc.l.w(str, "#EXTGRP", false)) {
            enumMap.put(b.f22927g, xc.n.l0((String) androidx.lifecycle.s.p(str, ':', null).get(1)).toString());
            return;
        }
        if (xc.l.w(str, "#EXTVLCOPT:", false)) {
            c(str, enumMap);
            return;
        }
        if (xc.l.w(str, "#KODIPROP:", false)) {
            d(str, enumMap);
            return;
        }
        if (xc.l.w(str, "#EXTHTTP:", false)) {
            String strE2 = ag.h0.E(xc.n.d0(str, "#EXTHTTP:"));
            if (strE2 == null) {
                return;
            }
            enumMap.put(b.K, strE2);
            return;
        }
        if (!xc.l.w(str, "#EXTATTRFROMURL", false) || (strE = ag.h0.E(xc.n.c0(':', str, str))) == null) {
            return;
        }
        enumMap.put(b.L, strE);
    }

    public static void b(String str, EnumMap enumMap) {
        int iH;
        ArrayList arrayList = new ArrayList();
        int length = str.length();
        int i10 = 0;
        while (true) {
            if (i10 >= length) {
                i10 = -1;
                break;
            }
            char cCharAt = str.charAt(i10);
            if (cCharAt != '\"' && cCharAt != '\'' && cCharAt != '`') {
                if (cCharAt == ',' && arrayList.isEmpty()) {
                    break;
                }
            } else if (arrayList.isEmpty() || ((Character) dc.s.i0(arrayList)).charValue() != cCharAt) {
                arrayList.add(Character.valueOf(cCharAt));
            } else {
                arrayList.remove(arrayList.size() - 1);
            }
            i10++;
        }
        String string = xc.n.l0(i10 != -1 ? str.substring(i10 + 1) : xc.n.e0(',', str, "")).toString();
        if (string.length() > 0 && xc.n.G(string, '[', 0, 6) != -1) {
            Locale locale = Locale.ROOT;
            int iH2 = xc.n.H(string.toLowerCase(locale), "[color", 0, false, 6);
            if (iH2 != -1 && (iH = xc.n.H(string.toLowerCase(locale), "[/color]", 0, false, 6)) > iH2) {
                String strConcat = string.substring(0, iH2).concat(string.substring(iH + 8));
                int length2 = strConcat.length() - 1;
                int i11 = 0;
                boolean z10 = false;
                while (i11 <= length2) {
                    boolean z11 = kotlin.jvm.internal.l.b(strConcat.charAt(!z10 ? i11 : length2), 32) <= 0;
                    if (z10) {
                        if (!z11) {
                            break;
                        } else {
                            length2--;
                        }
                    } else if (z11) {
                        i11++;
                    } else {
                        z10 = true;
                    }
                }
                string = strConcat.subSequence(i11, length2 + 1).toString();
            }
        }
        if (string.length() > 0) {
            enumMap.put(b.f22925e, string);
        }
        wc.t tVarY = xc.n.Y(str.length() == 0 ? str : str.toLowerCase(Locale.getDefault()), new char[]{' ', '='});
        Iterator it = tVarY.f36277a.iterator();
        while (it.hasNext()) {
            ArrayList arrayList2 = (ArrayList) ((Map) f22922a.getValue()).get((String) tVarY.f36278b.invoke(it.next()));
            if (arrayList2 != null) {
                Iterator it2 = ((Iterable) ((b) dc.s.b0(arrayList2)).f22948d.getValue()).iterator();
                while (it2.hasNext()) {
                    String strE = e((String) it2.next(), str);
                    if (strE != null) {
                        int size = arrayList2.size();
                        int i12 = 0;
                        while (i12 < size) {
                            Object obj = arrayList2.get(i12);
                            i12++;
                            enumMap.put((b) obj, strE);
                        }
                    }
                }
            }
        }
    }

    public static void c(String str, EnumMap enumMap) {
        if (xc.n.z(str, '=')) {
            List listW = xc.n.W(xc.n.l0(xc.n.d0(str, "#EXTVLCOPT:")).toString(), new char[]{'='}, 2);
            if (listW.size() < 2) {
                listW = null;
            }
            if (listW == null) {
                return;
            }
            String str2 = (String) listW.get(0);
            String str3 = (String) listW.get(1);
            String string = xc.n.l0(str2).toString();
            if (kotlin.jvm.internal.l.a(string, "http-user-agent")) {
                enumMap.put(b.f22944z, androidx.lifecycle.s.u(str3));
            } else if (kotlin.jvm.internal.l.a(string, "http-referrer")) {
                enumMap.put(b.A, androidx.lifecycle.s.u(str3));
            } else {
                cc.n nVar = ag.g0.f588c;
            }
        }
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public static void d(String str, EnumMap enumMap) {
        if (xc.n.z(str, '=')) {
            List listW = xc.n.W(xc.n.l0(xc.n.c0(':', str, str)).toString(), new char[]{'='}, 2);
            String str2 = (String) listW.get(0);
            String str3 = (String) listW.get(1);
            String string = xc.n.l0(str2).toString();
            switch (string.hashCode()) {
                case -1291712964:
                    if (string.equals("inputstream.adaptive.license_data")) {
                        enumMap.put(b.I, ag.h0.E(str3));
                        return;
                    }
                    break;
                case -1291213364:
                    if (string.equals("inputstream.adaptive.license_type")) {
                        enumMap.put(b.F, ag.h0.E(str3));
                        return;
                    }
                    break;
                case -778368842:
                    if (string.equals("inputstreamaddon")) {
                        return;
                    }
                    break;
                case 235433357:
                    if (string.equals("inputstream.adaptive.license_key")) {
                        if (xc.l.w(str3, et.f14871a, false) || xc.l.w(str3, et.f14872b, false)) {
                            enumMap.put(b.H, ag.h0.E(str3));
                            return;
                        } else {
                            enumMap.put(b.G, ag.h0.E(str3));
                            return;
                        }
                    }
                    break;
                case 1290365046:
                    if (string.equals("inputstream.adaptive.manifest_type")) {
                        b bVar = b.N;
                        String strA = qg.c.a.a(ag.h0.E(str3));
                        if (strA == null) {
                            strA = null;
                        }
                        enumMap.put(bVar, strA);
                        return;
                    }
                    break;
                case 1742553627:
                    if (string.equals("inputstream.adaptive.stream_headers")) {
                        enumMap.put(b.J, ag.h0.E(str3));
                        return;
                    }
                    break;
            }
            cc.n nVar = ag.g0.f588c;
        }
    }

    public static String e(String str, String str2) {
        int i10;
        char cCharAt;
        int iH = xc.n.H(str2, str, 0, true, 2);
        if (iH != -1) {
            int length = str.length() + iH;
            if (str2.length() > length + 2 && str2.charAt(length) == '\"') {
                int i11 = length + 1;
                int iG = xc.n.G(str2, '\"', i11, 4);
                if (iG != -1) {
                    return ag.h0.E(str2.substring(i11, iG));
                }
            } else if (str2.length() > length + 1) {
                char cCharAt2 = str2.charAt(length);
                if ((cCharAt2 < '0' || cCharAt2 > '9') && cCharAt2 != '-' && cCharAt2 != '+') {
                    return null;
                }
                int i12 = length;
                while (i12 < str2.length() - 1 && (((cCharAt = str2.charAt((i10 = i12 + 1))) >= '0' && cCharAt <= '9') || cCharAt == '-' || cCharAt == '+')) {
                    i12 = i10;
                }
                return ag.h0.E(xc.n.b0(str2, new uc.f(length, i12, 1)));
            }
        }
        return null;
    }
}
