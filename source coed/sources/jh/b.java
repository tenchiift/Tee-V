package jh;

import ag.h0;
import ah.d5;
import android.net.Uri;
import com.huawei.openalliance.ad.ppskit.constant.et;
import java.io.BufferedReader;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.CopyOnWriteArrayList;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class b extends jh.a {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final CopyOnWriteArrayList<cc.j<String, Integer>> f25881g = new CopyOnWriteArrayList<>();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f25882a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f25883b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f25884c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Integer f25885d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f25886e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final String f25887f;

    public static final class a {
        /* JADX WARN: Multi-variable type inference failed */
        public static int a(String str, String str2) {
            cc.j<String, Integer> next;
            String[] strArr = xa.k.f36809a;
            ah.a.f(11901354377216L, strArr);
            String strE = xc.n.y(str, ah.a.f(11918534246400L, strArr), false) ? str : androidx.appcompat.widget.y.e(et.f14871a, str);
            String strH0 = xc.n.h0(xc.n.d0(str, "://"), '/');
            Iterator<cc.j<String, Integer>> it = b.f25881g.iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!kotlin.jvm.internal.l.a(next.f5588a, strH0));
            cc.j<String, Integer> jVar = next;
            if (jVar != null) {
                return ((Number) jVar.f5589b).intValue();
            }
            String lastPathSegment = Uri.parse(strE).getLastPathSegment();
            if (lastPathSegment == null) {
                lastPathSegment = "";
            } else if (lastPathSegment.length() != 0) {
                lastPathSegment = lastPathSegment.toLowerCase(Locale.getDefault());
            }
            int i10 = 2;
            if (xc.l.q(lastPathSegment, ".otv", false) || xc.l.q(lastPathSegment, "otv.json", false)) {
                return 2;
            }
            if (xc.l.q(lastPathSegment, ".xml", false)) {
                return 3;
            }
            if (xc.l.q(lastPathSegment, ".m3u", false) || xc.l.q(lastPathSegment, ".m3u8", false)) {
                return 1;
            }
            if (str2 == null) {
                bg.f fVar = bg.f.f4679a;
                str2 = h0.E(bg.f.a(str, null, 1000, 46));
                if (str2 == null) {
                    return -1;
                }
            }
            if (!xc.l.w(str2, "[", false)) {
                if (xc.l.w(str2, "<?", false)) {
                    i10 = 3;
                } else if (xc.l.w(str2, "{", false)) {
                    i10 = 4;
                } else {
                    xc.n.y(str2, "#EXTINF", false);
                    i10 = 1;
                }
            }
            b.f25881g.addIfAbsent(new cc.j(strH0, Integer.valueOf(i10)));
            return i10;
        }

        public static List b(j jVar, d5.a aVar, Integer num) {
            String strE;
            String str = aVar.f751d;
            dc.u uVar = dc.u.f21755a;
            if (str == null) {
                strE = jVar.f25975l;
                if (strE != null) {
                    String[] strArr = xa.k.f36809a;
                    ah.a.f(11901354377216L, strArr);
                    if (!xc.n.y(strE, ah.a.f(11918534246400L, strArr), false)) {
                        strE = androidx.appcompat.widget.y.e(et.f14871a, strE);
                    }
                }
                return uVar;
            }
            strE = str;
            int iIntValue = num != null ? num.intValue() : a(strE, null);
            if (iIntValue != 1) {
                if (iIntValue == 3) {
                    return new f0(null).d(aVar, str, jVar);
                }
                if (iIntValue == 4) {
                    t tVar = new t();
                    if (str != null || (str = jVar.f25975l) != null) {
                        return tVar.a(str, jVar, aVar, 0);
                    }
                }
            } else if (str != null || (str = jVar.f25975l) != null) {
                try {
                    BufferedReader bufferedReaderO = bg.f.o(str, null, null, 14);
                    if (bufferedReaderO != null) {
                        try {
                            List<j> listB = new n(bufferedReaderO).b();
                            jVar.f25966b = ng.j.f29081f;
                            for (j jVar2 : listB) {
                                jVar2.f25969e = jVar.f25969e;
                                jVar2.f25965a = jVar;
                            }
                            jVar.f25968d.addAll(listB);
                            bufferedReaderO.close();
                        } catch (Throwable th2) {
                            try {
                                throw th2;
                            } catch (Throwable th3) {
                                jd.a.c(bufferedReaderO, th2);
                                throw th3;
                            }
                        }
                    }
                    List listX0 = dc.s.x0(jVar.f25968d);
                    jVar.f25968d.clear();
                    return listX0;
                } catch (Exception e10) {
                    aVar.f748a.add("error (" + e10.getMessage() + ")");
                    og.b0.b(e10);
                    return uVar;
                }
            }
            return uVar;
        }
    }

    public b(String str, int i10, String str2, int i11, String str3) {
        str2 = (i11 & 4) != 0 ? "playlist" : str2;
        str3 = (i11 & 8) != 0 ? null : str3;
        Integer num = (i11 & 16) != 0 ? null : 1;
        boolean z10 = (i11 & 32) != 0;
        this.f25882a = i10;
        this.f25883b = str2;
        this.f25884c = str3;
        this.f25885d = num;
        this.f25886e = z10;
        String[] strArr = xa.k.f36809a;
        ah.a.f(11901354377216L, strArr);
        this.f25887f = xc.n.y(str, ah.a.f(11918534246400L, strArr), false) ? str : androidx.appcompat.widget.y.e(et.f14871a, str);
    }

    @Override // jh.a
    public final String b() {
        return this.f25883b;
    }

    @Override // jh.a
    public final int c() {
        return this.f25882a;
    }

    @Override // jh.a
    public final ArrayList<j> d(d5.a aVar) {
        ArrayList<j> arrayList = new ArrayList<>();
        try {
            j jVar = new j(null, ng.j.f29081f);
            ag.y<j> yVar = jVar.f25968d;
            fg.c cVar = jVar.f25967c;
            String str = this.f25884c;
            if (str == null) {
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                str = studio.scillarium.ottnavigator.b.a.a().getString(R.string.vod_root_title_playlist) + " " + this.f25883b;
            }
            cVar.f22868a = str;
            Integer num = this.f25885d;
            String str2 = this.f25887f;
            int iIntValue = num != null ? num.intValue() : a.a(str2, null);
            int i10 = 0;
            if (iIntValue == 1) {
                bg.f fVar = bg.f.f4679a;
                BufferedReader bufferedReaderO = bg.f.o(str2, null, null, 14);
                if (bufferedReaderO != null) {
                    try {
                        List<j> listB = new n(bufferedReaderO).b();
                        for (j jVar2 : listB) {
                            jVar2.f25969e = jVar.f25969e;
                            jVar2.f25965a = jVar;
                        }
                        yVar.addAll(listB);
                        bufferedReaderO.close();
                    } catch (Throwable th2) {
                        try {
                            throw th2;
                        } catch (Throwable th3) {
                            jd.a.c(bufferedReaderO, th2);
                            throw th3;
                        }
                    }
                }
            } else if (iIntValue == 2) {
                ArrayList arrayListF = new a0(null, aVar).f(ag.c0.a.a(6, str2, null), null);
                int size = arrayListF.size();
                int i11 = 0;
                while (i11 < size) {
                    Object obj = arrayListF.get(i11);
                    i11++;
                    j jVar3 = (j) obj;
                    jVar3.f25965a = jVar;
                    yVar.add(jVar3);
                }
            } else if (iIntValue == 3) {
                ArrayList arrayListE = new f0(null).e(str2, aVar);
                int size2 = arrayListE.size();
                int i12 = 0;
                while (i12 < size2) {
                    Object obj2 = arrayListE.get(i12);
                    i12++;
                    j jVar4 = (j) obj2;
                    jVar4.f25965a = jVar;
                    yVar.add(jVar4);
                }
            } else if (iIntValue == 4) {
                ArrayList arrayListA = new t().a(str2, null, aVar, 0);
                int size3 = arrayListA.size();
                int i13 = 0;
                while (i13 < size3) {
                    Object obj3 = arrayListA.get(i13);
                    i13++;
                    j jVar5 = (j) obj3;
                    jVar5.f25965a = jVar;
                    yVar.add(jVar5);
                }
            }
            if (!yVar.isEmpty()) {
                if (!this.f25886e) {
                    Iterator it = yVar.iterator();
                    while (true) {
                        ag.y.a aVar2 = (ag.y.a) it;
                        if (!aVar2.hasNext()) {
                            break;
                        }
                        j jVar6 = (j) aVar2.next();
                        jVar6.f25965a = null;
                        arrayList.add(jVar6);
                    }
                } else {
                    arrayList.add(jVar);
                }
                LinkedList linkedList = new LinkedList(yVar);
                while (!linkedList.isEmpty()) {
                    j jVar7 = (j) linkedList.remove();
                    int i14 = i10 + 1;
                    jVar7.f25981r = i10;
                    linkedList.addAll(jVar7.f25968d);
                    i10 = i14;
                }
            }
            return arrayList;
        } catch (Exception e10) {
            og.b0.b(e10);
            return arrayList;
        }
    }
}
