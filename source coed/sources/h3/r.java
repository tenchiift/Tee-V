package h3;

import android.util.Log;
import android.view.View;
import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.io.OutputStreamWriter;
import java.net.ConnectException;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.UnknownHostException;
import java.util.zip.GZIPInputStream;
import java.util.zip.GZIPOutputStream;
import zc.k0;

/* JADX INFO: loaded from: classes.dex */
public final class r implements d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f23815a;

    public r(View view, k0 k0Var) {
        this.f23815a = view;
    }

    public r(q3.b bVar) {
        this.f23815a = bVar;
    }

    public q3.b.C0307b a(q3.b.a aVar) throws IOException {
        q3.b bVar = (q3.b) this.f23815a;
        URL url = aVar.f31147a;
        k.b("CctTransportBackend");
        new StringBuilder("Making request to: ").append(url);
        HttpURLConnection httpURLConnection = (HttpURLConnection) url.openConnection();
        httpURLConnection.setConnectTimeout(30000);
        httpURLConnection.setReadTimeout(bVar.f31146g);
        httpURLConnection.setDoOutput(true);
        httpURLConnection.setInstanceFollowRedirects(false);
        httpURLConnection.setRequestMethod("POST");
        httpURLConnection.setRequestProperty("User-Agent", "datatransport/2.3.3 android/");
        httpURLConnection.setRequestProperty(com.huawei.openalliance.ad.ppskit.net.http.c.f17097g, "gzip");
        httpURLConnection.setRequestProperty("Content-Type", "application/json");
        httpURLConnection.setRequestProperty(com.huawei.openalliance.ad.ppskit.net.http.c.f17096f, "gzip");
        String str = aVar.f31149c;
        if (str != null) {
            httpURLConnection.setRequestProperty("X-Goog-Api-Key", str);
        }
        try {
            OutputStream outputStream = httpURLConnection.getOutputStream();
            try {
                GZIPOutputStream gZIPOutputStream = new GZIPOutputStream(outputStream);
                try {
                    ea.d dVar = bVar.f31140a;
                    r3.i iVar = aVar.f31148b;
                    BufferedWriter bufferedWriter = new BufferedWriter(new OutputStreamWriter(gZIPOutputStream));
                    v9.d dVar2 = (v9.d) dVar.f22454a;
                    v9.e eVar = new v9.e(bufferedWriter, dVar2.f35355a, dVar2.f35356b, dVar2.f35357c, dVar2.f35358d);
                    eVar.e(iVar);
                    eVar.g();
                    eVar.f35361b.flush();
                    gZIPOutputStream.close();
                    if (outputStream != null) {
                        outputStream.close();
                    }
                    int responseCode = httpURLConnection.getResponseCode();
                    Log.i("TransportRuntime.".concat("CctTransportBackend"), androidx.appcompat.view.menu.r.f(responseCode, "Status Code: "));
                    Log.i("TransportRuntime.".concat("CctTransportBackend"), "Content-Type: " + httpURLConnection.getHeaderField("Content-Type"));
                    Log.i("TransportRuntime.".concat("CctTransportBackend"), "Content-Encoding: " + httpURLConnection.getHeaderField(com.huawei.openalliance.ad.ppskit.net.http.c.f17097g));
                    if (responseCode == 302 || responseCode == 301 || responseCode == 307) {
                        return new q3.b.C0307b(responseCode, new URL(httpURLConnection.getHeaderField("Location")), 0L);
                    }
                    if (responseCode != 200) {
                        return new q3.b.C0307b(responseCode, null, 0L);
                    }
                    InputStream inputStream = httpURLConnection.getInputStream();
                    try {
                        InputStream gZIPInputStream = "gzip".equals(httpURLConnection.getHeaderField(com.huawei.openalliance.ad.ppskit.net.http.c.f17097g)) ? new GZIPInputStream(inputStream) : inputStream;
                        try {
                            q3.b.C0307b c0307b = new q3.b.C0307b(responseCode, null, r3.m.a(new BufferedReader(new InputStreamReader(gZIPInputStream))).f31995a);
                            if (gZIPInputStream != null) {
                                gZIPInputStream.close();
                            }
                            if (inputStream != null) {
                                inputStream.close();
                            }
                            return c0307b;
                        } catch (Throwable th2) {
                            if (gZIPInputStream != null) {
                                try {
                                    gZIPInputStream.close();
                                } catch (Throwable unused) {
                                }
                            }
                            throw th2;
                        }
                    } catch (Throwable th3) {
                        if (inputStream != null) {
                            try {
                                inputStream.close();
                            } catch (Throwable unused2) {
                            }
                        }
                        throw th3;
                    }
                } catch (Throwable th4) {
                    try {
                        gZIPOutputStream.close();
                    } catch (Throwable unused3) {
                    }
                    throw th4;
                }
            } catch (Throwable th5) {
                if (outputStream != null) {
                    try {
                        outputStream.close();
                    } catch (Throwable unused4) {
                    }
                }
                throw th5;
            }
        } catch (ConnectException e10) {
            e = e10;
            Log.e("TransportRuntime.".concat("CctTransportBackend"), "Couldn't open connection, returning with 500", e);
            return new q3.b.C0307b(500, null, 0L);
        } catch (UnknownHostException e11) {
            e = e11;
            Log.e("TransportRuntime.".concat("CctTransportBackend"), "Couldn't open connection, returning with 500", e);
            return new q3.b.C0307b(500, null, 0L);
        } catch (IOException e12) {
            e = e12;
            Log.e("TransportRuntime.".concat("CctTransportBackend"), "Couldn't encode request, returning with 400", e);
            return new q3.b.C0307b(400, null, 0L);
        } catch (u9.b e13) {
            e = e13;
            Log.e("TransportRuntime.".concat("CctTransportBackend"), "Couldn't encode request, returning with 400", e);
            return new q3.b.C0307b(400, null, 0L);
        }
    }
}
