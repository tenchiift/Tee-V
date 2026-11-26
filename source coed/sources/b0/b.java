package b0;

import androidx.constraintlayout.widget.ConstraintLayout;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList<a0.h> f4335a = new ArrayList<>();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final a f4336b = new a();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final a0.i f4337c;

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public a0.h.a f4338a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public a0.h.a f4339b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f4340c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f4341d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f4342e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f4343f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f4344g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public boolean f4345h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public boolean f4346i;
        public int j;
    }

    /* JADX INFO: renamed from: b0.b$b, reason: collision with other inner class name */
    public interface InterfaceC0047b {
    }

    public b(a0.i iVar) {
        this.f4337c = iVar;
    }

    public final boolean a(int i10, a0.h hVar, InterfaceC0047b interfaceC0047b) {
        a0.h.a[] aVarArr = hVar.U;
        int[] iArr = hVar.f81t;
        a0.h.a aVar = aVarArr[0];
        a aVar2 = this.f4336b;
        aVar2.f4338a = aVar;
        aVar2.f4339b = aVarArr[1];
        aVar2.f4340c = hVar.q();
        aVar2.f4341d = hVar.k();
        aVar2.f4346i = false;
        aVar2.j = i10;
        a0.h.a aVar3 = aVar2.f4338a;
        a0.h.a aVar4 = a0.h.a.f89c;
        boolean z10 = aVar3 == aVar4;
        boolean z11 = aVar2.f4339b == aVar4;
        boolean z12 = z10 && hVar.Y > 0.0f;
        boolean z13 = z11 && hVar.Y > 0.0f;
        a0.h.a aVar5 = a0.h.a.f87a;
        if (z12 && iArr[0] == 4) {
            aVar2.f4338a = aVar5;
        }
        if (z13 && iArr[1] == 4) {
            aVar2.f4339b = aVar5;
        }
        ((ConstraintLayout.b) interfaceC0047b).b(hVar, aVar2);
        hVar.O(aVar2.f4342e);
        hVar.L(aVar2.f4343f);
        hVar.E = aVar2.f4345h;
        hVar.I(aVar2.f4344g);
        aVar2.j = 0;
        return aVar2.f4346i;
    }

    public final void b(a0.i iVar, int i10, int i11, int i12) {
        iVar.getClass();
        int i13 = iVar.f54d0;
        int i14 = iVar.f56e0;
        iVar.f54d0 = 0;
        iVar.f56e0 = 0;
        iVar.O(i11);
        iVar.L(i12);
        if (i13 < 0) {
            iVar.f54d0 = 0;
        } else {
            iVar.f54d0 = i13;
        }
        if (i14 < 0) {
            iVar.f56e0 = 0;
        } else {
            iVar.f56e0 = i14;
        }
        a0.i iVar2 = this.f4337c;
        iVar2.f94u0 = i10;
        iVar2.R();
    }

    public final void c(a0.i iVar) {
        ArrayList<a0.h> arrayList = this.f4335a;
        arrayList.clear();
        int size = iVar.f136r0.size();
        for (int i10 = 0; i10 < size; i10++) {
            a0.h hVar = iVar.f136r0.get(i10);
            a0.h.a[] aVarArr = hVar.U;
            a0.h.a aVar = aVarArr[0];
            a0.h.a aVar2 = a0.h.a.f89c;
            if (aVar == aVar2 || aVarArr[1] == aVar2) {
                arrayList.add(hVar);
            }
        }
        iVar.f93t0.f4350b = true;
    }
}
