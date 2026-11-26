package k7;

import android.graphics.Path;
import android.graphics.Typeface;
import android.view.View;
import com.google.android.exoplayer2.metadata.Metadata;
import java.io.Closeable;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.util.Arrays;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public abstract class c implements qe.k {
    public static void g(Closeable closeable) {
        if (closeable != null) {
            try {
                closeable.close();
            } catch (IOException unused) {
                cc.f.b("IOUtil", "closeSecure IOException");
            }
        }
    }

    public static final void m(short[] sArr) {
        Arrays.fill(sArr, (short) 1024);
    }

    @Override // qe.k
    public boolean c() {
        return false;
    }

    @Override // qe.k
    public boolean e() {
        return true;
    }

    @Override // qe.k
    public boolean f() {
        return true;
    }

    public Metadata h(y5.b bVar) {
        ByteBuffer byteBuffer = bVar.f22713c;
        byteBuffer.getClass();
        d7.a.b(byteBuffer.position() == 0 && byteBuffer.hasArray() && byteBuffer.arrayOffset() == 0);
        if (bVar.g(Integer.MIN_VALUE)) {
            return null;
        }
        return i(bVar, byteBuffer);
    }

    public abstract Metadata i(y5.b bVar, ByteBuffer byteBuffer);

    public ee.a j(ce.a aVar) {
        if (aVar.u == null) {
            aVar.u = new ce.a(aVar);
        }
        ce.a aVar2 = aVar.u;
        zd.b bVar = (zd.b) this;
        synchronized (bVar) {
            ee.a aVar3 = (ee.a) bVar.f37588d.get(aVar2);
            if (aVar3 == null) {
                bVar.f37585a++;
                return null;
            }
            ce.a aVar4 = aVar3.f22581a;
            long j = aVar4.f5813t;
            if (j < 0) {
                aVar4.f5813t = Long.MAX_VALUE;
                Iterator<le.u<? extends le.h>> it = aVar4.f5805l.iterator();
                while (it.hasNext()) {
                    aVar4.f5813t = Math.min(aVar4.f5813t, it.next().f27850e);
                }
                j = aVar4.f5813t;
            }
            if ((Math.min(j, Long.MAX_VALUE) * 1000) + aVar4.f5810q >= System.currentTimeMillis()) {
                bVar.f37587c++;
                return aVar3;
            }
            bVar.f37585a++;
            bVar.f37586b++;
            bVar.f37588d.remove(aVar2);
            return null;
        }
    }

    public abstract Path k(float f10, float f11, float f12, float f13);

    public abstract float l(l9.o oVar);

    public abstract View n(int i10);

    public abstract void o(int i10);

    public abstract void p(Typeface typeface, boolean z10);

    public abstract boolean q();

    public abstract void r(l9.o oVar, float f10);
}
