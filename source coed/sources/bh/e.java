package bh;

import ag.v;
import ag.w;
import ah.e2;
import ah.p2;
import ah.z2;
import androidx.lifecycle.s;
import cc.r;
import java.io.BufferedInputStream;
import java.io.ByteArrayInputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.InputStream;
import java.io.RandomAccessFile;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.concurrent.locks.ReentrantLock;
import oe.g;
import oe.m;
import wc.f;
import wc.q;
import xa.k;
import xc.l;
import xc.n;

/* JADX INFO: loaded from: classes4.dex */
public final class e extends a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final byte[] f4700e = {-34, -83, -54, -2, -66, -17, -70, -66};

    public static void c(eg.d dVar, File file) {
        byte[] bArrF;
        byte[] bArrF2;
        byte[] bArrF3;
        byte[] bArrF4;
        ArrayList arrayList = new ArrayList();
        String[] strArr = k.f36809a;
        File file2 = new File(file, ah.a.f(23313082482688L, strArr));
        if (!file2.exists()) {
            file2 = null;
        }
        if (file2 != null && (bArrF4 = f(file2)) != null) {
            g(dVar, ah.a.f(23373212024832L, strArr), bArrF4);
            arrayList.add(file2);
        }
        File file3 = new File(file, ah.a.f(23416161697792L, strArr));
        if (!file3.exists()) {
            file3 = null;
        }
        if (file3 != null && (bArrF3 = f(file3)) != null) {
            g(dVar, ah.a.f(23476291239936L, strArr), bArrF3);
            arrayList.add(file3);
        }
        File file4 = new File(file, ah.a.f(23532125814784L, strArr));
        if (!file4.exists()) {
            file4 = null;
        }
        if (file4 != null && (bArrF2 = f(file4)) != null) {
            g(dVar, ah.a.f(23575075487744L, strArr), bArrF2);
            arrayList.add(file4);
        }
        File file5 = new File(file, ah.a.f(23630910062592L, strArr));
        if (!file5.exists()) {
            file5 = null;
        }
        if (file5 != null && (bArrF = f(file5)) != null) {
            g(dVar, ah.a.f(23678154702848L, strArr), bArrF);
            arrayList.add(file5);
        }
        File[] fileArrListFiles = file.listFiles();
        int i10 = 0;
        if (fileArrListFiles != null) {
            ArrayList arrayList2 = new ArrayList();
            for (File file6 : fileArrListFiles) {
                String name = file6.getName();
                ah.a.f(23738284244992L, strArr);
                if (l.w(name, ah.a.f(23794118819840L, strArr), false)) {
                    String name2 = file6.getName();
                    ah.a.f(23832773525504L, strArr);
                    if (l.q(name2, ah.a.f(23888608100352L, strArr), false)) {
                        arrayList2.add(file6);
                    }
                }
            }
            int size = arrayList2.size();
            int i11 = 0;
            while (i11 < size) {
                Object obj = arrayList2.get(i11);
                i11++;
                File file7 = (File) obj;
                String name3 = file7.getName();
                ah.a.f(23914377904128L, strArr);
                String strS = n.S(n.R(name3, ah.a.f(23970212478976L, strArr)), ah.a.f(24008867184640L, strArr));
                byte[] bArrF5 = f(file7);
                if (bArrF5 != null) {
                    byte[] bArr = new byte[bArrF5.length + 1];
                    bArr[0] = 1;
                    System.arraycopy(bArrF5, 0, bArr, 1, bArrF5.length);
                    dVar.j("fs/knch/" + strS, bArr, null);
                    arrayList.add(file7);
                }
            }
        }
        int size2 = arrayList.size();
        while (i10 < size2) {
            Object obj2 = arrayList.get(i10);
            i10++;
            ((File) obj2).delete();
        }
    }

    public static byte[] f(File file) {
        try {
            BufferedInputStream bufferedInputStream = new BufferedInputStream(new FileInputStream(file));
            try {
                InputStream inputStreamW = w.w(bufferedInputStream);
                byte[] bArrN = inputStreamW != null ? s.n(inputStreamW) : null;
                bufferedInputStream.close();
                return bArrN;
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    jd.a.c(bufferedInputStream, th2);
                    throw th3;
                }
            }
        } catch (Exception unused) {
            return null;
        }
    }

    public static void g(eg.d dVar, String str, byte[] bArr) {
        byte[] bArrA = new cg.w((fg.c) null, (Map) null, new cg.s(bArr), 7).a();
        if (bArrA == null) {
            return;
        }
        dVar.j(str, bArrA, null);
    }

    @Override // bh.a
    public final void b() {
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        File filesDir = studio.scillarium.ottnavigator.b.a.a().getFilesDir();
        String[] strArr = k.f36809a;
        eg.d dVar = new eg.d(new File(filesDir, ah.a.f(23231478104064L, strArr)), true);
        ReentrantLock reentrantLock = dVar.f22604d;
        try {
            c(dVar, filesDir);
            d(dVar, filesDir);
            reentrantLock.lock();
            try {
                try {
                    RandomAccessFile randomAccessFile = dVar.f22613n;
                    if (randomAccessFile != null) {
                        randomAccessFile.close();
                    }
                } catch (Throwable th2) {
                    reentrantLock.unlock();
                    throw th2;
                }
            } catch (Exception unused) {
            }
            dVar.f22613n = null;
            reentrantLock.unlock();
            File file = new File(filesDir, ah.a.f(23257247907840L, strArr));
            if (file.exists()) {
                nc.d.w(file);
            }
            File file2 = new File(filesDir, ah.a.f(23278722744320L, strArr));
            if (file2.exists()) {
                nc.d.w(file2);
                e2.f761a.getClass();
                p2 p2Var = e2.f764d;
                String strF = ah.a.f(23295902613504L, strArr);
                p2Var.getClass();
                cg.k.l(strF, null);
            }
        } catch (Throwable th3) {
            reentrantLock.lock();
            try {
                try {
                    RandomAccessFile randomAccessFile2 = dVar.f22613n;
                    if (randomAccessFile2 != null) {
                        randomAccessFile2.close();
                    }
                } finally {
                    reentrantLock.unlock();
                }
            } catch (Exception unused2) {
            }
            dVar.f22613n = null;
            throw th3;
        }
    }

    public final void d(eg.d dVar, File file) {
        File file2 = new File(file, ah.a.f(24034636988416L, k.f36809a));
        if (file2.exists()) {
            f.a aVar = new f.a(q.B(new nc.b(file2, nc.c.f28972a), new z2(1)));
            while (aVar.hasNext()) {
                try {
                    for (Map.Entry entry : e((File) aVar.next()).entrySet()) {
                        dVar.j((String) entry.getKey(), (byte[]) entry.getValue(), null);
                    }
                } catch (Exception unused) {
                }
            }
        }
    }

    public final LinkedHashMap e(File file) {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        try {
            FileInputStream fileInputStream = new FileInputStream(file);
            try {
                byte[] bArrV = w.v(v.f619a, s.n(fileInputStream));
                if (bArrV == null) {
                    fileInputStream.close();
                    return linkedHashMap;
                }
                int length = bArrV.length;
                int i10 = 0;
                int i11 = 0;
                while (i10 < length) {
                    bArrV[i11] = (byte) (bArrV[i10] ^ this.f4700e[i11 % 8]);
                    i10++;
                    i11++;
                }
                ByteArrayInputStream byteArrayInputStream = new ByteArrayInputStream(bArrV);
                try {
                    m mVarB = g.b(byteArrayInputStream);
                    try {
                        int iR = mVarB.r();
                        for (int i12 = 0; i12 < iR; i12++) {
                            String strG = mVarB.G();
                            byte[] bArr = new byte[mVarB.s()];
                            mVarB.p(bArr);
                            linkedHashMap.put(strG, bArr);
                        }
                        r rVar = r.f5602a;
                        mVarB.close();
                        byteArrayInputStream.close();
                        fileInputStream.close();
                        return linkedHashMap;
                    } catch (Throwable th2) {
                        try {
                            throw th2;
                        } catch (Throwable th3) {
                            jd.a.c(mVarB, th2);
                            throw th3;
                        }
                    }
                } catch (Throwable th4) {
                    try {
                        throw th4;
                    } catch (Throwable th5) {
                        jd.a.c(byteArrayInputStream, th4);
                        throw th5;
                    }
                }
            } catch (Throwable th6) {
                try {
                    throw th6;
                } catch (Throwable th7) {
                    jd.a.c(fileInputStream, th6);
                    throw th7;
                }
            }
        } catch (Exception unused) {
            return linkedHashMap;
        }
        return linkedHashMap;
    }
}
