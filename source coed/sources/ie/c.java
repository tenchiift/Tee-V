package ie;

import b5.i;
import java.nio.charset.StandardCharsets;

/* JADX INFO: loaded from: classes.dex */
public final class c extends b {
    static {
        new c(new byte[0]);
    }

    @Override // ie.b
    public final StringBuilder a() {
        return i.b(this.f24571c);
    }

    @Override // ie.b
    public final a.b b() {
        return a.b.NSID;
    }

    @Override // ie.b
    public final CharSequence c() {
        return a9.a.d(String.valueOf(a.b.NSID).concat(": "), new String(this.f24571c, StandardCharsets.US_ASCII));
    }
}
