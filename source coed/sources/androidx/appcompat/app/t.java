package androidx.appcompat.app;

import android.window.OnBackInvokedDispatcher;
import c5.g1;
import com.google.android.gms.internal.cast.x5;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class t implements androidx.transition.g.InterfaceC0040g, d7.o.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1447a = 1;

    public /* synthetic */ t() {
    }

    public /* synthetic */ t(d5.b.a aVar) {
    }

    public /* synthetic */ t(d5.b.a aVar, g1.a aVar2) {
    }

    public static int a(int i10, int i11, int i12) {
        return x5.a(i10) + i11 + i12;
    }

    public static /* bridge */ /* synthetic */ OnBackInvokedDispatcher e(Object obj) {
        return (OnBackInvokedDispatcher) obj;
    }

    public static StringBuilder f(String str, String str2) {
        StringBuilder sb2 = new StringBuilder();
        sb2.append(str);
        sb2.append(str2);
        return sb2;
    }

    @Override // androidx.transition.g.InterfaceC0040g
    public void c(androidx.transition.g.f fVar, androidx.transition.g gVar, boolean z10) {
        fVar.g(gVar);
    }

    @Override // d7.o.a
    public void invoke(Object obj) {
        d5.b bVar = (d5.b) obj;
        switch (this.f1447a) {
            case 6:
                bVar.j0();
                break;
            default:
                bVar.c0();
                break;
        }
    }
}
