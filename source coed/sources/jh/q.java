package jh;

import ag.h0;
import ah.e1;
import ah.h4;
import ah.z4;
import android.util.JsonReader;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import sh.a3;
import vh.r0;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class q implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26004a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Comparable f26005b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f26006c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f26007d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f26008e;

    public /* synthetic */ q(Comparable comparable, Object obj, Object obj2, Object obj3, int i10) {
        this.f26004a = i10;
        this.f26005b = comparable;
        this.f26006c = obj;
        this.f26007d = obj2;
        this.f26008e = obj3;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v8, types: [T, java.lang.String] */
    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f26004a;
        Object obj = this.f26008e;
        Object obj2 = this.f26007d;
        Object obj3 = this.f26006c;
        Comparable comparable = this.f26005b;
        switch (i10) {
            case 0:
                JsonReader jsonReader = (JsonReader) obj3;
                kotlin.jvm.internal.a0 a0Var = (kotlin.jvm.internal.a0) obj2;
                ArrayList arrayList = (ArrayList) obj;
                j jVar = new j((j) comparable, ng.j.f29079d);
                cc.n nVar = ag.k.f605a;
                ag.k.d(jsonReader, new h4(2, jVar, jsonReader));
                if (jVar.j == null && jVar.f25975l == null && jVar.f25966b != ng.j.f29081f && a0Var.f27018a == 0) {
                    a0Var.f27018a = h0.E(jVar.f25967c.i());
                }
                fg.c cVar = jVar.f25967c;
                String strE = h0.E(cVar.i());
                if (strE == null && (strE = (String) a0Var.f27018a) == null) {
                    strE = "";
                }
                f0.a.a(cVar, strE, null, vh.z.c());
                arrayList.add(jVar);
                break;
            default:
                String str = (String) comparable;
                r0 r0Var = (r0) obj3;
                new a3(str, false, null, 14).q(r0Var.f35981a, new z4(6, r0Var, (List) obj2), new e1((LinkedHashMap) obj, str, r0Var, 2));
                break;
        }
        return cc.r.f5602a;
    }
}
