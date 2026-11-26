package kg;

import android.util.JsonReader;
import java.util.Locale;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class k0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26837a = 1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f26838b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f26839c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f26840d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f26841e;

    public /* synthetic */ k0(JsonReader jsonReader, String str, String str2, vg.u0.a aVar) {
        this.f26838b = jsonReader;
        this.f26839c = aVar;
        this.f26840d = str;
        this.f26841e = str2;
    }

    public /* synthetic */ k0(k kVar, z0 z0Var, z0 z0Var2, z0 z0Var3) {
        this.f26838b = z0Var;
        this.f26841e = kVar;
        this.f26839c = z0Var2;
        this.f26840d = z0Var3;
    }

    /* JADX WARN: Code duplicated, block: B:21:0x007b  */
    @Override // pc.a
    public final Object invoke() {
        String strE;
        int i10 = this.f26837a;
        Object obj = this.f26841e;
        Object obj2 = this.f26840d;
        Object obj3 = this.f26839c;
        Object obj4 = this.f26838b;
        switch (i10) {
            case 0:
                z0 z0Var = (z0) obj4;
                k kVar = (k) obj;
                z0 z0Var2 = (z0) obj3;
                z0 z0Var3 = (z0) obj2;
                pc.l<k, cc.r> lVar = z0Var.f27001p;
                int i11 = 1;
                if (lVar != null) {
                    kVar.j = new l0(kVar, z0Var2, z0Var3, i11);
                    lVar.invoke(kVar);
                } else {
                    pc.l<k, String> lVar2 = z0Var.f26988b;
                    if (lVar2 == null || (strE = (String) lVar2.invoke(kVar)) == null) {
                        strE = "";
                    } else {
                        if (strE.length() > 0) {
                            StringBuilder sb2 = new StringBuilder();
                            char cCharAt = strE.charAt(0);
                            strE = a0.g.e(sb2, Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt), strE, 1);
                        }
                        if (strE == null) {
                            strE = "";
                        }
                    }
                    sh.a3 a3Var = new sh.a3(strE, false, null, 14);
                    g3 g3Var = z0Var.f26994h;
                    g3.a aVar = g3.f26686i;
                    sh.a3.p(a3Var, g3Var.y(true), 2);
                    a3Var.q(kVar.f26826a, null, new cg.b(z0Var, kVar, z0Var2, i11));
                }
                break;
            default:
                JsonReader jsonReader = (JsonReader) obj4;
                vg.u0.c cVar = new vg.u0.c();
                ((vg.u0.a) obj3).f35721b.add(cVar);
                cc.n nVar = ag.k.f605a;
                ag.k.d(jsonReader, new jh.r(cVar, jsonReader, (String) obj2, (String) obj));
                break;
        }
        return cc.r.f5602a;
    }
}
