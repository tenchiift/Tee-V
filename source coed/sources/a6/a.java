package a6;

import com.google.android.exoplayer2.metadata.Metadata;
import com.google.android.exoplayer2.metadata.emsg.EventMessage;
import d7.x;
import java.nio.ByteBuffer;
import java.util.Arrays;
import k7.c;

/* JADX INFO: loaded from: classes.dex */
public final class a extends c {
    public static EventMessage s(x xVar) {
        String strL = xVar.l();
        strL.getClass();
        String strL2 = xVar.l();
        strL2.getClass();
        return new EventMessage(strL, strL2, xVar.k(), xVar.k(), Arrays.copyOfRange(xVar.f21581a, xVar.f21582b, xVar.f21583c));
    }

    @Override // k7.c
    public final Metadata i(y5.b bVar, ByteBuffer byteBuffer) {
        return new Metadata(s(new x(byteBuffer.array(), byteBuffer.limit())));
    }
}
