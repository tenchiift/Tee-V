package com.huawei.openalliance.ad.ppskit;

import android.text.TextUtils;
import com.huawei.hms.app.CoreApplication;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.utils.dd;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import com.huawei.openalliance.ad.ppskit.views.RewardVideoView;
import java.io.BufferedOutputStream;
import java.io.Closeable;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.Socket;
import java.util.Locale;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes3.dex */
public class my {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final int f17019a = 60000;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f17020b = "ProxyRequestProcessor";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f17021c = "\n";

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private static final Pattern f17022m = Pattern.compile("(\\d+)-(\\d+)/(\\d+)");

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private static final Pattern f17023n = Pattern.compile("(\\d+)/(\\d+)");

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private static final Pattern f17024o = Pattern.compile("(\\d+)");

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final mr f17025d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final nd f17026e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final ml f17027f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private Map<String, Long> f17028g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private mz f17029h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private RewardVideoView.b f17030i;
    private mp j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private long f17031k = 157286400;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private ms f17032l;

    public my(mr mrVar, nd ndVar, ml mlVar, Map<String, Long> map) {
        this.f17025d = mrVar;
        this.f17026e = ndVar;
        this.f17027f = mlVar;
        this.f17028g = map;
        a();
    }

    private long a(String str) {
        if (str == null || str.isEmpty()) {
            return 0L;
        }
        Matcher matcher = f17022m.matcher(str);
        if (matcher.find()) {
            return Long.parseLong(matcher.group(2)) - Long.parseLong(matcher.group(1));
        }
        Matcher matcher2 = f17023n.matcher(str);
        if (matcher2.find()) {
            return Long.parseLong(matcher2.group(2));
        }
        Matcher matcher3 = f17024o.matcher(str);
        if (matcher3.find()) {
            return Long.parseLong(matcher3.group(1));
        }
        return 0L;
    }

    private String a(ng ngVar) {
        Locale locale = Locale.ENGLISH;
        StringBuilder sbD = androidx.appcompat.app.q.d("HTTP/1.1 " + ngVar.b() + " " + ngVar.d());
        nc ncVarA = ngVar.a();
        for (String str : ncVarA.a()) {
            sbD.append(String.format(Locale.ENGLISH, "%s: %s%n", str, ncVarA.a(str)));
        }
        sbD.append(f17021c);
        String string = sbD.toString();
        lw.a(f17020b, "headers: " + string);
        return string;
    }

    private void a() {
        this.j = mp.a();
        long jAI = ConfigSpHandler.a(CoreApplication.getCoreBaseContext()).aI();
        this.f17031k = jAI;
        lw.b(f17020b, "init, max data consume is: %s", Long.valueOf(jAI));
    }

    private void a(na naVar, long j) {
        this.f17027f.a(naVar);
    }

    private void a(na naVar, OutputStream outputStream, long j, long j10, int i10) {
        if (outputStream == null || !a(i10, j)) {
            return;
        }
        lw.a(f17020b, "Get complete resource");
        b(com.huawei.openalliance.ad.ppskit.utils.ao.g(this.f17027f.a(this.f17025d.b(), naVar)));
    }

    private void a(na naVar, OutputStream outputStream, long j, byte[] bArr, int i10) throws IOException {
        if (outputStream != null) {
            if (j >= naVar.c()) {
                outputStream.write(bArr, 0, i10);
            } else if (((long) i10) + j > naVar.c()) {
                int iC = (int) (naVar.c() - j);
                int i11 = i10 - iC;
                lw.a(f17020b, "start: %d, count: %d", Integer.valueOf(iC), Integer.valueOf(i11));
                outputStream.write(bArr, iC, i11);
            }
            outputStream.flush();
        }
    }

