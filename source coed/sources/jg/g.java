package jg;

import okhttp3.Interceptor;
import okhttp3.Request;
import okhttp3.Response;

/* JADX INFO: loaded from: classes4.dex */
public final class g implements Interceptor {
    @Override // okhttp3.Interceptor
    public final Response intercept(Interceptor.Chain chain) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(21260088115200L, strArr);
        Request.Builder builderNewBuilder = chain.request().newBuilder();
        String strF = ah.a.f(21285857918976L, strArr);
        int iCurrentTimeMillis = (int) ((System.currentTimeMillis() - 1733097600000L) / 2592000000L);
        if (iCurrentTimeMillis < 0) {
            iCurrentTimeMillis = 0;
        }
        return chain.proceed(builderNewBuilder.header(strF, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/" + (iCurrentTimeMillis + 143) + ".0.0.0 Safari/537.36").build());
    }
}
