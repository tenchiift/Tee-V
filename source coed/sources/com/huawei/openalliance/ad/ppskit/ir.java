package com.huawei.openalliance.ad.ppskit;

import android.os.FileObserver;
import j$.util.concurrent.ConcurrentHashMap;
import java.io.File;
import java.util.Arrays;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class ir extends FileObserver {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f16281a = "FileListener";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Map<String, Integer> f16282b;

    public ir(File file) {
        super(file);
        this.f16282b = new ConcurrentHashMap();
    }

    public ir(String str) {
        super(str);
        this.f16282b = new ConcurrentHashMap();
    }

    private boolean b(String str) {
        return this.f16282b.containsKey(str) && this.f16282b.get(str).intValue() > 0;
    }

    private void c(String str) {
        Map<String, Integer> map;
        int iValueOf;
        if (lw.a()) {
            lw.a(f16281a, "setNotAccessed, accessMap = %s", Arrays.asList(this.f16282b));
        }
        lw.a(f16281a, "setAccessed, accessMap = %s", Arrays.asList(this.f16282b));
        if (this.f16282b.containsKey(str)) {
            map = this.f16282b;
            iValueOf = Integer.valueOf(map.get(str).intValue() + 1);
        } else {
            map = this.f16282b;
            iValueOf = 1;
        }
        map.put(str, iValueOf);
    }

    private void d(String str) {
        if (lw.a()) {
            lw.a(f16281a, "setNotAccessed, accessMap = %s", Arrays.asList(this.f16282b));
        }
        if (this.f16282b.containsKey(str)) {
            if (this.f16282b.get(str).intValue() <= 1) {
                this.f16282b.remove(str);
            } else {
                Map<String, Integer> map = this.f16282b;
                map.put(str, Integer.valueOf(map.get(str).intValue() - 1));
            }
        }
    }

    public boolean a(String str) {
        if (lw.a()) {
            lw.a(f16281a, "accessMap = %s", Arrays.asList(this.f16282b));
        }
        return b(str);
    }

    @Override // android.os.FileObserver
    public void onEvent(int i10, String str) {
        if (i10 == 16) {
            if (lw.a()) {
                lw.a(f16281a, "CLOSE_NOWRITE, path= %s", str);
            }
            d(str);
        } else {
            if (i10 != 32) {
                return;
            }
            if (lw.a()) {
                lw.a(f16281a, "OPEN, path= %s", str);
            }
            c(str);
        }
    }
}
