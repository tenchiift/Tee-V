package ah;

import studio.scillarium.ottnavigator.AppStd;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class n1 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f924a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ String f925b;

    public /* synthetic */ n1(String str, int i10) {
        this.f924a = i10;
        this.f925b = str;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f924a;
        String str = this.f925b;
        switch (i10) {
            case 0:
                return new r(str);
            default:
                int i11 = AppStd.j;
                ag.c0 c0VarA = ag.c0.a.a(6, str, null);
                String[] strArr = xa.a.f36799a;
                ag.c0.c(c0VarA, a.f(7135107824217624764L, strArr));
                ag.c0.c(c0VarA, a.f(7135107802742788284L, strArr));
                ag.c0.c(c0VarA, og.h.f29949l.c());
                return c0VarA.f570a.toString();
        }
    }
}
