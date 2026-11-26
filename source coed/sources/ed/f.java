package ed;

import java.util.Arrays;
import java.util.Collection;
import java.util.ServiceConfigurationError;

/* JADX INFO: loaded from: classes3.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Collection<zc.z> f22541a;

    static {
        try {
            f22541a = wc.q.F(new wc.a(new wc.l(Arrays.asList(new ad.b()).iterator())));
        } catch (Throwable th2) {
            throw new ServiceConfigurationError(th2.getMessage(), th2);
        }
    }
}
