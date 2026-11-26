package com.huawei.openalliance.ad.ppskit.beans.apidesign;

import com.huawei.openalliance.ad.ppskit.annotations.a;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class ApiMetaData {
    private ApiApkInfo apif;
    private List<ApiAdSourceInfo> asif;

    @a
    private String cu;
    private String dpr;
    private List<ApiImageInfo> imif;

    @a
    private String itnt;
    private String lpt;
    private String pvu;
    private ApiVideoInfo vdif;

    public String a() {
        return this.cu;
    }

    public void a(ApiApkInfo apiApkInfo) {
        this.apif = apiApkInfo;
    }

    public void a(ApiVideoInfo apiVideoInfo) {
        this.vdif = apiVideoInfo;
    }

    public void a(String str) {
        this.cu = str;
    }

    public void a(List<ApiImageInfo> list) {
        this.imif = list;
    }

    public List<ApiImageInfo> b() {
        return this.imif;
    }

    public void b(String str) {
        this.lpt = str;
    }

    public void b(List<ApiAdSourceInfo> list) {
        this.asif = list;
    }

    public ApiVideoInfo c() {
        return this.vdif;
    }

    public void c(String str) {
        this.pvu = str;
    }

    public ApiApkInfo d() {
        return this.apif;
    }

    public void d(String str) {
        this.itnt = str;
    }

    public String e() {
        return this.lpt;
    }

    public void e(String str) {
        this.dpr = str;
    }

    public String f() {
        return this.pvu;
    }

    public String g() {
        return this.itnt;
    }

    public List<ApiAdSourceInfo> h() {
        return this.asif;
    }

    public String i() {
        return this.dpr;
    }
}
