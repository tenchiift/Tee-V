package eg;

import ag.g0;
import ag.l;
import ag.v;
import ag.w;
import ah.y0;
import androidx.appcompat.widget.z;
import cc.h;
import cc.j;
import cc.r;
import com.applovin.shadow.okio.Utf8;
import com.google.android.gms.common.api.internal.n;
import com.huawei.hms.framework.common.NetworkUtil;
import com.unity3d.ads.core.data.datasource.AndroidDynamicDeviceInfoDataSource;
import dc.s;
import j$.util.concurrent.ConcurrentHashMap;
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.ByteBuffer;
import java.nio.charset.Charset;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.TreeMap;
import java.util.concurrent.locks.ReentrantLock;
import xc.k;
import xc.o;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final File f22601a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f22602b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final l f22603c = new l(16);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ReentrantLock f22604d = new ReentrantLock();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ConcurrentHashMap<String, a> f22605e = new ConcurrentHashMap();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final byte[] f22606f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int[] f22607g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int[] f22608h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int[] f22609i;
    public final int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final float f22610k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final float f22611l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final long f22612m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public RandomAccessFile f22613n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final TreeMap<Integer, Integer>[] f22614o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final ArrayList<b>[] f22615p;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final short f22616a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f22617b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f22618c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f22619d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final int f22620e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final byte f22621f;

        public a(short s10, int i10, int i11, int i12, int i13, byte b10) {
            this.f22616a = s10;
            this.f22617b = i10;
            this.f22618c = i11;
            this.f22619d = i12;
            this.f22620e = i13;
            this.f22621f = b10;
        }

        public static a a(a aVar, int i10, int i11, byte b10, int i12) {
            short s10 = aVar.f22616a;
            if ((i12 & 2) != 0) {
                i10 = aVar.f22617b;
            }
            int i13 = i10;
            int i14 = aVar.f22618c;
            if ((i12 & 8) != 0) {
                i11 = aVar.f22619d;
            }
            int i15 = i11;
            int i16 = aVar.f22620e;
            if ((i12 & 32) != 0) {
                b10 = aVar.f22621f;
            }
            return new a(s10, i13, i14, i15, i16, b10);
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof a)) {
                return false;
            }
            a aVar = (a) obj;
            return this.f22616a == aVar.f22616a && this.f22617b == aVar.f22617b && this.f22618c == aVar.f22618c && this.f22619d == aVar.f22619d && this.f22620e == aVar.f22620e && this.f22621f == aVar.f22621f;
        }

        public final int hashCode() {
            return (((((((((this.f22616a * 31) + this.f22617b) * 31) + this.f22618c) * 31) + this.f22619d) * 31) + this.f22620e) * 31) + this.f22621f;
        }

        public final String toString() {
            StringBuilder sbF = z.f("IndexEntry(shardId=", this.f22616a, ", offset=", this.f22617b, ", size=");
            sbF.append(this.f22618c);
            sbF.append(", ttl=");
            sbF.append(this.f22619d);
            sbF.append(", hash=");
            sbF.append(this.f22620e);
            sbF.append(", shardVersion=");
            sbF.append((int) this.f22621f);
            sbF.append(")");
            return sbF.toString();
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f22622a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f22623b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final long f22624c;

        public b(int i10, long j, int i11) {
            this.f22622a = i10;
            this.f22623b = i11;
            this.f22624c = j;
        }
    }

    public static final class c<T> implements Comparator {
        @Override // java.util.Comparator
        public final int compare(T t10, T t11) {
            return n.b(Integer.valueOf(((a) ((Map.Entry) t10).getValue()).f22617b), Integer.valueOf(((a) ((Map.Entry) t11).getValue()).f22617b));
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r17v10 */
    /* JADX WARN: Type inference failed for: r17v11 */
    /* JADX WARN: Type inference failed for: r17v12 */
    /* JADX WARN: Type inference failed for: r17v13 */
    /* JADX WARN: Type inference failed for: r17v3 */
    /* JADX WARN: Type inference failed for: r17v4 */
    /* JADX WARN: Type inference failed for: r17v5 */
    /* JADX WARN: Type inference failed for: r17v8 */
    public d(File file, boolean z10) {
        long j;
        boolean z11;
        Integer numN;
        int i10;
        ?? r17;
        ?? r18;
        this.f22601a = file;
        this.f22602b = z10;
        byte[] bArr = new byte[512];
        int i11 = 0;
        for (int i12 = 0; i12 < 512; i12++) {
            bArr[i12] = 1;
        }
        this.f22606f = bArr;
        this.f22607g = new int[512];
        this.f22608h = new int[512];
        this.f22609i = new int[512];
        this.j = 600;
        this.f22610k = 0.8f;
        this.f22611l = 0.3f;
        this.f22612m = 102400L;
        this.f22614o = new TreeMap[512];
        this.f22615p = new ArrayList[512];
        this.f22601a.mkdirs();
        ConcurrentHashMap<String, a> concurrentHashMap = this.f22605e;
        File file2 = new File(this.f22601a, "id.bl");
        if (file2.exists()) {
            concurrentHashMap.clear();
            try {
                BufferedInputStream bufferedInputStream = new BufferedInputStream(new FileInputStream(file2), 65536);
                while (true) {
                    try {
                        try {
                            e.a aVarC = e.c(bufferedInputStream);
                            if (aVarC == null) {
                                break;
                            }
                            if (aVarC instanceof e.a.b) {
                                concurrentHashMap.remove(((e.a.b) aVarC).f22627a);
                            } else {
                                if (!(aVarC instanceof e.a.C0224a)) {
                                    throw new h();
                                }
                                concurrentHashMap.put(((e.a.C0224a) aVarC).f22625a, ((e.a.C0224a) aVarC).f22626b);
                            }
                        } catch (Exception unused) {
                            cc.n nVar = g0.f588c;
                        }
                    } catch (Throwable th2) {
                        try {
                            throw th2;
                        } catch (Throwable th3) {
                            jd.a.c(bufferedInputStream, th2);
                            throw th3;
                        }
                    }
                }
                r rVar = r.f5602a;
                bufferedInputStream.close();
            } catch (Exception unused2) {
                cc.n nVar2 = g0.f588c;
            }
            if (!concurrentHashMap.isEmpty() || file2.length() <= 0) {
                cc.n nVar3 = g0.f588c;
            } else {
                cc.n nVar4 = g0.f588c;
                file2.delete();
            }
        } else {
            cc.n nVar5 = g0.f588c;
        }
        if (this.f22602b) {
            j = 0;
            z11 = true;
        } else {
            ConcurrentHashMap<String, a> concurrentHashMap2 = this.f22605e;
            File file3 = this.f22601a;
            ReentrantLock reentrantLock = this.f22604d;
            reentrantLock.lock();
            try {
                try {
                    File file4 = new File(file3, "id.bl");
                    if (file4.exists()) {
                        r17 = 2097152;
                        if (file4.length() < 2097152) {
                            reentrantLock.unlock();
                            j = 0;
                            z11 = true;
                        }
                    }
                    j = 0;
                    try {
                        try {
                            File file5 = new File(file3, "id.tmp." + System.nanoTime());
                            int iCurrentTimeMillis = (int) (System.currentTimeMillis() / ((long) 1000));
                            ArrayList arrayList = new ArrayList();
                            BufferedOutputStream bufferedOutputStream = new BufferedOutputStream(new FileOutputStream(file5), 65536);
                            try {
                                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(64);
                                for (Map.Entry entry : concurrentHashMap2.entrySet()) {
                                    try {
                                        String str = (String) entry.getKey();
                                        a aVar = (a) entry.getValue();
                                        int i13 = aVar.f22619d;
                                        if (i13 == 0 || iCurrentTimeMillis <= i13) {
                                            byteArrayOutputStream.reset();
                                            e.d(byteArrayOutputStream, str, aVar);
                                            byteArrayOutputStream.writeTo(bufferedOutputStream);
                                        } else {
                                            arrayList.add(str);
                                        }
                                    } catch (Throwable th4) {
                                        th = th4;
                                        Throwable th5 = th;
                                        try {
                                            throw th5;
                                        } catch (Throwable th6) {
                                            jd.a.c(bufferedOutputStream, th5);
                                            throw th6;
                                        }
                                    }
                                }
                                r18 = 1;
                                r18 = 1;
                                r rVar2 = r.f5602a;
                                bufferedOutputStream.close();
                                int size = arrayList.size();
                                int i14 = 0;
                                while (i14 < size) {
                                    Object obj = arrayList.get(i14);
                                    i14++;
                                    concurrentHashMap2.remove((String) obj);
                                }
                                try {
                                    RandomAccessFile randomAccessFile = this.f22613n;
                                    if (randomAccessFile != null) {
                                        randomAccessFile.close();
                                    }
                                } catch (Exception unused3) {
                                }
                                this.f22613n = null;
                                if (file5.renameTo(file4)) {
                                    cc.n nVar6 = g0.f588c;
                                } else {
                                    file5.delete();
                                    cc.n nVar7 = g0.f588c;
                                }
                            } catch (Throwable th7) {
                                th = th7;
                            }
                        } catch (Exception e10) {
                            e = e10;
                            g0.b(e, null);
                            r18 = r17;
                        }
                    } catch (Exception e11) {
                        e = e11;
                        r17 = 1;
                        g0.b(e, null);
                        r18 = r17;
                    }
                } catch (Throwable th8) {
                    reentrantLock.unlock();
                    throw th8;
                }
            } catch (Exception e12) {
                e = e12;
                j = 0;
            }
            reentrantLock.unlock();
            z11 = r18;
        }
        boolean z12 = this.f22602b;
        byte[] bArr2 = this.f22606f;
        boolean[] zArr = new boolean[512];
        for (a aVar2 : this.f22605e.values()) {
            short s10 = aVar2.f22616a;
            int i15 = aVar2.f22621f & 127;
            if (!zArr[s10]) {
                bArr2[s10] = (byte) i15;
                zArr[s10] = z11;
            } else if (i15 == ((bArr2[s10] & 127) + 1) % 128) {
                bArr2[s10] = (byte) i15;
            }
            if (!z12 && (i10 = aVar2.f22618c) > 0) {
                int[] iArr = this.f22608h;
                iArr[s10] = iArr[s10] + i10;
            }
        }
        cc.n nVar8 = g0.f588c;
        if (!this.f22602b) {
            int[] iArr2 = this.f22609i;
            int[] iArr3 = this.f22607g;
            File file6 = this.f22601a;
            File[] fileArrListFiles = file6.listFiles();
            if (fileArrListFiles != null) {
                for (File file7 : fileArrListFiles) {
                    List listW = xc.n.W(file7.getName(), new char[]{'.'}, 6);
                    if (listW.size() == 2 && (numN = k.n(10, (String) listW.get(0))) != null) {
                        int iIntValue = numN.intValue();
                        Integer numN2 = k.n(10, (String) listW.get(1));
                        if (numN2 != null) {
                            int iIntValue2 = numN2.intValue();
                            if (iIntValue >= 0 && iIntValue < 512 && iIntValue2 == (this.f22606f[iIntValue] & 127)) {
                                iArr3[iIntValue] = (int) file7.length();
                            }
                        }
                    }
                }
            }
            File file8 = new File(file6, "cts.bl");
            if (file8.exists()) {
                try {
                    byte[] bArrY = nc.d.y(file8);
                    ByteBuffer byteBufferWrap = ByteBuffer.wrap(bArrY);
                    int iMin = Math.min(512, bArrY.length / 4);
                    for (int i16 = 0; i16 < iMin; i16++) {
                        iArr2[i16] = byteBufferWrap.getInt();
                    }
                } catch (Exception unused4) {
                    cc.n nVar9 = g0.f588c;
                }
            }
            cc.n nVar10 = g0.f588c;
            int iCurrentTimeMillis2 = (int) ((System.currentTimeMillis() + g0.f586a) / ((long) 1000));
            for (int i17 = 0; i17 < 512; i17++) {
                if (iArr3[i17] > 0 && iArr2[i17] == 0) {
                    iArr2[i17] = iCurrentTimeMillis2;
                }
            }
            for (int i18 : iArr3) {
            }
            long j10 = j;
            for (int i19 : iArr3) {
                j10 += (long) i19;
            }
            long j11 = j;
            for (int i20 : this.f22608h) {
                j11 += (long) i20;
            }
            long j12 = j10 - j11;
            if (j10 > j) {
                long j13 = (j12 * ((long) 100)) / j10;
            }
            cc.n nVar11 = g0.f588c;
        }
        if (this.f22602b) {
            return;
        }
        g0.d(new eg.a(this, i11));
    }

    public static String l(String str) {
        Charset charset = xc.a.f36811b;
        byte[] bytes = str.getBytes(charset);
        if (bytes.length <= 127) {
            return str;
        }
        cc.n nVar = g0.f588c;
        String str2 = new String(bytes, 0, 127, charset);
        return xc.n.B(str2, Utf8.REPLACEMENT_CHARACTER) ? o.o0(1, str2) : str2;
    }

    public final void a(int i10, int i11, int i12) {
        if (i12 < 16) {
            return;
        }
        ArrayList<b>[] arrayListArr = this.f22615p;
        ArrayList<b> arrayList = arrayListArr[i10];
        if (arrayList == null) {
            arrayList = new ArrayList<>(8);
            arrayListArr[i10] = arrayList;
        }
        arrayList.add(new b(i11, System.currentTimeMillis() + 2000, i12));
    }

    public final void b(String str, a aVar) {
        ReentrantLock reentrantLock = this.f22604d;
        reentrantLock.lock();
        try {
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(str.length() + 8);
            e.d(byteArrayOutputStream, str, aVar);
            RandomAccessFile randomAccessFileH = h();
            randomAccessFileH.seek(randomAccessFileH.length());
            randomAccessFileH.write(byteArrayOutputStream.toByteArray());
        } catch (Exception e10) {
            g0.b(e10, null);
        } finally {
            reentrantLock.unlock();
        }
    }

    public final void c(String str) {
        ReentrantLock reentrantLock = this.f22604d;
        reentrantLock.lock();
        try {
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream((str.length() * 2) + 1);
            e.e(byteArrayOutputStream, str);
            RandomAccessFile randomAccessFileH = h();
            randomAccessFileH.seek(randomAccessFileH.length());
            randomAccessFileH.write(byteArrayOutputStream.toByteArray());
        } catch (Exception e10) {
            g0.b(e10, null);
        } finally {
            reentrantLock.unlock();
        }
    }

    public final long d(int i10, byte[] bArr) throws IOException {
        RandomAccessFile randomAccessFile = new RandomAccessFile(new File(this.f22601a, String.format(Locale.US, "%03d.%d", Arrays.copyOf(new Object[]{Integer.valueOf(i10), Integer.valueOf(this.f22606f[i10] & 127)}, 2))), "rw");
        try {
            long length = randomAccessFile.length();
            randomAccessFile.seek(length);
            randomAccessFile.write(bArr);
            randomAccessFile.close();
            return length;
        } catch (Throwable th2) {
            try {
                throw th2;
            } catch (Throwable th3) {
                jd.a.c(randomAccessFile, th2);
                throw th3;
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void e(int i10) {
        File file;
        String str;
        Throwable th2;
        ConcurrentHashMap<String, a> concurrentHashMap = this.f22605e;
        ReentrantLock reentrantLock = this.f22604d;
        byte[] bArr = this.f22606f;
        int i11 = bArr[i10] & 127;
        int i12 = (i11 + 1) % 128;
        byte b10 = (byte) i11;
        byte b11 = (byte) i12;
        Locale locale = Locale.US;
        String str2 = String.format(locale, "%03d.%d", Arrays.copyOf(new Object[]{Integer.valueOf(i10), Integer.valueOf(i11)}, 2));
        File file2 = this.f22601a;
        File file3 = new File(file2, str2);
        File file4 = new File(file2, String.format(locale, "%03d.%d", Arrays.copyOf(new Object[]{Integer.valueOf(i10), Integer.valueOf(i12)}, 2)));
        try {
            LinkedHashMap linkedHashMap = new LinkedHashMap();
            for (Map.Entry entry : concurrentHashMap.entrySet()) {
                a aVar = (a) entry.getValue();
                if (aVar.f22616a == i10 && aVar.f22621f == b10) {
                    linkedHashMap.put(entry.getKey(), entry.getValue());
                }
            }
            List listR0 = s.r0(linkedHashMap.entrySet(), new c());
            boolean zIsEmpty = listR0.isEmpty();
            ArrayList<b>[] arrayListArr = this.f22615p;
            TreeMap<Integer, Integer>[] treeMapArr = this.f22614o;
            int[] iArr = this.f22609i;
            int[] iArr2 = this.f22608h;
            int[] iArr3 = this.f22607g;
            if (zIsEmpty) {
                try {
                    bArr[i10] = b11;
                    file3.delete();
                    iArr3[i10] = 0;
                    iArr2[i10] = 0;
                    cc.n nVar = g0.f588c;
                    iArr[i10] = (int) ((System.currentTimeMillis() + g0.f586a) / ((long) 1000));
                    treeMapArr[i10] = null;
                    arrayListArr[i10] = null;
                    i();
                    return;
                } catch (Exception e10) {
                    e = e10;
                    file = file4;
                }
            } else {
                try {
                    long length = file3.length();
                    RandomAccessFile randomAccessFile = new RandomAccessFile(file3, AndroidDynamicDeviceInfoDataSource.DIRECTORY_MODE_READ);
                    try {
                        try {
                            RandomAccessFile randomAccessFile2 = new RandomAccessFile(file4, "rw");
                            try {
                                kotlin.jvm.internal.z zVar = new kotlin.jvm.internal.z();
                                ArrayList arrayList = new ArrayList();
                                Iterator it = listR0.iterator();
                                while (it.hasNext()) {
                                    Map.Entry entry2 = (Map.Entry) it.next();
                                    int[] iArr4 = iArr2;
                                    String str3 = (String) entry2.getKey();
                                    Iterator it2 = it;
                                    a aVar2 = (a) entry2.getValue();
                                    ArrayList<b>[] arrayListArr2 = arrayListArr;
                                    byte[] bArr2 = new byte[aVar2.f22618c];
                                    file = file4;
                                    try {
                                        randomAccessFile.seek(aVar2.f22617b);
                                        randomAccessFile.readFully(bArr2);
                                        randomAccessFile2.write(bArr2);
                                        arrayList.add(new j(str3, a.a(aVar2, (int) zVar.f27030a, 0, b11, 29)));
                                        zVar.f27030a += (long) aVar2.f22618c;
                                        arrayListArr = arrayListArr2;
                                        it = it2;
                                        iArr2 = iArr4;
                                        file4 = file;
                                        treeMapArr = treeMapArr;
                                    } catch (Throwable th3) {
                                        th = th3;
                                        Throwable th4 = th;
                                        try {
                                            throw th4;
                                        } catch (Throwable th5) {
                                            jd.a.c(randomAccessFile2, th4);
                                            throw th5;
                                        }
                                    }
                                }
                                int[] iArr5 = iArr2;
                                ArrayList<b>[] arrayListArr3 = arrayListArr;
                                file = file4;
                                TreeMap<Integer, Integer>[] treeMapArr2 = treeMapArr;
                                reentrantLock.lock();
                                try {
                                    try {
                                        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(arrayList.size() * 30);
                                        int size = arrayList.size();
                                        int i13 = 0;
                                        while (i13 < size) {
                                            Object obj = arrayList.get(i13);
                                            i13++;
                                            j jVar = (j) obj;
                                            e.d(byteArrayOutputStream, (String) jVar.f5588a, (a) jVar.f5589b);
                                        }
                                        RandomAccessFile randomAccessFileH = h();
                                        randomAccessFileH.seek(randomAccessFileH.length());
                                        randomAccessFileH.write(byteArrayOutputStream.toByteArray());
                                        reentrantLock.unlock();
                                        bArr[i10] = b11;
                                        int size2 = arrayList.size();
                                        int i14 = 0;
                                        while (i14 < size2) {
                                            Object obj2 = arrayList.get(i14);
                                            i14++;
                                            j jVar2 = (j) obj2;
                                            concurrentHashMap.put((String) jVar2.f5588a, (a) jVar2.f5589b);
                                        }
                                        treeMapArr2[i10] = null;
                                        arrayListArr3[i10] = null;
                                        cc.n nVar2 = g0.f588c;
                                        Integer num = 30;
                                        g0.c((long) (num.doubleValue() * 1000), new y0(file3, i10, i11));
                                        long length2 = file.length();
                                        iArr3[i10] = (int) length2;
                                        iArr5[i10] = (int) zVar.f27030a;
                                        iArr[i10] = (int) ((System.currentTimeMillis() + g0.f586a) / ((long) 1000));
                                        i();
                                        long j = length - length2;
                                        if (length > 0) {
                                            long j10 = (j * ((long) 100)) / length;
                                        }
                                        r rVar = r.f5602a;
                                        randomAccessFile2.close();
                                        try {
                                            randomAccessFile.close();
                                            return;
                                        } catch (Exception e11) {
                                            e = e11;
                                        }
                                    } catch (Exception e12) {
                                        g0.b(e12, null);
                                        reentrantLock.unlock();
                                        file.delete();
                                        randomAccessFile2.close();
                                        randomAccessFile.close();
                                        return;
                                    }
                                } catch (Throwable th6) {
                                    reentrantLock.unlock();
                                    throw th6;
                                }
                            } catch (Throwable th7) {
                                th = th7;
                                file = file4;
                            }
                        } catch (Throwable th8) {
                            th = th8;
                            th2 = th;
                            try {
                                throw th2;
                            } catch (Throwable th9) {
                                jd.a.c(randomAccessFile, th2);
                                throw th9;
                            }
                        }
                    } catch (Throwable th10) {
                        th = th10;
                        file = file4;
                        th2 = th;
                        throw th2;
                    }
                } catch (Exception e13) {
                    e = e13;
                    str = null;
                    g0.b(e, str);
                    file.delete();
                }
            }
            str = null;
        } catch (Exception e14) {
            e = e14;
            file = file4;
        }
        g0.b(e, str);
        file.delete();
    }

    /* JADX WARN: Code duplicated, block: B:21:0x007e  */
    public final Integer f(int i10, int i11) {
        int iIntValue;
        ArrayList<b>[] arrayListArr = this.f22615p;
        ArrayList<b> arrayList = arrayListArr[i10];
        TreeMap<Integer, Integer>[] treeMapArr = this.f22614o;
        if (arrayList != null) {
            long jCurrentTimeMillis = System.currentTimeMillis();
            Iterator<b> it = arrayList.iterator();
            while (it.hasNext()) {
                b next = it.next();
                if (jCurrentTimeMillis >= next.f22624c) {
                    it.remove();
                    int i12 = next.f22622a;
                    int iIntValue2 = next.f22623b;
                    if (iIntValue2 >= 16) {
                        TreeMap<Integer, Integer> treeMap = treeMapArr[i10];
                        if (treeMap == null) {
                            treeMap = new TreeMap<>();
                            treeMapArr[i10] = treeMap;
                        }
                        Map.Entry<Integer, Integer> entryLowerEntry = treeMap.lowerEntry(Integer.valueOf(i12));
                        if (entryLowerEntry != null) {
                            if (entryLowerEntry.getValue().intValue() + entryLowerEntry.getKey().intValue() == i12) {
                                iIntValue = entryLowerEntry.getKey().intValue();
                                iIntValue2 += entryLowerEntry.getValue().intValue();
                                treeMap.remove(entryLowerEntry.getKey());
                            } else {
                                iIntValue = i12;
                            }
                        } else {
                            iIntValue = i12;
                        }
                        Map.Entry<Integer, Integer> entryHigherEntry = treeMap.higherEntry(Integer.valueOf(i12));
                        if (entryHigherEntry != null) {
                            int i13 = iIntValue + iIntValue2;
                            Integer key = entryHigherEntry.getKey();
                            if (key != null && i13 == key.intValue()) {
                                iIntValue2 += entryHigherEntry.getValue().intValue();
                                treeMap.remove(entryHigherEntry.getKey());
                            }
                        }
                        if (treeMap.size() < 128) {
                            treeMap.put(Integer.valueOf(iIntValue), Integer.valueOf(iIntValue2));
                        }
                    }
                }
            }
            if (arrayList.isEmpty()) {
                arrayListArr[i10] = null;
            }
        }
        TreeMap<Integer, Integer> treeMap2 = treeMapArr[i10];
        if (treeMap2 == null) {
            return null;
        }
        int i14 = NetworkUtil.UNAVAILABLE;
        Integer numValueOf = null;
        for (Map.Entry<Integer, Integer> entry : treeMap2.entrySet()) {
            int iIntValue3 = entry.getKey().intValue();
            int iIntValue4 = entry.getValue().intValue();
            if (i11 <= iIntValue4 && iIntValue4 < i14) {
                numValueOf = Integer.valueOf(iIntValue3);
                i14 = iIntValue4;
            }
        }
        if (numValueOf == null) {
            return null;
        }
        treeMap2.remove(numValueOf);
        int i15 = i14 - i11;
        if (i15 >= 16) {
            treeMap2.put(Integer.valueOf(numValueOf.intValue() + i11), Integer.valueOf(i15));
        }
        if (treeMap2.isEmpty()) {
            treeMapArr[i10] = null;
        }
        return numValueOf;
    }

    public final byte[] g(int i10, String str) {
        ConcurrentHashMap<String, a> concurrentHashMap = this.f22605e;
        a aVar = (a) concurrentHashMap.get(str);
        if (aVar != null) {
            short s10 = aVar.f22616a;
            int i11 = aVar.f22619d;
            if (i11 > 0 && ((int) (System.currentTimeMillis() / ((long) 1000))) > i11) {
                concurrentHashMap.remove(str);
                return null;
            }
            int i12 = this.f22606f[s10] & 127;
            int i13 = aVar.f22621f & 127;
            int i14 = (i12 + 127) % 128;
            if (i13 != i12 && i13 != i14) {
                cc.n nVar = g0.f588c;
                return null;
            }
            try {
                RandomAccessFile randomAccessFile = new RandomAccessFile(new File(this.f22601a, String.format(Locale.US, "%03d.%d", Arrays.copyOf(new Object[]{Integer.valueOf(s10), Integer.valueOf(i13)}, 2))), AndroidDynamicDeviceInfoDataSource.DIRECTORY_MODE_READ);
                try {
                    byte[] bArr = new byte[aVar.f22618c];
                    randomAccessFile.seek(aVar.f22617b);
                    randomAccessFile.readFully(bArr);
                    randomAccessFile.close();
                    a aVar2 = (a) concurrentHashMap.get(str);
                    if (aVar2 == aVar) {
                        return w.v(v.f619a, bArr);
                    }
                    if (aVar2 != null && i10 > 0) {
                        return g(i10 - 1, str);
                    }
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        jd.a.c(randomAccessFile, th2);
                        throw th3;
                    }
                }
            } catch (Exception unused) {
                cc.n nVar2 = g0.f588c;
                return null;
            }
        }
        return null;
    }

    public final RandomAccessFile h() {
        RandomAccessFile randomAccessFile = this.f22613n;
        if (randomAccessFile != null) {
            return randomAccessFile;
        }
        RandomAccessFile randomAccessFile2 = new RandomAccessFile(new File(this.f22601a, "id.bl"), "rw");
        this.f22613n = randomAccessFile2;
        return randomAccessFile2;
    }

    public final void i() {
        try {
            ByteBuffer byteBufferAllocate = ByteBuffer.allocate(2048);
            for (int i10 : this.f22609i) {
                byteBufferAllocate.putInt(i10);
            }
            nc.d.C(new File(this.f22601a, "cts.bl"), byteBufferAllocate.array());
        } catch (Exception unused) {
            cc.n nVar = g0.f588c;
        }
    }

    /* JADX WARN: Code duplicated, block: B:41:0x00d4 A[Catch: all -> 0x006e, TryCatch #0 {all -> 0x006e, blocks: (B:6:0x0027, B:11:0x002f, B:13:0x0040, B:15:0x0052, B:17:0x0056, B:20:0x005d, B:22:0x0061, B:28:0x0076, B:30:0x007d, B:33:0x0098, B:35:0x00ab, B:36:0x00b7, B:38:0x00c3, B:42:0x00e6, B:32:0x008a, B:39:0x00cc, B:41:0x00d4), top: B:49:0x0027 }] */
    public final void j(String str, byte[] bArr, Long l10) {
        int iLongValue;
        int iD;
        a aVar;
        if (str.length() <= 0) {
            throw new IllegalArgumentException("Key cannot be empty");
        }
        String strL = l(str);
        final int iHashCode = (strL.hashCode() & NetworkUtil.UNAVAILABLE) % 512;
        ReentrantLock reentrantLockA = this.f22603c.a(Integer.valueOf(iHashCode));
        reentrantLockA.lock();
        int[] iArr = this.f22608h;
        ConcurrentHashMap<String, a> concurrentHashMap = this.f22605e;
        if (bArr != null) {
            try {
                if (bArr.length == 0) {
                    aVar = (a) concurrentHashMap.get(strL);
                    if (aVar != null) {
                        c(strL);
                        concurrentHashMap.remove(strL);
                        int i10 = iArr[iHashCode];
                        int i11 = aVar.f22618c;
                        iArr[iHashCode] = i10 - i11;
                        a(iHashCode, aVar.f22617b, i11);
                    }
                } else {
                    if (l10 != null) {
                        iLongValue = (int) (l10.longValue() + (System.currentTimeMillis() / ((long) 1000)));
                    } else {
                        iLongValue = 0;
                    }
                    byte[] bArrM = w.m(v.f619a, bArr);
                    int iHashCode2 = Arrays.hashCode(bArrM);
                    a aVar2 = (a) concurrentHashMap.get(strL);
                    if (aVar2 != null && aVar2.f22620e == iHashCode2 && aVar2.f22618c == bArrM.length) {
                        if (iLongValue > 0 && iLongValue != aVar2.f22619d) {
                            a aVarA = a.a(aVar2, 0, iLongValue, (byte) 0, 55);
                            b(strL, aVarA);
                            concurrentHashMap.put(strL, aVarA);
                        }
                        return;
                    }
                    Integer numF = f(iHashCode, bArrM.length);
                    if (numF != null) {
                        m(iHashCode, bArrM, numF.intValue());
                        iD = numF.intValue();
                    } else {
                        iD = (int) d(iHashCode, bArrM);
                        int[] iArr2 = this.f22607g;
                        iArr2[iHashCode] = iArr2[iHashCode] + bArrM.length;
                    }
                    int i12 = iD;
                    a aVar3 = new a((short) iHashCode, i12, bArrM.length, iLongValue, iHashCode2, this.f22606f[iHashCode]);
                    b(strL, aVar3);
                    concurrentHashMap.put(strL, aVar3);
                    if (aVar2 != null) {
                        int i13 = iArr[iHashCode];
                        int i14 = aVar2.f22618c;
                        iArr[iHashCode] = i13 - i14;
                        a(iHashCode, aVar2.f22617b, i14);
                    }
                    iArr[iHashCode] = iArr[iHashCode] + bArrM.length;
                    if (k(iHashCode)) {
                        g0.d(new pc.a() { // from class: eg.b
                            @Override // pc.a
                            public final Object invoke() {
                                d dVar = this.f22597a;
                                l lVar = dVar.f22603c;
                                int i15 = iHashCode;
                                ReentrantLock reentrantLockA2 = lVar.a(Integer.valueOf(i15));
                                reentrantLockA2.lock();
                                try {
                                    if (dVar.k(i15)) {
                                        dVar.e(i15);
                                        r rVar = r.f5602a;
                                    }
                                    return r.f5602a;
                                } finally {
                                    reentrantLockA2.unlock();
                                }
                            }
                        });
                    }
                }
            } finally {
                reentrantLockA.unlock();
            }
        } else {
            aVar = (a) concurrentHashMap.get(strL);
            if (aVar != null) {
                c(strL);
                concurrentHashMap.remove(strL);
                int i15 = iArr[iHashCode];
                int i16 = aVar.f22618c;
                iArr[iHashCode] = i15 - i16;
                a(iHashCode, aVar.f22617b, i16);
            }
        }
        r rVar = r.f5602a;
    }

    public final boolean k(int i10) {
        if (this.f22602b) {
            return false;
        }
        cc.n nVar = g0.f588c;
        int iCurrentTimeMillis = (int) ((System.currentTimeMillis() + g0.f586a) / ((long) 1000));
        int i11 = this.f22607g[i10];
        int i12 = this.f22608h[i10];
        int i13 = iCurrentTimeMillis - this.f22609i[i10];
        if (i13 >= this.j && i11 >= this.f22612m) {
            return 1.0f - (((float) i12) / ((float) i11)) >= (i13 / 86400 >= 3 ? this.f22611l : this.f22610k);
        }
        return false;
    }

    public final void m(int i10, byte[] bArr, int i11) throws IOException {
        RandomAccessFile randomAccessFile = new RandomAccessFile(new File(this.f22601a, String.format(Locale.US, "%03d.%d", Arrays.copyOf(new Object[]{Integer.valueOf(i10), Integer.valueOf(this.f22606f[i10] & 127)}, 2))), "rw");
        try {
            randomAccessFile.seek(i11);
            randomAccessFile.write(bArr);
            r rVar = r.f5602a;
            randomAccessFile.close();
        } catch (Throwable th2) {
            try {
                throw th2;
            } catch (Throwable th3) {
                jd.a.c(randomAccessFile, th2);
                throw th3;
            }
        }
    }
}
