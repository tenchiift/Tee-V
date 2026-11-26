package hh;

import ah.h4;
import android.os.Handler;
import android.util.Base64;
import android.util.JsonReader;
import android.util.JsonToken;
import android.util.SparseArray;
import com.huawei.openalliance.ad.ppskit.constant.et;
import java.io.EOFException;
import java.net.SocketTimeoutException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import studio.scillarium.ottnavigator.R;
import vg.a1;
import vg.s0;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class i implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24076a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f24077b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f24078c;

    public /* synthetic */ i(int i10, Object obj, Object obj2) {
        this.f24076a = i10;
        this.f24077b = obj;
        this.f24078c = obj2;
    }

    public /* synthetic */ i(Object obj, JsonReader jsonReader, Object obj2, int i10) {
        this.f24076a = i10;
        this.f24077b = obj;
        this.f24078c = jsonReader;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:30:0x00e2  */
    /* JADX WARN: Code duplicated, block: B:82:0x020c  */
    @Override // pc.l
    public final Object invoke(Object obj) throws Throwable {
        long j;
        o.a aVar;
        o.a aVar2;
        n nVar;
        String string;
        long jCurrentTimeMillis;
        StringBuilder sb2;
        Object obj2;
        int i10 = this.f24076a;
        int i11 = 1;
        long j10 = 1000;
        String[] strArr = xa.k.f36809a;
        Object obj3 = this.f24078c;
        Object obj4 = this.f24077b;
        switch (i10) {
            case 0:
                o oVar = (o) obj4;
                SparseArray<o.a> sparseArray = oVar.f24104e;
                m mVar = (m) obj3;
                z zVar = (z) obj;
                zVar.getClass();
                String str = zVar.f24150b;
                ah.a.f(32272384262144L, strArr);
                List<Integer> list = zVar.f24151c;
                if (list == null) {
                    aVar2 = oVar.f24105f;
                } else {
                    if (list.size() != 1) {
                        ArrayList arrayList = new ArrayList();
                        Iterator<T> it = list.iterator();
                        while (it.hasNext()) {
                            o.a aVar3 = sparseArray.get(((Number) it.next()).intValue());
                            if (aVar3 != null) {
                                arrayList.add(aVar3);
                            }
                        }
                        if (arrayList.size() < 2) {
                            aVar2 = (o.a) dc.s.c0(arrayList);
                        } else {
                            ArrayList arrayList2 = new ArrayList(1000);
                            int size = arrayList.size();
                            int i12 = 0;
                            while (i12 < size) {
                                Object obj5 = arrayList.get(i12);
                                i12++;
                                arrayList2.addAll(((o.a) obj5).f24110a);
                                j10 = j10;
                            }
                            j = j10;
                            aVar = new o.a(arrayList2, true);
                        }
                        if (aVar != null || aVar.f24110a.isEmpty()) {
                            return cc.r.f5602a;
                        }
                        o.a aVar4 = aVar;
                        String strA = zVar.a();
                        String str2 = str;
                        j jVar = new j(oVar, strA, mVar, aVar4, zVar, 0);
                        if (str2 == null) {
                            jVar.invoke();
                            return cc.r.f5602a;
                        }
                        if (!xc.n.J(str2) && xc.n.z(str2, '.')) {
                            CopyOnWriteArrayList<String> copyOnWriteArrayList = oVar.f24108i;
                            copyOnWriteArrayList.add("loading epg source " + strA + "…");
                            n nVar2 = new n(oVar, zVar);
                            cc.n nVar3 = ag.g0.f588c;
                            long jCurrentTimeMillis2 = System.currentTimeMillis() + ag.g0.f586a;
                            try {
                                k kVar = new k(oVar, aVar4, nVar2, zVar, 0);
                                nVar = nVar2;
                                try {
                                    try {
                                        ah.a.f(11901354377216L, strArr);
                                        if (!xc.n.y(str2, ah.a.f(11918534246400L, strArr), false)) {
                                            str2 = et.f14871a + str2;
                                        }
                                        int iB = new f(str2).b((g0) kVar.invoke(), oVar, zVar, jVar);
                                        if (iB != 0) {
                                            m.c(zVar, oVar, kVar, iB);
                                        }
                                        jCurrentTimeMillis = ((System.currentTimeMillis() + ag.g0.f586a) - jCurrentTimeMillis2) / j;
                                        sb2 = new StringBuilder();
                                    } catch (Exception e10) {
                                        e = e10;
                                        if (e instanceof SocketTimeoutException) {
                                            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                                            string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.err_timeout);
                                        } else {
                                            string = e.getClass().getSimpleName() + ":" + e.getMessage();
                                        }
                                        copyOnWriteArrayList.add(strA + ": ERR:" + string);
                                        ag.g0.b(e, null);
                                        jCurrentTimeMillis = ((System.currentTimeMillis() + ag.g0.f586a) - jCurrentTimeMillis2) / j;
                                        sb2 = new StringBuilder();
                                    }
                                } catch (Throwable th2) {
                                    th = th2;
                                    cc.n nVar4 = ag.g0.f588c;
                                    copyOnWriteArrayList.add(strA + ": end (" + (((System.currentTimeMillis() + ag.g0.f586a) - jCurrentTimeMillis2) / j) + "s)");
                                    nVar.b();
                                    throw th;
                                }
                                break;
                            } catch (Exception e11) {
                                e = e11;
                                nVar = nVar2;
                            } catch (Throwable th3) {
                                th = th3;
                                nVar = nVar2;
                                cc.n nVar5 = ag.g0.f588c;
                                copyOnWriteArrayList.add(strA + ": end (" + (((System.currentTimeMillis() + ag.g0.f586a) - jCurrentTimeMillis2) / j) + "s)");
                                nVar.b();
                                throw th;
                            }
                            sb2.append(strA);
                            sb2.append(": end (");
                            sb2.append(jCurrentTimeMillis);
                            sb2.append("s)");
                            copyOnWriteArrayList.add(sb2.toString());
                            nVar.b();
                            return cc.r.f5602a;
                        }
                        return cc.r.f5602a;
                    }
                    aVar2 = sparseArray.get(((Number) dc.s.b0(list)).intValue());
                }
                aVar = aVar2;
                j = 1000;
                if (aVar != null) {
                }
                return cc.r.f5602a;
            case 1:
                jh.g.a aVar5 = (jh.g.a) obj4;
                JsonReader jsonReader = (JsonReader) obj3;
                String str3 = (String) obj;
                int iHashCode = str3.hashCode();
                if (iHashCode != -1034364087) {
                    if (iHashCode != 3373707) {
                        if (iHashCode == 97434231 && str3.equals("files")) {
                            try {
                                jsonReader.peek();
                                ArrayList arrayList3 = new ArrayList();
                                jsonReader.beginArray();
                                while (jsonReader.hasNext()) {
                                    jh.g.b bVar2 = new jh.g.b();
                                    cc.n nVar6 = ag.k.f605a;
                                    ag.k.d(jsonReader, new h4(i11, bVar2, jsonReader));
                                    arrayList3.add(bVar2);
                                }
                                jsonReader.endArray();
                                obj2 = arrayList3;
                            } catch (EOFException unused) {
                                cc.n nVar7 = ag.g0.f588c;
                                obj2 = dc.u.f21755a;
                            }
                            aVar5.f25931c = obj2;
                        } else {
                            jsonReader.skipValue();
                        }
                    } else if (str3.equals("name")) {
                        aVar5.f25930b = xc.n.l0(jsonReader.nextString()).toString();
                    } else {
                        jsonReader.skipValue();
                    }
                } else if (str3.equals("number")) {
                    aVar5.f25929a = jsonReader.nextInt();
                } else {
                    jsonReader.skipValue();
                }
                return cc.r.f5602a;
            case 2:
                JsonReader jsonReader2 = (JsonReader) obj4;
                HashMap map = (HashMap) obj3;
                String str4 = (String) obj;
                ah.a.f(67585605369856L, strArr);
                if (jsonReader2.peek() == JsonToken.BEGIN_ARRAY) {
                    jsonReader2.skipValue();
                } else {
                    map.put(str4, jsonReader2.nextString());
                }
                return cc.r.f5602a;
            case 3:
                JsonReader jsonReader3 = (JsonReader) obj4;
                kotlin.jvm.internal.a0 a0Var = (kotlin.jvm.internal.a0) obj3;
                String str5 = (String) obj;
                ah.a.f(80371723010048L, strArr);
                if (kotlin.jvm.internal.l.a(str5, ah.a.f(80393197846528L, strArr)) || kotlin.jvm.internal.l.a(str5, ah.a.f(80414672683008L, strArr))) {
                    cc.n nVar8 = ag.k.f605a;
                    ag.k.d(jsonReader3, new s0(a0Var, jsonReader3, str5, 0));
                } else {
                    jsonReader3.skipValue();
                }
                return cc.r.f5602a;
            case 4:
                a1.c cVar = (a1.c) obj4;
                JsonReader jsonReader4 = (JsonReader) obj3;
                String str6 = (String) obj;
                if (kotlin.jvm.internal.l.a(str6, "category_id")) {
                    cVar.f35526a = jsonReader4.nextString();
                } else if (kotlin.jvm.internal.l.a(str6, "category_name")) {
                    cVar.f35527b = jsonReader4.nextString();
                } else {
                    jsonReader4.skipValue();
                }
                return cc.r.f5602a;
            case 5:
                fg.c cVar2 = (fg.c) obj4;
                JsonReader jsonReader5 = (JsonReader) obj3;
                String str7 = (String) obj;
                ah.a.f(68865505624064L, strArr);
                switch (str7.hashCode()) {
                    case -1724546052:
                        if (!str7.equals(ah.a.f(69015829479424L, strArr))) {
                            jsonReader5.skipValue();
                        } else {
                            byte[] bArrDecode = Base64.decode(jsonReader5.nextString(), 0);
                            ah.a.f(69148973465600L, strArr);
                            cVar2.f22869b = ag.h0.E(new String(bArrDecode, xc.a.f36811b));
                        }
                        break;
                    case -1526966919:
                        if (!str7.equals(ah.a.f(68882685493248L, strArr))) {
                            jsonReader5.skipValue();
                        } else {
                            cVar2.f22874g = ((long) jsonReader5.nextInt()) * 1000;
                        }
                        break;
                    case -1365274343:
                        if (!str7.equals(ah.a.f(68951404969984L, strArr))) {
                            jsonReader5.skipValue();
                        } else {
                            cVar2.f22875h = ((long) jsonReader5.nextInt()) * 1000;
                        }
                        break;
                    case 110371416:
                        if (!str7.equals(ah.a.f(69067369086976L, strArr))) {
                            jsonReader5.skipValue();
                        } else {
                            byte[] bArrDecode2 = Base64.decode(jsonReader5.nextString(), 0);
                            ah.a.f(69093138890752L, strArr);
                            String strE = ag.h0.E(new String(bArrDecode2, xc.a.f36811b));
                            if (strE == null) {
                                strE = ah.a.f(69144678498304L, strArr);
                            }
                            cVar2.f22868a = strE;
                        }
                        break;
                    default:
                        jsonReader5.skipValue();
                        break;
                }
                return cc.r.f5602a;
            default:
                boolean zBooleanValue = ((Boolean) obj).booleanValue();
                cc.n nVar9 = ag.g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                wh.e.b bVar3 = new wh.e.b(zBooleanValue, (wh.e) obj4, (String) obj3);
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(bVar3);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(bVar3, jLongValue);
                }
                return cc.r.f5602a;
        }
    }
}
