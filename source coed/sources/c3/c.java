package c3;

import java.nio.ByteBuffer;
import rh.v;
import z2.t;

/* JADX INFO: loaded from: classes.dex */
public final class c implements h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ByteBuffer f4711a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final h3.l f4712b;

    public static final class a implements h.a<ByteBuffer> {
        @Override // c3.h.a
        public final h a(Object obj, h3.l lVar) {
            return new c((ByteBuffer) obj, lVar);
        }
    }

    public c(ByteBuffer byteBuffer, h3.l lVar) {
        this.f4711a = byteBuffer;
        this.f4712b = lVar;
    }

    @Override // c3.h
    public final Object a(gc.d<? super g> dVar) {
        ByteBuffer byteBuffer = this.f4711a;
        try {
            vd.e eVar = new vd.e();
            eVar.write(byteBuffer);
            return new m(new t(eVar, new v(this.f4712b.f23786a, 1), null), null, z2.d.f37281b);
        } finally {
            byteBuffer.position(0);
        }
    }
}
