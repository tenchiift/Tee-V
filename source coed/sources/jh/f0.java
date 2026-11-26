package jh;

import ag.h0;
import ah.d5;
import android.net.Uri;
import com.huawei.openalliance.ad.ppskit.am;
import com.huawei.openalliance.ad.ppskit.beans.metadata.LocalChannelInfo;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.io.BufferedReader;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import org.xmlpull.v1.XmlPullParser;
import vh.h1;

/* JADX INFO: loaded from: classes4.dex */
public final class f0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Map<String, String> f25920a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ArrayList<j> f25921b = new ArrayList<>();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ArrayList<String> f25922c = new ArrayList<>();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ArrayList<String> f25923d = new ArrayList<>();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HashSet<String> f25924e = new HashSet<>();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final boolean f25925f = vh.z.c();

    public static final class a {
        /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
        /* JADX WARN: Code duplicated, block: B:161:0x0360  */
        /* JADX WARN: Code duplicated, block: B:87:0x01ae  */
        /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
        public static void a(fg.c cVar, String str, j jVar, boolean z10) {
            if ((jVar != null ? jVar.f25967c : null) != null) {
                fg.c cVar2 = jVar.f25967c;
                int i10 = cVar2.f22873f;
                if (i10 != 0) {
                    cVar.f22873f = i10;
                }
                cVar.f22875h = cVar2.f22875h;
                List<String> listG = cVar2.g();
                cVar.f22870c = listG != null ? dc.s.x0(listG) : new ArrayList<>();
                List<String> listH = jVar.f25967c.h();
                cVar.f22880n = listH != null ? dc.s.x0(listH) : new ArrayList<>();
                List<String> listJ = jVar.f25967c.j();
                cVar.f22872e = listJ != null ? dc.s.x0(listJ) : new ArrayList<>();
                List<String> listF = jVar.f25967c.f();
                cVar.f22871d = listF != null ? dc.s.x0(listF) : new ArrayList<>();
                cVar.f22869b = jVar.f25967c.i();
            }
            if (!z10 || str.length() <= 0) {
                return;
            }
            ArrayList arrayList = new ArrayList();
            List listW = xc.n.W(vh.k.b(str), new char[]{'\n'}, 6);
            ArrayList arrayList2 = new ArrayList();
            Iterator it = listW.iterator();
            while (it.hasNext()) {
                String strE = h0.E((String) it.next());
                if (strE != null) {
                    arrayList2.add(strE);
                }
            }
            StringBuilder sb2 = new StringBuilder();
            int size = arrayList2.size();
            for (int i11 = 0; i11 < size; i11++) {
                String str2 = (String) arrayList2.get(i11);
                if (i11 == 0) {
                    androidx.lifecycle.s.s(str2, arrayList);
                    if (!arrayList.isEmpty()) {
                        int size2 = arrayList.size();
                        for (int i12 = 0; i12 < size2; i12++) {
                            String str3 = (String) arrayList.get(i12);
                            int iHashCode = str3.hashCode();
                            if (iHashCode != 1038870946) {
                                if (iHashCode == 1038879427 && str3.equals("серия") && i12 < arrayList.size() - 1) {
                                    cVar.f22877k = androidx.lifecycle.s.t(0, (String) arrayList.get(i12 + 1));
                                }
                            } else if (str3.equals("сезон") && i12 < arrayList.size() - 1) {
                                int i13 = i12 + 1;
                                if (androidx.lifecycle.s.l((String) arrayList.get(i13))) {
                                    cVar.j = androidx.lifecycle.s.t(0, (String) arrayList.get(i13));
                                }
                            }
                        }
                    }
                    sb2.append(str2);
                    sb2.append("\n");
                } else if (xc.n.z(str2, ':')) {
                    String string = xc.n.l0(xc.n.h0(str2, ':')).toString();
                    String string2 = xc.n.l0(xc.n.c0(':', str2, str2)).toString();
                    if (string.length() != 0) {
                        string = string.toLowerCase(Locale.getDefault());
                    }
                    switch (string.hashCode()) {
                        case -2142477532:
                            if (string.equals("страна")) {
                                cVar.f22880n = xc.n.W(string2, new char[]{' '}, 6);
                            } else {
                                cc.n nVar = ag.g0.f588c;
                                sb2.append(str2);
                                sb2.append('\n');
                            }
                            break;
                        case -1778490861:
                            if (string.equals("кинопоиск")) {
                                String strH0 = xc.n.h0(string2, ' ');
                                double d10 = cVar.f22883q;
                                if (strH0 != null) {
                                    try {
                                        d10 = Double.parseDouble(strH0);
                                        break;
                                    } catch (NumberFormatException unused) {
                                    }
                                }
                                cVar.f22883q = d10;
                            } else {
                                cc.n nVar2 = ag.g0.f588c;
                                sb2.append(str2);
                                sb2.append('\n');
                            }
                            break;
                        case -1238688915:
                            if (string.equals("рейтинг кинопоиска")) {
                                String strH1 = xc.n.h0(string2, ' ');
                                double d11 = cVar.f22883q;
                                if (strH1 != null) {
                                    try {
                                        d11 = Double.parseDouble(strH1);
                                        break;
                                    } catch (NumberFormatException unused2) {
                                    }
                                }
                                cVar.f22883q = d11;
                            } else {
                                cc.n nVar3 = ag.g0.f588c;
                                sb2.append(str2);
                                sb2.append('\n');
                            }
                            break;
                        case -1146254508:
                            if (string.equals("описание")) {
                                sb2.append(string2);
                                sb2.append('\n');
                            } else {
                                cc.n nVar4 = ag.g0.f588c;
                                sb2.append(str2);
                                sb2.append('\n');
                            }
                            break;
                        case 1067817:
                            if (string.equals("год")) {
                                cVar.f22873f = androidx.lifecycle.s.t(cVar.f22873f, string2);
                            } else {
                                cc.n nVar5 = ag.g0.f588c;
                                sb2.append(str2);
                                sb2.append('\n');
                            }
                            break;
                        case 3236002:
                            if (string.equals("imdb")) {
                                String strReplace = xc.n.h0(string2, ' ').replace(',', '.');
                                double d12 = cVar.f22883q;
                                if (strReplace != null) {
                                    try {
                                        d12 = Double.parseDouble(strReplace);
                                        break;
                                    } catch (NumberFormatException unused3) {
                                    }
                                }
                                cVar.f22883q = d12;
                            } else {
                                cc.n nVar6 = ag.g0.f588c;
                                sb2.append(str2);
                                sb2.append('\n');
                            }
                            break;
                        case 33179613:
                            if (string.equals("жанр")) {
                                cc.n nVar7 = hh.b.f24028a;
                                cVar.f22870c = hh.b.a(xc.n.W(string2, new char[]{' '}, 6));
                            } else {
                                cc.n nVar8 = ag.g0.f588c;
                                sb2.append(str2);
                                sb2.append('\n');
                            }
                            break;
                        case 1025343866:
                            if (string.equals("время")) {
                                List listX = xc.n.X(string2, new String[]{":"}, 0, 6);
                                if (listX.size() == 3) {
                                    cVar.f22875h = (((long) Integer.parseInt((String) listX.get(2))) * 1000) + h0.t(Integer.valueOf(Integer.parseInt((String) listX.get(1)))) + h0.s(Integer.valueOf(Integer.parseInt((String) listX.get(0))));
                                } else if (listX.size() == 2) {
                                    cVar.f22875h = (((long) Integer.parseInt((String) listX.get(1))) * 1000) + h0.t(Integer.valueOf(Integer.parseInt((String) listX.get(0))));
                                }
                            } else {
                                cc.n nVar9 = ag.g0.f588c;
                                sb2.append(str2);
                                sb2.append('\n');
                            }
                            break;
                        case 1025686978:
                            if (string.equals("выход")) {
                                Iterator it2 = xc.n.X(string2, new String[]{","}, 0, 6).iterator();
                                while (it2.hasNext()) {
                                    String strE2 = h0.E((String) it2.next());
                                    if (strE2 != null) {
                                        if (androidx.lifecycle.s.l(strE2)) {
                                            if (strE2.length() == 4 && cVar.f22873f == 0) {
                                                cVar.f22873f = Integer.parseInt(strE2);
                                            }
                                        } else if (cVar.h() == null) {
                                            cVar.f22880n = Collections.singletonList(strE2);
                                        } else {
                                            cVar.f22880n = dc.s.m0(cVar.h(), strE2);
                                        }
                                    }
                                }
                            } else {
                                cc.n nVar10 = ag.g0.f588c;
                                sb2.append(str2);
                                sb2.append('\n');
                            }
                            break;
                        case 1374197328:
                            if (!string.equals("продолжительность")) {
                                cc.n nVar11 = ag.g0.f588c;
                                sb2.append(str2);
                                sb2.append('\n');
                            } else if (xc.n.y(string2, " мин", false)) {
                                cVar.f22875h = ((long) androidx.lifecycle.s.t(0, (String) xc.n.X(string2, new String[]{" мин"}, 0, 6).get(0))) * 60000;
                            }
                            break;
                        case 1535787977:
                            if (string.equals("режиссеры")) {
                                cVar.f22872e = b(string2);
                            } else {
                                cc.n nVar12 = ag.g0.f588c;
                                sb2.append(str2);
                                sb2.append('\n');
                            }
                            break;
                        case 1650566437:
                            if (string.equals("в ролях")) {
                                cVar.f22871d = b(string2);
                            } else {
                                cc.n nVar13 = ag.g0.f588c;
                                sb2.append(str2);
                                sb2.append('\n');
                            }
                            break;
                        case 1922601174:
                            if (!string.equals("сезонов")) {
                                cc.n nVar14 = ag.g0.f588c;
                                sb2.append(str2);
                                sb2.append('\n');
                            }
                            break;
                        case 1989204162:
                            if (string.equals("режиссер")) {
                                cVar.f22872e = b(string2);
                            } else {
                                cc.n nVar15 = ag.g0.f588c;
                                sb2.append(str2);
                                sb2.append('\n');
                            }
                            break;
                        default:
                            cc.n nVar16 = ag.g0.f588c;
                            sb2.append(str2);
                            sb2.append('\n');
                            break;
                    }
                } else {
                    sb2.append(str2);
                    sb2.append('\n');
                }
            }
            cVar.f22869b = sb2.toString();
        }

        public static ArrayList b(String str) {
            ArrayList arrayList = new ArrayList(5);
            Iterator it = xc.n.W(str, new char[]{','}, 6).iterator();
            while (it.hasNext()) {
                arrayList.add(xc.n.l0((String) it.next()).toString());
            }
            return arrayList;
        }
    }

    public f0(Map<String, String> map) {
        this.f25920a = map;
    }

    public final void a(String str, j jVar) {
        j jVar2;
        j jVar3;
        String str2;
        String str3;
        j jVar4;
        j jVar5;
        int iT;
        String strB = vh.k.b(str);
        if (xc.l.q(strB, "()", false)) {
            xc.n.l0(xc.o.o0(2, strB)).toString();
        }
        if (strB.length() > 6 && xc.n.B(strB, ')') && strB.charAt(strB.length() - 6) == '(') {
            String strD = androidx.appcompat.widget.z.d(1, strB.length() - 5, strB);
            if (androidx.lifecycle.s.l(strD) && ((xc.l.w(strD, am.f13903r, false) || xc.n.Z(strD, '2')) && 1900 <= (iT = androidx.lifecycle.s.t(0, strD)) && iT <= ((Number) ah.m.f889a.getValue()).intValue())) {
                jVar.f25967c.f22873f = iT;
                strB = xc.n.l0(xc.o.o0(6, strB)).toString();
            }
        }
        if (this.f25925f && xc.l.w(strB, "Серия №", false) && ((jVar2 = jVar.f25965a) == null || (str3 = jVar2.f25967c.f22868a) == null || !xc.l.w(str3, "Сезон №", false) ? !((jVar3 = jVar.f25965a) == null || (str2 = jVar3.f25967c.f22868a) == null) : !((jVar4 = jVar.f25965a) == null || (jVar5 = jVar4.f25965a) == null || (str2 = jVar5.f25967c.f22868a) == null))) {
            strB = str2;
        }
        jVar.k(strB);
    }

    public final void b(String str) {
        String encodedQuery = Uri.parse(str).getEncodedQuery();
        if (encodedQuery == null) {
            return;
        }
        ArrayList<String> arrayList = this.f25923d;
        arrayList.clear();
        List list = (List) g0.f25953a.getValue();
        for (String str2 : xc.n.W(encodedQuery, new char[]{'&'}, 6)) {
            int iG = xc.n.G(str2, '=', 0, 6);
            if (list.contains(iG >= 0 ? str2.substring(0, iG) : str2)) {
                arrayList.add(str2);
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:69:0x014e A[PHI: r10
      0x014e: PHI (r10v7 java.lang.String) = 
      (r10v1 java.lang.String)
      (r10v1 java.lang.String)
      (r10v1 java.lang.String)
      (r10v1 java.lang.String)
      (r10v1 java.lang.String)
      (r10v1 java.lang.String)
      (r10v1 java.lang.String)
      (r10v1 java.lang.String)
      (r10v1 java.lang.String)
      (r10v1 java.lang.String)
      (r10v1 java.lang.String)
      (r10v1 java.lang.String)
      (r10v1 java.lang.String)
      (r10v1 java.lang.String)
      (r10v1 java.lang.String)
      (r10v1 java.lang.String)
      (r10v1 java.lang.String)
      (r10v4 java.lang.String)
      (r10v5 java.lang.String)
      (r10v1 java.lang.String)
      (r10v1 java.lang.String)
      (r10v1 java.lang.String)
      (r10v1 java.lang.String)
      (r10v1 java.lang.String)
      (r10v1 java.lang.String)
      (r10v1 java.lang.String)
      (r10v1 java.lang.String)
      (r10v1 java.lang.String)
     binds: [B:95:0x01b8, B:96:0x01ba, B:93:0x01b3, B:87:0x0196, B:89:0x019c, B:90:0x019e, B:86:0x0195, B:80:0x0174, B:82:0x017a, B:83:0x017c, B:79:0x0173, B:74:0x015f, B:75:0x0161, B:76:0x0163, B:72:0x015a, B:59:0x010b, B:60:0x010d, B:68:0x012a, B:63:0x011b, B:57:0x0106, B:53:0x00f1, B:49:0x00e3, B:50:0x00e5, B:48:0x00e1, B:45:0x00d7, B:23:0x0070, B:26:0x007c, B:27:0x007e] A[DONT_GENERATE, DONT_INLINE]] */
    public final ArrayList c(d5.a aVar, String str, j jVar) throws IOException {
        kh.b bVar;
        int i10;
        int iG;
        ArrayList arrayList = new ArrayList();
        HashSet<String> hashSet = this.f25924e;
        if (!hashSet.contains(str) && !xc.n.y(xc.n.e0('/', str, str), ".m3u8", false)) {
            hashSet.add(str);
            try {
                bg.f fVar = bg.f.f4679a;
                j jVar2 = null;
                BufferedReader bufferedReaderO = bg.f.o(str, this.f25920a, null, 12);
                if (bufferedReaderO != null) {
                    ArrayList arrayList2 = new ArrayList();
                    char[] cArr = new char[256];
                    bufferedReaderO.mark(256);
                    int i11 = bufferedReaderO.read(cArr);
                    bufferedReaderO.reset();
                    if (!dc.k.t(cArr, '<')) {
                        cc.n nVar = ag.g0.f588c;
                        return arrayList2;
                    }
                    kh.b bVarD = h1.d(h1.f35887a, bufferedReaderO);
                    XmlPullParser xmlPullParser = bVarD.f27017a;
                    j jVar3 = null;
                    String str2 = null;
                    while (xmlPullParser.getEventType() != 1) {
                        try {
                            int eventType = xmlPullParser.getEventType();
                            boolean z10 = this.f25925f;
                            if (eventType == 2) {
                                String name = xmlPullParser.getName();
                                switch (name.hashCode()) {
                                    case -1724546052:
                                        bVar = bVarD;
                                        if (name.equals("description") && jVar3 != null && xmlPullParser.next() == 4) {
                                            a.a(jVar3.f25967c, xmlPullParser.getText(), jVar, z10);
                                        }
                                        break;
                                    case -1194425296:
                                        bVar = bVarD;
                                        if (name.equals("stream_url") && xmlPullParser.next() == 4 && jVar3 != null) {
                                            jVar3.f25966b = ng.j.f29082g;
                                            jVar3.j = xmlPullParser.getText();
                                        }
                                        break;
                                    case -1189657148:
                                        if (name.equals("logo_30x30") && xmlPullParser.next() == 4 && jVar3 != null) {
                                            fg.c cVar = jVar3.f25967c;
                                            String text = xmlPullParser.getText();
                                            int iH = xc.n.H(text, "://", 0, false, 6);
                                            if (iH >= 0 && (iG = xc.n.G(text, '/', (i10 = iH + 3), 4)) >= 0) {
                                                bVar = bVarD;
                                                int iH2 = xc.n.H(text.substring(iG), text.substring(i10, iG), 1, false, 4);
                                                if (iH2 >= 0) {
                                                    text = text.substring(0, i10).concat(text.substring(iG + iH2));
                                                }
                                            } else {
                                                bVar = bVarD;
                                            }
                                            cVar.f22882p = text;
                                        } else {
                                            bVar = bVarD;
                                        }
                                        break;
                                    case 92659968:
                                        if (name.equals("added") && jVar3 != null && xmlPullParser.next() == 4) {
                                            jVar3.f25967c.f22884r = h0.A(0, xmlPullParser.getText());
                                        }
                                        bVar = bVarD;
                                        break;
                                    case 92676538:
                                        if (name.equals("adult") && jVar3 != null && xmlPullParser.next() == 4) {
                                            jVar3.f25978o = Boolean.valueOf(xmlPullParser.getText().equals("1"));
                                        }
                                        bVar = bVarD;
                                        break;
                                    case 110371416:
                                        if (name.equals(com.huawei.openalliance.ad.constant.w.ck) && xmlPullParser.next() == 4 && jVar3 != null) {
                                            a(xmlPullParser.getText(), jVar3);
                                        }
                                        bVar = bVarD;
                                        break;
                                    case 580533634:
                                        if (name.equals("playlist_url") && xmlPullParser.next() == 4 && jVar3 != null) {
                                            String text2 = xmlPullParser.getText();
                                            ArrayList<String> arrayList3 = this.f25923d;
                                            str2 = arrayList3.isEmpty() ? text2 : text2 + (xc.n.z(text2, '?') ? "&" : aw.f3do) + dc.s.h0(arrayList3, "&", null, null, null, 62);
                                        }
                                        bVar = bVarD;
                                        break;
                                    case 738950403:
                                        if (!name.equals(LocalChannelInfo.KEY_CHANNEL)) {
                                            bVar = bVarD;
                                        } else {
                                            jVar3 = new j(jVar, ng.j.f29081f);
                                            bVar = bVarD;
                                            str2 = null;
                                        }
                                        break;
                                    case 1778207702:
                                        if (name.equals("search_on") && jVar3 != null) {
                                            jVar3.f25966b = ng.j.f29089o;
                                        }
                                        bVar = bVarD;
                                        break;
                                    default:
                                        bVar = bVarD;
                                        break;
                                }
                            } else if (eventType == 3 && xmlPullParser.getName().equals(LocalChannelInfo.KEY_CHANNEL) && jVar3 != null) {
                                ArrayList<String> arrayList4 = this.f25922c;
                                fg.c cVar2 = jVar3.f25967c;
                                String str3 = cVar2.f22868a;
                                if (z10 && xc.l.w(str3, "Сезон №", false)) {
                                    androidx.lifecycle.s.s(str3, arrayList4);
                                    cVar2.j = androidx.lifecycle.s.t(0, xc.o.n0(1, arrayList4.get(1)));
                                    this.f25921b.add(jVar3);
                                }
                                if (str2 != null) {
                                    if (jVar3.f25966b != ng.j.f29089o) {
                                        jVar3.f25966b = ng.j.f29079d;
                                    }
                                    jVar3.f25975l = str2;
                                    arrayList2.add(jVar3);
                                } else if (jVar3.j != null) {
                                    arrayList2.add(jVar3);
                                }
                                bVar = bVarD;
                                jVar3 = jVar2;
                            } else {
                                bVar = bVarD;
                            }
                            try {
                                bVar.next();
                                bVarD = bVar;
                                jVar2 = null;
                            } catch (Exception unused) {
                                cc.n nVar2 = ag.g0.f588c;
                                bVar.close();
                                if (arrayList2.isEmpty()) {
                                    cc.n nVar3 = ag.g0.f588c;
                                }
                                return arrayList2;
                            }
                        } catch (Exception unused2) {
                            bVar = bVarD;
                        }
                    }
                    bVar = bVarD;
                    try {
                        bVar.close();
                    } catch (Exception unused3) {
                    }
                    if (arrayList2.isEmpty() && i11 > 0) {
                        cc.n nVar4 = ag.g0.f588c;
                    }
                    return arrayList2;
                }
            } catch (Exception e10) {
                aVar.f748a.add("error (" + e10.getMessage() + ")");
                og.b0.b(e10);
                return arrayList;
            }
        }
        return arrayList;
    }

    public final List d(d5.a aVar, String str, j jVar) {
        if (str == null && (str = jVar.f25975l) == null) {
            return dc.u.f21755a;
        }
        b(str);
        return c(aVar, str, jVar);
    }

    public final ArrayList e(String str, d5.a aVar) {
        b(str);
        return c(aVar, str, null);
    }
}
