package com.huawei.openalliance.ad.ppskit;

import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentResource;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;

/* JADX INFO: loaded from: classes3.dex */
public class mv implements ml {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final String f17004a = "";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f17005b = "DiskManager";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f17006c = "file://";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f17007d = "temp_";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final mk f17008e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final is f17009f;

    public mv(mk mkVar, is isVar) {
        this.f17008e = mkVar;
        this.f17009f = isVar;
    }

    private ContentResource a(String str, String str2, String str3) {
        ContentResource contentResource = new ContentResource();
        contentResource.a(7);
        contentResource.c(str2);
        contentResource.b(str3);
        contentResource.a(str);
        contentResource.c(1);
        return contentResource;
    }

    private String b(String str, String str2) {
        return f17007d + str2 + com.huawei.openalliance.ad.ppskit.utils.da.a(str);
    }

    private String d(String str) {
        return "cache_" + com.huawei.openalliance.ad.ppskit.utils.da.a(str);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ml
    public na a(String str, String str2) {
        File file = new File(this.f17008e.a(), b(str, str2));
        try {
            if (file.exists()) {
                lw.b(f17005b, "temporary resource file is exists");
                return new na(file.getName(), new FileOutputStream(file, true), file.length());
            }
            if (file.createNewFile()) {
                lw.b(f17005b, "Successfully created temporary resource file");
                return new na(file.getName(), new FileOutputStream(file), 0L);
            }
            lw.d(f17005b, "Failed created new temporary resource file");
            return null;
        } catch (IOException unused) {
            lw.d(f17005b, "Failed created temporary resource file");
            return null;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ml
    public File a(String str, na naVar) {
        return a(str, naVar, null, null);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ml
    public File a(String str, na naVar, String str2, String str3) {
        lw.b(f17005b, "try to save cache file");
        try {
            naVar.b().close();
        } catch (IOException unused) {
            lw.d(f17005b, "Failed to close the tempResource");
        }
        File file = new File(this.f17008e.a(), naVar.a());
        String strD = d(str);
        File file2 = new File(this.f17008e.a(), strD);
        if (file2.exists() && !file2.delete()) {
            lw.a(f17005b, "Failed to create complete resource file,because old file %s exists but not delete", file2.getName());
        }
        if (file.renameTo(file2)) {
            lw.a(f17005b, "Cache file %s completed", file2.getName());
            this.f17009f.a(strD, a(strD, str2, str3));
        } else {
            lw.c(f17005b, "Failed to save the cached file %s", file2.getName());
        }
        return file2;
    }

    @Override // com.huawei.openalliance.ad.ppskit.ml
    public String a(String str) {
        lw.a(f17005b, "try to get cache file for " + com.huawei.openalliance.ad.ppskit.utils.dp.a(str));
        File file = new File(this.f17008e.a(), d(str));
        if (!file.exists()) {
            lw.a(f17005b, "The requested cache file for url %s does not exist", com.huawei.openalliance.ad.ppskit.utils.dp.a(str));
            return "";
        }
        a(file);
        return "file://" + com.huawei.openalliance.ad.ppskit.utils.ao.g(file);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ml
    public void a(na naVar) {
        File file = (this.f17008e == null || naVar == null) ? null : new File(this.f17008e.a(), naVar.a());
        if (file == null || !file.exists()) {
            return;
        }
        if (file.delete()) {
            lw.b(f17005b, "Successfully deleted file that failed to cache");
        } else {
            lw.d(f17005b, "Failed to delete temporary file");
        }
    }

    public void a(File file) {
        mq.b(file);
        this.f17009f.a(file.getName(), System.currentTimeMillis());
    }

    @Override // com.huawei.openalliance.ad.ppskit.ml
    public boolean b(String str) {
        return !TextUtils.isEmpty(a(str));
    }

    @Override // com.huawei.openalliance.ad.ppskit.ml
    public void c(String str) {
        File file = new File(this.f17008e.a(), d(str));
        if (file.exists()) {
            if (file.delete()) {
                this.f17009f.a(file.getName(), false, null);
            } else {
                lw.d(f17005b, "delete damaged cache file failed.");
            }
            lw.b(f17005b, "successful delete damaged cache file");
        }
    }
}
