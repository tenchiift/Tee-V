package wb;

import ah.p5;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import androidx.mediarouter.media.b0;
import com.applovin.impl.adview.u;
import j$.util.concurrent.ConcurrentHashMap;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.nio.MappedByteBuffer;
import java.nio.channels.FileChannel;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes3.dex */
public final class m implements SharedPreferences, SharedPreferences.Editor {
    public static final int B;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f36198a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f36199b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final HashMap f36200c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final xb.a f36201d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f36202e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public long f36203f;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public l f36206i;
    public int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f36207k;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f36211o;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public FileChannel f36215s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public FileChannel f36216t;
    public MappedByteBuffer u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public MappedByteBuffer f36217v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public int f36218w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f36219x;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public static final byte[] f36197z = new byte[0];
    public static final int[] A = {0, 1, 4, 4, 8, 8};

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final HashMap<String, b> f36204g = new HashMap<>();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public volatile boolean f36205h = false;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ArrayList f36208l = new ArrayList();

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f36209m = false;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final p f36210n = new p();

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final ArrayList<q> f36212p = new ArrayList<>();

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final ArrayList<SharedPreferences.OnSharedPreferenceChangeListener> f36213q = new ArrayList<>();

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final Handler f36214r = new Handler(Looper.getMainLooper());

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public boolean f36220y = true;

    public static final class a {

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final ConcurrentHashMap f36221d = new ConcurrentHashMap();

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f36222a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f36223b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public cg.k.b f36224c;

        public a(String str) {
            if (str == null || str.isEmpty()) {
                throw new IllegalArgumentException("path is empty");
            }
            this.f36222a = str.endsWith("/") ? str : str.concat("/");
            this.f36223b = "prf2";
        }
    }

    static {
        int iIntValue;
        try {
            Class<?> cls = Class.forName("sun.misc.Unsafe");
            Field declaredField = cls.getDeclaredField("theUnsafe");
            declaredField.setAccessible(true);
            Method declaredMethod = cls.getDeclaredMethod("pageSize", null);
            declaredMethod.setAccessible(true);
            iIntValue = ((Integer) declaredMethod.invoke(declaredField.get(null), null)).intValue();
        } catch (Throwable unused) {
            iIntValue = 16384;
        }
        B = iIntValue;
    }

    public m(String str, String str2, xb.b[] bVarArr, xb.a aVar, int i10) {
        this.f36198a = str;
        this.f36199b = str2;
        this.f36201d = aVar;
        this.f36219x = i10;
        HashMap map = new HashMap();
        if (bVarArr != null) {
            for (xb.b bVar : bVarArr) {
                bVar.getClass();
                if (map.containsKey("StringSet")) {
                    d7.j.g(this, "duplicate encoder tag:StringSet");
                } else {
                    map.put("StringSet", bVar);
                }
            }
        }
        map.put("StringSet", r.f36230a);
        this.f36200c = map;
        synchronized (this.f36204g) {
            n.a().execute(new b0(this, 6));
            if (!this.f36205h) {
                try {
                    this.f36204g.wait();
                } catch (InterruptedException unused) {
                }
            }
        }
    }

    public static void b(String str) {
        if (str == null || str.isEmpty()) {
            throw new IllegalArgumentException("key is empty");
        }
    }

