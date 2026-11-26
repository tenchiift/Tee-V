package com.huawei.openalliance.ad.ppskit.download;

import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.inner.DownloadBlockInfo;
import com.huawei.openalliance.ad.ppskit.beans.inner.HttpConnection;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentResource;
import java.util.concurrent.atomic.AtomicLong;

/* JADX INFO: loaded from: classes3.dex */
public class DownloadTask implements Comparable<DownloadTask> {
    private static final AtomicLong SEQ = new AtomicLong(0);
    private String agVerifyCode;
    private boolean allowedMobileNetowrk;
    private ContentResource contentResource;
    private DownloadBlockInfo downloadBlockInfo;
    private boolean downloadFromSafeUrl;
    private String downloadParameter;
    private long downloadStartSize;
    private long downloadedSize;
    private long fileTotalSize;

    @com.huawei.openalliance.ad.ppskit.annotations.f
    private HttpConnection httpConnection;

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    private int f15260id;
    private boolean isWorking;
    private String localPath;
    private int priority;
    private int progress;
    private int redirectCount;
    private String redirectUrl;
    private String safeUrl;
    private String sha256;
    private boolean shouldNotUploadPauseEvent;
    private String tmpLocalPath;
    private String url;
    private k worker;
    private final byte[] lock = new byte[0];
    private boolean checkSha256 = true;
    private int status = 0;
    private int failedReason = 0;
    private int pauseReason = 0;
    private boolean canceled = false;
    private String cacheType = aw.hr;
    private int agRealFailedReason = 0;
    private final long seqNum = SEQ.getAndIncrement();

    public enum a {
        DOWN_LOAD_MODE_FROM_SELF,
        DOWN_LOAD_MODE_FROM_AG,
        DOWN_LOAD_MINI_FROM_AG,
        DOWN_LOAD_MODE_FROM_AG_SPECIFIED
    }

    public interface b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final int f15266a = 0;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final int f15267b = 1;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final int f15268c = 2;
    }

    public String A() {
        return "";
    }

    public String B() {
        return this.downloadParameter;
    }

    public boolean C() {
        return this.isWorking;
    }

    public ContentRecord D() {
        return null;
    }

    public HttpConnection E() {
        return this.httpConnection;
    }

    public k F() {
        return this.worker;
    }

    public void G() {
        k kVarF = F();
        if (kVarF != null) {
            kVarF.a(this);
        }
    }

    public DownloadBlockInfo H() {
        return this.downloadBlockInfo;
    }

    public void I() {
        DownloadBlockInfo downloadBlockInfo = this.downloadBlockInfo;
        if (downloadBlockInfo == null) {
            return;
        }
        downloadBlockInfo.a(this.downloadStartSize <= 0 && this.downloadedSize == this.fileTotalSize);
    }

    public long J() {
        return this.downloadStartSize;
    }

    public a K() {
        return a.DOWN_LOAD_MODE_FROM_SELF;
    }

    public boolean L() {
        return this.checkSha256;
    }

    public boolean M() {
        return this.shouldNotUploadPauseEvent;
    }

    public ContentResource N() {
        return this.contentResource;
    }

    public String O() {
        return this.agVerifyCode;
    }

    public String P() {
        return this.cacheType;
    }

    public int a() {
        return this.f15260id;
    }

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public int compareTo(DownloadTask downloadTask) {
        if (downloadTask == null) {
            return -1;
        }
        int i10 = downloadTask.priority - this.priority;
        if (i10 == 0) {
            return this.seqNum < downloadTask.seqNum ? -1 : 1;
        }
        return i10;
    }

    public void a(int i10) {
        this.f15260id = i10;
    }

    public void a(long j) {
        this.fileTotalSize = j;
    }

    public void a(DownloadBlockInfo downloadBlockInfo) {
        this.downloadBlockInfo = downloadBlockInfo;
    }

    public void a(HttpConnection httpConnection) {
        this.httpConnection = httpConnection;
    }

    public void a(ContentResource contentResource) {
        this.contentResource = contentResource;
    }

    public void a(k kVar) {
        this.worker = kVar;
    }

    public void a(String str) {
        this.url = str;
    }

    public void a(boolean z10) {
        this.allowedMobileNetowrk = z10;
    }

    public String b() {
        return this.url;
    }

    public void b(int i10) {
        this.agRealFailedReason = i10;
    }

    public void b(long j) {
        this.downloadedSize = j;
    }

    public void b(String str) {
        this.safeUrl = str;
    }

    public void b(boolean z10) {
        this.canceled = z10;
    }

    public String c() {
        return this.safeUrl;
    }

    public void c(int i10) {
        synchronized (this.lock) {
            this.status = i10;
        }
    }

    public void c(long j) {
        this.downloadStartSize = j;
    }

    public void c(String str) {
        this.sha256 = str;
    }

    public void c(boolean z10) {
        this.downloadFromSafeUrl = z10;
    }

    public String d() {
        return this.sha256;
    }

    public void d(int i10) {
        this.failedReason = i10;
    }

    public void d(String str) {
        this.localPath = str;
    }

    public void d(boolean z10) {
        this.isWorking = z10;
    }

    public String e() {
        return this.localPath;
    }

    public void e(int i10) {
        this.priority = i10;
    }

    public void e(String str) {
        this.tmpLocalPath = str;
    }

    public void e(boolean z10) {
        this.checkSha256 = z10;
    }

    public boolean equals(Object obj) {
        if (obj == null) {
            return false;
        }
        if (this == obj) {
            return true;
        }
        return (obj instanceof DownloadTask) && TextUtils.equals(o(), ((DownloadTask) obj).o());
    }

    public String f() {
        return this.tmpLocalPath;
    }

    public void f(int i10) {
        this.progress = i10;
    }

    public void f(String str) {
        this.redirectUrl = str;
    }

    public void f(boolean z10) {
        this.shouldNotUploadPauseEvent = z10;
    }

    public long g() {
        return this.fileTotalSize;
    }

    public void g(int i10) {
        this.pauseReason = i10;
    }

    public void g(String str) {
        this.downloadParameter = str;
    }

    public long h() {
        return this.downloadedSize;
    }

    public void h(int i10) {
        this.redirectCount = i10;
    }

    public void h(String str) {
        this.agVerifyCode = str;
    }

    public int hashCode() {
        return o() != null ? o().hashCode() : super.hashCode();
    }

    public int i() {
        return this.agRealFailedReason;
    }

    public void i(String str) {
        this.cacheType = str;
    }

    public int j() {
        int i10;
        synchronized (this.lock) {
            i10 = this.status;
        }
        return i10;
    }

    public int k() {
        return this.failedReason;
    }

    public int l() {
        return this.priority;
    }

    public int m() {
        return this.progress;
    }

    public long n() {
        return this.seqNum;
    }

    public String o() {
        return b();
    }

    public boolean p() {
        return this.allowedMobileNetowrk;
    }

    public int q() {
        return this.pauseReason;
    }

    public boolean r() {
        return this.canceled;
    }

    public boolean s() {
        return this.downloadFromSafeUrl;
    }

    public String t() {
        return this.redirectUrl;
    }

    public int u() {
        return this.redirectCount;
    }

    public String v() {
        return "";
    }

    public String w() {
        return "";
    }

    public String x() {
        return "";
    }

    public String y() {
        return "";
    }

    public String z() {
        return "";
    }
}
