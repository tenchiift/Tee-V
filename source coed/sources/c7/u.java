package c7;

import j$.util.DesugarCollections;
import java.io.IOException;
import java.io.InterruptedIOException;
import java.net.SocketTimeoutException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public interface u extends i {

    public static final class a extends b {
    }

    public static class b extends j {
        /* JADX WARN: Illegal instructions before constructor call */
        public b(IOException iOException, int i10, int i11) {
            if (i10 == 2000 && i11 == 1) {
                i10 = 2001;
            }
            super(iOException, i10);
        }

        public static b a(int i10, IOException iOException) {
            int i11;
            String message = iOException.getMessage();
            if (iOException instanceof SocketTimeoutException) {
                i11 = 2002;
            } else if (iOException instanceof InterruptedIOException) {
                i11 = 1004;
            } else {
                i11 = (message == null || !cd.f.u(message).matches("cleartext.*not permitted.*")) ? 2001 : 2007;
            }
            return i11 == 2007 ? new a("Cleartext HTTP traffic not permitted. See https://exoplayer.dev/issues/cleartext-not-permitted", iOException, 2007) : new b(iOException, i11, i10);
        }
    }

    public static final class c extends b {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f5496b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final Map<String, List<String>> f5497c;

        public c(int i10, j jVar, Map map) {
            super(androidx.appcompat.view.menu.r.f(i10, "Response code: "), jVar, 2004);
            this.f5496b = i10;
            this.f5497c = map;
        }
    }

    public static final class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final HashMap f5498a = new HashMap();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public Map<String, String> f5499b;

        public final synchronized Map<String, String> a() {
            try {
                if (this.f5499b == null) {
                    this.f5499b = DesugarCollections.unmodifiableMap(new HashMap(this.f5498a));
                }
            } catch (Throwable th2) {
                throw th2;
            }
            return this.f5499b;
        }
    }
}
