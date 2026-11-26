package t5;

import com.applovin.shadow.okio.Utf8;
import com.google.android.exoplayer2.Format;
import com.unity3d.services.UnityAdsConstants;
import d7.x;
import java.util.ArrayList;
import java.util.Arrays;
import org.checkerframework.checker.nullness.qual.EnsuresNonNullIf;
import zc.g0;

/* JADX INFO: loaded from: classes.dex */
public final class g extends h {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final byte[] f34219o = {79, 112, 117, 115, 72, 101, 97, 100};

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f34220n;

    @Override // t5.h
    public final long b(x xVar) {
        int i10;
        int i11;
        byte[] bArr = xVar.f21581a;
        byte b10 = bArr[0];
        int i12 = b10 & 255;
        int i13 = b10 & 3;
        if (i13 != 0) {
            i10 = 2;
            if (i13 != 1 && i13 != 2) {
                i10 = bArr[1] & Utf8.REPLACEMENT_BYTE;
            }
        } else {
            i10 = 1;
        }
        int i14 = i12 >> 3;
        int i15 = i14 & 3;
        if (i14 >= 16) {
            i11 = UnityAdsConstants.RequestPolicy.RETRY_MAX_INTERVAL << i15;
        } else if (i14 >= 12) {
            i11 = 10000 << (i14 & 1);
        } else {
            i11 = i15 == 3 ? 60000 : 10000 << i15;
        }
        return (((long) this.f34229i) * (((long) i10) * ((long) i11))) / 1000000;
    }

    @Override // t5.h
    @EnsuresNonNullIf(expression = {"#3.format"}, result = false)
    public final boolean c(x xVar, long j, h.a aVar) {
        if (this.f34220n) {
            aVar.f34233a.getClass();
            boolean z10 = xVar.d() == 1332770163;
            xVar.A(0);
            return z10;
        }
        byte[] bArrCopyOf = Arrays.copyOf(xVar.f21581a, xVar.f21583c);
        int i10 = bArrCopyOf[9] & 255;
        ArrayList arrayListA = g0.a(bArrCopyOf);
        Format.b bVar = new Format.b();
        bVar.f9448k = "audio/opus";
        bVar.f9460x = i10;
        bVar.f9461y = 48000;
        bVar.f9450m = arrayListA;
        aVar.f34233a = new Format(bVar);
        this.f34220n = true;
        return true;
    }

    @Override // t5.h
    public final void d(boolean z10) {
        super.d(z10);
        if (z10) {
            this.f34220n = false;
        }
    }
}
