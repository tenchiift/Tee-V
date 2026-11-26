package com.huawei.openalliance.ad.ppskit;

import java.io.File;
import java.io.FilenameFilter;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.io.Serializable;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.LinkedList;
import java.util.List;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes3.dex */
class mq {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    static final String f16970a = "DiskFiles";

    public static final class a implements Serializable, Comparator<File> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private static final long f16972a = -8081354446825191L;

        private a() {
        }

        @Override // java.util.Comparator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public int compare(File file, File file2) {
            return Long.compare(file.lastModified(), file2.lastModified());
        }
    }

    private mq() {
    }

    public static List<File> a(File file) {
        LinkedList linkedList = new LinkedList();
        File[] fileArrListFiles = file.listFiles(new FilenameFilter() { // from class: com.huawei.openalliance.ad.ppskit.mq.1

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            final Pattern f16971a = Pattern.compile("cache_*.*");

            @Override // java.io.FilenameFilter
            public boolean accept(File file2, String str) {
                return this.f16971a.matcher(str).matches();
            }
        });
        lw.a(f16970a, "filter files:" + Arrays.toString(fileArrListFiles));
        if (fileArrListFiles == null) {
            return linkedList;
        }
        List<File> listAsList = Arrays.asList(fileArrListFiles);
        Collections.sort(listAsList, new a());
        return listAsList;
    }

    public static void b(File file) {
        long jCurrentTimeMillis = System.currentTimeMillis();
        long jLastModified = file.lastModified();
        if (jLastModified == jCurrentTimeMillis) {
            jCurrentTimeMillis++;
        }
        if (file.setLastModified(jCurrentTimeMillis)) {
            return;
        }
        try {
            c(file);
        } catch (IOException e10) {
            lw.d(f16970a, "Failed to manually update lastModifyTime to file %s with error %s", file.getName(), e10.getClass().getSimpleName());
        }
        if (jLastModified < jCurrentTimeMillis) {
            lw.c(f16970a, "Failed to manually update lastModifyTime to file %s", file.getName());
        }
    }

    public static void c(File file) throws IOException {
        long length = file.length();
        if (length < 1) {
            length = 0;
        }
        RandomAccessFile randomAccessFile = new RandomAccessFile(file, "rwd");
        long j = length - 1;
        randomAccessFile.seek(j);
        byte b10 = randomAccessFile.readByte();
        randomAccessFile.seek(j);
        randomAccessFile.write(b10);
        randomAccessFile.close();
    }
}
