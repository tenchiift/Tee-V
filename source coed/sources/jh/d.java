package jh;

import ag.h0;
import ah.d5;
import cd.q0;
import com.huawei.openalliance.ad.ppskit.constant.fv;
import com.unity3d.services.core.device.MimeTypes;
import java.io.IOException;
import java.io.StringReader;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedList;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.CopyOnWriteArraySet;
import kg.g3;
import vh.h1;
import vh.j1;

/* JADX INFO: loaded from: classes4.dex */
public final class d extends jh.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f25897a = 2;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f25898b = "UPnP";

    public static final class a implements kd.c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final HashMap<kd.f, kd.a> f25899a = new HashMap<>();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Set<String> f25900b = dc.g0.n("xvid", "bdrip", "bdrip_avc", "dlrip", "avc", "x264", "ac3", "h264", "hdrip", "hdtvrip", "webdlrip", "web_dlrip", "web_dlrip_avc", "webdl", "web_dl", "webrip");

        @Override // kd.c
        public final synchronized void a(ld.v vVar) {
            kd.a aVarA;
            ArrayList arrayList = vVar.f27734c;
            int size = arrayList.size();
            int i10 = 0;
            do {
                if (i10 >= size) {
                    aVarA = null;
                    break;
                } else {
                    Object obj = arrayList.get(i10);
                    i10++;
                    aVarA = ((kd.p) obj).a("Browse");
                }
            } while (aVarA == null);
            if (aVarA != null) {
                this.f25899a.put(vVar, aVarA);
            }
        }

        @Override // kd.c
        public final void b() {
        }

        /* JADX WARN: Code duplicated, block: B:192:0x0463 A[PHI: r5
          0x0463: PHI (r5v5 kh.b) = (r5v4 kh.b), (r5v6 kh.b) binds: [B:191:0x0461, B:196:0x046d] A[DONT_GENERATE, DONT_INLINE]] */
        /* JADX WARN: Failed to find 'out' block for switch in B:62:0x0135. Please report as an issue. */
        /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
        public final ArrayList<j> c(String str, kd.a aVar, int i10) throws Throwable {
            String strG;
            ArrayList<j> arrayList = new ArrayList<>();
            if (i10 < 10) {
                kh.b bVar = null;
                try {
                    try {
                        HashMap map = new HashMap();
                        map.put("ObjectID", str);
                        map.put("BrowseFlag", "BrowseDirectChildren");
                        map.put("Filter", "*");
                        map.put("StartingIndex", "0");
                        map.put("RequestedCount", "0");
                        map.put("SortCriteria", "");
                        Map mapA = aVar.a(map, false);
                        h1 h1Var = h1.f35887a;
                        String strE = h0.E((String) mapA.get("Result"));
                        if (strE != null) {
                            StringReader stringReader = new StringReader(strE);
                            h1Var.getClass();
                            kh.b bVarC = h1.c(stringReader);
                            try {
                                int eventType = bVarC.getEventType();
                                LinkedHashMap linkedHashMap = new LinkedHashMap();
                                j jVar = null;
                                String strNextText = null;
                                while (eventType != 1) {
                                    if (eventType == 2) {
                                        String name = bVarC.getName();
                                        if (name.length() != 0) {
                                            name = name.toLowerCase(Locale.getDefault());
                                        }
                                        int i11 = 0;
                                        switch (name.hashCode()) {
                                            case -1905664732:
                                                if (name.equals("episodeNumber") && jVar != null) {
                                                    jVar.e().r(h0.A(jVar.e().k(), bVarC.nextText()));
                                                }
                                                break;
                                            case -1724546052:
                                                if (name.equals("description") && jVar != null) {
                                                    jVar.e().p(bVarC.nextText());
                                                }
                                                break;
                                            case -1409097913:
                                                if (name.equals("artist") && jVar != null) {
                                                    fg.c cVarE = jVar.e();
                                                    fg.c cVarE2 = jVar.e();
                                                    List<String> listF = jVar.e().f();
                                                    String strNextText2 = bVarC.nextText();
                                                    cVarE2.getClass();
                                                    cVarE.o(fg.c.a(strNextText2, listF));
                                                }
                                                break;
                                            case -410956671:
                                                if (name.equals("container")) {
                                                    linkedHashMap.clear();
                                                    jVar = new j(null, ng.j.f29081f);
                                                    ag.y<j> yVar = jVar.f25968d;
                                                    String attributeValue = bVarC.getAttributeValue(null, "id");
                                                    if (attributeValue != null) {
                                                        jVar.k(attributeValue);
                                                        yVar.addAll(c(attributeValue, aVar, i10 + 1));
                                                        Iterator it = yVar.iterator();
                                                        while (true) {
                                                            ag.y.a aVar2 = (ag.y.a) it;
                                                            if (!aVar2.hasNext()) {
                                                                break;
                                                            }
                                                            ((j) aVar2.next()).j(jVar);
                                                        }
                                                        strNextText = null;
                                                    } else {
                                                        strNextText = null;
                                                    }
                                                }
                                                break;
                                            case -406209704:
                                                if (name.equals("albumarturi") && jVar != null) {
                                                    jVar.e().f22882p = bVarC.nextText();
                                                }
                                                break;
                                            case 112800:
                                                if (name.equals("res") && jVar != null) {
                                                    String attributeValue2 = bVarC.getAttributeValue(null, fv.f15045o);
                                                    if (attributeValue2 != null && attributeValue2.length() > 0 && jVar.e() != null) {
                                                        jVar.e().s(j1.j(attributeValue2));
                                                    }
                                                    String attributeValue3 = bVarC.getAttributeValue(null, "resolution");
                                                    if (attributeValue3 != null && xc.n.z(attributeValue3, 'x') && jVar.e() != null) {
                                                        String str2 = (String) xc.n.W(attributeValue3, new char[]{'x'}, 6).get(1);
                                                        if (h0.A(0, str2) > 0) {
                                                            fg.c cVarE3 = jVar.e();
                                                            fg.c cVarE4 = jVar.e();
                                                            List<String> listG = jVar.e().g();
                                                            cVarE4.getClass();
                                                            cVarE3.f22870c = fg.c.a(str2 + "p", listG);
                                                        }
                                                    }
                                                    String attributeValue4 = bVarC.getAttributeValue(null, "bitrate");
                                                    String attributeValue5 = bVarC.getAttributeValue(null, "protocolInfo");
                                                    if (attributeValue5 != null) {
                                                        if (xc.n.y(attributeValue5, ":video/", false)) {
                                                            linkedHashMap.put("res: " + attributeValue3 + ", btr: " + attributeValue4 + ", dur: " + attributeValue2, bVarC.nextText());
                                                        } else if (xc.n.y(attributeValue5, ":image/", false) && jVar.e().f22882p == null) {
                                                            jVar.e().f22882p = bVarC.nextText();
                                                        }
                                                    } else if (strNextText == null) {
                                                        strNextText = bVarC.nextText();
                                                    }
                                                }
                                                break;
                                            case 3076014:
                                                if (name.equals("date") && jVar != null) {
                                                    String strNextText3 = bVarC.nextText();
                                                    if (xc.n.z(strNextText3, '-')) {
                                                        fg.c cVarE5 = jVar.e();
                                                        int iA = h0.A(0, (String) xc.n.W(strNextText3, new char[]{'-'}, 6).get(0));
                                                        if (1950 <= iA && iA < 2051) {
                                                            i11 = iA;
                                                        }
                                                        cVarE5.t(i11);
                                                    }
                                                }
                                                break;
                                            case 3226745:
                                                if (name.equals("icon") && jVar != null && jVar.e().f22882p == null) {
                                                    jVar.e().f22882p = bVarC.nextText();
                                                }
                                                break;
                                            case 3242771:
                                                if (name.equals("item")) {
                                                    linkedHashMap.clear();
                                                    jVar = new j(null, ng.j.f29082g);
                                                    String attributeValue6 = bVarC.getAttributeValue(null, "id");
                                                    if (attributeValue6 != null) {
                                                        jVar.e().f22868a = attributeValue6;
                                                        strNextText = null;
                                                    } else {
                                                        strNextText = null;
                                                    }
                                                }
                                                break;
                                            case 94742904:
                                                if (name.equals("class") && jVar != null) {
                                                    String strNextText4 = bVarC.nextText();
                                                    if (xc.l.w(strNextText4, "object.item.videoItem", false)) {
                                                        fg.c cVarE6 = jVar.e();
                                                        fg.c cVarE7 = jVar.e();
                                                        List<String> listG2 = jVar.e().g();
                                                        cVarE7.getClass();
                                                        cVarE6.f22870c = fg.c.a(MimeTypes.BASE_TYPE_VIDEO, listG2);
                                                    } else if (xc.l.w(strNextText4, "object.item.audioItem", false)) {
                                                        fg.c cVarE8 = jVar.e();
                                                        fg.c cVarE9 = jVar.e();
                                                        List<String> listG3 = jVar.e().g();
                                                        cVarE9.getClass();
                                                        cVarE8.f22870c = fg.c.a(MimeTypes.BASE_TYPE_AUDIO, listG3);
                                                    } else if (xc.l.w(strNextText4, "object.container", false)) {
                                                        fg.c cVarE10 = jVar.e();
                                                        fg.c cVarE11 = jVar.e();
                                                        List<String> listG4 = jVar.e().g();
                                                        cVarE11.getClass();
                                                        cVarE10.f22870c = fg.c.a("container", listG4);
                                                    }
                                                }
                                                break;
                                            case 98240899:
                                                if (name.equals("genre") && jVar != null) {
                                                    fg.c cVarE12 = jVar.e();
                                                    fg.c cVarE13 = jVar.e();
                                                    List<String> listG5 = jVar.e().g();
                                                    String strNextText5 = bVarC.nextText();
                                                    cVarE13.getClass();
                                                    cVarE12.f22870c = fg.c.a(strNextText5, listG5);
                                                }
                                                break;
                                            case 110371416:
                                                if (name.equals(com.huawei.openalliance.ad.constant.w.ck) && jVar != null) {
                                                    jVar.e().f22868a = bVarC.nextText();
                                                    jVar.i(this.f25900b);
                                                }
                                                break;
                                            case 1028554796:
                                                if (name.equals("creator") && jVar != null) {
                                                    fg.c cVarE14 = jVar.e();
                                                    fg.c cVarE15 = jVar.e();
                                                    List<String> listJ = jVar.e().j();
                                                    String strNextText6 = bVarC.nextText();
                                                    cVarE15.getClass();
                                                    cVarE14.q(fg.c.a(strNextText6, listJ));
                                                }
                                                break;
                                            default:
                                                break;
                                        }
                                    } else if (eventType == 3) {
                                        String name2 = bVarC.getName();
                                        if (name2.length() != 0) {
                                            name2 = name2.toLowerCase(Locale.getDefault());
                                        }
                                        if (kotlin.jvm.internal.l.a(name2, "item")) {
                                            if (jVar != null) {
                                                if (linkedHashMap.size() == 1) {
                                                    jVar.j = (String) dc.s.a0(linkedHashMap.values());
                                                } else if (linkedHashMap.isEmpty()) {
                                                    jVar.j = strNextText;
                                                } else {
                                                    cc.n nVar = ag.g0.f588c;
                                                    jVar.j = (String) dc.s.a0(linkedHashMap.values());
                                                }
                                                if (xc.n.J(jVar.e().f22868a) && (strG = jVar.g()) != null && !xc.n.J(strG)) {
                                                    jVar.e().f22868a = xc.n.e0('/', strG, strG);
                                                }
                                                if (!xc.n.J(jVar.e().f22868a)) {
                                                    arrayList.add(jVar);
                                                }
                                                jVar = null;
                                            }
                                        } else if (kotlin.jvm.internal.l.a(name2, "container") && jVar != null && !jVar.f25968d.isEmpty()) {
                                            arrayList.add(jVar);
                                            jVar = null;
                                        }
                                    }
                                    eventType = bVarC.next();
                                }
                                bVarC.close();
                                return arrayList;
                            } catch (IOException unused) {
                                bVar = bVarC;
                                if (bVar != null) {
                                    bVar.close();
                                }
                                return arrayList;
                            } catch (Exception e10) {
                                e = e10;
                                bVar = bVarC;
                                og.b0.b(e);
                                if (bVar != null) {
                                    bVar.close();
                                }
                                return arrayList;
                            } catch (Throwable th2) {
                                th = th2;
                                bVar = bVarC;
                            }
                        }
                    } catch (Throwable th3) {
                        th = th3;
                    }
                } catch (IOException unused2) {
                } catch (Exception e11) {
                    e = e11;
                }
                if (bVar != null) {
                    bVar.close();
                }
                throw th;
            }
            return arrayList;
        }

        public final ArrayList<j> d() throws Throwable {
            String url;
            ArrayList<j> arrayList = new ArrayList<>();
            ld.m mVarB = q0.b();
            mVarB.b();
            CopyOnWriteArraySet copyOnWriteArraySet = mVarB.f27699a;
            copyOnWriteArraySet.add(this);
            mVarB.g();
            if (!mVarB.f27707i.get()) {
                throw new IllegalStateException("ControlPoint is not started.");
            }
            ArrayList arrayList2 = (ArrayList) mVarB.f27702d.f29728a;
            int size = arrayList2.size();
            int i10 = 0;
            while (i10 < size) {
                Object obj = arrayList2.get(i10);
                i10++;
                pd.j jVar = (pd.j) obj;
                jVar.getClass();
                pd.l lVar = new pd.l(jVar);
                pd.q qVar = jVar.f30958c;
                ((ag.l) qVar.f30975e.f31638b).b(new ld.t(1, lVar, qVar));
            }
            Thread.sleep(2000L);
            copyOnWriteArraySet.remove(this);
            for (Map.Entry<kd.f, kd.a> entry : this.f25899a.entrySet()) {
                kd.f key = entry.getKey();
                kd.a value = entry.getValue();
                Object next = null;
                j jVar2 = new j(null, ng.j.f29081f);
                jVar2.k(key.j());
                cc.n nVar = ag.g0.f588c;
                List<kd.m> listG = key.g();
                if (!listG.isEmpty()) {
                    Iterator<T> it = listG.iterator();
                    if (it.hasNext()) {
                        next = it.next();
                        if (it.hasNext()) {
                            kd.m mVar = (kd.m) next;
                            int height = mVar.getHeight() * mVar.getWidth();
                            do {
                                Object next2 = it.next();
                                kd.m mVar2 = (kd.m) next2;
                                int height2 = mVar2.getHeight() * mVar2.getWidth();
                                if (height < height2) {
                                    next = next2;
                                    height = height2;
                                }
                            } while (it.hasNext());
                        }
                    }
                    kd.m mVar3 = (kd.m) next;
                    if (mVar3 == null || (url = mVar3.getUrl()) == null) {
                        url = listG.get(0).getUrl();
                    }
                    fg.c cVar = jVar2.f25967c;
                    int i11 = kd.g.f26444a;
                    cVar.f22882p = kd.g.a(key.c(), key.e(), url).toString();
                }
                arrayList.add(jVar2);
                ArrayList<j> arrayListC = c("0", value, 0);
                ag.y<j> yVar = jVar2.f25968d;
                yVar.addAll(arrayListC);
                Iterator it2 = yVar.iterator();
                while (true) {
                    ag.y.a aVar = (ag.y.a) it2;
                    if (!aVar.hasNext()) {
                        break;
                    }
                    ((j) aVar.next()).f25965a = jVar2;
                }
                LinkedList linkedList = new LinkedList(yVar);
                int i12 = 0;
                while (!linkedList.isEmpty()) {
                    j jVar3 = (j) linkedList.remove();
                    jVar3.f25981r = i12;
                    linkedList.addAll(jVar3.f25968d);
                    i12++;
                }
            }
            mVarB.h();
            mVarB.i();
            return arrayList;
        }
    }

    @Override // jh.a
    public final String b() {
        return this.f25898b;
    }

    @Override // jh.a
    public final int c() {
        return this.f25897a;
    }

    @Override // jh.a
    public final ArrayList<j> d(d5.a aVar) {
        String message;
        if (!g3.f26757u1.l(true)) {
            return new ArrayList<>();
        }
        try {
            return new a().d();
        } catch (Exception e10) {
            if (!(e10 instanceof IOException) && !(e10 instanceof IllegalArgumentException)) {
                if ((e10 instanceof IllegalStateException) && (message = e10.getMessage()) != null && (xc.n.y(message, "no valid network interface", false) || xc.n.y(message, "IPv6", false))) {
                    cc.n nVar = ag.g0.f588c;
                } else {
                    og.b0.b(e10);
                }
            }
            return new ArrayList<>();
        }
    }
}