    private void a(ng ngVar, BufferedOutputStream bufferedOutputStream, na naVar, OutputStream outputStream, long j, long j10) throws Throwable {
        int i10;
        int i11;
        IOException iOException;
        lw.a(f17020b, "client cursor: %d", Long.valueOf(j10));
        if (b()) {
            lw.b(f17020b, "data consume exceed limit, skip read content.");
            RewardVideoView.b bVar = this.f17030i;
            if (bVar != null) {
                bVar.a(-2);
            }
            ms msVar = this.f17032l;
            if (msVar != null) {
                msVar.a();
                return;
            }
            return;
        }
        if (j == 0) {
            lw.c(f17020b, "readContent, totalLength is 0.");
            RewardVideoView.b bVar2 = this.f17030i;
            if (bVar2 != null) {
                bVar2.a(-4);
                return;
            }
            return;
        }
        InputStream inputStreamA = ngVar.c().a();
        int iMin = (int) Math.min(j, 8192L);
        byte[] bArr = new byte[iMin];
        long jCurrentTimeMillis = System.currentTimeMillis();
        try {
            IOException iOException2 = null;
            long j11 = j10;
            int i12 = inputStreamA.read(bArr, 0, iMin);
            IOException iOException3 = null;
            i11 = 0;
            while (a(i12) && !b()) {
                try {
                    try {
                        if (iOException2 == null) {
                            try {
                                a(bufferedOutputStream, bArr, i12);
                            } catch (IOException e10) {
                                iOException = e10;
                            }
                        }
                        iOException = iOException2;
                        if (iOException3 == null) {
                            try {
                                a(naVar, outputStream, j11, bArr, i12);
                                j11 += (long) i12;
                            } catch (IOException e11) {
                                iOException3 = e11;
                            }
                        }
                        i11 += i12;
                        this.j.a(this.f17025d.b(), i12);
                        i12 = inputStreamA.read(bArr, 0, iMin);
                        iOException2 = iOException;
                    } catch (IOException unused) {
                        lw.c(f17020b, "write failed or client close connection, client socket closed");
                        lw.a(f17020b, "write %d bytes to client", Integer.valueOf(i11));
                    }
                } catch (Throwable th2) {
                    th = th2;
                    i10 = 1;
                    Object[] objArr = new Object[i10];
                    objArr[0] = Integer.valueOf(i11);
                    lw.a(f17020b, "write %d bytes to client", objArr);
                    dd.a((Closeable) inputStreamA);
                    throw th;
                }
            }
            if (iOException3 != null) {
                lw.d(f17020b, "write cache stream failed, close cache stream");
                a(naVar, j);
            } else if (200 == ngVar.b()) {
                a(naVar, outputStream, j, jCurrentTimeMillis, i11);
            }
            lw.a(f17020b, "write %d bytes to client", Integer.valueOf(i11));
        } catch (IOException unused2) {
            i11 = 0;
        } catch (Throwable th3) {
            th = th3;
            i10 = 1;
            i11 = 0;
        }
        dd.a((Closeable) inputStreamA);
    }

    private void a(ng ngVar, BufferedOutputStream bufferedOutputStream, String str) {
        long jLongValue;
        long j;
        long jB;
        int iB = ngVar.b();
        OutputStream outputStream = null;
        try {
            if (!c(iB)) {
                na naVarA = this.f17027f.a(this.f17025d.b(), str);
                if (naVarA == null) {
                    dd.a((Closeable) null);
                    return;
                }
                OutputStream outputStreamB = naVarA.b();
                try {
                    if (iB == 206) {
                        lw.a(f17020b, "http status code = 200, request uri:" + this.f17025d.b());
                        jB = a(ngVar.a().a("Content-Range"));
                        lw.a(f17020b, "totalLength:" + jB);
                        jLongValue = this.f17025d.d().longValue();
                    } else {
                        jLongValue = 0;
                        if (iB == 200) {
                            jB = b(ngVar);
                        } else {
                            j = 0;
                        }
                        lw.b(f17020b, "totalLength: %s, cost: %s", Long.valueOf(jLongValue), Long.valueOf(mp.a().a(this.f17025d.b())));
                        a(ngVar, bufferedOutputStream, naVarA, outputStreamB, jLongValue, j);
                        outputStream = outputStreamB;
                    }
                    j = jLongValue;
                    jLongValue = jB;
                    lw.b(f17020b, "totalLength: %s, cost: %s", Long.valueOf(jLongValue), Long.valueOf(mp.a().a(this.f17025d.b())));
                    a(ngVar, bufferedOutputStream, naVarA, outputStreamB, jLongValue, j);
                    outputStream = outputStreamB;
                } catch (Throwable th2) {
                    th = th2;
                    outputStream = outputStreamB;
                    try {
                        lw.b(f17020b, "write err: %s", th.getClass().getSimpleName());
                        return;
                    } finally {
                        dd.a(outputStream);
                    }
                }
            } else if (b(iB)) {
                a(str, iB);
            }
            dd.a(outputStream);
        } catch (Throwable th3) {
            th = th3;
        }
    }

    private void a(BufferedOutputStream bufferedOutputStream, byte[] bArr, int i10) throws IOException {
        bufferedOutputStream.write(bArr, 0, i10);
        bufferedOutputStream.flush();
    }

