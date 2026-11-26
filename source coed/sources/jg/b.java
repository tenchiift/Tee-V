package jg;

import java.util.ArrayList;
import java.util.List;
import studio.scillarium.ottnavigator.AppStd;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class b implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f25658a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ String f25659b;

    public /* synthetic */ b(String str, int i10) {
        this.f25658a = i10;
        this.f25659b = str;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        int i10 = this.f25658a;
        String str = this.f25659b;
        switch (i10) {
            case 0:
                int i11 = AppStd.j;
                String[] strArr = xa.a.f36799a;
                ah.a.f(7135107785562919100L, strArr);
                ag.c0 c0VarA = ag.c0.a.a(6, str, null);
                ag.c0.c(c0VarA, ah.a.f(7135107764088082620L, strArr));
                ag.c0.c(c0VarA, ah.a.f(7135107742613246140L, strArr));
                ag.c0.c(c0VarA, ((og.h.e) obj).f29964b + ".apk");
                return c0VarA.f570a.toString();
            case 1:
                return str;
            default:
                ah.m1 m1Var = (ah.m1) obj;
                ah.a.f(127204046405632L, xa.k.f36809a);
                List<String> listB = m1Var.b();
                ArrayList arrayList = new ArrayList();
                for (Object obj2 : listB) {
                    if (!kotlin.jvm.internal.l.a((String) obj2, str)) {
                        arrayList.add(obj2);
                    }
                }
                m1Var.e(arrayList);
                return cc.r.f5602a;
        }
    }
}
