package com.huawei.openalliance.ad.ppskit.download;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.inner.DownloadBlockInfo;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.ja;
import com.huawei.openalliance.ad.ppskit.je;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.lx;
import com.huawei.openalliance.ad.ppskit.utils.ao;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.cf;
import com.huawei.openalliance.ad.ppskit.utils.dd;
import com.huawei.openalliance.ad.ppskit.utils.dp;
import java.io.BufferedInputStream;
import java.io.Closeable;
import java.io.File;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.lang.ref.WeakReference;
import java.security.KeyStoreException;
import java.security.NoSuchAlgorithmException;

/* JADX INFO: loaded from: classes3.dex */
public class k implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f15423a = "DownloadWorker";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f15424b = 10000;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int f15425c = 3;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int f15426d = 500;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Context f15427e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private e f15428f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private DownloadTask f15429g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private WeakReference<f> f15430h;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private int f15433l;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private boolean f15431i = false;
    private boolean j = false;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private final byte[] f15432k = new byte[0];

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private boolean f15434m = true;

    public k(e eVar) {
        this.f15428f = eVar;
        this.f15427e = eVar.f15396b;
    }

    private f a(DownloadTask downloadTask, File file) throws NoSuchAlgorithmException, IOException, KeyStoreException, je {
        String strB;
        f fVarA = null;
        try {
            if (!TextUtils.isEmpty(downloadTask.t()) && downloadTask.u() < this.f15428f.b(downloadTask.v())) {
                lw.b(f15423a, "create connection with redirected url");
                strB = downloadTask.t();
            } else if (!downloadTask.s() || TextUtils.isEmpty(downloadTask.c())) {
                lw.b(f15423a, "create connection with normal url");
                strB = downloadTask.b();
            } else {
                lw.b(f15423a, "create connection with safe url");
                strB = downloadTask.c();
                downloadTask.f((String) null);
                downloadTask.h(0);
            }
            lw.a(f15423a, "url: %s", dp.a(strB));
            fVarA = f.a(this.f15427e, strB, downloadTask.h());
            return a(fVarA, downloadTask, file);
        } catch (je e10) {
            dd.a(fVarA);
            throw e10;
        } catch (IOException e11) {
            downloadTask.d(1);
            throw e11;
        } catch (IllegalStateException e12) {
            dd.a(fVarA);
            throw e12;
        } catch (KeyStoreException e13) {
            dd.a(fVarA);
            throw e13;
        } catch (NoSuchAlgorithmException e14) {
            dd.a(fVarA);
            throw e14;
        }
    }

    private f a(f fVar, DownloadTask downloadTask, File file) {
        lw.b(f15423a, "checkConn start");
        try {
            long jA = j.a(fVar);
            if (downloadTask.g() > 0 && jA > 0 && downloadTask.g() != jA) {
                lw.a(f15423a, "task size:%s, header size:%s", Long.valueOf(downloadTask.g()), Long.valueOf(jA));
                lw.b(f15423a, "checkConn - may be hijacked, switch to safe url");
                fVar = b(fVar, downloadTask, file);
            }
            lw.b(f15423a, "checkConn end");
            return fVar;
        } catch (j.a e10) {
            downloadTask.h(downloadTask.u() + 1);
            downloadTask.f(e10.a());
            int iB = this.f15428f.b(downloadTask.v());
            lw.c(f15423a, "checkConn - url is redirected [count: %d, max: %d]", Integer.valueOf(downloadTask.u()), Integer.valueOf(iB));
            if (TextUtils.isEmpty(downloadTask.t()) || downloadTask.u() > iB) {
                return b(fVar, downloadTask, file);
            }
            lw.b(f15423a, "checkConn - connect with redirected url");
            dd.a(fVar);
            return a(downloadTask, file);
        }
    }

    private void a(DownloadTask downloadTask, long j, long j10, DownloadBlockInfo downloadBlockInfo) {
        if (j == 0) {
            lw.c(f15423a, "speed log - no start time");
            return;
        }
        long jD = ay.d();
        long j11 = jD - j;
        if (j11 <= 0) {
            lw.c(f15423a, "speed log - duration <= 0");
            return;
        }
        if (!downloadTask.r()) {
            if (downloadBlockInfo == null) {
                downloadBlockInfo = new DownloadBlockInfo();
            }
            downloadBlockInfo.a(j);
            downloadBlockInfo.b(jD);
            downloadBlockInfo.c(j10);
            downloadTask.a(downloadBlockInfo);
            downloadTask.I();
        }
        long j12 = ((100000 * j10) / j11) / 100;
        lw.b(f15423a, "download complete - total time: %d(ms) total download size: %d(bytes) avg. speed: %d(bytes/s)", Long.valueOf(j11), Long.valueOf(j10), Long.valueOf(j12));
        lx.a().a(f15423a, "download complete - total time: %d(ms) total download size: %d(bytes) avg. speed: %d(bytes/s), network type: %d", Long.valueOf(j11), Long.valueOf(j10), Long.valueOf(j12), Integer.valueOf(cf.d(this.f15427e)));
    }

    private synchronized void a(f fVar) {
        this.f15430h = new WeakReference<>(fVar);
    }

    private void a(boolean z10) {
        if (z10) {
            try {
                this.f15428f.j(this.f15429g);
            } catch (Throwable unused) {
                lw.d(f15423a, "call manager.onDownloadFail Exception");
            }
        }
        try {
            if (c() && this.f15429g.q() == 1) {
                this.f15429g.e(0);
            }
            this.f15429g.a((k) null);
            this.f15428f.a(this.f15429g);
            this.f15429g = null;
        } catch (Throwable unused2) {
            lw.d(f15423a, "run Exception");
        }
    }

    private static boolean a(f fVar, DownloadTask downloadTask) {
        return downloadTask.h() <= 0 || fVar.b() == 206;
    }

    private f b(f fVar, DownloadTask downloadTask, File file) {
        lw.b(f15423a, "checkConn - try Safe Url");
        if (downloadTask.s() || TextUtils.isEmpty(downloadTask.c()) || !ao.e(file)) {
            lw.b(f15423a, "checkConn - fail to switch to safe url, stop downloading");
            downloadTask.d(3);
            if (file.length() <= 0) {
                ao.b(file);
            }
            dd.a(fVar);
            return null;
        }
        lw.b(f15423a, "checkConn - switch to safe url ok");
        dd.a(fVar);
        downloadTask.b(0L);
        downloadTask.c(0L);
        downloadTask.c(true);
        downloadTask.f((String) null);
        downloadTask.h(0);
        return a(downloadTask, file);
    }

    private synchronized void b(boolean z10) {
        this.f15431i = z10;
    }

    private boolean b() {
        if (!c()) {
            try {
                Thread.sleep(100L);
            } catch (InterruptedException unused) {
                lw.d(f15423a, "exception occur when wait for sync cancel");
            }
        }
        return !c();
    }

    private boolean b(DownloadTask downloadTask) {
        try {
            lw.a(f15423a, "takeTask, taskId:%s, priority:%s, seqNum:%s", downloadTask.o(), Integer.valueOf(downloadTask.l()), Long.valueOf(downloadTask.n()));
            downloadTask.a((DownloadBlockInfo) null);
            if (!c(downloadTask)) {
                lw.a(f15423a, "executeTask, network error, taskId:%s", downloadTask.o());
                return false;
            }
            downloadTask.a(this);
            downloadTask.e(2);
            if (d(downloadTask)) {
                d(downloadTask);
            }
            return false;
        } catch (Throwable th2) {
            lw.d(f15423a, "executeTask Exception, taskId:" + dp.a(downloadTask.o()));
            lw.a(5, th2);
            return b();
        }
    }

    private boolean b(DownloadTask downloadTask, File file) {
        lw.b(f15423a, "download complete");
        if (c()) {
            if (!downloadTask.r()) {
                return false;
            }
            lw.b(f15423a, "onDownloadCompleted - task is cancelled");
            ao.b(file);
            downloadTask.b(0L);
            return false;
        }
        if (downloadTask.L() && !ao.a(downloadTask.d(), file)) {
            lw.c(f15423a, "onDownloadCompleted, check file sha256 failed");
            boolean zC = c(downloadTask, file);
            if (!zC) {
                ao.b(file);
                downloadTask.d(4);
                this.f15428f.j(downloadTask);
            }
            return zC;
        }
        String strP = downloadTask.P();
        if (TextUtils.isEmpty(strP)) {
            strP = aw.hr;
        }
        if (!ao.a(this.f15427e, file, downloadTask.e(), downloadTask.N(), strP)) {
            this.f15428f.j(downloadTask);
            return false;
        }
        lw.b(f15423a, "download success");
        this.f15428f.b(downloadTask, 100);
        this.f15428f.h(downloadTask);
        return false;
    }

    private synchronized boolean c() {
        return this.f15431i;
    }

    private boolean c(DownloadTask downloadTask) {
        int i10;
        if (!cf.e(this.f15428f.f15396b)) {
            i10 = 5;
        } else {
            if (downloadTask.p() || cf.c(this.f15428f.f15396b)) {
                return true;
            }
            i10 = 6;
        }
        downloadTask.d(i10);
        this.f15428f.j(downloadTask);
        return false;
    }

    private boolean c(DownloadTask downloadTask, File file) {
        if (downloadTask.s() || TextUtils.isEmpty(downloadTask.c()) || !cf.c(this.f15427e)) {
            return false;
        }
        downloadTask.c(true);
        downloadTask.b(0L);
        downloadTask.c(0L);
        downloadTask.f((String) null);
        downloadTask.h(0);
        ao.b(file);
        this.f15428f.i(downloadTask);
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized f d() {
        WeakReference<f> weakReference;
        weakReference = this.f15430h;
        return weakReference != null ? weakReference.get() : null;
    }

    /* JADX WARN: Code duplicated, block: B:164:0x02c6  */
    private boolean d(DownloadTask downloadTask) throws Throwable {
        Closeable closeable;
        f fVarA;
        long j;
        long j10;
        DownloadBlockInfo downloadBlockInfo;
        RandomAccessFile randomAccessFile;
        DownloadBlockInfo downloadBlockInfo2;
        long j11;
        k kVar;
        boolean zB;
        long j12;
        k kVar2 = this;
        BufferedInputStream bufferedInputStream = null;
        downloadTask.a((DownloadBlockInfo) null);
        kVar2.b(false);
        if (j.a(kVar2.f15427e, downloadTask)) {
            lw.b(f15423a, "download - file already downloaded");
            if (downloadTask instanceof ja) {
                ((ja) downloadTask).g(true);
            }
            kVar2.f15428f.b(downloadTask, 100);
            kVar2.f15428f.h(downloadTask);
            return false;
        }
        File fileE = e(downloadTask);
        try {
            try {
                fVarA = kVar2.a(downloadTask, fileE);
                if (fVarA == null) {
                    try {
                        kVar2.f15428f.j(downloadTask);
                        dd.a((Closeable) null);
                        dd.a((Closeable) null);
                        if (fVarA != null) {
                            dd.a(fVarA);
                        }
                        return false;
                    } catch (IOException e10) {
                        e = e10;
                        downloadBlockInfo = null;
                        j = 0;
                        j10 = 0;
                    } catch (Throwable th2) {
                        th = th2;
                        randomAccessFile = null;
                        fVarA = fVarA;
                        closeable = randomAccessFile;
                        dd.a((Closeable) bufferedInputStream);
                        dd.a(closeable);
                        if (fVarA != null) {
                            dd.a(fVarA);
                        }
                        throw th;
                    }
                } else {
                    try {
                        try {
                            kVar2.a(fVarA);
                            downloadTask.a(j.b(fVarA));
                            long jH = downloadTask.h();
                            long jG = downloadTask.g();
                            j11 = 0;
                            long j13 = jG - jH;
                            try {
                                downloadTask.c(jH);
                                downloadBlockInfo2 = null;
                                try {
                                    try {
                                        if (!ao.a(j13, fileE.getParent())) {
                                            downloadTask.d(2);
                                            kVar2.f15428f.j(downloadTask);
                                            dd.a((Closeable) null);
                                            dd.a((Closeable) null);
                                            dd.a(fVarA);
                                            return false;
                                        }
                                        if (kVar2.f15434m && !kVar2.c()) {
                                            kVar2.f15434m = false;
                                            kVar2.f15428f.g(downloadTask);
                                        }
                                        try {
                                            lw.b(f15423a, "download start, totalSize: %s leftSize: %s", Long.valueOf(jG), Long.valueOf(j13));
                                            int iE = kVar2.f15428f.e();
                                            bufferedInputStream = new BufferedInputStream(fVarA.a(), iE);
                                            try {
                                                try {
                                                    if (!a(fVarA, downloadTask)) {
                                                        try {
                                                            lw.b(f15423a, "server doesn't support continuous download, %s bytes skipped", Long.valueOf(bufferedInputStream.skip(jH)));
                                                        } catch (Throwable th3) {
                                                            th = th3;
                                                            closeable = null;
                                                            dd.a((Closeable) bufferedInputStream);
                                                            dd.a(closeable);
                                                            if (fVarA != null) {
                                                                dd.a(fVarA);
                                                            }
                                                            throw th;
                                                        }
                                                    }
                                                    RandomAccessFile randomAccessFile2 = new RandomAccessFile(fileE, "rwd");
                                                    try {
                                                        try {
                                                            randomAccessFile2.seek(jH);
                                                            byte[] bArr = new byte[iE];
                                                            u uVar = new u(kVar2.f15428f, iE);
                                                            u.a aVarA = uVar.a();
                                                            lw.b(f15423a, "need control speed: " + aVarA.f15531b);
                                                            long jD = ay.d();
                                                            byte[] bArr2 = bArr;
                                                            try {
                                                                downloadBlockInfo = new DownloadBlockInfo();
                                                                try {
                                                                    downloadBlockInfo.a(jD);
                                                                    downloadTask.a(downloadBlockInfo);
                                                                    long j14 = 0;
                                                                    long j15 = 0;
                                                                    int iMin = 0;
                                                                    int i10 = 0;
                                                                    try {
                                                                        try {
                                                                            try {
                                                                                while (true) {
                                                                                    try {
                                                                                        int i11 = aVarA.f15530a;
                                                                                        u.a aVar = aVarA;
                                                                                        jD = jD;
                                                                                        byte[] bArr3 = bArr2;
                                                                                        try {
                                                                                            int i12 = bufferedInputStream.read(bArr3, 0, i11);
                                                                                            if (i12 <= 0) {
                                                                                                break;
                                                                                            }
                                                                                            try {
                                                                                                if (kVar2.c()) {
                                                                                                    try {
                                                                                                        lw.b(f15423a, "download canceled");
                                                                                                        break;
                                                                                                    } catch (Throwable th4) {
                                                                                                        th = th4;
                                                                                                        bufferedInputStream = bufferedInputStream;
                                                                                                        randomAccessFile = randomAccessFile2;
                                                                                                        fVarA = fVarA;
                                                                                                        closeable = randomAccessFile;
                                                                                                        dd.a((Closeable) bufferedInputStream);
                                                                                                        dd.a(closeable);
                                                                                                        if (fVarA != null) {
                                                                                                            dd.a(fVarA);
                                                                                                        }
                                                                                                        throw th;
                                                                                                    }
                                                                                                }
                                                                                                long j16 = i12;
                                                                                                fVarA = fVarA;
                                                                                                long j17 = jH;
                                                                                                j14 += j16;
                                                                                                try {
                                                                                                    downloadBlockInfo.c(j14);
                                                                                                    uVar.a(i12);
                                                                                                    randomAccessFile2.write(bArr3, 0, i12);
                                                                                                    long j18 = j17 + j16;
                                                                                                    if (jG > 0) {
                                                                                                        try {
                                                                                                            iMin = Math.min(100, Math.max(0, (int) ((100 * j18) / jG)));
                                                                                                        } catch (IOException e11) {
                                                                                                            e = e11;
                                                                                                            kVar2 = this;
                                                                                                        }
                                                                                                    }
                                                                                                    int i13 = iMin;
                                                                                                    downloadTask.b(j18);
                                                                                                    if (j18 > jG && jG > 0) {
                                                                                                        lw.c(f15423a, "downloading, check file size failed");
                                                                                                        kVar2 = this;
                                                                                                        zB = kVar2.c(downloadTask, fileE);
                                                                                                        if (!zB) {
                                                                                                            ao.b(fileE);
                                                                                                            downloadTask.d(3);
                                                                                                            kVar2.f15428f.j(downloadTask);
                                                                                                        }
                                                                                                        dd.a((Closeable) bufferedInputStream);
                                                                                                        dd.a(randomAccessFile2);
                                                                                                        dd.a(fVarA);
                                                                                                        return zB;
                                                                                                    }
                                                                                                    kVar2 = this;
                                                                                                    try {
                                                                                                        long jCurrentTimeMillis = System.currentTimeMillis();
                                                                                                        if (jG > 0) {
                                                                                                            j12 = j18;
                                                                                                            if (i13 - i10 >= 10 || jCurrentTimeMillis - j15 > 1000) {
                                                                                                            }
                                                                                                            kVar2.f15428f.b(downloadTask, i13);
                                                                                                            iMin = i13;
                                                                                                            i10 = iMin;
                                                                                                            j15 = jCurrentTimeMillis;
                                                                                                            jH = j12;
                                                                                                            bArr2 = bArr3;
                                                                                                            aVarA = aVar;
                                                                                                        } else {
                                                                                                            j12 = j18;
                                                                                                        }
                                                                                                        if (i13 == 100) {
                                                                                                            kVar2.f15428f.b(downloadTask, i13);
                                                                                                            iMin = i13;
                                                                                                            i10 = iMin;
                                                                                                            j15 = jCurrentTimeMillis;
                                                                                                        } else {
                                                                                                            iMin = i13;
                                                                                                        }
                                                                                                        jH = j12;
                                                                                                        bArr2 = bArr3;
                                                                                                        aVarA = aVar;
                                                                                                    } catch (IOException e12) {
                                                                                                        e = e12;
                                                                                                    }
                                                                                                    e = e12;
                                                                                                } catch (IOException e13) {
                                                                                                    e = e13;
                                                                                                    kVar2 = this;
                                                                                                } catch (Throwable th5) {
                                                                                                    th = th5;
                                                                                                    bufferedInputStream = bufferedInputStream;
                                                                                                    closeable = randomAccessFile2;
                                                                                                    dd.a((Closeable) bufferedInputStream);
                                                                                                    dd.a(closeable);
                                                                                                    if (fVarA != null) {
                                                                                                        dd.a(fVarA);
                                                                                                    }
                                                                                                    throw th;
                                                                                                }
                                                                                                kVar2 = kVar2;
                                                                                                j10 = j14;
                                                                                                j = jD;
                                                                                                kVar2.a(downloadTask, j, j10, downloadBlockInfo);
                                                                                                throw e;
                                                                                            } catch (IOException e14) {
                                                                                                e = e14;
                                                                                            } catch (Throwable th6) {
                                                                                                th = th6;
                                                                                                fVarA = fVarA;
                                                                                                bufferedInputStream = bufferedInputStream;
                                                                                                closeable = randomAccessFile2;
                                                                                                dd.a((Closeable) bufferedInputStream);
                                                                                                dd.a(closeable);
                                                                                                if (fVarA != null) {
                                                                                                    dd.a(fVarA);
                                                                                                }
                                                                                                throw th;
                                                                                            }
                                                                                            j10 = j14;
                                                                                            j = jD;
                                                                                            kVar2.a(downloadTask, j, j10, downloadBlockInfo);
                                                                                            throw e;
                                                                                        } catch (IOException e15) {
                                                                                            e = e15;
                                                                                        }
                                                                                    } catch (IOException e16) {
                                                                                        e = e16;
                                                                                        j = jD;
                                                                                        j10 = j14;
                                                                                    }
                                                                                }
                                                                                kVar2.a(downloadTask, j, j10, downloadBlockInfo);
                                                                                zB = kVar2.b(downloadTask, fileE);
                                                                                dd.a((Closeable) bufferedInputStream);
                                                                                dd.a(randomAccessFile2);
                                                                                dd.a(fVarA);
                                                                                return zB;
                                                                            } catch (IOException e17) {
                                                                                e = e17;
                                                                            }
                                                                            if (downloadTask instanceof ja) {
                                                                                ((ja) downloadTask).b(Long.valueOf(System.currentTimeMillis()));
                                                                            }
                                                                            kVar2 = kVar;
                                                                            j10 = j14;
                                                                            j = jD;
                                                                        } catch (Throwable th7) {
                                                                            th = th7;
                                                                            bufferedInputStream = bufferedInputStream;
                                                                            closeable = randomAccessFile2;
                                                                            dd.a((Closeable) bufferedInputStream);
                                                                            dd.a(closeable);
                                                                            if (fVarA != null) {
                                                                                dd.a(fVarA);
                                                                            }
                                                                            throw th;
                                                                        }
                                                                    } catch (IOException e18) {
                                                                        e = e18;
                                                                        kVar2 = kVar;
                                                                        j10 = j14;
                                                                        j = jD;
                                                                    }
                                                                    kVar = kVar2;
                                                                    fVarA = fVarA;
                                                                } catch (IOException e19) {
                                                                    e = e19;
                                                                    j = jD;
                                                                    j10 = 0;
                                                                }
                                                            } catch (IOException e20) {
                                                                e = e20;
                                                                j = jD;
                                                                j10 = 0;
                                                                downloadBlockInfo = null;
                                                            }
                                                        } catch (Throwable th8) {
                                                            th = th8;
                                                        }
                                                    } catch (IOException e21) {
                                                        e = e21;
                                                        j = 0;
                                                        j10 = 0;
                                                    }
                                                } catch (IOException e22) {
                                                    e = e22;
                                                    j = 0;
                                                    j10 = 0;
                                                    downloadBlockInfo = null;
                                                }
                                            } catch (Throwable th9) {
                                                th = th9;
                                            }
                                        } catch (IOException e23) {
                                            e = e23;
                                            j = j11;
                                            j10 = j;
                                            downloadBlockInfo = downloadBlockInfo2;
                                        }
                                    } catch (IOException e24) {
                                        e = e24;
                                    }
                                } catch (Throwable th10) {
                                    th = th10;
                                    bufferedInputStream = null;
                                    closeable = bufferedInputStream;
                                }
                            } catch (IOException e25) {
                                e = e25;
                                downloadBlockInfo2 = null;
                            }
                        } catch (Throwable th11) {
                            th = th11;
                        }
                    } catch (IOException e26) {
                        e = e26;
                        downloadBlockInfo2 = null;
                        j11 = 0;
                    }
                }
            } catch (Throwable th12) {
                th = th12;
            }
        } catch (IOException e27) {
            e = e27;
            j = 0;
            j10 = 0;
            downloadBlockInfo = null;
        } catch (Throwable th13) {
            th = th13;
            closeable = null;
            fVarA = null;
        }
        dd.a((Closeable) bufferedInputStream);
        dd.a(closeable);
        if (fVarA != null) {
            dd.a(fVarA);
        }
        throw th;
    }

    private File e(DownloadTask downloadTask) throws IOException {
        long length;
        File file = new File(downloadTask.f());
        if (file.exists()) {
            length = file.length();
        } else {
            File parentFile = file.getParentFile();
            if ((!parentFile.exists() || !parentFile.isDirectory()) && !ao.f(parentFile)) {
                lw.c(f15423a, "failed to create dirs");
                throw new IOException("fail to create dirs");
            }
            if (!file.createNewFile()) {
                lw.c(f15423a, "failed to create new temp file");
                throw new IOException("fail to create new temp file");
            }
            length = 0;
        }
        downloadTask.b(length);
        return file;
    }

    private boolean e() {
        boolean z10;
        synchronized (this.f15432k) {
            z10 = this.j;
        }
        return z10;
    }

    public void a() {
        synchronized (this.f15432k) {
            this.j = true;
        }
    }

    public void a(DownloadTask downloadTask) {
        if (downloadTask == null || !downloadTask.equals(this.f15429g) || downloadTask.K() != DownloadTask.a.DOWN_LOAD_MODE_FROM_SELF || c()) {
            return;
        }
        b(true);
        if (lw.a()) {
            lw.a(f15423a, "cancelCurrentTask, taskId:%s", downloadTask.o());
        }
        com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.download.k.1
            @Override // java.lang.Runnable
            public void run() {
                dd.a(k.this.d());
            }
        });
    }

    @Override // java.lang.Runnable
    public void run() {
        int i10;
        lw.b(f15423a, "[%s] running...", this);
        this.f15429g = null;
        boolean zB = false;
        while (!e()) {
            try {
                synchronized (this) {
                    while (this.f15428f.d() > 0 && !cf.e(this.f15428f.f15396b)) {
                        try {
                            wait(1000L);
                        } catch (Throwable th2) {
                            throw th2;
                        }
                    }
                }
                this.f15433l = 0;
                this.f15434m = true;
                DownloadTask downloadTaskC = this.f15428f.c();
                this.f15429g = downloadTaskC;
                if (downloadTaskC != null) {
                    zB = false;
                    do {
                        synchronized (this) {
                            if (zB) {
                                try {
                                    long jPow = (long) (Math.pow(2.0d, this.f15433l - 1) * 500.0d);
                                    lw.d(f15423a, "retry, interval:" + jPow + ", count:" + this.f15433l);
                                    wait(jPow);
                                } catch (Throwable th3) {
                                    throw th3;
                                }
                            }
                        }
                        zB = b(this.f15429g);
                        if (!zB) {
                            break;
                        }
                        i10 = this.f15433l;
                        this.f15433l = i10 + 1;
                    } while (i10 < 3);
                }
                if (this.f15429g != null) {
                    a(zB);
                }
            } catch (Throwable th4) {
                try {
                    lw.d(f15423a, "run Throwable");
                    lw.a(5, th4);
                    DownloadTask downloadTask = this.f15429g;
                    if (downloadTask != null && (downloadTask instanceof ja)) {
                        ((ja) downloadTask).m(th4.getClass().getSimpleName() + "," + th4.getMessage());
                    }
                    if (this.f15429g != null) {
                    }
                } catch (Throwable th5) {
                    if (this.f15429g != null) {
                        a(zB);
                    }
                    throw th5;
                }
            }
        }
    }

    public String toString() {
        return f15423a;
    }
}
