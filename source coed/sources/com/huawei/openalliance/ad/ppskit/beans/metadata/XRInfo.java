package com.huawei.openalliance.ad.ppskit.beans.metadata;

import com.huawei.openalliance.ad.ppskit.annotations.h;
import com.huawei.openalliance.ad.ppskit.constant.NetworkTypeForControl;
import java.io.Serializable;

/* JADX INFO: loaded from: classes3.dex */
public class XRInfo implements Serializable {
    private static final long serialVersionUID = 30439300;

    /* JADX INFO: renamed from: bg, reason: collision with root package name */
    private ImageInfo f14019bg;
    private String cta;

    /* JADX INFO: renamed from: df, reason: collision with root package name */
    private String f14020df;

    @h(b = NetworkTypeForControl.class, c = 0)
    private int downNet;
    private String mfn;
    private ImageInfo prv;
    private String title;
    private ImageInfo xrFile;

    public XRInfo() {
        this.downNet = 0;
    }

    public XRInfo(ImageInfo imageInfo, String str, String str2, ImageInfo imageInfo2, ImageInfo imageInfo3, String str3, String str4, int i10) {
        this.xrFile = imageInfo;
        this.mfn = str;
        this.f14020df = str2;
        this.f14019bg = imageInfo2;
        this.prv = imageInfo3;
        this.title = str3;
        this.cta = str4;
        this.downNet = i10;
    }

    public ImageInfo a() {
        return this.xrFile;
    }

    public void a(int i10) {
        this.downNet = i10;
    }

    public void a(ImageInfo imageInfo) {
        this.xrFile = imageInfo;
    }

    public void a(String str) {
        this.mfn = str;
    }

    public String b() {
        return this.mfn;
    }

    public void b(ImageInfo imageInfo) {
        this.f14019bg = imageInfo;
    }

    public void b(String str) {
        this.f14020df = str;
    }

    public String c() {
        return this.f14020df;
    }

    public void c(ImageInfo imageInfo) {
        this.prv = imageInfo;
    }

    public void c(String str) {
        this.title = str;
    }

    public ImageInfo d() {
        return this.f14019bg;
    }

    public void d(String str) {
        this.cta = str;
    }

    public ImageInfo e() {
        return this.prv;
    }

    public String f() {
        return this.title;
    }

    public String g() {
        return this.cta;
    }

    public int h() {
        return this.downNet;
    }
}
