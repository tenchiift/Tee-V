package okhttp3.internal.cache;

import java.io.IOException;
import vd.g0;

/* JADX INFO: loaded from: classes3.dex */
public interface CacheRequest {
    void abort();

    g0 body() throws IOException;
}
