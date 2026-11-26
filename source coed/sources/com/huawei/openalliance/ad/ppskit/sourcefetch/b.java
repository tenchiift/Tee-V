package com.huawei.openalliance.ad.ppskit.sourcefetch;

import android.content.Context;
import android.text.TextUtils;
import android.util.Pair;
import androidx.appcompat.app.q;
import androidx.appcompat.view.menu.r;
import com.huawei.openalliance.ad.ppskit.am;
import com.huawei.openalliance.ad.ppskit.av;
import com.huawei.openalliance.ad.ppskit.bc;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.im;
import com.huawei.openalliance.ad.ppskit.ip;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.net.http.Response;
import com.huawei.openalliance.ad.ppskit.ow;
import com.huawei.openalliance.ad.ppskit.pf;
import com.huawei.openalliance.ad.ppskit.utils.ah;
import com.huawei.openalliance.ad.ppskit.utils.ao;
import com.huawei.openalliance.ad.ppskit.utils.bk;
import com.huawei.openalliance.ad.ppskit.utils.br;
import com.huawei.openalliance.ad.ppskit.utils.db;
import com.huawei.openalliance.ad.ppskit.utils.dd;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dp;
import j$.util.concurrent.ConcurrentHashMap;
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.Closeable;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes3.dex */
public class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final String f17585a = "SourceFetcher";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f17586b = 8192;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final LinkedHashMap<String, String> f17587e = new LinkedHashMap<>(0, 0.75f, true);

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final Map<String, Set<InterfaceC0162b>> f17588f = new ConcurrentHashMap();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private com.huawei.openalliance.ad.ppskit.sourcefetch.a f17589c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private String f17590d;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private SourceParam f17591g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private bc f17592h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private Context f17593i;
    private ip j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private String f17594k;

    public class a implements pf<Boolean> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final String f17603b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final long f17604c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private long f17605d;

        public a(String str, long j) {
            this.f17603b = str;
            this.f17604c = j;
        }

        private String b() {
            if (!ip.c(this.f17603b)) {
                return a0.a.c(new StringBuilder(), this.f17603b, ".bak");
            }
            return b.this.f17590d + ip.d(this.f17603b) + ".bak";
        }

        @Override // com.huawei.openalliance.ad.ppskit.pj
        public long a() {
            return this.f17605d;
        }

        @Override // com.huawei.openalliance.ad.ppskit.pj
        public Pair<Boolean, String> a(int i10, InputStream inputStream, long j, ow owVar) throws Throwable {
            BufferedInputStream bufferedInputStream;
            BufferedOutputStream bufferedOutputStream;
            BufferedInputStream bufferedInputStream2 = null;
            if (200 != i10 && 206 != i10) {
                lw.c(b.f17585a, "downloadfailed, http.response.code:" + i10);
                b.this.a("2", i10, "error_http_code", this.f17604c);
                return new Pair<>(Boolean.FALSE, null);
            }
            b.this.b(j);
            if (b.this.f17591g.a()) {
                b.this.a(j);
            }
            long jD = b.this.f17591g.d();
            if (j > jD) {
                lw.c(b.f17585a, "fileSize is not under limit %s", String.valueOf(jD));
                b.this.a("2", i10, "fileSize_exceed_limit", this.f17604c);
                return new Pair<>(Boolean.FALSE, null);
            }
            File file = new File(b());
            try {
                try {
                    bufferedInputStream = new BufferedInputStream(inputStream, 8192);
                    try {
                        bufferedOutputStream = new BufferedOutputStream(new FileOutputStream(file), 8192);
                        try {
                            byte[] bArr = new byte[8192];
                            int i11 = 0;
                            while (true) {
                                int i12 = bufferedInputStream.read(bArr);
                                if (i12 <= 0) {
                                    this.f17605d = System.currentTimeMillis();
                                    bufferedOutputStream.flush();
                                    b.this.f17591g.b(i11);
                                    b.this.f17591g.b(Long.valueOf(System.currentTimeMillis()));
                                    String strC = b.this.f17591g.c();
                                    if (b.this.f17591g.f() && !ao.a(strC, file)) {
                                        b.this.a("3", this.f17604c);
                                        lw.c(b.f17585a, "downloadUrlToStream error, downloaded file hashcode is not right");
                                        ao.d(file);
                                        Pair<Boolean, String> pair = new Pair<>(Boolean.FALSE, null);
                                        b.this.a(bufferedInputStream, bufferedOutputStream, file);
                                        return pair;
                                    }
                                    if (ao.a(b.this.f17593i, file, this.f17603b, c.a(b.this.f17591g), b.this.f17594k)) {
                                        Pair<Boolean, String> pair2 = new Pair<>(Boolean.TRUE, null);
                                        b.this.a(bufferedInputStream, bufferedOutputStream, file);
                                        return pair2;
                                    }
                                    b.this.a("2", i10, "rename_file_fail", this.f17604c);
                                    Pair<Boolean, String> pair3 = new Pair<>(Boolean.FALSE, null);
                                    b.this.a(bufferedInputStream, bufferedOutputStream, file);
                                    return pair3;
                                }
                                i11 += i12;
                                if (i11 > jD) {
                                    b.this.a("3", this.f17604c);
                                    lw.c(b.f17585a, "downloadUrlToStream error, downloaded size " + i11 + ", over the limit");
                                    ao.d(file);
                                    Pair<Boolean, String> pair4 = new Pair<>(Boolean.FALSE, null);
                                    b.this.a(bufferedInputStream, bufferedOutputStream, file);
                                    return pair4;
                                }
                                bufferedOutputStream.write(bArr, 0, i12);
                            }
                        } catch (IOException e10) {
                            e = e10;
                            lw.c(b.f17585a, "download file encounters IOException, ex:" + e.getClass().getSimpleName());
                            b.this.a("2", i10, e.getClass().getSimpleName(), this.f17604c);
                            Pair<Boolean, String> pair5 = new Pair<>(Boolean.FALSE, null);
                            b.this.a(bufferedInputStream, bufferedOutputStream, file);
                            return pair5;
                        }
                    } catch (IOException e11) {
                        e = e11;
                        bufferedOutputStream = null;
                    } catch (Throwable th2) {
                        th = th2;
                        bufferedInputStream2 = bufferedInputStream;
                        b.this.a(bufferedInputStream2, (BufferedOutputStream) 0, file);
                        throw th;
                    }
                } catch (Throwable th3) {
                    th = th3;
                }
            } catch (IOException e12) {
                e = e12;
                bufferedInputStream = null;
                bufferedOutputStream = null;
            } catch (Throwable th4) {
                th = th4;
                b.this.a(bufferedInputStream2, (BufferedOutputStream) 0, file);
                throw th;
            }
        }
    }

    /* JADX INFO: renamed from: com.huawei.openalliance.ad.ppskit.sourcefetch.b$b, reason: collision with other inner class name */
    public interface InterfaceC0162b {
        void a();

        void a(String str);
    }

    public b(Context context, SourceParam sourceParam) {
        this.f17594k = aw.hr;
        if (!TextUtils.isEmpty(sourceParam.e())) {
            sourceParam.c(bk.a(context, sourceParam));
        }
        this.f17593i = ah.f(context);
        StringBuilder sbD = q.d(sourceParam.w() ? sourceParam.i() ? db.b(this.f17593i) : db.a(this.f17593i) : db.e(this.f17593i));
        String str = File.separator;
        this.f17590d = q.c(sbD, str, "pps", str);
        if (!de.a(sourceParam.b())) {
            this.f17590d += sourceParam.b() + str;
        }
        File file = new File(this.f17590d);
        if (!file.exists() && !ao.f(file)) {
            lw.c(f17585a, "SourceFetcher mkdirs failed");
        }
        this.f17589c = (com.huawei.openalliance.ad.ppskit.sourcefetch.a) new com.huawei.openalliance.ad.ppskit.net.http.d.a(this.f17593i).a(true).b(false).a(sourceParam.p()).b(sourceParam.q()).h().a(com.huawei.openalliance.ad.ppskit.sourcefetch.a.class);
        this.f17591g = sourceParam;
        if (sourceParam.n() != null) {
            this.j = im.a(this.f17593i, sourceParam.n());
            this.f17594k = sourceParam.n();
        } else {
            sourceParam.e(aw.hr);
            this.j = im.a(this.f17593i, aw.hr);
        }
        this.f17592h = new av(this.f17593i);
    }

    private d a(SourceParam sourceParam) throws Throwable {
        String strG;
        if (sourceParam == null) {
            lw.c(f17585a, "downloadFile - data is null");
            return null;
        }
        String strE = sourceParam.e();
        if (TextUtils.isEmpty(strE)) {
            lw.c(f17585a, "downloadFile - file url is null");
            return null;
        }
        if (lw.a()) {
            lw.a(f17585a, "download file: %s useDiskCache: %s cacheType: %s", dp.a(strE), Boolean.valueOf(sourceParam.i()), this.f17594k);
        }
        if (!sourceParam.i()) {
            String strV = this.f17591g.v();
            if (de.a(strV)) {
                strV = c.a(strE);
            } else {
                a(strV);
            }
            strG = ao.g(new File(a0.a.c(new StringBuilder(), this.f17590d, strV)));
        } else if (this.f17591g.o()) {
            strG = ip.b(strE) + ao.i(strE);
        } else {
            strG = ip.b(strE);
        }
        if (!this.f17591g.t() && ao.d(this.f17593i, strG, this.f17594k)) {
            lw.b(f17585a, "download file from local");
            if (ip.c(strG)) {
                c.a(this.f17593i, strG, this.j, this.f17591g, this.f17594k);
            } else {
                ao.c(new File(strG));
            }
            d dVar = new d();
            dVar.a(strG);
            dVar.a(false);
            a(strE, dVar);
            return dVar;
        }
        try {
            long jCurrentTimeMillis = System.currentTimeMillis();
            if (!a(strE, strG, jCurrentTimeMillis)) {
                i(strE);
                return null;
            }
            lw.b(f17585a, "download file from network");
            a("5", jCurrentTimeMillis);
            d dVar2 = new d();
            dVar2.a(strG);
            dVar2.a(true);
            a(strE, dVar2);
            return dVar2;
        } catch (RuntimeException e10) {
            ao.a(this.f17593i, strG, this.f17594k);
            i(strE);
            r.h(e10, "downloadFile RuntimeException:", f17585a);
        } catch (Exception e11) {
            ao.a(this.f17593i, strG, this.f17594k);
            i(strE);
            com.applovin.impl.mediation.ads.d.e(e11, "downloadFile Exception:", f17585a);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(long j) {
        File file = new File(this.f17590d);
        if (!file.isDirectory() || file.getFreeSpace() > j) {
            return;
        }
        if (lw.a()) {
            lw.a(f17585a, "free disk space is: %s", Long.valueOf(file.getFreeSpace()));
        }
        ao.b(file, j * 3);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(BufferedInputStream bufferedInputStream, BufferedOutputStream bufferedOutputStream, File file) {
        dd.a(bufferedOutputStream);
        dd.a((Closeable) bufferedInputStream);
        ao.d(file);
    }

    private void a(String str) {
        String[] strArrSplit = str.split(File.separator);
        if (br.a(strArrSplit)) {
            return;
        }
        StringBuilder sb2 = new StringBuilder();
        for (int i10 = 0; i10 < strArrSplit.length - 1; i10++) {
            sb2.append(strArrSplit[i10]);
        }
        File file = new File(this.f17590d + ((Object) sb2) + File.separator);
        if (file.exists() || ao.f(file)) {
            return;
        }
        lw.c(f17585a, "mkdirs failed");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(final String str, final int i10, final String str2, final long j) {
        if (this.f17592h != null) {
            final long jCurrentTimeMillis = System.currentTimeMillis();
            final SourceParam sourceParam = this.f17591g;
            com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.sourcefetch.b.1
                @Override // java.lang.Runnable
                public void run() {
                    b.this.f17592h.a(sourceParam, str, j, jCurrentTimeMillis, i10, str2);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(String str, long j) {
        a(str, 0, "", j);
    }

    public static synchronized void a(String str, InterfaceC0162b interfaceC0162b) {
        if (interfaceC0162b != null) {
            try {
                if (!TextUtils.isEmpty(str)) {
                    Map<String, Set<InterfaceC0162b>> map = f17588f;
                    Set<InterfaceC0162b> hashSet = map.get(str);
                    if (hashSet == null) {
                        hashSet = new HashSet<>();
                        map.put(str, hashSet);
                    }
                    hashSet.add(interfaceC0162b);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    private static synchronized void a(String str, d dVar) {
        try {
            Set<InterfaceC0162b> setH = h(str);
            if (setH != null) {
                Iterator<InterfaceC0162b> it = setH.iterator();
                while (it.hasNext()) {
                    it.next().a(dVar.a());
                }
            }
            g(str);
        } catch (Throwable th2) {
            throw th2;
        }
    }

    private boolean a(String str, String str2, long j) {
        String str3;
        String str4;
        if (!f(str)) {
            lw.c(f17585a, "downloadUrlToStream, checkSourceDataAndFileState failed");
            return false;
        }
        d(str);
        try {
            try {
                Response<Boolean> responseA = this.f17589c.a(str, new a(str2, j));
                lw.b(f17585a, "httpCode: %s", Integer.valueOf(responseA.a()));
                if (responseA.a() != 200) {
                    a("2", responseA.a(), responseA.d(), j);
                }
                this.f17591g.a(responseA.l());
                Boolean boolB = responseA.b();
                boolean zBooleanValue = boolB != null ? boolB.booleanValue() : false;
                lw.b(f17585a, "file download result: %s", Boolean.valueOf(zBooleanValue));
                e(str);
                a(am.ai, j);
                return zBooleanValue;
            } catch (IllegalArgumentException e10) {
                lw.c(f17585a, "Error in download file - IllegalArgumentException");
                lw.a(5, e10);
                str3 = e10.getClass().getSimpleName() + ":" + e10.getMessage();
                str4 = "2";
                a(str4, -1, str3, j);
                e(str);
                a(am.ai, j);
                return false;
            } catch (Exception e11) {
                lw.c(f17585a, "Error in download file");
                lw.a(5, e11);
                str3 = e11.getClass().getSimpleName() + ":" + e11.getMessage();
                str4 = "2";
                a(str4, -1, str3, j);
                e(str);
                a(am.ai, j);
                return false;
            }
        } catch (Throwable th2) {
            e(str);
            a(am.ai, j);
            throw th2;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(long j) {
        File file = new File(this.f17590d);
        if (!file.isDirectory() || file.getFreeSpace() > j) {
            return;
        }
        b(am.aj);
    }

    private void b(String str) {
        a(str, 0, "", 0L);
    }

    private synchronized String c(String str) {
        return f17587e.get(str);
    }

    private synchronized void d(String str) {
        lw.a(f17585a, "addLoadingImages, key:%s", dp.a(str));
        f17587e.put(str, str);
    }

    private synchronized void e(String str) {
        lw.a(f17585a, "removeLoadingImages, key:%s", dp.a(str));
        f17587e.remove(str);
    }

    private boolean f(String str) {
        if (this.f17591g == null) {
            lw.c(f17585a, "checkSourceDataAndFileState, source error");
            return false;
        }
        if (c(str) == null) {
            return true;
        }
        lw.b(f17585a, "file is in progress");
        return false;
    }

    private static synchronized void g(String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        f17588f.remove(str);
    }

    private static Set<InterfaceC0162b> h(String str) {
        return f17588f.get(str);
    }

    private static synchronized void i(String str) {
        try {
            Set<InterfaceC0162b> setH = h(str);
            if (setH != null) {
                Iterator<InterfaceC0162b> it = setH.iterator();
                while (it.hasNext()) {
                    it.next().a();
                }
            }
            g(str);
        } catch (Throwable th2) {
            throw th2;
        }
    }

    public d a() {
        if (de.a(this.f17590d)) {
            return null;
        }
        return a(this.f17591g);
    }
}
