package com.google.android.material.carousel;

import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import u8.g;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final b f11563a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final List<b> f11564b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final List<b> f11565c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final float[] f11566d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final float[] f11567e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final float f11568f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final float f11569g;

    public c(b bVar, ArrayList arrayList, ArrayList arrayList2) {
        this.f11563a = bVar;
        this.f11564b = DesugarCollections.unmodifiableList(arrayList);
        this.f11565c = DesugarCollections.unmodifiableList(arrayList2);
        float f10 = ((b) a9.b.b(1, arrayList)).b().f11555a - bVar.b().f11555a;
        this.f11568f = f10;
        float f11 = bVar.d().f11555a - ((b) a9.b.b(1, arrayList2)).d().f11555a;
        this.f11569g = f11;
        this.f11566d = d(f10, arrayList, true);
        this.f11567e = d(f11, arrayList2, false);
    }

    public static float[] d(float f10, ArrayList arrayList, boolean z10) {
        int size = arrayList.size();
        float[] fArr = new float[size];
        int i10 = 1;
        while (i10 < size) {
            int i11 = i10 - 1;
            b bVar = (b) arrayList.get(i11);
            b bVar2 = (b) arrayList.get(i10);
            fArr[i10] = i10 == size + (-1) ? 1.0f : fArr[i11] + ((z10 ? bVar2.b().f11555a - bVar.b().f11555a : bVar.d().f11555a - bVar2.d().f11555a) / f10);
            i10++;
        }
        return fArr;
    }

    public static b e(b bVar, int i10, int i11, float f10, int i12, int i13, int i14) {
        ArrayList arrayList = new ArrayList(bVar.f11542c);
        arrayList.add(i11, (b.C0092b) arrayList.remove(i10));
        b.a aVar = new b.a(i14, bVar.f11540a);
        float f11 = f10;
        int i15 = 0;
        while (i15 < arrayList.size()) {
            b.C0092b c0092b = (b.C0092b) arrayList.get(i15);
            float f12 = c0092b.f11558d;
            aVar.b((f12 / 2.0f) + f11, c0092b.f11557c, f12, i15 >= i12 && i15 <= i13, c0092b.f11559e, c0092b.f11560f, 0.0f, 0.0f);
            f11 += c0092b.f11558d;
            i15++;
        }
        return aVar.d();
    }

    public static b f(b bVar, float f10, int i10, boolean z10, float f11) {
        int i11;
        List<b.C0092b> list = bVar.f11542c;
        ArrayList arrayList = new ArrayList(list);
        float f12 = bVar.f11540a;
        b.a aVar = new b.a(i10, f12);
        Iterator<b.C0092b> it = list.iterator();
        int i12 = 0;
        while (it.hasNext()) {
            if (it.next().f11559e) {
                i12++;
            }
        }
        float size = f10 / (list.size() - i12);
        float f13 = z10 ? f10 : 0.0f;
        int i13 = 0;
        while (i13 < arrayList.size()) {
            b.C0092b c0092b = (b.C0092b) arrayList.get(i13);
            if (c0092b.f11559e) {
                i11 = i13;
                aVar.b(c0092b.f11556b, c0092b.f11557c, c0092b.f11558d, false, true, c0092b.f11560f, 0.0f, 0.0f);
            } else {
                i11 = i13;
                boolean z11 = i11 >= bVar.f11543d && i11 <= bVar.f11544e;
                float f14 = c0092b.f11558d - size;
                float fA = g.a(f14, f12, f11);
                float f15 = (f14 / 2.0f) + f13;
                float fAbs = Math.abs(f15 - c0092b.f11556b);
                float f16 = c0092b.f11560f;
                float f17 = fAbs;
                if (!z10) {
                    fAbs = 0.0f;
                }
                if (z10) {
                    f17 = 0.0f;
                }
                aVar.b(f15, fA, f14, z11, false, f16, fAbs, f17);
                f13 += f14;
            }
            i13 = i11 + 1;
        }
        return aVar.d();
    }

    public final b a() {
        List<b> list = this.f11565c;
        return list.get(list.size() - 1);
    }

    public final b b(float f10, float f11, float f12) {
        float fB;
        List<b> list;
        float[] fArr;
        float[] fArr2;
        float f13 = this.f11568f;
        float f14 = f11 + f13;
        float f15 = this.f11569g;
        float f16 = f12 - f15;
        float f17 = c().a().f11561g;
        float f18 = a().a().f11562h;
        if (f13 == f17) {
            f14 += f17;
        }
        if (f15 == f18) {
            f16 -= f18;
        }
        if (f10 < f14) {
            fB = o8.a.b(1.0f, 0.0f, f11, f14, f10);
            list = this.f11564b;
            fArr = this.f11566d;
        } else {
            if (f10 <= f16) {
                return this.f11563a;
            }
            fB = o8.a.b(0.0f, 1.0f, f16, f12, f10);
            list = this.f11565c;
            fArr = this.f11567e;
        }
        int size = list.size();
        float f19 = fArr[0];
        int i10 = 1;
        while (true) {
            if (i10 >= size) {
                fArr2 = new float[]{0.0f, 0.0f, 0.0f};
                break;
            }
            float f20 = fArr[i10];
            if (fB <= f20) {
                fArr2 = new float[]{o8.a.b(0.0f, 1.0f, f19, f20, fB), i10 - 1, i10};
                break;
            }
            i10++;
            f19 = f20;
        }
        b bVar = list.get((int) fArr2[1]);
        b bVar2 = list.get((int) fArr2[2]);
        float f21 = fArr2[0];
        float f22 = bVar.f11540a;
        List<b.C0092b> list2 = bVar.f11542c;
        if (f22 != bVar2.f11540a) {
            throw new IllegalArgumentException("Keylines being linearly interpolated must have the same item size.");
        }
        List<b.C0092b> list3 = bVar2.f11542c;
        if (list2.size() != list3.size()) {
            throw new IllegalArgumentException("Keylines being linearly interpolated must have the same number of keylines.");
        }
        ArrayList arrayList = new ArrayList();
        for (int i11 = 0; i11 < list2.size(); i11++) {
            b.C0092b c0092b = list2.get(i11);
            b.C0092b c0092b2 = list3.get(i11);
            arrayList.add(new b.C0092b(o8.a.a(c0092b.f11555a, c0092b2.f11555a, f21), o8.a.a(c0092b.f11556b, c0092b2.f11556b, f21), o8.a.a(c0092b.f11557c, c0092b2.f11557c, f21), o8.a.a(c0092b.f11558d, c0092b2.f11558d, f21), false, 0.0f, 0.0f, 0.0f));
        }
        return new b(bVar.f11540a, arrayList, o8.a.c(bVar.f11543d, f21, bVar2.f11543d), o8.a.c(bVar.f11544e, f21, bVar2.f11544e), bVar.f11545f);
    }

    public final b c() {
        List<b> list = this.f11564b;
        return list.get(list.size() - 1);
    }
}
