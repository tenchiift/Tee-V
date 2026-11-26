package ch;

import ag.g0;
import ag.h0;
import ah.m4;
import android.util.JsonReader;
import cc.r;
import dc.s;
import dc.u;
import dc.v;
import java.io.ByteArrayInputStream;
import java.io.EOFException;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.zip.GZIPInputStream;
import kotlin.jvm.internal.a0;
import vg.a1;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class e implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f5941a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f5942b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f5943c;

    public /* synthetic */ e(int i10, Object obj, Object obj2) {
        this.f5941a = i10;
        this.f5942b = obj;
        this.f5943c = obj2;
    }

    public /* synthetic */ e(a0 a0Var, JsonReader jsonReader, String str) {
        this.f5941a = 3;
        this.f5942b = a0Var;
        this.f5943c = jsonReader;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:49:0x00f5  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.l
    public final Object invoke(Object obj) throws IOException {
        cc.j jVar;
        int i10;
        Object obj2;
        int i11 = this.f5941a;
        String[] strArr = xa.k.f36809a;
        u uVar = u.f21755a;
        Object obj3 = this.f5943c;
        Object obj4 = this.f5942b;
        switch (i11) {
            case 0:
                pc.l lVar = (pc.l) obj4;
                o oVar = (o) obj3;
                o.a aVar = (o.a) obj;
                ah.a.f(145698175582208L, strArr);
                if (aVar.f5964a) {
                    String str = aVar.f5965b;
                    if (str == null || xc.n.J(str)) {
                        jVar = new cc.j(v.f21756a, uVar);
                    } else {
                        HashMap map = new HashMap();
                        ArrayList arrayList = new ArrayList();
                        if (str.length() % 2 != 1) {
                            throw null;
                        }
                        String strR0 = xc.o.r0(1, str);
                        a4.c.e(32);
                        Integer.parseInt(strR0, 32);
                        String strN0 = xc.o.n0(1, str);
                        int i12 = 0;
                        b bVar = new b(i12);
                        b5.i.a(2, 2);
                        int length = strN0.length();
                        ArrayList arrayList2 = new ArrayList((length / 2) + (length % 2 == 0 ? 0 : 1));
                        for (int i13 = 0; i13 >= 0 && i13 < length; i13 += 2) {
                            int i14 = i13 + 2;
                            if (i14 < 0 || i14 > length) {
                                i14 = length;
                            }
                            arrayList2.add(bVar.invoke(strN0.subSequence(i13, i14)));
                        }
                        byte[] bArrU0 = s.u0(arrayList2);
                        dc.k.A(bArrU0);
                        int length2 = bArrU0.length;
                        int i15 = 0;
                        int i16 = 0;
                        while (i15 < length2) {
                            int i17 = i16 + 1;
                            int i18 = bArrU0[i15] & 255;
                            switch (i16 % 8) {
                                case 0:
                                    i10 = -54;
                                    break;
                                case 1:
                                    i10 = -2;
                                    break;
                                case 2:
                                    i10 = -66;
                                    break;
                                case 3:
                                    i10 = -17;
                                    break;
                                case 4:
                                    i10 = 105;
                                    break;
                                case 5:
                                    i10 = 72;
                                    break;
                                case 6:
                                    i10 = 20;
                                    break;
                                default:
                                    i10 = 54;
                                    break;
                            }
                            bArrU0[i16] = (byte) (i18 ^ i10);
                            i15++;
                            i16 = i17;
                        }
                        GZIPInputStream gZIPInputStream = new GZIPInputStream(new ByteArrayInputStream(bArrU0));
                        try {
                            byte[] bArrN = androidx.lifecycle.s.n(gZIPInputStream);
                            gZIPInputStream.close();
                            dc.k.A(bArrN);
                            oe.m mVarC = oe.g.c(bArrN);
                            try {
                                int iR = mVarC.r();
                                for (int i19 = 0; i19 < iR; i19++) {
                                    arrayList.add(mVarC.G());
                                }
                                int iA = mVarC.A();
                                while (i12 < iA) {
                                    map.put(mVarC.G(), mVarC.G());
                                    i12++;
                                }
                                r rVar = r.f5602a;
                                mVarC.close();
                                jVar = new cc.j(map, arrayList);
                            } catch (Throwable th2) {
                                try {
                                    throw th2;
                                } catch (Throwable th3) {
                                    jd.a.c(mVarC, th2);
                                    throw th3;
                                }
                            }
                        } catch (Throwable th4) {
                            try {
                                throw th4;
                            } catch (Throwable th5) {
                                jd.a.c(gZIPInputStream, th4);
                                throw th5;
                            }
                        }
                    }
                    Map map2 = (Map) jVar.f5588a;
                    List list = (List) jVar.f5589b;
                    cc.n nVar = g0.f588c;
                    g0.c(h0.m(h0.t(1), h0.t(5)), new f(list, oVar));
                    if (lVar != null) {
                        lVar.invoke(map2);
                    }
                }
                return r.f5602a;
            case 1:
                jh.g gVar = (jh.g) obj4;
                JsonReader jsonReader = (JsonReader) obj3;
                if (kotlin.jvm.internal.l.a((String) obj, "data")) {
                    ag.k.a(jsonReader, new m4(3, jsonReader, gVar));
                } else {
                    cc.n nVar2 = g0.f588c;
                    jsonReader.skipValue();
                }
                return r.f5602a;
            case 2:
                JsonReader jsonReader2 = (JsonReader) obj4;
                ah.a.f(67873368178688L, strArr);
                cc.n nVar3 = ag.k.f605a;
                ((wg.d) obj3).invoke((String) obj, ag.k.a(jsonReader2, new f(jsonReader2, 16)));
                return r.f5602a;
            default:
                a0 a0Var = (a0) obj4;
                JsonReader jsonReader3 = (JsonReader) obj3;
                switch ((String) obj) {
                    case "exp_date":
                        ((a1.a) a0Var.f27018a).f35515d = jsonReader3.nextString();
                        break;
                    case "allowed_output_formats":
                        a1.a aVar2 = (a1.a) a0Var.f27018a;
                        cc.n nVar4 = ag.k.f605a;
                        try {
                            jsonReader3.peek();
                            ArrayList arrayList3 = new ArrayList();
                            jsonReader3.beginArray();
                            while (jsonReader3.hasNext()) {
                                arrayList3.add(jsonReader3.nextString());
                            }
                            jsonReader3.endArray();
                            obj2 = arrayList3;
                        } catch (EOFException unused) {
                            cc.n nVar5 = g0.f588c;
                            obj2 = uVar;
                        }
                        aVar2.f35518g = obj2;
                        break;
                    case "status":
                        ((a1.a) a0Var.f27018a).f35514c = jsonReader3.nextString();
                        break;
                    case "max_connections":
                        ((a1.a) a0Var.f27018a).f35517f = jsonReader3.nextInt();
                        break;
                    case "username":
                        a1.a aVar3 = (a1.a) a0Var.f27018a;
                        jsonReader3.nextString();
                        aVar3.getClass();
                        break;
                    case "auth":
                        ((a1.a) a0Var.f27018a).f35513b = kotlin.jvm.internal.l.a(jsonReader3.nextString(), "1");
                        break;
                    case "is_trial":
                        ((a1.a) a0Var.f27018a).f35516e = kotlin.jvm.internal.l.a(jsonReader3.nextString(), "1");
                        break;
                    case "message":
                        ((a1.a) a0Var.f27018a).f35512a = jsonReader3.nextString();
                        break;
                    case "password":
                        a1.a aVar4 = (a1.a) a0Var.f27018a;
                        jsonReader3.nextString();
                        aVar4.getClass();
                        break;
                    default:
                        jsonReader3.skipValue();
                        break;
                }
                return r.f5602a;
        }
    }
}
