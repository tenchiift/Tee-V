package com.huawei.openalliance.ad.ppskit.utils;

import com.huawei.openalliance.ad.ppskit.lw;
import java.io.File;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class aj {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18250a = "DirCleaner";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f18251b = 10;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private long f18253d;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f18252c = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Comparator<File> f18254e = new Comparator<File>() { // from class: com.huawei.openalliance.ad.ppskit.utils.aj.1
        @Override // java.util.Comparator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public int compare(File file, File file2) {
            if (file.lastModified() < file2.lastModified()) {
                return -1;
            }
            return file.lastModified() == file2.lastModified() ? 0 : 1;
        }
    };

    private void a(File file) {
        int i10 = this.f18252c + 1;
        this.f18252c = i10;
        if (i10 > 10) {
            lw.b(f18250a, "exceeds max depth");
            return;
        }
        if (file.isDirectory()) {
            if (lw.a()) {
                lw.a(f18250a, "clean dir: %s", dp.a(ao.g(file)));
            }
            File[] fileArrListFiles = file.listFiles();
            if (br.a(fileArrListFiles)) {
                return;
            }
            List<File> listAsList = Arrays.asList(fileArrListFiles);
            Collections.sort(listAsList, this.f18254e);
            for (File file2 : listAsList) {
                if (file2.isDirectory()) {
                    a(file2);
                } else {
                    if (lw.a()) {
                        lw.a(f18250a, "clean file: %s", dp.a(ao.g(file2)));
                    }
                    this.f18253d -= file2.length();
                    ao.d(file2);
                    if (this.f18253d <= 0) {
                        return;
                    }
                }
            }
        }
    }

    public void a(File file, long j) {
        if (file == null || !file.exists() || !file.isDirectory() || j <= 0) {
            return;
        }
        this.f18253d = j;
        lw.b(f18250a, "cleanDir total: sizeToClean: %s", Long.valueOf(j));
        a(file);
    }
}
