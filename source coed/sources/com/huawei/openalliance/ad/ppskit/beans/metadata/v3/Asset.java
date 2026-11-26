package com.huawei.openalliance.ad.ppskit.beans.metadata.v3;

import com.huawei.openalliance.ad.ppskit.beans.openrtb.Data;
import com.huawei.openalliance.ad.ppskit.beans.openrtb.Image;
import com.huawei.openalliance.ad.ppskit.beans.openrtb.Title;
import com.huawei.openalliance.ad.ppskit.beans.openrtb.Video;
import java.io.Serializable;

/* JADX INFO: loaded from: classes3.dex */
public class Asset implements Serializable {
    private static final long serialVersionUID = 1094499159973642680L;
    private String alias;
    private String context;
    private Data data;
    private String filePath;

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    private int f14021id;
    private Image img;
    private Title title;
    private Video video;

    public int a() {
        return this.f14021id;
    }

    public void a(int i10) {
        this.f14021id = i10;
    }

    public void a(Data data) {
        this.data = data;
    }

    public void a(Image image) {
        this.img = image;
    }

    public void a(Title title) {
        this.title = title;
    }

    public void a(Video video) {
        this.video = video;
    }

    public void a(String str) {
        this.alias = str;
    }

    public String b() {
        return this.alias;
    }

    public void b(String str) {
        this.filePath = str;
    }

    public Data c() {
        return this.data;
    }

    public void c(String str) {
        this.context = str;
    }

    public Image d() {
        return this.img;
    }

    public Video e() {
        return this.video;
    }

    public Title f() {
        return this.title;
    }

    public String g() {
        return this.filePath;
    }

    public String h() {
        return this.context;
    }
}
