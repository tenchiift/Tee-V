package androidx.mediarouter.media;

import c5.g1;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class x implements d7.o.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f3631a;

    public static void a(l5.w wVar, d7.x xVar, int i10) {
        wVar.c(i10, xVar);
    }

    public static String c(String str, int i10, String str2, int i11, String str3) {
        return str + i10 + str2 + i11 + str3;
    }

    public static String d(String str, String str2, String str3, String str4, String str5) {
        return str + str2 + str3 + str4 + str5;
    }

    public static /* synthetic */ boolean e(Object obj) {
        return obj != null;
    }

    @Override // d7.o.a
    public void invoke(Object obj) {
        switch (this.f3631a) {
            case 1:
                ((g1.b) obj).H(new c5.m(2, new c5.o0(1), 1003));
                break;
            case 2:
                ((g1.b) obj).f();
                break;
            case 6:
                d5.b bVar = (d5.b) obj;
                bVar.R();
                bVar.t();
                break;
            default:
                ((d5.b) obj).f0();
                break;
        }
    }
}