    public final void a(String str, Object obj, byte[] bArr, j jVar, byte b10) {
        b aVar;
        if (jVar == null) {
            int iQ = q(str, bArr, b10);
            if (iQ > 0) {
                int length = bArr.length;
                if (b10 == 6) {
                    aVar = new i(this.j, iQ, (String) obj, length, false);
                } else {
                    aVar = b10 == 7 ? new wb.a(this.j, iQ, obj, length, false) : new h(this.j, iQ, obj, length, false);
                }
                this.f36204g.put(str, aVar);
                n();
                return;
            }
            return;
        }
        if (jVar.f36193e || jVar.f36192d != bArr.length) {
            int iQ2 = q(str, bArr, jVar.a());
            if (iQ2 > 0) {
                String str2 = jVar.f36193e ? (String) jVar.f36190b : null;
                k(jVar.a(), jVar.f36191c, jVar.f36183a + jVar.f36192d);
                jVar.f36191c = this.j;
                jVar.f36183a = iQ2;
                jVar.f36193e = false;
                jVar.f36190b = obj;
                jVar.f36192d = bArr.length;
                n();
                if (this.f36211o >= 8192 || this.f36212p.size() >= 100) {
                    androidx.appcompat.widget.i.m(this, 0);
                }
                if (str2 != null) {
                    if (this.f36219x == 0) {
                        n.a().execute(new cb.e(4, this, str2));
                        return;
                    } else {
                        this.f36208l.add(str2);
                        return;
                    }
                }
                return;
            }
            return;
        }
        int i10 = jVar.f36183a;
        int length2 = bArr.length;
        this.f36203f ^= this.f36206i.b(i10, length2);
        l lVar = this.f36206i;
        lVar.f36196c = i10;
        lVar.k(bArr);
        long jB = this.f36203f ^ this.f36206i.b(i10, length2);
        this.f36203f = jB;
        if (this.f36219x == 0) {
            this.u.putInt(0, -1);
            this.u.putLong(4, this.f36203f);
            this.u.position(i10);
            this.u.put(bArr);
            MappedByteBuffer mappedByteBuffer = this.u;
            int i11 = this.f36202e - 12;
            if (this.f36201d != null) {
                i11 |= 1073741824;
            }
            mappedByteBuffer.putInt(0, i11);
            this.f36217v.putLong(4, this.f36203f);
            this.f36217v.position(i10);
            this.f36217v.put(bArr);
        } else {
            this.f36206i.n(4, jB);
        }
        jVar.f36190b = obj;
    }

    @Override // android.content.SharedPreferences.Editor
    public final synchronized void apply() {
        this.f36220y = true;
        c();
    }

    public final boolean c() {
        int i10 = this.f36219x;
        if (i10 == 1) {
            this.f36210n.execute(new p5(this, 12));
            return true;
        }
        if (i10 == 2) {
            return o.t(this);
        }
        return true;
    }

    @Override // android.content.SharedPreferences.Editor
    public final synchronized SharedPreferences.Editor clear() {
        try {
            o.a(this);
            if (this.f36219x != 0) {
                o.c(this);
            }
            f(null);
        } catch (Throwable th2) {
            throw th2;
        }
        return this;
    }

    @Override // android.content.SharedPreferences.Editor
    public final synchronized boolean commit() {
        this.f36220y = true;
        return c();
    }

    @Override // android.content.SharedPreferences
    public final synchronized boolean contains(String str) {
        return this.f36204g.containsKey(str);
    }

    public final synchronized <T> T d(String str) {
        b bVar = this.f36204g.get(str);
        if (bVar != null && bVar.a() == 8) {
            h hVar = (h) bVar;
            if (!hVar.f36193e) {
                return (T) hVar.f36190b;
            }
            T t10 = (T) o.f(this, hVar, this.f36201d);
            if (t10 == null) {
                remove(str);
                return null;
            }
            hVar.f36190b = t10;
            hVar.f36193e = false;
            return t10;
        }
        return null;
    }

    public final void e(String str) {
        if (this.f36219x != 0 && this.f36220y) {
            c();
        }
        f(str);
    }

    @Override // android.content.SharedPreferences
    public final SharedPreferences.Editor edit() {
        return this;
    }

