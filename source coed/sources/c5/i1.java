package c5;

import java.util.ArrayList;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public final class i1 extends a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f5062e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f5063f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int[] f5064g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int[] f5065h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final q1[] f5066i;
    public final Object[] j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final HashMap<Object, Integer> f5067k;

    public i1(ArrayList arrayList, g6.c0 c0Var) {
        super(c0Var);
        int size = arrayList.size();
        this.f5064g = new int[size];
        this.f5065h = new int[size];
        this.f5066i = new q1[size];
        this.j = new Object[size];
        this.f5067k = new HashMap<>();
        int size2 = arrayList.size();
        int iO = 0;
        int iH = 0;
        int i10 = 0;
        int i11 = 0;
        while (i11 < size2) {
            Object obj = arrayList.get(i11);
            i11++;
            z0 z0Var = (z0) obj;
            this.f5066i[i10] = z0Var.b();
            this.f5065h[i10] = iO;
            this.f5064g[i10] = iH;
            iO += this.f5066i[i10].o();
            iH += this.f5066i[i10].h();
            this.j[i10] = z0Var.a();
            this.f5067k.put(this.j[i10], Integer.valueOf(i10));
            i10++;
        }
        this.f5062e = iO;
        this.f5063f = iH;
    }

    @Override // c5.q1
    public final int h() {
        return this.f5063f;
    }

    @Override // c5.q1
    public final int o() {
        return this.f5062e;
    }
}