    private void a(String str, int i10) {
        if (this.f17028g.get(this.f17025d.b() + str) == null) {
            this.f17028g.put(this.f17025d.b() + str, Long.valueOf(System.currentTimeMillis() + 60000));
        }
        for (Map.Entry<String, Long> entry : this.f17028g.entrySet()) {
            Long l10 = this.f17028g.get(entry.getKey());
            if (l10 != null && l10.longValue() < System.currentTimeMillis()) {
                this.f17028g.remove(entry.getKey());
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(Socket socket, ng ngVar, String str) {
        BufferedOutputStream bufferedOutputStream = null;
        try {
            BufferedOutputStream bufferedOutputStream2 = new BufferedOutputStream(socket.getOutputStream());
            try {
                lw.a(f17020b, "write header to client");
                bufferedOutputStream2.write(a(ngVar).getBytes("UTF-8"));
                a(ngVar, bufferedOutputStream2, str);
                b(socket);
                dd.a(bufferedOutputStream2);
            } catch (Throwable th2) {
                th = th2;
                bufferedOutputStream = bufferedOutputStream2;
                try {
                    lw.d(f17020b, "write header failed: %s", th.getClass().getSimpleName());
                } finally {
                    b(socket);
                    dd.a(bufferedOutputStream);
                }
            }
        } catch (Throwable th3) {
            th = th3;
        }
    }

    private boolean a(int i10) {
        return i10 != -1;
    }

    private boolean a(int i10, long j) {
        long j10 = i10;
        if (j10 == j) {
            return true;
        }
        lw.a(f17020b, "isCompleteLocalResource Range bytes: %d", this.f17025d.d());
        Long lD = this.f17025d.d();
        return lD != null && lD.longValue() + j10 == j;
    }

    private long b(ng ngVar) {
        if (ngVar == null) {
            return 0L;
        }
        String strA = ngVar.a().a("content-length");
        if (lw.a()) {
            lw.a(f17020b, "lengthStr: %s", strA);
        }
        if (TextUtils.isEmpty(strA) || strA.length() < 3) {
            return 0L;
        }
        try {
            return Long.parseLong(strA.substring(1, strA.length() - 1));
        } catch (Throwable unused) {
            return 0L;
        }
    }

    private void b(final String str) {
        if (de.a(this.f17025d.e())) {
            return;
        }
        this.f17029h = new mz(this.f17025d.e(), this.f17027f);
        com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.my.2
            @Override // java.lang.Runnable
            public void run() {
                boolean zA = my.this.f17029h.a(my.this.f17025d.b(), str);
                lw.b(my.f17020b, "check file valid: %s", Boolean.valueOf(zA));
                if (zA || my.this.f17030i == null) {
                    return;
                }
                dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.my.2.1
                    @Override // java.lang.Runnable
                    public void run() {
                        mp.a().b(true);
                        my.this.f17030i.a(-3);
                    }
                });
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(Socket socket) {
        try {
            lw.a(f17020b, "close socket");
            if (!socket.isInputShutdown()) {
                socket.shutdownInput();
            }
            if (!socket.isOutputShutdown()) {
                socket.shutdownOutput();
            }
            socket.close();
        } catch (Throwable th2) {
            lw.c(f17020b, "close socket failed, %s", th2.getClass().getSimpleName());
        }
    }

    private boolean b() {
        return this.j.a(this.f17025d.b()) > this.f17031k;
    }

    private boolean b(int i10) {
        int i11 = i10 / 100;
        return i11 == 4 || i11 == 5;
    }

    private boolean c(int i10) {
        return (i10 == 200 || i10 == 206) ? false : true;
    }

    public void a(ms msVar) {
        this.f17032l = msVar;
    }

    public void a(RewardVideoView.b bVar) {
        this.f17030i = bVar;
    }

    public void a(final Socket socket) {
        if (!b()) {
            nc ncVar = new nc();
            mr mrVar = this.f17025d;
            if (mrVar != null && !TextUtils.isEmpty(mrVar.a())) {
                ncVar.a(ne.f17051e, this.f17025d.a());
            }
            this.f17026e.a(new nf(this.f17025d.b(), ncVar, null), new nd.a() { // from class: com.huawei.openalliance.ad.ppskit.my.1
                @Override // com.huawei.openalliance.ad.ppskit.nd.a
                public void a(ng ngVar) {
                    lw.a(my.f17020b, "request remote server success:%s,", com.huawei.openalliance.ad.ppskit.utils.dp.a(my.this.f17025d.b()));
                    my myVar = my.this;
                    myVar.a(socket, ngVar, myVar.f17025d.c());
                }

                @Override // com.huawei.openalliance.ad.ppskit.nd.a
                public void a(Throwable th2) {
                    lw.b(my.f17020b, "request remote server failed:%s, info:%s", com.huawei.openalliance.ad.ppskit.utils.dp.a(my.this.f17025d.b()), th2.getClass().getSimpleName());
                    my.this.b(socket);
                }
            });
            return;
        }
        lw.b(f17020b, "max limit, skip.");
        RewardVideoView.b bVar = this.f17030i;
        if (bVar != null) {
            bVar.a(-2);
        }
        ms msVar = this.f17032l;
        if (msVar != null) {
            msVar.a();
        }
        b(socket);
    }
}
