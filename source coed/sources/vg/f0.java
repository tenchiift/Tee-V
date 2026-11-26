package vg;

import java.util.LinkedHashMap;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class f0 implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ String f35629a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ LinkedHashMap f35630b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ g0 f35631c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ boolean f35632d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ boolean f35633e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ boolean f35634f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final /* synthetic */ pc.l f35635g;

    public /* synthetic */ f0(String str, LinkedHashMap linkedHashMap, g0 g0Var, boolean z10, boolean z11, boolean z12, pc.l lVar) {
        this.f35629a = str;
        this.f35630b = linkedHashMap;
        this.f35631c = g0Var;
        this.f35632d = z10;
        this.f35633e = z11;
        this.f35634f = z12;
        this.f35635g = lVar;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        String str = (String) obj;
        String str2 = (String) obj2;
        String[] strArr = xa.k.f36809a;
        ah.a.f(66864050864128L, strArr);
        ah.a.f(66881230733312L, strArr);
        boolean z10 = false;
        if (xc.n.y(this.f35629a, "://" + str, false) && str.compareToIgnoreCase(str2) != 0) {
            String strF = ah.a.f(66898410602496L, strArr);
            LinkedHashMap<String, String> linkedHashMap = this.f35630b;
            if (kotlin.jvm.internal.l.a(linkedHashMap.get(strF), ah.a.f(66928475373568L, strArr))) {
                g0 g0Var = this.f35631c;
                String strU = xc.l.u(g0Var.f35638b, str, str2, false);
                cc.n nVar = ag.g0.f588c;
                xa.k.a(66971425046528L);
                g0Var.f35638b = strU;
                g0Var.d(linkedHashMap, this.f35632d, this.f35633e, this.f35634f, this.f35635g);
                z10 = true;
            }
        }
        return Boolean.valueOf(z10);
    }
}
