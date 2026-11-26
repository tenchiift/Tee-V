package r6;

import c5.u;
import com.huawei.hms.framework.common.NetworkUtil;
import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes.dex */
public abstract class b extends f5.j implements e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f32079a;

    public b(String str) {
        super(new h[2], new i[2]);
        this.f32079a = str;
        setInitialInputBufferSize(1024);
    }

    @Override // r6.e
    public final void a(long j) {
    }

    public abstract d b(int i10, boolean z10, byte[] bArr) throws f;

    @Override // f5.j
    public final f5.g createInputBuffer() {
        return new h();
    }

    @Override // f5.j
    public final f5.i createOutputBuffer() {
        return new c(new u(this));
    }

    @Override // f5.j
    public final f5.f createUnexpectedDecodeException(Throwable th2) {
        return new f("Unexpected decode error", th2);
    }

    @Override // f5.j
    public final f5.f decode(f5.g gVar, f5.i iVar, boolean z10) {
        h hVar = (h) gVar;
        i iVar2 = (i) iVar;
        try {
            ByteBuffer byteBuffer = hVar.f22713c;
            byteBuffer.getClass();
            d dVarB = b(byteBuffer.limit(), z10, byteBuffer.array());
            long j = hVar.f22715e;
            long j10 = hVar.f32082i;
            iVar2.f22724b = j;
            iVar2.f32083d = dVarB;
            if (j10 != Long.MAX_VALUE) {
                j = j10;
            }
            iVar2.f32084e = j;
            iVar2.f22699a &= NetworkUtil.UNAVAILABLE;
            return null;
        } catch (f e10) {
            return e10;
        }
    }

    @Override // f5.d
    public final String getName() {
        return this.f32079a;
    }
}
