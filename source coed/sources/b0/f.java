package b0;

import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class f implements d {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final p f4360d;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f4362f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f4363g;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public p f4357a = null;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f4358b = false;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f4359c = false;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public a f4361e = a.f4368a;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f4364h = 1;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public g f4365i = null;
    public boolean j = false;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ArrayList f4366k = new ArrayList();

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ArrayList f4367l = new ArrayList();

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final a f4368a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final a f4369b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final a f4370c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final a f4371d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final a f4372e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public static final a f4373f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public static final a f4374g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public static final a f4375h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public static final /* synthetic */ a[] f4376i;

        static {
            a aVar = new a("UNKNOWN", 0);
            f4368a = aVar;
            a aVar2 = new a("HORIZONTAL_DIMENSION", 1);
            f4369b = aVar2;
            a aVar3 = new a("VERTICAL_DIMENSION", 2);
            f4370c = aVar3;
            a aVar4 = new a("LEFT", 3);
            f4371d = aVar4;
            a aVar5 = new a("RIGHT", 4);
            f4372e = aVar5;
            a aVar6 = new a("TOP", 5);
            f4373f = aVar6;
            a aVar7 = new a("BOTTOM", 6);
            f4374g = aVar7;
            a aVar8 = new a("BASELINE", 7);
            f4375h = aVar8;
            f4376i = new a[]{aVar, aVar2, aVar3, aVar4, aVar5, aVar6, aVar7, aVar8};
        }

        public a() {
            throw null;
        }

        public static a valueOf(String str) {
            return (a) Enum.valueOf(a.class, str);
        }

        public static a[] values() {
            return (a[]) f4376i.clone();
        }
    }

    public f(p pVar) {
        this.f4360d = pVar;
    }

    @Override // b0.d
    public final void a(d dVar) {
        ArrayList arrayList = this.f4367l;
        int size = arrayList.size();
        int i10 = 0;
        int i11 = 0;
        while (i11 < size) {
            Object obj = arrayList.get(i11);
            i11++;
            if (!((f) obj).j) {
                return;
            }
        }
        this.f4359c = true;
        p pVar = this.f4357a;
        if (pVar != null) {
            pVar.a(this);
        }
        if (this.f4358b) {
            this.f4360d.a(this);
            return;
        }
        int size2 = arrayList.size();
        f fVar = null;
        int i12 = 0;
        while (i12 < size2) {
            Object obj2 = arrayList.get(i12);
            i12++;
            f fVar2 = (f) obj2;
            if (!(fVar2 instanceof g)) {
                i10++;
                fVar = fVar2;
            }
        }
        if (fVar != null && i10 == 1 && fVar.j) {
            g gVar = this.f4365i;
            if (gVar != null) {
                if (!gVar.j) {
                    return;
                } else {
                    this.f4362f = this.f4364h * gVar.f4363g;
                }
            }
            d(fVar.f4363g + this.f4362f);
        }
        p pVar2 = this.f4357a;
        if (pVar2 != null) {
            pVar2.a(this);
        }
    }

    public final void b(p pVar) {
        this.f4366k.add(pVar);
        if (this.j) {
            pVar.a(pVar);
        }
    }

    public final void c() {
        this.f4367l.clear();
        this.f4366k.clear();
        this.j = false;
        this.f4363g = 0;
        this.f4359c = false;
        this.f4358b = false;
    }

    public void d(int i10) {
        if (this.j) {
            return;
        }
        this.j = true;
        this.f4363g = i10;
        ArrayList arrayList = this.f4366k;
        int size = arrayList.size();
        int i11 = 0;
        while (i11 < size) {
            Object obj = arrayList.get(i11);
            i11++;
            d dVar = (d) obj;
            dVar.a(dVar);
        }
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder();
        sb2.append(this.f4360d.f4391b.f65j0);
        sb2.append(":");
        sb2.append(this.f4361e);
        sb2.append("(");
        sb2.append(this.j ? Integer.valueOf(this.f4363g) : "unresolved");
        sb2.append(") <t=");
        sb2.append(this.f4367l.size());
        sb2.append(":d=");
        sb2.append(this.f4366k.size());
        sb2.append(">");
        return sb2.toString();
    }
}
