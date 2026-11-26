package wh;

import ah.w4;
import ah.x0;
import ah.z0;
import android.util.JsonReader;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes4.dex */
public final class t0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f36539a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final List<d> f36540b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f36541c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f36542d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f36543e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public String f36544f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public List<b> f36545g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public List<a> f36546h;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f36547a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final long f36548b;

        public a(String str, long j) {
            ah.a.f(6652904341504L, xa.j.f36808a);
            this.f36547a = str;
            this.f36548b = j;
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f36549a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f36550b;

        public b(String str, String str2) {
            String[] strArr = xa.j.f36808a;
            ah.a.f(6403796238336L, strArr);
            ah.a.f(6425271074816L, strArr);
            this.f36549a = str;
            this.f36550b = str2;
        }
    }

    public static final class c {
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r0v3, types: [T, dc.u] */
        public static t0 a(String str) throws IOException {
            if (str == null || xc.n.J(str) || !xc.n.Z(str, '{')) {
                return null;
            }
            final kotlin.jvm.internal.a0 a0Var = new kotlin.jvm.internal.a0();
            final kotlin.jvm.internal.y yVar = new kotlin.jvm.internal.y();
            final kotlin.jvm.internal.a0 a0Var2 = new kotlin.jvm.internal.a0();
            ?? r10 = dc.u.f21755a;
            a0Var2.f27018a = r10;
            final kotlin.jvm.internal.w wVar = new kotlin.jvm.internal.w();
            final kotlin.jvm.internal.y yVar2 = new kotlin.jvm.internal.y();
            final kotlin.jvm.internal.a0 a0Var3 = new kotlin.jvm.internal.a0();
            final kotlin.jvm.internal.a0 a0Var4 = new kotlin.jvm.internal.a0();
            a0Var4.f27018a = r10;
            final kotlin.jvm.internal.a0 a0Var5 = new kotlin.jvm.internal.a0();
            cc.n nVar = ag.k.f605a;
            final JsonReader jsonReaderF = ag.k.f(str);
            try {
                ag.k.d(jsonReaderF, new pc.l() { // from class: wh.v0
                    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
                    /* JADX WARN: Code duplicated, block: B:35:0x00f5  */
                    /* JADX WARN: Type inference failed for: r0v6, types: [T, java.util.ArrayList] */
                    /* JADX WARN: Type inference failed for: r6v11, types: [T, java.lang.String] */
                    /* JADX WARN: Type inference failed for: r6v15, types: [T, java.lang.String] */
                    /* JADX WARN: Type inference failed for: r6v17, types: [T, java.util.List] */
                    /* JADX WARN: Type inference failed for: r6v7, types: [T, java.util.List] */
                    @Override // pc.l
                    public final Object invoke(Object obj) throws IOException {
                        String str2 = (String) obj;
                        String[] strArr = xa.j.f36808a;
                        ah.a.f(1314259992576L, strArr);
                        int iHashCode = str2.hashCode();
                        JsonReader jsonReader = jsonReaderF;
                        switch (iHashCode) {
                            case -547571550:
                                if (str2.equals(ah.a.f(1498943586304L, strArr))) {
                                    cc.n nVar2 = ag.k.f605a;
                                    List listA = ag.k.a(jsonReader, new z0(14, jsonReader, str2));
                                    ?? arrayList = new ArrayList();
                                    for (Object obj2 : listA) {
                                        t0.b bVar = (t0.b) obj2;
                                        if (!xc.n.J(bVar.f36549a) && !xc.n.J(bVar.f36550b)) {
                                            arrayList.add(obj2);
                                        }
                                    }
                                    a0Var4.f27018a = arrayList;
                                } else {
                                    cc.n nVar3 = ag.g0.f588c;
                                    xa.j.a(1576252997632L);
                                    jsonReader.skipValue();
                                }
                                break;
                            case -347192591:
                                if (str2.equals(ah.a.f(1541893259264L, strArr))) {
                                    cc.n nVar4 = ag.k.f605a;
                                    a0Var5.f27018a = ag.k.a(jsonReader, new w4(9, jsonReader, str2));
                                } else {
                                    cc.n nVar5 = ag.g0.f588c;
                                    xa.j.a(1576252997632L);
                                    jsonReader.skipValue();
                                }
                                break;
                            case 114240:
                                if (str2.equals(ah.a.f(1331439861760L, strArr))) {
                                    wVar.f27027a = jsonReader.nextBoolean();
                                } else {
                                    cc.n nVar6 = ag.g0.f588c;
                                    xa.j.a(1576252997632L);
                                    jsonReader.skipValue();
                                }
                                break;
                            case 3449705:
                                if (str2.equals(ah.a.f(1451698946048L, strArr))) {
                                    a0Var3.f27018a = jsonReader.nextString();
                                } else {
                                    cc.n nVar7 = ag.g0.f588c;
                                    xa.j.a(1576252997632L);
                                    jsonReader.skipValue();
                                }
                                break;
                            case 102976443:
                                if (str2.equals(ah.a.f(1382979469312L, strArr))) {
                                    yVar.f27029a = jsonReader.nextInt();
                                } else {
                                    cc.n nVar8 = ag.g0.f588c;
                                    xa.j.a(1576252997632L);
                                    jsonReader.skipValue();
                                }
                                break;
                            case 111578632:
                                if (str2.equals(ah.a.f(1473173782528L, strArr))) {
                                    cc.n nVar9 = ag.k.f605a;
                                    ag.k.a(jsonReader, new jh.z(jsonReader, yVar2, str2, 6));
                                } else {
                                    cc.n nVar10 = ag.g0.f588c;
                                    xa.j.a(1576252997632L);
                                    jsonReader.skipValue();
                                }
                                break;
                            case 607796817:
                                if (str2.equals(ah.a.f(1408749273088L, strArr))) {
                                    a0Var.f27018a = jsonReader.nextString();
                                } else {
                                    cc.n nVar11 = ag.g0.f588c;
                                    xa.j.a(1576252997632L);
                                    jsonReader.skipValue();
                                }
                                break;
                            case 1559801053:
                                if (str2.equals(ah.a.f(1348619730944L, strArr))) {
                                    cc.n nVar12 = ag.k.f605a;
                                    a0Var2.f27018a = ag.k.a(jsonReader, new x0(5, jsonReader, str2));
                                } else {
                                    cc.n nVar13 = ag.g0.f588c;
                                    xa.j.a(1576252997632L);
                                    jsonReader.skipValue();
                                }
                                break;
                            default:
                                cc.n nVar14 = ag.g0.f588c;
                                xa.j.a(1576252997632L);
                                jsonReader.skipValue();
                                break;
                        }
                        return cc.r.f5602a;
                    }
                });
                cc.r rVar = cc.r.f5602a;
                jsonReaderF.close();
                String str2 = (String) a0Var.f27018a;
                if (str2 == null) {
                    return null;
                }
                t0 t0Var = new t0(str2, yVar.f27029a, (List) a0Var2.f27018a);
                t0Var.f36542d = wVar.f27027a;
                t0Var.f36543e = yVar2.f27029a;
                t0Var.f36544f = (String) a0Var3.f27018a;
                List<b> list = (List) a0Var4.f27018a;
                ah.a.f(352187318272L, xa.j.f36808a);
                t0Var.f36545g = list;
                t0Var.f36546h = (List) a0Var5.f27018a;
                return t0Var;
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    jd.a.c(jsonReaderF, th2);
                    throw th3;
                }
            }
        }
    }

    public static final class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f36551a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f36552b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f36553c;

        public d(String str, String str2, int i10) {
            ah.a.f(6897717477376L, xa.j.f36808a);
            this.f36551a = str;
            this.f36552b = str2;
            this.f36553c = i10;
        }
    }

    public t0(String str, int i10, List list) {
        String[] strArr = xa.j.f36808a;
        ah.a.f(274877906944L, strArr);
        ah.a.f(317827579904L, strArr);
        this.f36539a = str;
        this.f36540b = list;
        this.f36541c = i10;
        this.f36545g = dc.u.f21755a;
    }
}
