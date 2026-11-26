package h3;

import android.graphics.Bitmap;
import zc.y;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final y f23719a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final y f23720b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final y f23721c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final y f23722d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final l3.c.a f23723e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final i3.c f23724f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final Bitmap.Config f23725g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final boolean f23726h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f23727i;
    public final int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f23728k;

    public b(y yVar, y yVar2, y yVar3, y yVar4, l3.c.a aVar, i3.c cVar, Bitmap.Config config, boolean z10, int i10, int i11, int i12) {
        this.f23719a = yVar;
        this.f23720b = yVar2;
        this.f23721c = yVar3;
        this.f23722d = yVar4;
        this.f23723e = aVar;
        this.f23724f = cVar;
        this.f23725g = config;
        this.f23726h = z10;
        this.f23727i = i10;
        this.j = i11;
        this.f23728k = i12;
    }

    public static b a(b bVar, y yVar, y yVar2, lh.y yVar3, int i10) {
        y yVar4 = bVar.f23719a;
        if ((i10 & 2) != 0) {
            yVar = bVar.f23720b;
        }
        y yVar5 = yVar;
        if ((i10 & 4) != 0) {
            yVar2 = bVar.f23721c;
        }
        y yVar6 = yVar2;
        y yVar7 = bVar.f23722d;
        l3.c.a aVar = yVar3;
        if ((i10 & 16) != 0) {
            aVar = bVar.f23723e;
        }
        i3.c cVar = bVar.f23724f;
        Bitmap.Config config = bVar.f23725g;
        boolean z10 = bVar.f23726h;
        bVar.getClass();
        bVar.getClass();
        bVar.getClass();
        bVar.getClass();
        int i11 = bVar.f23727i;
        int i12 = bVar.j;
        int i13 = bVar.f23728k;
        bVar.getClass();
        return new b(yVar4, yVar5, yVar6, yVar7, aVar, cVar, config, z10, i11, i12, i13);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof b)) {
            return false;
        }
        b bVar = (b) obj;
        return kotlin.jvm.internal.l.a(this.f23719a, bVar.f23719a) && kotlin.jvm.internal.l.a(this.f23720b, bVar.f23720b) && kotlin.jvm.internal.l.a(this.f23721c, bVar.f23721c) && kotlin.jvm.internal.l.a(this.f23722d, bVar.f23722d) && kotlin.jvm.internal.l.a(this.f23723e, bVar.f23723e) && this.f23724f == bVar.f23724f && this.f23725g == bVar.f23725g && this.f23726h == bVar.f23726h && this.f23727i == bVar.f23727i && this.j == bVar.j && this.f23728k == bVar.f23728k;
    }

    public final int hashCode() {
        return t1.d.a(this.f23728k) + ((t1.d.a(this.j) + ((t1.d.a(this.f23727i) + ((((((this.f23725g.hashCode() + ((this.f23724f.hashCode() + ((this.f23723e.hashCode() + ((this.f23722d.hashCode() + ((this.f23721c.hashCode() + ((this.f23720b.hashCode() + (this.f23719a.hashCode() * 31)) * 31)) * 31)) * 31)) * 31)) * 31)) * 31) + (this.f23726h ? 1231 : 1237)) * 31) + 1237) * 923521)) * 31)) * 31);
    }
}
