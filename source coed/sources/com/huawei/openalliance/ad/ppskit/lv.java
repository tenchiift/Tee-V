package com.huawei.openalliance.ad.ppskit;

import android.text.TextUtils;
import android.util.Log;
import java.io.File;

/* JADX INFO: loaded from: classes3.dex */
public final class lv extends lu {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f16770b = "FileLogNode";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final long f16771c = 4194304;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private File f16772d;

    private lv() {
    }

    public static mc a() {
        return new ma(new lv());
    }

    private void a(String str) {
        if (str == null || this.f16772d == null) {
            return;
        }
        String str2 = str + '\n';
        if (b(str2)) {
            com.huawei.openalliance.ad.ppskit.utils.ao.a(this.f16772d, str2, true);
        }
    }

    private boolean b(String str) {
        String str2;
        if (this.f16772d.length() + ((long) str.length()) > f16771c) {
            File file = new File(this.f16772d.getPath() + ".bak");
            if (file.exists() ? file.delete() : true) {
                str2 = this.f16772d.renameTo(file) ? "Cannot rename log file to bak." : "Failed to backup the log file.";
            }
            Log.w(f16770b, str2);
            return false;
        }
        return true;
    }

    @Override // com.huawei.openalliance.ad.ppskit.mc
    public mc a(String str, String str2) {
        if (str2 == null || str2.isEmpty()) {
            Log.e(f16770b, "Failed to initialize the file logger, parameter error.");
            return this;
        }
        if (this.f16772d == null && !TextUtils.isEmpty(str)) {
            File file = new File(str, "Log");
            if (file.isDirectory() || com.huawei.openalliance.ad.ppskit.utils.ao.f(file)) {
                File file2 = new File(file, str2.concat(".log"));
                this.f16772d = file2;
                file2.setReadable(true);
                this.f16772d.setWritable(true);
                this.f16772d.setExecutable(false, false);
                return this;
            }
        }
        Log.e(f16770b, "Failed to initialize the file logger.");
        return this;
    }

    @Override // com.huawei.openalliance.ad.ppskit.mc
    public void a(me meVar, int i10, String str) {
        if (meVar == null) {
            return;
        }
        a(meVar.a() + meVar.c());
        mc mcVar = this.f16769a;
        if (mcVar != null) {
            mcVar.a(meVar, i10, str);
        }
    }
}