    public final synchronized void f(String str) {
        if (this.f36213q.isEmpty()) {
            return;
        }
        ArrayList<SharedPreferences.OnSharedPreferenceChangeListener> arrayList = this.f36213q;
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            SharedPreferences.OnSharedPreferenceChangeListener onSharedPreferenceChangeListener = arrayList.get(i10);
            i10++;
            this.f36214r.post(new u(this, onSharedPreferenceChangeListener, str));
        }
    }

    public final void g(byte b10, int i10, int i11) {
        if (i10 > 255) {
            throw new IllegalArgumentException("key's length must less than 256");
        }
        int i12 = i10 + 2 + i11;
        this.f36207k = i12;
        int length = this.f36206i.f36195b.length;
        int i13 = this.f36202e + i12;
        if (i13 >= length) {
            int i14 = this.f36211o;
            if (i14 <= i12 || i14 <= 8192) {
                int iE = o.e(length, i13);
                byte[] bArr = new byte[iE];
                System.arraycopy(this.f36206i.f36195b, 0, bArr, 0, this.f36202e);
                this.f36206i.f36195b = bArr;
                if (this.f36219x == 0) {
                    MappedByteBuffer mappedByteBufferL = o.l(this.f36215s, iE);
                    MappedByteBuffer mappedByteBufferL2 = o.l(this.f36216t, iE);
                    if (mappedByteBufferL == null || mappedByteBufferL2 == null) {
                        Log.e("FastKV", this.f36199b, new Exception("map failed"));
                        int i15 = this.f36202e - 12;
                        if (this.f36201d != null) {
                            i15 |= 1073741824;
                        }
                        this.f36206i.m(0, i15);
                        this.f36206i.n(4, this.f36203f);
                        o.q(this);
                    } else {
                        this.u = mappedByteBufferL;
                        this.f36217v = mappedByteBufferL2;
                    }
                }
            } else {
                androidx.appcompat.widget.i.m(this, i12);
            }
        }
        int i16 = this.f36202e;
        this.j = i16;
        this.f36202e = this.f36207k + i16;
        l lVar = this.f36206i;
        lVar.f36196c = i16;
        lVar.j(b10);
    }

    @Override // android.content.SharedPreferences
    public final synchronized Map<String, Object> getAll() {
        Object objValueOf;
        int size = this.f36204g.size();
        if (size == 0) {
            return new HashMap();
        }
        HashMap map = new HashMap(((size * 4) / 3) + 1);
        for (Map.Entry<String, b> entry : this.f36204g.entrySet()) {
            String key = entry.getKey();
            b value = entry.getValue();
            switch (value.a()) {
                case 1:
                    objValueOf = Boolean.valueOf(((c) value).f36184b);
                    break;
                case 2:
                    objValueOf = Integer.valueOf(((f) value).f36187b);
                    break;
                case 3:
                    objValueOf = Float.valueOf(((e) value).f36186b);
                    break;
                case 4:
                    objValueOf = Long.valueOf(((g) value).f36188b);
                    break;
                case 5:
                    objValueOf = Double.valueOf(((d) value).f36185b);
                    break;
                case 6:
                    i iVar = (i) value;
                    objValueOf = iVar.f36193e ? o.g(this, iVar, this.f36201d) : iVar.f36190b;
                    break;
                case 7:
                    wb.a aVar = (wb.a) value;
                    objValueOf = aVar.f36193e ? o.d(this, aVar, this.f36201d) : aVar.f36190b;
                    break;
                case 8:
                    h hVar = (h) value;
                    objValueOf = hVar.f36193e ? o.f(this, hVar, this.f36201d) : ((h) value).f36190b;
                    break;
                default:
                    objValueOf = null;
                    break;
            }
            if (objValueOf != null) {
                map.put(key, objValueOf);
            }
        }
        return map;
    }

    @Override // android.content.SharedPreferences
    public final synchronized boolean getBoolean(String str, boolean z10) {
        b bVar = this.f36204g.get(str);
        if (bVar != null) {
            z10 = bVar.b();
        }
        return z10;
    }

    @Override // android.content.SharedPreferences
    public final synchronized float getFloat(String str, float f10) {
        b bVar = this.f36204g.get(str);
        if (bVar != null) {
            f10 = bVar.c();
        }
        return f10;
    }

    @Override // android.content.SharedPreferences
    public final synchronized int getInt(String str, int i10) {
        b bVar = this.f36204g.get(str);
        if (bVar != null) {
            i10 = bVar.d();
        }
        return i10;
    }

    @Override // android.content.SharedPreferences
    public final synchronized long getLong(String str, long j) {
        b bVar = this.f36204g.get(str);
        if (bVar != null) {
            j = bVar.e();
        }
        return j;
    }

    @Override // android.content.SharedPreferences
    public final synchronized String getString(String str, String str2) {
        b bVar = this.f36204g.get(str);
        if (bVar == null) {
            return str2;
        }
        if (bVar.a() == 6) {
            i iVar = (i) bVar;
            if (iVar.f36193e) {
                String strG = o.g(this, iVar, this.f36201d);
                if (strG != null && !strG.isEmpty()) {
                    iVar.f36190b = strG;
                    iVar.f36193e = false;
                    return strG;
                }
                remove(str);
                return str2;
            }
        }
        return bVar.f();
    }

    @Override // android.content.SharedPreferences
    public final Set<String> getStringSet(String str, Set<String> set) {
        Set<String> set2;
        synchronized (this) {
            set2 = (Set) d(str);
        }
        return set2 != null ? set2 : set;
    }

    public final synchronized void h(String str, byte[] bArr) {
        Throwable th2;
        try {
            try {
                b(str);
                try {
                    if (bArr == null) {
                        remove(str);
                    } else {
                        b bVar = this.f36204g.get(str);
                        if (bVar != null && bVar.a() != 7) {
                            remove(str);
                            bVar = null;
                        }
                        wb.a aVar = (wb.a) bVar;
                        xb.a aVar2 = this.f36201d;
                        a(str, bArr, aVar2 != null ? aVar2.a(bArr) : bArr, aVar, (byte) 7);
                        e(str);
                    }
                } catch (Throwable th3) {
                    th2 = th3;
                    throw th2;
                }
            } catch (Throwable th4) {
                th = th4;
                th2 = th;
                throw th2;
            }
        } catch (Throwable th5) {
            th = th5;
        }
    }

    public final synchronized void i(String str, double d10) {
        Throwable th2;
        try {
            try {
                b(str);
                b bVar = this.f36204g.get(str);
                if (bVar != null) {
                    try {
                        if (bVar.a() != 5) {
                            remove(str);
                            bVar = null;
                        }
                    } catch (Throwable th3) {
                        th2 = th3;
                        throw th2;
                    }
                }
                d dVar = (d) bVar;
                if (dVar != null) {
                    if (dVar.f36185b != d10) {
                        long jDoubleToRawLongBits = Double.doubleToRawLongBits(d10);
                        xb.a aVar = this.f36201d;
                        if (aVar != null) {
                            aVar.c(jDoubleToRawLongBits);
                        }
                        long jE = jDoubleToRawLongBits ^ this.f36206i.e(dVar.f36183a);
                        dVar.f36185b = d10;
                        p(dVar.f36183a, jDoubleToRawLongBits, jE);
                        e(str);
                    }
                }
                r((byte) 5, A[5], str);
                l lVar = this.f36206i;
                int i10 = lVar.f36196c;
                long jDoubleToRawLongBits2 = Double.doubleToRawLongBits(d10);
                xb.a aVar2 = this.f36201d;
                if (aVar2 != null) {
                    aVar2.c(jDoubleToRawLongBits2);
                }
                lVar.n(lVar.f36196c, jDoubleToRawLongBits2);
                lVar.f36196c += 8;
                n();
                this.f36204g.put(str, new d(i10, d10));
                e(str);
            } catch (Throwable th4) {
                th = th4;
                th2 = th;
                throw th2;
            }
        } catch (Throwable th5) {
            th = th5;
            th2 = th;
            throw th2;
        }
    }

    public final synchronized <T> void j(String str, T t10, xb.b<T> bVar) {
        Throwable th2;
        byte[] bArrB;
        try {
            try {
                b(str);
                if (bVar == null) {
                    throw new IllegalArgumentException("Encoder is null");
                }
                if (!this.f36200c.containsKey("StringSet")) {
                    throw new IllegalArgumentException("Encoder hasn't been registered");
                }
                try {
                    if (t10 == null) {
                        remove(str);
                        return;
                    }
                    b bVar2 = null;
                    try {
                        bArrB = bVar.b(t10);
                    } catch (Exception e10) {
                        Log.e("FastKV", this.f36199b, e10);
                        bArrB = null;
                    }
                    if (bArrB == null) {
                        remove(str);
                        return;
                    }
                    b bVar3 = this.f36204g.get(str);
                    if (bVar3 == null || bVar3.a() == 8) {
                        bVar2 = bVar3;
                    } else {
                        remove(str);
                    }
                    h hVar = (h) bVar2;
                    int i10 = l.i("StringSet");
                    l lVar = new l(i10 + 1 + bArrB.length);
                    lVar.j((byte) i10);
                    lVar.o("StringSet");
                    lVar.k(bArrB);
                    byte[] bArrA = lVar.f36195b;
                    xb.a aVar = this.f36201d;
                    if (aVar != null) {
                        bArrA = aVar.a(bArrA);
                    }
                    byte[] bArr = bArrA;
                    if (bArr == null) {
                        return;
                    }
                    a(str, t10, bArr, hVar, (byte) 8);
                    e(str);
                    return;
                } catch (Throwable th3) {
                    th2 = th3;
                }
            } catch (Throwable th4) {
                th = th4;
                th2 = th;
            }
        } catch (Throwable th5) {
            th = th5;
            th2 = th;
        }
        throw th2;
    }

    public final void k(byte b10, int i10, int i11) {
        this.f36211o = (i11 - i10) + this.f36211o;
        q qVar = new q();
        qVar.f36228a = i10;
        qVar.f36229b = i11;
        this.f36212p.add(qVar);
        byte b11 = (byte) (b10 | (-128));
        byte[] bArr = this.f36206i.f36195b;
        this.f36203f = ((((long) (bArr[i10] ^ b11)) & 255) << ((i10 & 7) << 3)) ^ this.f36203f;
        bArr[i10] = b11;
        this.f36218w = i10;
    }

    public final void l(MappedByteBuffer mappedByteBuffer) {
        mappedByteBuffer.putLong(4, this.f36203f);
        int i10 = this.f36218w;
        if (i10 != 0) {
            mappedByteBuffer.put(i10, this.f36206i.f36195b[i10]);
        }
        if (this.f36207k != 0) {
            mappedByteBuffer.position(this.j);
            mappedByteBuffer.put(this.f36206i.f36195b, this.j, this.f36207k);
        }
    }

    public final void m(byte b10, int i10) {
        long jP = this.f36203f ^ o.p(i10, 1L);
        this.f36203f = jP;
        if (this.f36219x == 0) {
            this.u.putLong(4, jP);
            this.u.put(i10, b10);
            this.f36217v.putLong(4, this.f36203f);
            this.f36217v.put(i10, b10);
        } else {
            this.f36206i.n(4, jP);
        }
        this.f36206i.f36195b[i10] = b10;
    }

    public final void n() {
        this.f36203f ^= this.f36206i.b(this.j, this.f36207k);
        int i10 = this.f36202e - 12;
        if (this.f36201d != null) {
            i10 |= 1073741824;
        }
        if (this.f36219x == 0) {
            this.u.putInt(0, -1);
            l(this.u);
            this.u.putInt(0, i10);
            this.f36217v.putInt(0, i10);
            l(this.f36217v);
        } else {
            this.f36206i.m(0, i10);
            this.f36206i.n(4, this.f36203f);
        }
        this.f36218w = 0;
        this.f36207k = 0;
    }

    public final void o(int i10, long j, int i11) {
        long jP = o.p(i11, j) ^ this.f36203f;
        this.f36203f = jP;
        if (this.f36219x == 0) {
            this.u.putLong(4, jP);
            this.u.putInt(i11, i10);
            this.f36217v.putLong(4, this.f36203f);
            this.f36217v.putInt(i11, i10);
        } else {
            this.f36206i.n(4, jP);
        }
        this.f36206i.m(i11, i10);
    }

    public final void p(int i10, long j, long j10) {
        long jP = o.p(i10, j10) ^ this.f36203f;
        this.f36203f = jP;
        if (this.f36219x == 0) {
            this.u.putLong(4, jP);
            this.u.putLong(i10, j);
            this.f36217v.putLong(4, this.f36203f);
            this.f36217v.putLong(i10, j);
        } else {
            this.f36206i.n(4, jP);
        }
        this.f36206i.n(i10, j);
    }

    @Override // android.content.SharedPreferences.Editor
    public final synchronized SharedPreferences.Editor putBoolean(String str, boolean z10) {
        try {
            b(str);
            b bVar = this.f36204g.get(str);
            if (bVar != null && bVar.a() != 1) {
                remove(str);
                bVar = null;
            }
            c cVar = (c) bVar;
            if (cVar == null) {
                r((byte) 1, A[1], str);
                l lVar = this.f36206i;
                int i10 = lVar.f36196c;
                lVar.j(z10 ? (byte) 1 : (byte) 0);
                n();
                this.f36204g.put(str, new c(i10, z10));
                e(str);
            } else if (cVar.f36184b != z10) {
                cVar.f36184b = z10;
                m(z10 ? (byte) 1 : (byte) 0, cVar.f36183a);
                e(str);
            }
        } catch (Throwable th2) {
            throw th2;
        }
        return this;
    }

    @Override // android.content.SharedPreferences.Editor
    public final synchronized SharedPreferences.Editor putFloat(String str, float f10) {
        try {
            b(str);
            b bVar = this.f36204g.get(str);
            if (bVar != null && bVar.a() != 3) {
                remove(str);
                bVar = null;
            }
            e eVar = (e) bVar;
            if (eVar == null) {
                r((byte) 3, A[3], str);
                l lVar = this.f36206i;
                int i10 = lVar.f36196c;
                int iFloatToRawIntBits = Float.floatToRawIntBits(f10);
                xb.a aVar = this.f36201d;
                if (aVar != null) {
                    aVar.b(iFloatToRawIntBits);
                }
                lVar.l(iFloatToRawIntBits);
                n();
                this.f36204g.put(str, new e(i10, f10));
                e(str);
            } else if (eVar.f36186b != f10) {
                int iFloatToRawIntBits2 = Float.floatToRawIntBits(f10);
                xb.a aVar2 = this.f36201d;
                if (aVar2 != null) {
                    aVar2.b(iFloatToRawIntBits2);
                }
                long jD = ((long) (this.f36206i.d(eVar.f36183a) ^ iFloatToRawIntBits2)) & 4294967295L;
                eVar.f36186b = f10;
                o(iFloatToRawIntBits2, jD, eVar.f36183a);
                e(str);
            }
        } catch (Throwable th2) {
            throw th2;
        }
        return this;
    }

    @Override // android.content.SharedPreferences.Editor
    public final synchronized SharedPreferences.Editor putInt(String str, int i10) {
        try {
            b(str);
            b bVar = this.f36204g.get(str);
            if (bVar != null && bVar.a() != 2) {
                remove(str);
                bVar = null;
            }
            f fVar = (f) bVar;
            if (fVar == null) {
                r((byte) 2, A[2], str);
                l lVar = this.f36206i;
                int i11 = lVar.f36196c;
                xb.a aVar = this.f36201d;
                if (aVar != null) {
                    aVar.b(i10);
                }
                lVar.l(i10);
                n();
                this.f36204g.put(str, new f(i11, i10));
                e(str);
            } else if (fVar.f36187b != i10) {
                xb.a aVar2 = this.f36201d;
                if (aVar2 != null) {
                    aVar2.b(i10);
                }
                int iD = this.f36201d != null ? this.f36206i.d(fVar.f36183a) : fVar.f36187b;
                fVar.f36187b = i10;
                o(i10, ((long) (iD ^ i10)) & 4294967295L, fVar.f36183a);
                e(str);
            }
        } catch (Throwable th2) {
            throw th2;
        }
        return this;
    }

    @Override // android.content.SharedPreferences.Editor
    public final synchronized SharedPreferences.Editor putLong(String str, long j) {
        Throwable th2;
        m mVar;
        try {
            try {
                b(str);
                b bVar = this.f36204g.get(str);
                if (bVar != null) {
                    try {
                        if (bVar.a() != 4) {
                            remove(str);
                            bVar = null;
                        }
                    } catch (Throwable th3) {
                        th2 = th3;
                        throw th2;
                    }
                }
                g gVar = (g) bVar;
                if (gVar != null) {
                    if (gVar.f36188b != j) {
                        xb.a aVar = this.f36201d;
                        if (aVar != null) {
                            aVar.c(j);
                        }
                        long jE = j ^ (this.f36201d != null ? this.f36206i.e(gVar.f36183a) : gVar.f36188b);
                        gVar.f36188b = j;
                        mVar = this;
                        mVar.p(gVar.f36183a, j, jE);
                        e(str);
                    }
                    return mVar;
                }
                r((byte) 4, A[4], str);
                l lVar = this.f36206i;
                int i10 = lVar.f36196c;
                xb.a aVar2 = this.f36201d;
                if (aVar2 != null) {
                    aVar2.c(j);
                }
                lVar.n(lVar.f36196c, j);
                lVar.f36196c += 8;
                n();
                this.f36204g.put(str, new g(i10, j));
                e(str);
                mVar = this;
                return mVar;
            } catch (Throwable th4) {
                th = th4;
                th2 = th;
                throw th2;
            }
        } catch (Throwable th5) {
            th = th5;
        }
    }

    @Override // android.content.SharedPreferences.Editor
    public final synchronized SharedPreferences.Editor putString(String str, String str2) {
        Throwable th2;
        m mVar;
        try {
            try {
                b(str);
                try {
                    if (str2 != null) {
                        b bVar = this.f36204g.get(str);
                        if (bVar != null && bVar.a() != 6) {
                            remove(str);
                            bVar = null;
                        }
                        i iVar = (i) bVar;
                        if (iVar != null && !iVar.f36193e && str2.equals(iVar.f36190b)) {
                            return this;
                        }
                        byte[] bytes = str2.isEmpty() ? f36197z : str2.getBytes(StandardCharsets.UTF_8);
                        xb.a aVar = this.f36201d;
                        if (aVar != null) {
                            bytes = aVar.a(bytes);
                        }
                        byte[] bArr = bytes;
                        if (bArr == null) {
                            Log.e("FastKV", this.f36199b, new Exception("Encrypt failed"));
                            return this;
                        }
                        mVar = this;
                        mVar.a(str, str2, bArr, iVar, (byte) 6);
                        e(str);
                        throw th2;
                    }
                    remove(str);
                    mVar = this;
                    return mVar;
                } catch (Throwable th3) {
                    th2 = th3;
                }
            } catch (Throwable th4) {
                th = th4;
                th2 = th;
            }
        } catch (Throwable th5) {
            th = th5;
        }
    }

    @Override // android.content.SharedPreferences.Editor
    public final synchronized SharedPreferences.Editor putStringSet(String str, Set<String> set) {
        try {
            if (set == null) {
                remove(str);
            } else {
                j(str, set, r.f36230a);
            }
        } catch (Throwable th2) {
            throw th2;
        }
        return this;
    }

    public final int q(String str, byte[] bArr, byte b10) {
        boolean z10 = bArr.length >= 65535;
        if (z10) {
            if (b10 == 6) {
                b10 = 9;
            } else if (b10 == 7) {
                b10 = 10;
            } else if (b10 == 8) {
                b10 = 11;
            }
        }
        r(b10, (z10 ? 4 : 2) + bArr.length, str);
        if (z10) {
            this.f36206i.l(bArr.length);
        } else {
            l lVar = this.f36206i;
            short length = (short) bArr.length;
            byte[] bArr2 = lVar.f36195b;
            int i10 = lVar.f36196c;
            int i11 = i10 + 1;
            lVar.f36196c = i11;
            bArr2[i10] = (byte) length;
            lVar.f36196c = i10 + 2;
            bArr2[i11] = (byte) (length >> 8);
        }
        l lVar2 = this.f36206i;
        int i12 = lVar2.f36196c;
        lVar2.k(bArr);
        return i12;
    }

    public final boolean r(byte b10, int i10, String str) {
        xb.a aVar = this.f36201d;
        if (aVar != null) {
            byte[] bArrA = aVar.a(str.getBytes(StandardCharsets.UTF_8));
            int length = bArrA.length;
            g(b10, length, i10);
            this.f36206i.j((byte) length);
            l lVar = this.f36206i;
            System.arraycopy(bArrA, 0, lVar.f36195b, lVar.f36196c, length);
            this.f36206i.f36196c += length;
            return true;
        }
        int i11 = l.i(str);
        g(b10, i11, i10);
        this.f36206i.j((byte) i11);
        if (i11 != str.length()) {
            this.f36206i.o(str);
            return true;
        }
        l lVar2 = this.f36206i;
        str.getBytes(0, i11, lVar2.f36195b, lVar2.f36196c);
        this.f36206i.f36196c += i11;
        return true;
    }

    @Override // android.content.SharedPreferences
    public final synchronized void registerOnSharedPreferenceChangeListener(SharedPreferences.OnSharedPreferenceChangeListener onSharedPreferenceChangeListener) {
        if (onSharedPreferenceChangeListener == null) {
            return;
        }
        if (!this.f36213q.contains(onSharedPreferenceChangeListener)) {
            this.f36213q.add(onSharedPreferenceChangeListener);
        }
    }

    @Override // android.content.SharedPreferences.Editor
    public final synchronized SharedPreferences.Editor remove(String str) {
        try {
            b bVar = this.f36204g.get(str);
            if (bVar != null) {
                this.f36204g.remove(str);
                byte bA = bVar.a();
                String str2 = null;
                if (bA <= 5) {
                    int i10 = l.i(str);
                    int i11 = bVar.f36183a;
                    k(bA, i11 - (i10 + 2), i11 + A[bA]);
                } else {
                    j jVar = (j) bVar;
                    k(bA, jVar.f36191c, jVar.f36183a + jVar.f36192d);
                    if (jVar.f36193e) {
                        str2 = (String) jVar.f36190b;
                    }
                }
                byte b10 = (byte) (bA | (-128));
                if (this.f36219x == 0) {
                    this.u.putLong(4, this.f36203f);
                    this.u.put(this.f36218w, b10);
                    this.f36217v.putLong(4, this.f36203f);
                    this.f36217v.put(this.f36218w, b10);
                } else {
                    this.f36206i.n(4, this.f36203f);
                }
                this.f36218w = 0;
                if (str2 != null) {
                    if (this.f36219x == 0) {
                        n.a().execute(new cb.e(4, this, str2));
                    } else {
                        this.f36208l.add(str2);
                    }
                }
                if (this.f36211o >= 8192 || this.f36212p.size() >= 100) {
                    androidx.appcompat.widget.i.m(this, 0);
                }
                if (this.f36219x != 0 && this.f36220y) {
                    c();
                }
            }
        } catch (Throwable th2) {
            throw th2;
        }
        return this;
    }

    public final String toString() {
        return "FastKV: path:" + this.f36198a + " name:" + this.f36199b;
    }

    @Override // android.content.SharedPreferences
    public final synchronized void unregisterOnSharedPreferenceChangeListener(SharedPreferences.OnSharedPreferenceChangeListener onSharedPreferenceChangeListener) {
        this.f36213q.remove(onSharedPreferenceChangeListener);
    }
}
