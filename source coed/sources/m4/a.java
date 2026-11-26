package m4;

import androidx.appcompat.view.menu.r;
import b5.m;
import com.applovin.shadow.okio.Utf8;
import com.google.android.exoplayer.MediaFormat;
import i4.j;
import i4.l;
import java.io.IOException;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class a extends f {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public b5.f f28062f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public b5.e f28063g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f28064h;

    @Override // m4.f
    public final int b(i4.b bVar, j jVar) throws InterruptedException, IOException {
        int i10;
        long j = bVar.f24215c;
        c cVar = this.f28085c;
        m mVar = this.f28084b;
        if (!cVar.a(bVar, mVar)) {
            return -1;
        }
        byte[] bArr = mVar.f4523a;
        b5.f fVar = this.f28062f;
        if (fVar == null) {
            this.f28062f = new b5.f(bArr);
            byte[] bArrCopyOfRange = Arrays.copyOfRange(bArr, 9, mVar.f4525c);
            bArrCopyOfRange[4] = -128;
            List listSingletonList = Collections.singletonList(bArrCopyOfRange);
            b5.f fVar2 = this.f28062f;
            int i11 = fVar2.f4466e;
            int i12 = fVar2.f4464c;
            this.f28086d.h(MediaFormat.f(null, "audio/x-flac", i11 * i12, -1, (fVar2.f4467f * 1000000) / ((long) i12), fVar2.f4465d, i12, listSingletonList, null, -1));
        } else {
            byte b10 = bArr[0];
            if (b10 == -1) {
                if (!this.f28064h) {
                    b5.e eVar = this.f28063g;
                    if (eVar != null) {
                        this.f28087e.d(new b5.d(eVar, fVar.f4464c, j));
                        this.f28063g = null;
                    } else {
                        this.f28087e.d(l.f24286a);
                    }
                    this.f28064h = true;
                }
                this.f28086d.i(mVar.f4525c, mVar);
                mVar.w(0);
                b5.f fVar3 = this.f28062f;
                mVar.x(4);
                long j10 = mVar.f4523a[mVar.f4524b];
                int i13 = 7;
                while (true) {
                    if (i13 >= 0) {
                        int i14 = 1 << i13;
                        if ((((long) i14) & j10) == 0) {
                            if (i13 < 6) {
                                j10 &= (long) (i14 - 1);
                                i10 = 7 - i13;
                                break;
                            }
                            if (i13 == 7) {
                                i10 = 1;
                                break;
                            }
                        } else {
                            i13--;
                        }
                    }
                    i10 = 0;
                    break;
                }
                if (i10 == 0) {
                    throw new NumberFormatException(r.g(j10, "Invalid UTF-8 sequence first byte: "));
                }
                for (int i15 = 1; i15 < i10; i15++) {
                    byte b11 = mVar.f4523a[mVar.f4524b + i15];
                    if ((b11 & 192) != 128) {
                        throw new NumberFormatException(r.g(j10, "Invalid UTF-8 sequence continuation byte: "));
                    }
                    j10 = (j10 << 6) | ((long) (b11 & Utf8.REPLACEMENT_BYTE));
                }
                mVar.f4524b += i10;
                int i16 = fVar3.f4462a;
                if (i16 == fVar3.f4463b) {
                    j10 *= (long) i16;
                }
                this.f28086d.g((j10 * 1000000) / ((long) fVar3.f4464c), 1, mVar.f4525c, 0, null);
            } else if ((b10 & 127) == 3 && this.f28063g == null) {
                mVar.x(1);
                int iP = mVar.p() / 18;
                long[] jArr = new long[iP];
                long[] jArr2 = new long[iP];
                for (int i17 = 0; i17 < iP; i17++) {
                    jArr[i17] = mVar.j();
                    jArr2[i17] = mVar.j();
                    mVar.x(2);
                }
                this.f28063g = new b5.e(jArr, jArr2);
            }
        }
        mVar.t();
        return 0;
    }
}
