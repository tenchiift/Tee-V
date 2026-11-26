package ag;

import ah.h2;
import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import androidx.fragment.app.FragmentActivity;
import com.github.luben.zstd.Zstd;
import com.github.luben.zstd.ZstdInputStream;
import com.github.luben.zstd.ZstdOutputStream;
import com.huawei.hms.ads.jsb.constant.Constant;
import j$.util.DesugarCollections;
import java.io.BufferedInputStream;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.Arrays;
import java.util.ConcurrentModificationException;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Set;
import java.util.zip.GZIPInputStream;
import java.util.zip.GZIPOutputStream;
import kg.g3;
import kg.m2;
import kg.v1;
import kg.z0;
import org.iq80.snappy.CorruptionException;
import org.iq80.snappy.Snappy;
import studio.scillarium.ottnavigator.PlayerActivity;
import t0.q0;

/* JADX INFO: loaded from: classes.dex */
public class w implements q0 {
    public static final z0 d(int i10, g3 g3Var) {
        return new z0(false, new h2(i10, 1), null, null, new m2(15), null, null, g3Var, null, new v1(20), null, null, null, null, null, null, false, null, false, false, false, false, 8387949);
    }

    public static final int e(v.b bVar, Object obj, int i10) {
        int i11 = bVar.f34865c;
        if (i11 == 0) {
            return -1;
        }
        try {
            int iA = w.a.a(bVar.f34863a, i11, i10);
            if (iA < 0 || kotlin.jvm.internal.l.a(obj, bVar.f34864b[iA])) {
                return iA;
            }
            int i12 = iA + 1;
            while (i12 < i11 && bVar.f34863a[i12] == i10) {
                if (kotlin.jvm.internal.l.a(obj, bVar.f34864b[i12])) {
                    return i12;
                }
                i12++;
            }
            for (int i13 = iA - 1; i13 >= 0 && bVar.f34863a[i13] == i10; i13--) {
                if (kotlin.jvm.internal.l.a(obj, bVar.f34864b[i13])) {
                    return i13;
                }
            }
            return ~i12;
        } catch (IndexOutOfBoundsException unused) {
            throw new ConcurrentModificationException();
        }
    }

    public static boolean h(String str) {
        j2.a.b bVar = j2.r.f25505a;
        Set<j2.i> setUnmodifiableSet = DesugarCollections.unmodifiableSet(j2.a.f25490c);
        HashSet hashSet = new HashSet();
        for (j2.i iVar : setUnmodifiableSet) {
            if (iVar.a().equals(str)) {
                hashSet.add(iVar);
            }
        }
        if (hashSet.isEmpty()) {
            throw new RuntimeException("Unknown feature ".concat(str));
        }
        Iterator it = hashSet.iterator();
        while (it.hasNext()) {
            if (((j2.i) it.next()).isSupported()) {
                return true;
            }
        }
        return false;
    }

    public static wc.i i(pc.p pVar) {
        wc.i iVar = new wc.i();
        iVar.f36254d = androidx.appcompat.widget.i.i(iVar, iVar, pVar);
        return iVar;
    }

