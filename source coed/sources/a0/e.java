package a0;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f28b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f29c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final h f30d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final a f31e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public e f32f;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public y.f f35i;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public HashSet<e> f27a = null;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f33g = 0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f34h = Integer.MIN_VALUE;

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final a f36a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final a f37b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final a f38c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final a f39d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final a f40e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public static final a f41f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public static final a f42g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public static final a f43h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public static final /* synthetic */ a[] f44i;

        /* JADX INFO: Fake field, exist only in values array */
        a EF0;

        static {
            a aVar = new a("NONE", 0);
            a aVar2 = new a("LEFT", 1);
            f36a = aVar2;
            a aVar3 = new a("TOP", 2);
            f37b = aVar3;
            a aVar4 = new a("RIGHT", 3);
            f38c = aVar4;
            a aVar5 = new a("BOTTOM", 4);
            f39d = aVar5;
            a aVar6 = new a("BASELINE", 5);
            f40e = aVar6;
            a aVar7 = new a("CENTER", 6);
            f41f = aVar7;
            a aVar8 = new a("CENTER_X", 7);
            f42g = aVar8;
            a aVar9 = new a("CENTER_Y", 8);
            f43h = aVar9;
            f44i = new a[]{aVar, aVar2, aVar3, aVar4, aVar5, aVar6, aVar7, aVar8, aVar9};
        }

        public a() {
            throw null;
        }

        public static a valueOf(String str) {
            return (a) Enum.valueOf(a.class, str);
        }

        public static a[] values() {
            return (a[]) f44i.clone();
        }
    }

    public e(h hVar, a aVar) {
        this.f30d = hVar;
        this.f31e = aVar;
    }

    public final void a(e eVar, int i10) {
        b(eVar, i10, Integer.MIN_VALUE, false);
    }

    public final boolean b(e eVar, int i10, int i11, boolean z10) {
        if (eVar == null) {
            j();
            return true;
        }
        if (!z10 && !i(eVar)) {
            return false;
        }
        this.f32f = eVar;
        if (eVar.f27a == null) {
            eVar.f27a = new HashSet<>();
        }
        HashSet<e> hashSet = this.f32f.f27a;
        if (hashSet != null) {
            hashSet.add(this);
        }
        this.f33g = i10;
        this.f34h = i11;
        return true;
    }

    public final void c(int i10, b0.o oVar, ArrayList arrayList) {
        HashSet<e> hashSet = this.f27a;
        if (hashSet != null) {
            Iterator<e> it = hashSet.iterator();
            while (it.hasNext()) {
                b0.i.a(it.next().f30d, i10, arrayList, oVar);
            }
        }
    }

    public final int d() {
        if (this.f29c) {
            return this.f28b;
        }
        return 0;
    }

    public final int e() {
        e eVar;
        if (this.f30d.f64i0 == 8) {
            return 0;
        }
        int i10 = this.f34h;
        return (i10 == Integer.MIN_VALUE || (eVar = this.f32f) == null || eVar.f30d.f64i0 != 8) ? this.f33g : i10;
    }

    public final e f() {
        a aVar = this.f31e;
        int iOrdinal = aVar.ordinal();
        h hVar = this.f30d;
        switch (iOrdinal) {
            case 0:
            case 5:
            case 6:
            case 7:
            case 8:
                return null;
            case 1:
                return hVar.L;
            case 2:
                return hVar.M;
            case 3:
                return hVar.J;
            case 4:
                return hVar.K;
            default:
                throw new AssertionError(aVar.name());
        }
    }

    public final boolean g() {
        HashSet<e> hashSet = this.f27a;
        if (hashSet == null) {
            return false;
        }
        Iterator<e> it = hashSet.iterator();
        while (it.hasNext()) {
            if (it.next().f().h()) {
                return true;
            }
        }
        return false;
    }

    public final boolean h() {
        return this.f32f != null;
    }

    public final boolean i(e eVar) {
        if (eVar == null) {
            return false;
        }
        h hVar = eVar.f30d;
        a aVar = eVar.f31e;
        a aVar2 = a.f40e;
        a aVar3 = this.f31e;
        if (aVar == aVar3) {
            return aVar3 != aVar2 || (hVar.E && this.f30d.E);
        }
        int iOrdinal = aVar3.ordinal();
        a aVar4 = a.f38c;
        a aVar5 = a.f36a;
        a aVar6 = a.f43h;
        a aVar7 = a.f42g;
        switch (iOrdinal) {
            case 0:
            case 7:
            case 8:
                return false;
            case 1:
            case 3:
                boolean z10 = aVar == aVar5 || aVar == aVar4;
                if (hVar instanceof k) {
                    return z10 || aVar == aVar7;
                }
                return z10;
            case 2:
            case 4:
                boolean z11 = aVar == a.f37b || aVar == a.f39d;
                if (hVar instanceof k) {
                    return z11 || aVar == aVar6;
                }
                return z11;
            case 5:
                return (aVar == aVar5 || aVar == aVar4) ? false : true;
            case 6:
                return (aVar == aVar2 || aVar == aVar7 || aVar == aVar6) ? false : true;
            default:
                throw new AssertionError(aVar3.name());
        }
    }

    public final void j() {
        HashSet<e> hashSet;
        e eVar = this.f32f;
        if (eVar != null && (hashSet = eVar.f27a) != null) {
            hashSet.remove(this);
            if (this.f32f.f27a.size() == 0) {
                this.f32f.f27a = null;
            }
        }
        this.f27a = null;
        this.f32f = null;
        this.f33g = 0;
        this.f34h = Integer.MIN_VALUE;
        this.f29c = false;
        this.f28b = 0;
    }

    public final void k() {
        y.f fVar = this.f35i;
        if (fVar == null) {
            this.f35i = new y.f(y.f.a.f36975a);
        } else {
            fVar.c();
        }
    }

    public final void l(int i10) {
        this.f28b = i10;
        this.f29c = true;
    }

    public final String toString() {
        return this.f30d.f65j0 + ":" + this.f31e.toString();
    }
}
