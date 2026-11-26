package com.huawei.openalliance.ad.ppskit.download.local.base;

import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.annotations.OuterVisible;
import com.huawei.openalliance.ad.ppskit.annotations.f;

/* JADX INFO: loaded from: classes3.dex */
public class LocalDownloadTask {
    private boolean allowedMobileNetowrk;
    private long downloadedSize;
    private long fileTotalSize;
    private int pauseReason;
    private int priority;
    private int progress;
    private String sha256;
    private String url;

    @f
    private final byte[] lock = new byte[0];

    @f
    private int status = 0;

    public interface a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final int f15474a = 0;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final int f15475b = 1;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final int f15476c = 2;
    }

    public void a(long j) {
        this.fileTotalSize = j;
    }

    public void b(long j) {
        this.downloadedSize = j;
    }

    public void c(int i10) {
        synchronized (this.lock) {
            this.status = i10;
        }
    }

    public void d(int i10) {
        this.priority = i10;
    }

    public void e(int i10) {
        this.progress = i10;
    }

    public boolean equals(Object obj) {
        if (obj == null) {
            return false;
        }
        if (this == obj) {
            return true;
        }
        return (obj instanceof LocalDownloadTask) && TextUtils.equals(g(), ((LocalDownloadTask) obj).g());
    }

    public void f(int i10) {
        this.pauseReason = i10;
    }

    public String g() {
        return s();
    }

    @OuterVisible
    public long getDownloadedSize() {
        return this.downloadedSize;
    }

    @OuterVisible
    public int getProgress() {
        return this.progress;
    }

    @OuterVisible
    public int getStatus() {
        int i10;
        synchronized (this.lock) {
            i10 = this.status;
        }
        return i10;
    }

    public int hashCode() {
        return g() != null ? g().hashCode() : super.hashCode();
    }

    public void m(String str) {
        this.url = str;
    }

    public void n(String str) {
        this.sha256 = str;
    }

    public String s() {
        return this.url;
    }

    @OuterVisible
    public void setAllowedMobileNetowrk(boolean z10) {
        this.allowedMobileNetowrk = z10;
    }

    public String t() {
        return this.sha256;
    }

    public long u() {
        return this.fileTotalSize;
    }

    public int v() {
        return this.priority;
    }

    public boolean w() {
        return this.allowedMobileNetowrk;
    }

    public int x() {
        return this.pauseReason;
    }
}
