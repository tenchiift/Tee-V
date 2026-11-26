package com.google.android.material.carousel;

import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final float f11540a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f11541b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final List<C0092b> f11542c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f11543d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f11544e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f11545f;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final float f11546a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f11547b;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public C0092b f11549d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public C0092b f11550e;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final ArrayList f11548c = new ArrayList();

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f11551f = -1;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f11552g = -1;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public float f11553h = 0.0f;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public int f11554i = -1;

        public a(int i10, float f10) {
            this.f11546a = f10;
            this.f11547b = i10;
        }

        public final void a(float f10, float f11, float f12, boolean z10, boolean z11) {
            float f13;
            float fAbs;
            float f14 = f12 / 2.0f;
            float f15 = f10 - f14;
            float f16 = f14 + f10;
            float f17 = this.f11547b;
            if (f16 <= f17) {
                if (f15 < 0.0f) {
                    fAbs = Math.abs(f15 - Math.min(f15 + f12, 0.0f));
                } else {
                    f13 = 0.0f;
                }
                b(f10, f11, f12, z10, z11, f13, 0.0f, 0.0f);
            }
            fAbs = Math.abs(f16 - Math.max(f16 - f12, f17));
            f13 = fAbs;
            b(f10, f11, f12, z10, z11, f13, 0.0f, 0.0f);
        }

        public final void b(float f10, float f11, float f12, boolean z10, boolean z11, float f13, float f14, float f15) {
            if (f12 <= 0.0f) {
                return;
            }
            ArrayList arrayList = this.f11548c;
            if (z11) {
                if (z10) {
                    throw new IllegalArgumentException("Anchor keylines cannot be focal.");
                }
                int i10 = this.f11554i;
                if (i10 != -1 && i10 != 0) {
                    throw new IllegalArgumentException("Anchor keylines must be either the first or last keyline.");
                }
                this.f11554i = arrayList.size();
            }
            C0092b c0092b = new C0092b(Float.MIN_VALUE, f10, f11, f12, z11, f13, f14, f15);
            if (z10) {
                if (this.f11549d == null) {
                    this.f11549d = c0092b;
                    this.f11551f = arrayList.size();
                }
                if (this.f11552g != -1 && arrayList.size() - this.f11552g > 1) {
                    throw new IllegalArgumentException("Keylines marked as focal must be placed next to each other. There cannot be non-focal keylines between focal keylines.");
                }
                if (f12 != this.f11549d.f11558d) {
                    throw new IllegalArgumentException("Keylines that are marked as focal must all have the same masked item size.");
                }
                this.f11550e = c0092b;
                this.f11552g = arrayList.size();
            } else {
                if (this.f11549d == null && f12 < this.f11553h) {
                    throw new IllegalArgumentException("Keylines before the first focal keyline must be ordered by incrementing masked item size.");
                }
                if (this.f11550e != null && f12 > this.f11553h) {
                    throw new IllegalArgumentException("Keylines after the last focal keyline must be ordered by decreasing masked item size.");
                }
            }
            this.f11553h = f12;
            arrayList.add(c0092b);
        }

        public final void c(float f10, float f11, float f12, int i10, boolean z10) {
            if (i10 <= 0 || f12 <= 0.0f) {
                return;
            }
            for (int i11 = 0; i11 < i10; i11++) {
                a((i11 * f12) + f10, f11, f12, z10, false);
            }
        }

        public final b d() {
            if (this.f11549d == null) {
                throw new IllegalStateException("There must be a keyline marked as focal.");
            }
            ArrayList arrayList = new ArrayList();
            int i10 = 0;
            while (true) {
                ArrayList arrayList2 = this.f11548c;
                if (i10 >= arrayList2.size()) {
                    return new b(this.f11546a, arrayList, this.f11551f, this.f11552g, this.f11547b);
                }
                C0092b c0092b = (C0092b) arrayList2.get(i10);
                float f10 = this.f11549d.f11556b;
                float f11 = this.f11551f;
                float f12 = this.f11546a;
                arrayList.add(new C0092b((i10 * f12) + (f10 - (f11 * f12)), c0092b.f11556b, c0092b.f11557c, c0092b.f11558d, c0092b.f11559e, c0092b.f11560f, c0092b.f11561g, c0092b.f11562h));
                i10++;
            }
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.carousel.b$b, reason: collision with other inner class name */
    public static final class C0092b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final float f11555a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final float f11556b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final float f11557c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final float f11558d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final boolean f11559e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final float f11560f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final float f11561g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final float f11562h;

        public C0092b(float f10, float f11, float f12, float f13, boolean z10, float f14, float f15, float f16) {
            this.f11555a = f10;
            this.f11556b = f11;
            this.f11557c = f12;
            this.f11558d = f13;
            this.f11559e = z10;
            this.f11560f = f14;
            this.f11561g = f15;
            this.f11562h = f16;
        }
    }

    public b(float f10, ArrayList arrayList, int i10, int i11, int i12) {
        this.f11540a = f10;
        this.f11542c = DesugarCollections.unmodifiableList(arrayList);
        this.f11543d = i10;
        this.f11544e = i11;
        while (i10 <= i11) {
            if (((C0092b) arrayList.get(i10)).f11560f == 0.0f) {
                this.f11541b++;
            }
            i10++;
        }
        this.f11545f = i12;
    }

    public final C0092b a() {
        return this.f11542c.get(this.f11543d);
    }

    public final C0092b b() {
        return this.f11542c.get(0);
    }

    public final C0092b c() {
        return this.f11542c.get(this.f11544e);
    }

    public final C0092b d() {
        List<C0092b> list = this.f11542c;
        return list.get(list.size() - 1);
    }
}
