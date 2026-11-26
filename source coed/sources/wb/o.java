package wb;

import android.util.Log;
import java.io.File;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.ByteOrder;
import java.nio.MappedByteBuffer;
import java.nio.channels.FileChannel;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public final class o {
    public static void a(m mVar) {
        if (mVar.f36219x == 0) {
            try {
                m(mVar, mVar.u);
                m(mVar, mVar.f36217v);
            } catch (Exception unused) {
                q(mVar);
            }
        }
        n(mVar);
        s.b(new File(mVar.f36198a + mVar.f36199b));
    }

    public static void b(m mVar, MappedByteBuffer mappedByteBuffer, MappedByteBuffer mappedByteBuffer2, int i10) {
        if (mappedByteBuffer.capacity() != mappedByteBuffer2.capacity()) {
            MappedByteBuffer mappedByteBufferL = l(mappedByteBuffer2 == mVar.f36217v ? mVar.f36216t : mVar.f36215s, mappedByteBuffer.capacity());
            if (mappedByteBufferL == null) {
                Log.e("FastKV", mVar.f36199b, new Exception("map failed"));
                q(mVar);
                return;
            } else {
                if (mappedByteBuffer2 == mVar.f36217v) {
                    mVar.f36217v = mappedByteBufferL;
                } else {
                    mVar.u = mappedByteBufferL;
                }
                mappedByteBuffer2 = mappedByteBufferL;
            }
        }
        mappedByteBuffer.rewind();
        mappedByteBuffer2.rewind();
        mappedByteBuffer.limit(i10);
        mappedByteBuffer2.put(mappedByteBuffer);
        mappedByteBuffer.limit(mappedByteBuffer.capacity());
    }

    public static void c(m mVar) {
        String str = mVar.f36199b;
        String str2 = mVar.f36198a;
        try {
            s.b(new File(str2, str + ".kvc"));
            s.b(new File(str2, str + ".tmp"));
        } catch (Exception e10) {
            Log.e("FastKV", str, e10);
        }
    }

    public static byte[] d(m mVar, a aVar, xb.a aVar2) {
        String str = mVar.f36199b;
        try {
            byte[] bArrD = s.d(new File(mVar.f36198a + str, (String) aVar.f36190b));
            if (bArrD != null) {
                return aVar2 != null ? aVar2.d(bArrD) : bArrD;
            }
            return null;
        } catch (Exception e10) {
            Log.e("FastKV", str, e10);
            return null;
        }
    }

    public static int e(int i10, int i11) {
        if (i11 >= 268435456) {
            throw new IllegalStateException("data size out of limit");
        }
        int i12 = m.B;
        if (i11 <= i12) {
            return i12;
        }
        while (i10 < i11) {
            i10 <<= 1;
        }
        return i10;
    }

    public static Object f(m mVar, h hVar, xb.a aVar) {
        String str = mVar.f36199b;
        try {
            byte[] bArrD = s.d(new File(mVar.f36198a + str, (String) hVar.f36190b));
            if (bArrD == null) {
                Log.w("FastKV", str, new Exception("Read object data failed"));
                return null;
            }
            if (aVar != null) {
                bArrD = aVar.d(bArrD);
            }
            int i10 = bArrD[0] & 255;
            String strA = mVar.f36206i.a(1, bArrD, i10);
            xb.b bVar = (xb.b) mVar.f36200c.get(strA);
            if (bVar == null) {
                Log.w("FastKV", str, new Exception("No encoder for tag:".concat(strA)));
                return null;
            }
            hVar.f36189f = bVar;
            int i11 = i10 + 1;
            return bVar.a(i11, bArrD, bArrD.length - i11);
        } catch (Exception e10) {
            Log.e("FastKV", str, e10);
            return null;
        }
    }

    public static String g(m mVar, i iVar, xb.a aVar) {
        String str = mVar.f36199b;
        try {
            byte[] bArrD = s.d(new File(mVar.f36198a + str, (String) iVar.f36190b));
            if (bArrD == null) {
                return null;
            }
            if (aVar != null) {
                bArrD = aVar.d(bArrD);
            }
            return new String(bArrD, StandardCharsets.UTF_8);
        } catch (Exception e10) {
            Log.e("FastKV", str, e10);
            return null;
        }
    }

    public static void h(m mVar) {
        long j;
        String str = mVar.f36198a;
        StringBuilder sb2 = new StringBuilder();
        String str2 = mVar.f36199b;
        File file = new File(str, a0.a.c(sb2, str2, ".kva"));
        File file2 = new File(str, a9.a.d(str2, ".kvb"));
        try {
            if (s.e(file) && s.e(file2)) {
                RandomAccessFile randomAccessFile = new RandomAccessFile(file, "rw");
                RandomAccessFile randomAccessFile2 = new RandomAccessFile(file2, "rw");
                long length = randomAccessFile.length();
                long length2 = randomAccessFile2.length();
                mVar.f36215s = randomAccessFile.getChannel();
                mVar.f36216t = randomAccessFile2.getChannel();
                try {
                    FileChannel fileChannel = mVar.f36215s;
                    FileChannel.MapMode mapMode = FileChannel.MapMode.READ_WRITE;
                    MappedByteBuffer map = fileChannel.map(mapMode, 0L, length > 0 ? length : m.B);
                    mVar.u = map;
                    ByteOrder byteOrder = ByteOrder.LITTLE_ENDIAN;
                    map.order(byteOrder);
                    FileChannel fileChannel2 = mVar.f36216t;
                    if (length2 > 0) {
                        j = length2;
                    } else {
                        j = m.B;
                        fileChannel2 = fileChannel2;
                    }
                    MappedByteBuffer map2 = fileChannel2.map(mapMode, 0L, j);
                    mVar.f36217v = map2;
                    map2.order(byteOrder);
                    mVar.f36206i = new l(mVar.u.capacity());
                    if (length == 0 && length2 == 0) {
                        mVar.f36202e = 12;
                        return;
                    } else {
                        k(mVar, length, length2);
                        return;
                    }
                } catch (IOException e10) {
                    Log.e("FastKV", str2, e10);
                    q(mVar);
                    r(mVar, file, file2);
                    return;
                }
            }
            Log.e("FastKV", str2, new Exception("open file failed"));
            q(mVar);
        } catch (Exception e11) {
            Log.e("FastKV", str2, e11);
            n(mVar);
            q(mVar);
        }
    }

    public static boolean i(m mVar) {
        String str = mVar.f36198a;
        StringBuilder sb2 = new StringBuilder();
        String str2 = mVar.f36199b;
        File file = new File(str, a0.a.c(sb2, str2, ".kvc"));
        File file2 = new File(str, a9.a.d(str2, ".tmp"));
        boolean z10 = false;
        try {
            if (!file.exists()) {
                file = file2.exists() ? file2 : null;
            }
            if (file != null) {
                if (!j(mVar, file)) {
                    n(mVar);
                    c(mVar);
                    return false;
                }
                if (mVar.f36219x == 0) {
                    if (!s(mVar, mVar.f36206i)) {
                        mVar.f36219x = 1;
                        return false;
                    }
                    d7.j.i(mVar, "recover from c file");
                    try {
                        c(mVar);
                        return true;
                    } catch (Exception e10) {
                        e = e10;
                        z10 = true;
                        Log.e("FastKV", str2, e);
                        return z10;
                    }
                }
            } else if (mVar.f36219x != 0) {
                File file3 = new File(str, str2 + ".kva");
                File file4 = new File(str, str2 + ".kvb");
                if (file3.exists() && file4.exists()) {
                    r(mVar, file3, file4);
                }
            }
            return false;
        } catch (Exception e11) {
            e = e11;
        }
    }

    public static boolean j(m mVar, File file) throws IOException {
        long length = file.length();
        if (length != 0 && length < 268435456) {
            int i10 = (int) length;
            int iE = e(m.B, i10);
            l lVar = mVar.f36206i;
            if (lVar == null || lVar.f36195b.length != iE) {
                lVar = new l(new byte[iE], 0);
                mVar.f36206i = lVar;
            } else {
                lVar.f36196c = 0;
            }
            s.g(file, lVar.f36195b, i10);
            int iC = lVar.c();
            if (iC >= 0) {
                int i11 = (-1073741825) & iC;
                boolean z10 = (iC & 1073741824) != 0;
                long jE = lVar.e(lVar.f36196c);
                lVar.f36196c += 8;
                mVar.f36202e = i11 + 12;
                if (i11 >= 0 && i11 <= i10 - 12 && jE == lVar.b(12, i11) && k.c(mVar, z10)) {
                    mVar.f36203f = jE;
                    return true;
                }
            }
        }
        return false;
    }

    public static void k(m mVar, long j, long j10) {
        long j11;
        MappedByteBuffer mappedByteBuffer = mVar.u;
        String str = mVar.f36199b;
        int i10 = mappedByteBuffer.getInt();
        int i11 = i10 & (-1073741825);
        boolean z10 = (i10 & 1073741824) != 0;
        long j12 = mVar.u.getLong();
        int i12 = mVar.f36217v.getInt();
        int i13 = (-1073741825) & i12;
        boolean z11 = (1073741824 & i12) != 0;
        long j13 = mVar.f36217v.getLong();
        if (i11 < 0) {
            j11 = 12;
        } else if (i11 <= j - 12) {
            mVar.f36202e = i11 + 12;
            mVar.u.rewind();
            j11 = 12;
            mVar.u.get(mVar.f36206i.f36195b, 0, mVar.f36202e);
            if (j12 == mVar.f36206i.b(12, i11) && k.c(mVar, z10)) {
                mVar.f36203f = j12;
                if (j == j10) {
                    byte[] bArr = new byte[mVar.f36202e];
                    mVar.f36217v.rewind();
                    mVar.f36217v.get(bArr, 0, mVar.f36202e);
                    byte[] bArr2 = mVar.f36206i.f36195b;
                    for (int i14 = 0; i14 < mVar.f36202e; i14++) {
                        if (bArr2[i14] == bArr[i14]) {
                        }
                    }
                    return;
                }
                Log.w("FastKV", str, new Exception("B file error"));
                b(mVar, mVar.u, mVar.f36217v, mVar.f36202e);
                return;
            }
        } else {
            j11 = 12;
        }
        if (i13 >= 0 && i13 <= j10 - j11) {
            mVar.f36204g.clear();
            mVar.f36211o = 0;
            mVar.f36212p.clear();
            mVar.f36202e = i13 + 12;
            if (mVar.f36206i.f36195b.length != mVar.f36217v.capacity()) {
                mVar.f36206i = new l(mVar.f36217v.capacity());
            }
            mVar.f36217v.rewind();
            mVar.f36217v.get(mVar.f36206i.f36195b, 0, mVar.f36202e);
            if (j13 == mVar.f36206i.b(12, i13) && k.c(mVar, z11)) {
                Log.w("FastKV", str, new Exception("A file error"));
                b(mVar, mVar.f36217v, mVar.u, mVar.f36202e);
                mVar.f36203f = j13;
                return;
            }
        }
        d7.j.g(mVar, "both files error");
        a(mVar);
    }

    public static MappedByteBuffer l(FileChannel fileChannel, int i10) {
        try {
            MappedByteBuffer map = fileChannel.map(FileChannel.MapMode.READ_WRITE, 0L, i10);
            map.order(ByteOrder.LITTLE_ENDIAN);
            return map;
        } catch (IOException unused) {
            return null;
        }
    }

    public static void m(m mVar, MappedByteBuffer mappedByteBuffer) throws IOException {
        MappedByteBuffer mappedByteBufferL;
        int iCapacity = mappedByteBuffer.capacity();
        int i10 = m.B;
        if (iCapacity != i10) {
            FileChannel fileChannel = mappedByteBuffer == mVar.u ? mVar.f36215s : mVar.f36216t;
            try {
                fileChannel.truncate(i10);
                mappedByteBufferL = l(fileChannel, i10);
            } catch (IOException unused) {
                mappedByteBufferL = null;
            }
            if (mappedByteBufferL == null) {
                throw new IOException("Failed to truncate and remap buffer");
            }
            if (mappedByteBuffer == mVar.u) {
                mVar.u = mappedByteBufferL;
            } else {
                mVar.f36217v = mappedByteBufferL;
            }
            mappedByteBuffer = mappedByteBufferL;
        }
        mappedByteBuffer.putInt(0, mVar.f36201d != null ? 1073741824 : 0);
        mappedByteBuffer.putLong(4, 0L);
    }

    public static void n(m mVar) {
        mVar.f36202e = 12;
        mVar.f36203f = 0L;
        mVar.f36204g.clear();
        mVar.f36211o = 0;
        mVar.f36212p.clear();
        l lVar = mVar.f36206i;
        if (lVar == null || lVar.f36195b.length != m.B) {
            mVar.f36206i = new l(m.B);
        } else {
            lVar.n(4, 0L);
        }
        mVar.f36206i.m(0, mVar.f36201d != null ? 1073741824 : 0);
    }

    public static void o(m mVar) {
        File[] fileArrListFiles;
        MappedByteBuffer mappedByteBuffer;
        xb.b bVar;
        xb.b[] bVarArr = (xb.b[]) mVar.f36200c.values().toArray(new xb.b[mVar.f36200c.size()]);
        String str = "temp_" + mVar.f36199b;
        m mVar2 = new m(mVar.f36198a, str, bVarArr, mVar.f36201d, 2);
        synchronized (mVar2) {
            mVar2.f36220y = false;
        }
        ArrayList arrayList = new ArrayList();
        for (Map.Entry<String, b> entry : mVar.f36204g.entrySet()) {
            String key = entry.getKey();
            b value = entry.getValue();
            if (value instanceof i) {
                i iVar = (i) value;
                if (iVar.f36193e) {
                    arrayList.add((String) iVar.f36190b);
                    String strG = g(mVar, iVar, null);
                    if (strG != null) {
                        mVar2.putString(key, strG);
                    }
                } else {
                    mVar2.putString(key, (String) iVar.f36190b);
                }
            } else if (value instanceof c) {
                mVar2.putBoolean(key, ((c) value).f36184b);
            } else if (value instanceof f) {
                mVar2.putInt(key, ((f) value).f36187b);
            } else if (value instanceof g) {
                mVar2.putLong(key, ((g) value).f36188b);
            } else if (value instanceof e) {
                mVar2.putFloat(key, ((e) value).f36186b);
            } else if (value instanceof d) {
                mVar2.i(key, ((d) value).f36185b);
            } else if (value instanceof a) {
                a aVar = (a) value;
                if (aVar.f36193e) {
                    arrayList.add((String) aVar.f36190b);
                    byte[] bArrD = d(mVar, aVar, null);
                    if (bArrD != null) {
                        mVar2.h(key, bArrD);
                    }
                } else {
                    mVar2.h(key, (byte[]) aVar.f36190b);
                }
            } else if (value instanceof h) {
                h hVar = (h) value;
                if (hVar.f36193e) {
                    arrayList.add((String) hVar.f36190b);
                    Object objF = f(mVar, hVar, null);
                    if (objF != null && (bVar = hVar.f36189f) != null) {
                        mVar2.j(key, objF, bVar);
                    }
                } else {
                    xb.b bVar2 = hVar.f36189f;
                    if (bVar2 != null) {
                        mVar2.j(key, hVar.f36190b, bVar2);
                    }
                }
            }
        }
        mVar2.contains("");
        mVar.f36206i = mVar2.f36206i;
        mVar.f36203f = mVar2.f36203f;
        mVar.f36202e = mVar2.f36202e;
        mVar.f36211o = 0;
        mVar.f36212p.clear();
        mVar.f36204g.clear();
        mVar.f36204g.putAll(mVar2.f36204g);
        l lVar = mVar2.f36206i;
        if (mVar.f36219x == 0) {
            int length = lVar.f36195b.length;
            MappedByteBuffer mappedByteBuffer2 = mVar.u;
            if (mappedByteBuffer2 != null && mappedByteBuffer2.capacity() == length && (mappedByteBuffer = mVar.f36217v) != null && mappedByteBuffer.capacity() == length) {
                mVar.u.position(0);
                mVar.u.put(lVar.f36195b, 0, mVar.f36202e);
                mVar.f36217v.position(0);
                mVar.f36217v.put(lVar.f36195b, 0, mVar.f36202e);
            } else if (!s(mVar, lVar)) {
                mVar.f36219x = 1;
            }
        }
        if (mVar.f36219x != 0) {
            t(mVar);
        }
        File file = new File(mVar.f36198a, str);
        String str2 = mVar.f36198a + mVar.f36199b;
        if (file.isDirectory() && (fileArrListFiles = file.listFiles()) != null) {
            for (File file2 : fileArrListFiles) {
                try {
                    s.f(file2, new File(str2, file2.getName()));
                } catch (Exception unused) {
                }
            }
        }
        s.b(file);
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayList.get(i10);
            i10++;
            s.b(new File(str2, (String) obj));
        }
        mVar.f36209m = false;
    }

    public static long p(int i10, long j) {
        int i11 = (i10 & 7) << 3;
        return (j >>> (64 - i11)) | (j << i11);
    }

    public static void q(m mVar) {
        mVar.f36219x = 1;
        s.a(mVar.f36215s);
        s.a(mVar.f36216t);
        mVar.f36215s = null;
        mVar.f36216t = null;
        mVar.u = null;
        mVar.f36217v = null;
    }

    public static void r(m mVar, File file, File file2) {
        String str = mVar.f36199b;
        try {
            if (j(mVar, file)) {
                return;
            }
        } catch (IOException e10) {
            Log.w("FastKV", str, e10);
        }
        n(mVar);
        try {
            if (j(mVar, file2)) {
                return;
            }
        } catch (IOException e11) {
            Log.w("FastKV", str, e11);
        }
        n(mVar);
    }

    public static boolean s(m mVar, l lVar) {
        RandomAccessFile randomAccessFile;
        RandomAccessFile randomAccessFile2;
        String str = mVar.f36199b;
        String str2 = mVar.f36198a;
        try {
            int length = lVar.f36195b.length;
            File file = new File(str2, str + ".kva");
            File file2 = new File(str2, str + ".kvb");
            if (!s.e(file) || !s.e(file2)) {
                throw new Exception("open file failed");
            }
            randomAccessFile = new RandomAccessFile(file, "rw");
            long j = length;
            try {
                randomAccessFile.setLength(j);
                FileChannel channel = randomAccessFile.getChannel();
                mVar.f36215s = channel;
                FileChannel.MapMode mapMode = FileChannel.MapMode.READ_WRITE;
                MappedByteBuffer map = channel.map(mapMode, 0L, j);
                mVar.u = map;
                ByteOrder byteOrder = ByteOrder.LITTLE_ENDIAN;
                map.order(byteOrder);
                mVar.u.put(lVar.f36195b, 0, mVar.f36202e);
                randomAccessFile2 = new RandomAccessFile(file2, "rw");
                try {
                    randomAccessFile2.setLength(j);
                    FileChannel channel2 = randomAccessFile2.getChannel();
                    mVar.f36216t = channel2;
                    MappedByteBuffer map2 = channel2.map(mapMode, 0L, j);
                    mVar.f36217v = map2;
                    map2.order(byteOrder);
                    mVar.f36217v.put(lVar.f36195b, 0, mVar.f36202e);
                    return true;
                } catch (Exception e10) {
                    e = e10;
                    s.a(randomAccessFile);
                    s.a(randomAccessFile2);
                    mVar.f36215s = null;
                    mVar.f36216t = null;
                    mVar.u = null;
                    mVar.f36217v = null;
                    Log.e("FastKV", str, e);
                    return false;
                }
            } catch (Exception e11) {
                e = e11;
                randomAccessFile2 = null;
            }
        } catch (Exception e12) {
            e = e12;
            randomAccessFile = null;
            randomAccessFile2 = null;
        }
    }

    public static boolean t(m mVar) {
        String str = mVar.f36199b;
        String str2 = mVar.f36198a;
        try {
            File file = new File(str2, str + ".tmp");
            if (!s.e(file)) {
                return false;
            }
            RandomAccessFile randomAccessFile = new RandomAccessFile(file, "rw");
            try {
                randomAccessFile.setLength(mVar.f36202e);
                randomAccessFile.write(mVar.f36206i.f36195b, 0, mVar.f36202e);
                randomAccessFile.getFD().sync();
                randomAccessFile.close();
                File file2 = new File(str2, str + ".kvc");
                if (!(file.renameTo(file2) || ((!file2.exists() || file2.delete()) && file.renameTo(file2)))) {
                    Log.w("FastKV", str, new Exception("rename failed"));
                    return false;
                }
                ArrayList arrayList = mVar.f36208l;
                if (!arrayList.isEmpty()) {
                    int size = arrayList.size();
                    int i10 = 0;
                    while (i10 < size) {
                        Object obj = arrayList.get(i10);
                        i10++;
                        n.a().execute(new cb.e(4, mVar, (String) obj));
                    }
                    arrayList.clear();
                }
                return true;
            } catch (Throwable th2) {
                try {
                    randomAccessFile.close();
                } catch (Throwable th3) {
                    th2.addSuppressed(th3);
                }
                throw th2;
            }
        } catch (Exception e10) {
            Log.e("FastKV", str, e10);
            return false;
        }
    }
}
