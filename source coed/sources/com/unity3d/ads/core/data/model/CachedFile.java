package com.unity3d.ads.core.data.model;

import a0.a;
import androidx.appcompat.widget.y;
import com.huawei.hms.framework.common.NetworkUtil;
import java.io.File;
import kotlin.jvm.internal.g;
import kotlin.jvm.internal.l;

/* JADX INFO: loaded from: classes3.dex */
public final class CachedFile {
    private final long contentLength;
    private final String extension;
    private final File file;
    private final String name;
    private final int priority;
    private final String protocol;
    private final String url;

    public CachedFile(String str, String str2, File file, String str3, long j, String str4, int i10) {
        this.url = str;
        this.name = str2;
        this.file = file;
        this.extension = str3;
        this.contentLength = j;
        this.protocol = str4;
        this.priority = i10;
    }

    public /* synthetic */ CachedFile(String str, String str2, File file, String str3, long j, String str4, int i10, int i11, g gVar) {
        this(str, str2, (i11 & 4) != 0 ? null : file, (i11 & 8) != 0 ? "" : str3, (i11 & 16) != 0 ? -1L : j, (i11 & 32) != 0 ? "" : str4, (i11 & 64) != 0 ? NetworkUtil.UNAVAILABLE : i10);
    }

    public static /* synthetic */ CachedFile copy$default(CachedFile cachedFile, String str, String str2, File file, String str3, long j, String str4, int i10, int i11, Object obj) {
        if ((i11 & 1) != 0) {
            str = cachedFile.url;
        }
        if ((i11 & 2) != 0) {
            str2 = cachedFile.name;
        }
        if ((i11 & 4) != 0) {
            file = cachedFile.file;
        }
        if ((i11 & 8) != 0) {
            str3 = cachedFile.extension;
        }
        if ((i11 & 16) != 0) {
            j = cachedFile.contentLength;
        }
        if ((i11 & 32) != 0) {
            str4 = cachedFile.protocol;
        }
        if ((i11 & 64) != 0) {
            i10 = cachedFile.priority;
        }
        long j10 = j;
        File file2 = file;
        String str5 = str3;
        return cachedFile.copy(str, str2, file2, str5, j10, str4, i10);
    }

    public final String component1() {
        return this.url;
    }

    public final String component2() {
        return this.name;
    }

    public final File component3() {
        return this.file;
    }

    public final String component4() {
        return this.extension;
    }

    public final long component5() {
        return this.contentLength;
    }

    public final String component6() {
        return this.protocol;
    }

    public final int component7() {
        return this.priority;
    }

    public final CachedFile copy(String str, String str2, File file, String str3, long j, String str4, int i10) {
        return new CachedFile(str, str2, file, str3, j, str4, i10);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof CachedFile)) {
            return false;
        }
        CachedFile cachedFile = (CachedFile) obj;
        return l.a(this.url, cachedFile.url) && l.a(this.name, cachedFile.name) && l.a(this.file, cachedFile.file) && l.a(this.extension, cachedFile.extension) && this.contentLength == cachedFile.contentLength && l.a(this.protocol, cachedFile.protocol) && this.priority == cachedFile.priority;
    }

    public final long getContentLength() {
        return this.contentLength;
    }

    public final String getExtension() {
        return this.extension;
    }

    public final File getFile() {
        return this.file;
    }

    public final String getName() {
        return this.name;
    }

    public final int getPriority() {
        return this.priority;
    }

    public final String getProtocol() {
        return this.protocol;
    }

    public final String getUrl() {
        return this.url;
    }

    public int hashCode() {
        int iA = a.a(this.url.hashCode() * 31, 31, this.name);
        File file = this.file;
        int iHashCode = (iA + (file == null ? 0 : file.hashCode())) * 31;
        String str = this.extension;
        int iHashCode2 = str != null ? str.hashCode() : 0;
        long j = this.contentLength;
        return a.a((((iHashCode + iHashCode2) * 31) + ((int) (j ^ (j >>> 32)))) * 31, 31, this.protocol) + this.priority;
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder("CachedFile(url=");
        sb2.append(this.url);
        sb2.append(", name=");
        sb2.append(this.name);
        sb2.append(", file=");
        sb2.append(this.file);
        sb2.append(", extension=");
        sb2.append(this.extension);
        sb2.append(", contentLength=");
        sb2.append(this.contentLength);
        sb2.append(", protocol=");
        sb2.append(this.protocol);
        sb2.append(", priority=");
        return y.f(sb2, this.priority, ')');
    }
}
