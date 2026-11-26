package bg;

import java.io.FilterReader;
import java.io.InputStreamReader;
import okhttp3.Response;

/* JADX INFO: loaded from: classes.dex */
public final class h extends FilterReader {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Response f4695a;

    public h(InputStreamReader inputStreamReader, Response response) {
        super(inputStreamReader);
        this.f4695a = response;
    }

    @Override // java.io.FilterReader, java.io.Reader, java.io.Closeable, java.lang.AutoCloseable
    public final void close() {
        Response response = this.f4695a;
        try {
            super.close();
        } finally {
            response.close();
        }
    }
}
