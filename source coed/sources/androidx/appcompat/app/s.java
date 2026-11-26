package androidx.appcompat.app;

import android.view.View;
import android.view.ViewGroup;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class s implements androidx.transition.g.InterfaceC0040g, d7.o.a, com.google.android.exoplayer2.drm.e.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1446a;

    public /* synthetic */ s(int i10) {
        this.f1446a = i10;
    }

    public static i3.a a(int i10, int i11, int i12) {
        if (i10 == -2) {
            return i3.a.b.f24188a;
        }
        int i13 = i10 - i12;
        if (i13 > 0) {
            return new i3.a.C0245a(i13);
        }
        int i14 = i11 - i12;
        if (i14 > 0) {
            return new i3.a.C0245a(i14);
        }
        return null;
    }

    public static i3.g b(i3.e eVar) {
        View view = eVar.f24193a;
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        i3.a aVarA = a(layoutParams != null ? layoutParams.width : -1, view.getWidth(), view.getPaddingRight() + view.getPaddingLeft());
        if (aVarA == null) {
            return null;
        }
        ViewGroup.LayoutParams layoutParams2 = view.getLayoutParams();
        i3.a aVarA2 = a(layoutParams2 != null ? layoutParams2.height : -1, view.getHeight(), view.getPaddingBottom() + view.getPaddingTop());
        if (aVarA2 == null) {
            return null;
        }
        return new i3.g(aVarA, aVarA2);
    }

    public static String e(String str, long j, String str2) {
        return str + j + str2;
    }

    public static String f(String str, String str2, String str3, String str4, String str5) {
        return str + str2 + str3 + str4 + str5;
    }

    @Override // androidx.transition.g.InterfaceC0040g
    public void c(androidx.transition.g.f fVar, androidx.transition.g gVar, boolean z10) {
        fVar.c(gVar);
    }

    @Override // d7.o.a
    public void invoke(Object obj) {
        d5.b bVar = (d5.b) obj;
        switch (this.f1446a) {
            case 5:
                bVar.g();
                bVar.j();
                break;
            case 6:
                bVar.h();
                break;
            default:
                bVar.k0();
                break;
        }
    }

    @Override // com.google.android.exoplayer2.drm.e.b
    public void release() {
    }
}
