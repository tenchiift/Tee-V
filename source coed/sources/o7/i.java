package o7;

import java.nio.charset.Charset;
import java.nio.charset.IllegalCharsetNameException;
import java.nio.charset.UnsupportedCharsetException;

/* JADX INFO: loaded from: classes.dex */
public final class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final r7.a.f<h0> f29689a = new r7.a.f<>();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final r7.a.f<com.google.android.gms.internal.cast.e0> f29690b = new r7.a.f<>();

    static {
        try {
            Charset.forName("UTF-8");
        } catch (IllegalCharsetNameException | UnsupportedCharsetException unused) {
        }
        "urn:x-cast:".concat("com.google.cast.multizone");
    }
}
