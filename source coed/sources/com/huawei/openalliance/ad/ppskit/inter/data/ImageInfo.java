package com.huawei.openalliance.ad.ppskit.inter.data;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.annotations.OuterVisible;
import com.huawei.openalliance.ad.ppskit.utils.dr;
import java.io.Serializable;

/* JADX INFO: loaded from: classes3.dex */
@OuterVisible
public class ImageInfo implements Serializable {
    private static final long serialVersionUID = 30414300;
    private boolean checkSha256;
    private int fileSize;
    private int height;
    private String imageType;
    private String sha256;
    private String url;
    private int width;

    @OuterVisible
    public ImageInfo() {
        this.width = 0;
        this.height = 0;
        this.checkSha256 = true;
    }

    public ImageInfo(com.huawei.openalliance.ad.ppskit.beans.metadata.ImageInfo imageInfo) {
        this.width = 0;
        this.height = 0;
        this.checkSha256 = true;
        if (imageInfo != null) {
            this.url = imageInfo.c();
            this.width = imageInfo.e();
            this.height = imageInfo.f();
            this.sha256 = imageInfo.a();
            this.imageType = imageInfo.b();
            this.fileSize = imageInfo.g();
            this.checkSha256 = imageInfo.h() == 0;
        }
    }

    public int a() {
        return 52428800;
    }

    public void a(int i10) {
        this.height = i10;
    }

    public void a(String str) {
        this.imageType = str;
    }

    public void a(boolean z10) {
        this.checkSha256 = z10;
    }

    public boolean a(Context context) {
        return dr.a(context, this.url, a());
    }

    public void b(int i10) {
        this.width = i10;
    }

    public void b(String str) {
        this.sha256 = str;
    }

    public boolean b(Context context) {
        if (dr.a(context, this.url, a())) {
            return !this.checkSha256 || dr.a(context, this.url, this.sha256);
        }
        return false;
    }

    public void c(int i10) {
        this.fileSize = i10;
    }

    public void c(String str) {
        this.url = str;
    }

    @OuterVisible
    public int getFileSize() {
        return this.fileSize;
    }

    @OuterVisible
    public int getHeight() {
        return this.height;
    }

    @OuterVisible
    public String getImageType() {
        return this.imageType;
    }

    @OuterVisible
    public String getSha256() {
        return this.sha256;
    }

    @OuterVisible
    public String getUrl() {
        return this.url;
    }

    @OuterVisible
    public int getWidth() {
        return this.width;
    }

    @OuterVisible
    public boolean isCheckSha256() {
        return this.checkSha256;
    }
}