    public static void l(k7.c cVar, FileOutputStream fileOutputStream, pc.l lVar) throws IOException {
        if (cVar instanceof s) {
            lVar.invoke(fileOutputStream);
            return;
        }
        if (cVar instanceof q) {
            GZIPOutputStream gZIPOutputStream = new GZIPOutputStream(fileOutputStream);
            try {
                lVar.invoke(gZIPOutputStream);
                cc.r rVar = cc.r.f5602a;
                gZIPOutputStream.close();
                return;
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    jd.a.c(gZIPOutputStream, th2);
                    throw th3;
                }
            }
        }
        if (cVar instanceof r) {
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(1024);
            lVar.invoke(byteArrayOutputStream);
            fileOutputStream.write(byteArrayOutputStream.toByteArray());
            return;
        }
        boolean z10 = cVar instanceof t;
        if (z10 || (cVar instanceof u)) {
            qe.d0 d0Var = new qe.d0(fileOutputStream, new qe.r(z10 ? 2 : 6));
            try {
                lVar.invoke(d0Var);
                cc.r rVar2 = cc.r.f5602a;
                d0Var.close();
                return;
            } catch (Throwable th4) {
                try {
                    throw th4;
                } catch (Throwable th5) {
                    jd.a.c(d0Var, th4);
                    throw th5;
                }
            }
        }
        if (!(cVar instanceof v)) {
            throw new cc.h();
        }
        ZstdOutputStream zstdOutputStream = new ZstdOutputStream(fileOutputStream);
        try {
            lVar.invoke(zstdOutputStream);
            cc.r rVar3 = cc.r.f5602a;
            zstdOutputStream.close();
        } catch (Throwable th6) {
            try {
                throw th6;
            } catch (Throwable th7) {
                jd.a.c(zstdOutputStream, th6);
                throw th7;
            }
        }
    }

    public static byte[] m(k7.c cVar, byte[] bArr) throws IOException {
        if (cVar instanceof s) {
            return Arrays.copyOf(bArr, bArr.length);
        }
        if (cVar instanceof q) {
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(bArr.length);
            GZIPOutputStream gZIPOutputStream = new GZIPOutputStream(byteArrayOutputStream);
            try {
                gZIPOutputStream.write(bArr);
                cc.r rVar = cc.r.f5602a;
                gZIPOutputStream.close();
                return byteArrayOutputStream.toByteArray();
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    jd.a.c(gZIPOutputStream, th2);
                    throw th3;
                }
            }
        }
        if (cVar instanceof r) {
            return Snappy.compress(bArr);
        }
        boolean z10 = cVar instanceof t;
        if (!z10 && !(cVar instanceof u)) {
            if (cVar instanceof v) {
                return Zstd.compress(bArr);
            }
            throw new cc.h();
        }
        ByteArrayOutputStream byteArrayOutputStream2 = new ByteArrayOutputStream(bArr.length / 10);
        qe.d0 d0Var = new qe.d0(byteArrayOutputStream2, new qe.r(z10 ? 2 : 6));
        try {
            d0Var.write(bArr);
            cc.r rVar2 = cc.r.f5602a;
            d0Var.close();
            return byteArrayOutputStream2.toByteArray();
        } catch (Throwable th4) {
            try {
                throw th4;
            } catch (Throwable th5) {
                jd.a.c(d0Var, th4);
                throw th5;
            }
        }
    }

    public static final cc.j n(kd.j jVar) {
        String strB = jVar.b("USN");
        if (strB == null || strB.length() == 0 || !xc.l.w(strB, Constant.MAP_KEY_UUID, false)) {
            return new cc.j("", "");
        }
        int iH = xc.n.H(strB, "::", 0, false, 6);
        return iH < 0 ? new cc.j(strB, "") : new cc.j(strB.substring(0, iH), strB.substring(iH + 2));
    }

    public static void q(pc.p pVar, zc.a aVar, zc.a aVar2) {
        try {
            ed.i.a(androidx.appcompat.widget.i.n(androidx.appcompat.widget.i.i(aVar, aVar2, pVar)), cc.r.f5602a);
        } catch (Throwable th2) {
            aVar2.resumeWith(new cc.k.a(th2));
            throw th2;
        }
    }

    public static InputStream u(k7.c cVar, BufferedInputStream bufferedInputStream) {
        if (kotlin.jvm.internal.l.a(cVar, s.f616a)) {
            return bufferedInputStream;
        }
        if (kotlin.jvm.internal.l.a(cVar, q.f614a)) {
            return new GZIPInputStream(bufferedInputStream);
        }
        if (kotlin.jvm.internal.l.a(cVar, r.f615a)) {
            byte[] bArrN = androidx.lifecycle.s.n(bufferedInputStream);
            return new ByteArrayInputStream(Snappy.uncompress(bArrN, 0, bArrN.length));
        }
        if (kotlin.jvm.internal.l.a(cVar, t.f617a) || kotlin.jvm.internal.l.a(cVar, u.f618a)) {
            return new qe.c0(bufferedInputStream);
        }
        if (kotlin.jvm.internal.l.a(cVar, v.f619a)) {
            return new ZstdInputStream(bufferedInputStream);
        }
        throw new cc.h();
    }

    public static byte[] v(k7.c cVar, byte[] bArr) {
        if (cVar instanceof s) {
            return Arrays.copyOf(bArr, bArr.length);
        }
        if (cVar instanceof q) {
            return androidx.lifecycle.s.n(new GZIPInputStream(new ByteArrayInputStream(bArr)));
        }
        if (!(cVar instanceof r)) {
            if ((cVar instanceof t) || kotlin.jvm.internal.l.a(cVar, u.f618a)) {
                return androidx.lifecycle.s.n(new qe.c0(new ByteArrayInputStream(bArr)));
            }
            if (cVar instanceof v) {
                return androidx.lifecycle.s.n(new ZstdInputStream(new ByteArrayInputStream(bArr)));
            }
            throw new cc.h();
        }
        if (bArr.length == 0) {
            return bArr;
        }
        int uncompressedLength = Snappy.getUncompressedLength(bArr, 0);
        if (uncompressedLength <= 1000000 || ((uncompressedLength <= 10000000 || Runtime.getRuntime().maxMemory() >= Runtime.getRuntime().totalMemory() + ((long) uncompressedLength)) && uncompressedLength <= bArr.length * 100)) {
            try {
                return Snappy.uncompress(bArr, 0, bArr.length);
            } catch (IndexOutOfBoundsException e10) {
                g0.b(e10, null);
            } catch (CorruptionException e11) {
                g0.b(e11, null);
            }
        }
        return null;
    }

    public static InputStream w(BufferedInputStream bufferedInputStream) {
        try {
            bufferedInputStream.mark(6);
            int i10 = bufferedInputStream.read();
            int i11 = bufferedInputStream.read();
            int i12 = bufferedInputStream.read();
            int i13 = bufferedInputStream.read();
            int i14 = bufferedInputStream.read();
            int i15 = bufferedInputStream.read();
            bufferedInputStream.reset();
            if (i10 == 40 && i11 == 181 && i12 == 47 && i13 == 253) {
                return u(v.f619a, bufferedInputStream);
            }
            return (i10 == 253 && i11 == 55 && i12 == 122 && i13 == 88 && i14 == 90 && i15 == 0) ? u(u.f618a, bufferedInputStream) : bufferedInputStream;
        } catch (IOException unused) {
            return null;
        }
    }

    @Override // t0.q0
    public void a() {
    }

    @Override // t0.q0
    public void c() {
    }

    public void f(Context context) {
    }

    public void g() {
    }

    public void j() {
    }

    public void k(View view, FragmentActivity fragmentActivity, boolean z10) {
    }

    public View o(ViewGroup viewGroup, FragmentActivity fragmentActivity) {
        return null;
    }

    public void p() {
    }

    public void r(PlayerActivity playerActivity) {
    }

    public void s() {
    }

    public void t() {
    }

    public void x(kd.p pVar) {
    }
}
