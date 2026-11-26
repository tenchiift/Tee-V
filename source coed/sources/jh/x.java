package jh;

import ah.l5;
import ah.u1;
import ah.u4;
import android.util.JsonReader;
import java.io.IOException;
import wh.k0;
import wh.m0;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class x implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26027a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f26028b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f26029c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f26030d;

    public /* synthetic */ x(Object obj, Object obj2, Object obj3, int i10) {
        this.f26027a = i10;
        this.f26028b = obj;
        this.f26029c = obj2;
        this.f26030d = obj3;
    }

    /* JADX WARN: Code duplicated, block: B:31:0x00b0  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.l
    public final Object invoke(Object obj) throws IOException {
        int i10 = this.f26027a;
        Object obj2 = this.f26030d;
        Object obj3 = this.f26029c;
        Object obj4 = this.f26028b;
        switch (i10) {
            case 0:
                a0 a0Var = (a0) obj4;
                JsonReader jsonReader = (JsonReader) obj3;
                a0.d dVar = (a0.d) obj2;
                String strA = a0.a((String) obj, jsonReader);
                if (strA == null) {
                    return cc.r.f5602a;
                }
                int iHashCode = strA.hashCode();
                if (iHashCode != -906335517) {
                    if (iHashCode != -632946216) {
                        if (iHashCode == 3237038 && strA.equals("info")) {
                            a0.b bVar = new a0.b();
                            ag.k.d(jsonReader, new u4(a0Var, jsonReader, bVar, 2));
                            dVar.f25878b = bVar;
                        } else {
                            cc.n nVar = ag.g0.f588c;
                            jsonReader.skipValue();
                        }
                    } else if (strA.equals("episodes")) {
                        kotlin.jvm.internal.y yVar = new kotlin.jvm.internal.y();
                        cc.n nVar2 = ag.k.f605a;
                        dVar.f25879c = ag.k.a(jsonReader, new u(jsonReader, a0Var, yVar, 0));
                    } else {
                        cc.n nVar3 = ag.g0.f588c;
                        jsonReader.skipValue();
                    }
                } else if (strA.equals("season")) {
                    dVar.f25877a = jsonReader.nextInt();
                } else {
                    cc.n nVar4 = ag.g0.f588c;
                    jsonReader.skipValue();
                }
                return cc.r.f5602a;
            case 1:
                cc.j jVar = (cc.j) obj;
                ah.a.f(68191195758592L, xa.k.f36809a);
                if (((vg.g0) obj4).i((String) obj3, (String) jVar.f5588a, (String) obj2) > 0) {
                    return jVar;
                }
                return null;
            default:
                String str = (String) obj4;
                String str2 = (String) obj3;
                k0 k0Var = (k0) obj2;
                ((Boolean) obj).getClass();
                wh.a.b(str, str2, new m0(str, str2, new u1(k0Var, 17), new l5(k0Var, 17)));
                return cc.r.f5602a;
        }
    }
}
