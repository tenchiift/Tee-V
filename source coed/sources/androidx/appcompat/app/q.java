package androidx.appcompat.app;

import ag.h0;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class q implements d7.o.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1444a = 4;

    public /* synthetic */ q(d5.b.a aVar, long j) {
    }

    public /* synthetic */ q(d5.b.a aVar, g6.n nVar) {
    }

    public /* synthetic */ q(d5.b.a aVar, boolean z10) {
    }

    public static long b(int i10, long j) {
        return h0.r(Integer.valueOf(i10)) + j;
    }

    public static String c(StringBuilder sb2, String str, String str2, String str3) {
        sb2.append(str);
        sb2.append(str2);
        sb2.append(str3);
        return sb2.toString();
    }

    public static StringBuilder d(String str) {
        StringBuilder sb2 = new StringBuilder();
        sb2.append(str);
        return sb2;
    }

    public static void f(StringBuilder sb2, String str, com.applovin.impl.sdk.p pVar, String str2) {
        sb2.append(str);
        pVar.a(str2, sb2.toString());
    }

    @Override // d7.o.a
    public void invoke(Object obj) {
        d5.b bVar = (d5.b) obj;
        switch (this.f1444a) {
            case 4:
                bVar.k();
                break;
            case 5:
                bVar.s();
                break;
            default:
                bVar.v();
                break;
        }
    }
}
