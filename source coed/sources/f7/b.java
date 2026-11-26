package f7;

import c5.m;
import com.google.android.exoplayer2.Format;
import d7.j0;
import d7.x;
import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes.dex */
public final class b extends com.google.android.exoplayer2.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final f5.g f22729a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final x f22730b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public long f22731c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public a f22732d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public long f22733e;

    public b() {
        super(6);
        this.f22729a = new f5.g(1, 0);
        this.f22730b = new x();
    }

    @Override // c5.j1, c5.k1
    public final String getName() {
        return "CameraMotionRenderer";
    }

    @Override // com.google.android.exoplayer2.a, c5.h1.b
    public final void handleMessage(int i10, Object obj) throws m {
        if (i10 == 7) {
            this.f22732d = (a) obj;
        } else {
            super.handleMessage(i10, obj);
        }
    }

    @Override // c5.j1
    public final boolean isReady() {
        return true;
    }

    @Override // com.google.android.exoplayer2.a
    public final void onDisabled() {
        a aVar = this.f22732d;
        if (aVar != null) {
            aVar.c();
        }
    }

    @Override // com.google.android.exoplayer2.a
    public final void onPositionReset(long j, boolean z10) {
        this.f22733e = Long.MIN_VALUE;
        a aVar = this.f22732d;
        if (aVar != null) {
            aVar.c();
        }
    }

    @Override // com.google.android.exoplayer2.a
    public final void onStreamChanged(Format[] formatArr, long j, long j10) {
        this.f22731c = j10;
    }

    @Override // c5.j1
    public final void render(long j, long j10) {
        float[] fArr;
        while (!hasReadStreamToEnd() && this.f22733e < 100000 + j) {
            f5.g gVar = this.f22729a;
            gVar.f();
            if (readSource(getFormatHolder(), gVar, 0) != -4 || gVar.g(4)) {
                return;
            }
            this.f22733e = gVar.f22715e;
            if (this.f22732d != null && !gVar.g(Integer.MIN_VALUE)) {
                gVar.j();
                ByteBuffer byteBuffer = gVar.f22713c;
                int i10 = j0.f21513a;
                if (byteBuffer.remaining() != 16) {
                    fArr = null;
                } else {
                    byte[] bArrArray = byteBuffer.array();
                    int iLimit = byteBuffer.limit();
                    x xVar = this.f22730b;
                    xVar.y(iLimit, bArrArray);
                    xVar.A(byteBuffer.arrayOffset() + 4);
                    float[] fArr2 = new float[3];
                    for (int i11 = 0; i11 < 3; i11++) {
                        fArr2[i11] = Float.intBitsToFloat(xVar.f());
                    }
                    fArr = fArr2;
                }
                if (fArr != null) {
                    this.f22732d.b(this.f22733e - this.f22731c, fArr);
                }
            }
        }
    }

    @Override // c5.k1
    public final int supportsFormat(Format format) {
        return "application/x-camera-motion".equals(format.f9425l) ? 4 : 0;
    }
}
