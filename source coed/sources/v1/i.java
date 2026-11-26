package v1;

import java.io.Closeable;
import java.util.Iterator;
import java.util.Map;
import java.util.TreeMap;

/* JADX INFO: loaded from: classes.dex */
public final class i implements z1.c, Closeable {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final TreeMap<Integer, i> f34949i = new TreeMap<>();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public volatile String f34950a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long[] f34951b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final double[] f34952c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String[] f34953d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final byte[][] f34954e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int[] f34955f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f34956g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f34957h;

    public i(int i10) {
        this.f34956g = i10;
        int i11 = i10 + 1;
        this.f34955f = new int[i11];
        this.f34951b = new long[i11];
        this.f34952c = new double[i11];
        this.f34953d = new String[i11];
        this.f34954e = new byte[i11][];
    }

    public static i d(int i10, String str) {
        TreeMap<Integer, i> treeMap = f34949i;
        synchronized (treeMap) {
            try {
                Map.Entry<Integer, i> entryCeilingEntry = treeMap.ceilingEntry(Integer.valueOf(i10));
                if (entryCeilingEntry == null) {
                    i iVar = new i(i10);
                    iVar.f34950a = str;
                    iVar.f34957h = i10;
                    return iVar;
                }
                treeMap.remove(entryCeilingEntry.getKey());
                i value = entryCeilingEntry.getValue();
                value.f34950a = str;
                value.f34957h = i10;
                return value;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // z1.c
    public final String a() {
        return this.f34950a;
    }

    @Override // z1.c
    public final void b(a2.d dVar) {
        for (int i10 = 1; i10 <= this.f34957h; i10++) {
            int i11 = this.f34955f[i10];
            if (i11 == 1) {
                dVar.d(i10);
            } else if (i11 == 2) {
                dVar.b(i10, this.f34951b[i10]);
            } else if (i11 == 3) {
                dVar.f276a.bindDouble(i10, this.f34952c[i10]);
            } else if (i11 == 4) {
                dVar.h(i10, this.f34953d[i10]);
            } else if (i11 == 5) {
                dVar.a(i10, this.f34954e[i10]);
            }
        }
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() {
    }

    public final void h(int i10, long j) {
        this.f34955f[i10] = 2;
        this.f34951b[i10] = j;
    }

    public final void i(int i10) {
        this.f34955f[i10] = 1;
    }

    public final void k(int i10, String str) {
        this.f34955f[i10] = 4;
        this.f34953d[i10] = str;
    }

    public final void l() {
        TreeMap<Integer, i> treeMap = f34949i;
        synchronized (treeMap) {
            treeMap.put(Integer.valueOf(this.f34956g), this);
            if (treeMap.size() > 15) {
                int size = treeMap.size() - 10;
                Iterator<Integer> it = treeMap.descendingKeySet().iterator();
                while (true) {
                    int i10 = size - 1;
                    if (size <= 0) {
                        break;
                    }
                    it.next();
                    it.remove();
                    size = i10;
                }
            }
        }
    }
}
