package vg;

import android.net.Uri;
import com.huawei.openalliance.ad.ppskit.beans.metadata.LocalChannelInfo;
import com.huawei.openalliance.ad.ppskit.constant.et;
import com.huawei.openalliance.ad.ppskit.constant.fv;
import java.io.BufferedReader;
import java.io.StringReader;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes4.dex */
public final class v extends og.m {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f35734b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f35735c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public String f35736d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public String f35737e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public String f35738f;

    @Override // og.m
    public final List<ng.e> F() {
        try {
            bg.f fVar = bg.f.f4679a;
            og.a0.a aVar = this.f30064a;
            if (aVar == null) {
                aVar = null;
            }
            String str = aVar.f29890e;
            if (str == null) {
                return new ArrayList();
            }
            String[] strArr = xa.k.f36809a;
            ah.a.f(11901354377216L, strArr);
            if (!xc.n.y(str, ah.a.f(11918534246400L, strArr), false)) {
                str = et.f14871a + str;
            }
            Uri uri = Uri.parse(str);
            String strA = bg.f.a(String.valueOf((uri.getQuery() == null && uri.getFragment() == null && (uri.getPath() == null || uri.getPath().length() < 2)) ? uri.buildUpon().appendPath("ottplayer").appendPath("playlist.m3u").build() : null), null, null, 62);
            if (strA != null && xc.l.w(strA, "#EXTM3U", false)) {
                HashMap map = new HashMap();
                ArrayList arrayList = new ArrayList();
                new fh.g(new BufferedReader(new StringReader(strA)), new gh.f(new ch.m(this, 8), new oh.m(this, map, arrayList, 1), 10));
                return arrayList;
            }
            return new ArrayList();
        } catch (Exception e10) {
            ag.g0.b(e10, null);
            return new ArrayList();
        }
    }

    @Override // og.m
    public final void H(List list, hh.o oVar, hh.n nVar) throws Throwable {
        String str;
        int i10;
        String strOptString;
        v vVar = this;
        String str2 = vVar.f35736d;
        if (str2 == null) {
            return;
        }
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : list) {
            if (((ng.e) obj).f29050h != null) {
                arrayList2.add(obj);
            }
        }
        int size = arrayList2.size();
        int i11 = 0;
        int i12 = 0;
        while (i12 < size) {
            Object obj2 = arrayList2.get(i12);
            i12++;
            ng.e eVar = (ng.e) obj2;
            og.a0.a aVar = vVar.f30064a;
            if (aVar == null) {
                aVar = null;
            }
            if (!aVar.f29895k) {
                return;
            }
            try {
                arrayList.clear();
                bg.f fVar = bg.f.f4679a;
                String strA = bg.f.a(Uri.parse(str2).buildUpon().appendPath(LocalChannelInfo.KEY_CHANNEL).appendPath(eVar.f29050h).toString(), null, null, 62);
                if (strA != null) {
                    JSONObject jSONObject = new JSONObject(strA);
                    Iterator<String> itKeys = jSONObject.keys();
                    while (itKeys.hasNext()) {
                        try {
                            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject(itKeys.next());
                            if (jSONObjectOptJSONObject != null && (strOptString = jSONObjectOptJSONObject.optString("name")) != null) {
                                int iOptInt = jSONObjectOptJSONObject.optInt("time", i11);
                                int iOptInt2 = jSONObjectOptJSONObject.optInt("time_to", i11);
                                if (iOptInt2 == 0) {
                                    try {
                                        iOptInt2 = jSONObjectOptJSONObject.optInt(fv.f15045o, i11) + iOptInt;
                                    } catch (Exception unused) {
                                        str = str2;
                                        i10 = i12;
                                    }
                                }
                                String strOptString2 = jSONObjectOptJSONObject.optString("descr");
                                if (iOptInt != 0 && iOptInt2 != 0) {
                                    i10 = i12;
                                    str = str2;
                                    long j = 1000;
                                    try {
                                        fg.c cVar = new fg.c(((long) iOptInt) * j, ((long) iOptInt2) * j, eVar.f29043a);
                                        cVar.f22868a = strOptString;
                                        cVar.f22869b = strOptString2;
                                        arrayList.add(cVar);
                                        i12 = i10;
                                        str2 = str;
                                        i11 = 0;
                                    } catch (Exception unused2) {
                                        vVar = this;
                                        i12 = i10;
                                        str2 = str;
                                        i11 = 0;
                                    }
                                }
                            }
                        } catch (Exception unused3) {
                            str = str2;
                            i10 = i12;
                        }
                    }
                    str = str2;
                    i10 = i12;
                    try {
                        nVar.a(arrayList, eVar);
                    } catch (Exception unused4) {
                    }
                    vVar = this;
                    i12 = i10;
                    str2 = str;
                    i11 = 0;
                }
            } catch (Exception unused5) {
                str = str2;
                i10 = i12;
            }
        }
    }

    @Override // og.m
    public final double d() {
        return this.f35735c;
    }

    @Override // og.m
    public final String f(ng.e eVar) {
        String str = eVar.f29049g;
        if (str == null) {
            return null;
        }
        og.a0.a aVar = this.f30064a;
        String str2 = (aVar != null ? aVar : null).f29893h;
        if (str2 == null) {
            str2 = "";
        }
        return xc.l.u(str, "{KEY}", str2, true);
    }

    @Override // og.m
    public final List<String> h(hh.o oVar) {
        String str = this.f35738f;
        return str == null ? dc.u.f21755a : Collections.singletonList(str);
    }

    @Override // og.m
    public final String m(ng.e eVar, ng.h hVar, int i10) {
        String str = eVar.f29049g;
        String strU = null;
        if (str != null) {
            og.a0.a aVar = this.f30064a;
            String str2 = (aVar != null ? aVar : null).f29893h;
            if (str2 == null) {
                str2 = "";
            }
            strU = xc.l.u(str, "{KEY}", str2, true);
        }
        long j = i10;
        return Uri.parse(strU).buildUpon().appendQueryParameter("archive", String.valueOf(((long) hVar.f29066c) + j)).appendQueryParameter("archive_end", String.valueOf(Math.min(Math.max((int) (ag.h0.t(120) / 1000), Integer.valueOf(hVar.q()).longValue()), (int) (ag.h0.t(180) / 1000)) + ((long) hVar.f29066c) + j)).toString();
    }

    @Override // og.m
    public final boolean r() {
        return this.f35736d != null;
    }

    @Override // og.m
    public final boolean s() {
        return this.f35734b;
    }

    @Override // og.m
    public final boolean t() {
        og.a0.a aVar = this.f30064a;
        if ((aVar != null ? aVar : null).f29890e == null) {
            return false;
        }
        if (aVar == null) {
            aVar = null;
        }
        return aVar.f29893h != null;
    }

    @Override // og.m
    public final int x() {
        return 3;
    }
}
