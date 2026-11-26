package qe;

import java.lang.ref.Reference;
import java.lang.ref.SoftReference;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class c extends qe.a {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final a<byte[]> f31652b = new a<>();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final a<int[]> f31653c = new a<>();

    public static class a<T> extends LinkedHashMap<Integer, b<Reference<T>>> {
        public a() {
            super(64, 0.75f, true);
        }

        @Override // java.util.LinkedHashMap
        public final boolean removeEldestEntry(Map.Entry<Integer, b<Reference<T>>> entry) {
            return size() > 32;
        }
    }

    public static class b<T> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final T[] f31654a = (T[]) new Object[512];

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f31655b = 0;

        public final synchronized T a() {
            T t10;
            T[] tArr = this.f31654a;
            int i10 = this.f31655b;
            t10 = tArr[i10];
            tArr[i10] = null;
            this.f31655b = (i10 - 1) & 511;
            return t10;
        }

        public final synchronized void b(SoftReference softReference) {
            int i10 = (this.f31655b + 1) & 511;
            this.f31655b = i10;
            this.f31654a[i10] = softReference;
        }
    }

    /* JADX INFO: renamed from: qe.c$c, reason: collision with other inner class name */
    public static final class C0318c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final c f31656a = new c();
    }

    public static <T> T e(a<T> aVar, int i10) {
        b<Reference<T>> bVar;
        T t10;
        if (i10 < 32768) {
            return null;
        }
        synchronized (aVar) {
            bVar = aVar.get(Integer.valueOf(i10));
        }
        if (bVar == null) {
            return null;
        }
        do {
            Reference<T> referenceA = bVar.a();
            if (referenceA == null) {
                return null;
            }
            t10 = referenceA.get();
        } while (t10 == null);
        return t10;
    }

    public static <T> void f(a<T> aVar, T t10, int i10) {
        b<Reference<T>> bVar;
        if (i10 < 32768) {
            return;
        }
        synchronized (aVar) {
            try {
                bVar = aVar.get(Integer.valueOf(i10));
                if (bVar == null) {
                    bVar = new b<>();
                    aVar.put(Integer.valueOf(i10), bVar);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        bVar.b(new SoftReference(t10));
    }

    @Override // qe.a
    public final byte[] a(int i10) {
        byte[] bArr = (byte[]) e(this.f31652b, i10);
        return bArr == null ? new byte[i10] : bArr;
    }

    @Override // qe.a
    public final int[] b(int i10, boolean z10) {
        int[] iArr = (int[]) e(this.f31653c, i10);
        if (iArr == null) {
            return new int[i10];
        }
        if (z10) {
            Arrays.fill(iArr, 0);
        }
        return iArr;
    }

    @Override // qe.a
    public final void c(byte[] bArr) {
        f(this.f31652b, bArr, bArr.length);
    }

    @Override // qe.a
    public final void d(int[] iArr) {
        f(this.f31653c, iArr, iArr.length);
    }
}
