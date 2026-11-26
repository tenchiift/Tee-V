package x5;

import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes.dex */
public final class a extends f5.g {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f36708i;
    public int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f36709k;

    @Override // f5.g, f5.a
    public final void f() {
        super.f();
        this.j = 0;
    }

    public final boolean k(f5.g gVar) {
        ByteBuffer byteBuffer;
        d7.a.b(!gVar.g(1073741824));
        d7.a.b(!gVar.g(268435456));
        d7.a.b(!gVar.g(4));
        int i10 = this.j;
        if (i10 > 0) {
            if (i10 >= this.f36709k || gVar.g(Integer.MIN_VALUE) != g(Integer.MIN_VALUE)) {
                return false;
            }
            ByteBuffer byteBuffer2 = gVar.f22713c;
            if (byteBuffer2 != null && (byteBuffer = this.f22713c) != null) {
                if (byteBuffer2.remaining() + byteBuffer.position() > 3072000) {
                    return false;
                }
            }
        }
        int i11 = this.j;
        this.j = i11 + 1;
        if (i11 == 0) {
            this.f22715e = gVar.f22715e;
            if (gVar.g(1)) {
                this.f22699a = 1;
            }
        }
        if (gVar.g(Integer.MIN_VALUE)) {
            this.f22699a = Integer.MIN_VALUE;
        }
        ByteBuffer byteBuffer3 = gVar.f22713c;
        if (byteBuffer3 != null) {
            i(byteBuffer3.remaining());
            this.f22713c.put(byteBuffer3);
        }
        this.f36708i = gVar.f22715e;
        return true;
    }
}
