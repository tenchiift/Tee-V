package com.huawei.openalliance.ad.ppskit;

import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.constant.dm;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentResource;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.io.File;
import java.io.IOException;
import java.util.Arrays;
import java.util.Comparator;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;

/* JADX INFO: loaded from: classes3.dex */
public class iq {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f16269a = "FileDiskCache";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final int f16270h = 1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private volatile long f16271b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private volatile int f16272c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private File f16273d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private is f16274e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private ip f16275f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private volatile long f16276g = 345600000;

    public static class a implements Comparator<File> {
        private a() {
        }

        @Override // java.util.Comparator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public int compare(File file, File file2) {
            return (int) (file.lastModified() - file2.lastModified());
        }
    }

    public iq(File file, long j, int i10) {
        this.f16273d = file;
        this.f16271b = j;
        this.f16272c = i10;
        com.huawei.openalliance.ad.ppskit.utils.ao.f(file);
    }

    private int a(File[] fileArr) {
        int i10 = 0;
        for (File file : fileArr) {
            if (file.isFile()) {
                i10++;
            }
        }
        return i10;
    }

    private long a(File file, Set<String> set) {
        if (!com.huawei.openalliance.ad.ppskit.utils.br.a(set) && set.contains(file.getName())) {
            if (lw.a()) {
                lw.a(f16269a, "file %s in blackList, don't delete", file.getName());
            }
            return 0L;
        }
        lw.a(f16269a, "remove old exceeded file, modify time: %s file: %s", Long.valueOf(file.lastModified()), file.getName());
        long length = file.length();
        if (!com.huawei.openalliance.ad.ppskit.utils.ao.d(file)) {
            return 0L;
        }
        lw.b(f16269a, "file %s deleted", file.getName());
        a(file.getName(), true);
        return length;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(int i10, Set<String> set) {
        is isVar = this.f16274e;
        List<ContentResource> listB = isVar != null ? isVar.b(this.f16275f.b()) : null;
        if (a(i10, listB, set)) {
            lw.b(f16269a, "there is enough space in disk cache");
        } else {
            b(f(), listB, set);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(long j, Set<String> set) {
        is isVar = this.f16274e;
        List<ContentResource> listB = isVar != null ? isVar.b(this.f16275f.b()) : null;
        if (a(j, listB, set)) {
            lw.b(f16269a, "there is enough space in disk cache");
        } else {
            b(e(), listB, set);
        }
    }

    private void a(String str, ContentResource contentResource) {
        is isVar = this.f16274e;
        if (isVar != null) {
            isVar.a(str, contentResource);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(String str, boolean z10) {
        is isVar = this.f16274e;
        if (isVar != null) {
            isVar.a(str, z10, this.f16275f.b());
        }
    }

    private boolean a(int i10, List<ContentResource> list, Set<String> set) {
        lw.b(f16269a, "delete files not recorded for num");
        File[] fileArrListFiles = this.f16273d.listFiles();
        if (fileArrListFiles != null) {
            Arrays.sort(fileArrListFiles, new a());
            for (File file : fileArrListFiles) {
                if (file.isFile() && !a(file.getName(), list)) {
                    if (a(file, set) > 0) {
                        i10--;
                    }
                    lw.a(f16269a, "cachetype: %s current num: %s", this.f16275f.b(), Integer.valueOf(i10));
                    if (i10 <= this.f16272c) {
                        lw.b(f16269a, "used num is lower than max num");
                        return true;
                    }
                }
            }
        }
        return false;
    }

    private boolean a(long j, List<ContentResource> list, Set<String> set) {
        lw.b(f16269a, "delete files not recorded");
        File[] fileArrListFiles = this.f16273d.listFiles();
        if (fileArrListFiles != null) {
            Arrays.sort(fileArrListFiles, new a());
            for (File file : fileArrListFiles) {
                if (file.isFile() && !a(file.getName(), list)) {
                    j -= a(file, set);
                    lw.a(f16269a, "cachetype: %s current size: %s", this.f16275f.b(), Long.valueOf(j));
                    if (j <= this.f16271b) {
                        lw.b(f16269a, "used cache space is lower than max size");
                        return true;
                    }
                }
            }
        }
        return false;
    }

    private static boolean a(String str, List<ContentResource> list) {
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(list)) {
            return false;
        }
        Iterator<ContentResource> it = list.iterator();
        while (it.hasNext()) {
            if (TextUtils.equals(it.next().a(), str)) {
                return true;
            }
        }
        return false;
    }

    private void b(int i10, List<ContentResource> list, Set<String> set) {
        lw.b(f16269a, "delete sorted content resource files for num");
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(list)) {
            return;
        }
        for (ContentResource contentResource : list) {
            File file = new File(this.f16273d, contentResource.a());
            ip ipVar = this.f16275f;
            boolean zA = ipVar == null ? false : ipVar.a(contentResource.a());
            if (lw.a()) {
                lw.a(f16269a, "deleteFromSortedContentResources, isAccessed: %s", Boolean.valueOf(zA));
            }
            if (!zA && file.exists()) {
                if (a(file, set) > 0) {
                    i10--;
                }
                lw.a(f16269a, "cachetype: %s current num: %s", this.f16275f.b(), Integer.valueOf(i10));
                if (i10 <= this.f16272c) {
                    lw.b(f16269a, "used cache num is lower than max num");
                    return;
                }
            } else if (zA) {
                lw.b(f16269a, "file %s is using, not delete", contentResource.a());
            } else {
                lw.b(f16269a, "file %s not exist, delete table entry", contentResource.a());
                a(contentResource.a(), false);
            }
        }
    }

    private void b(long j, List<ContentResource> list, Set<String> set) {
        lw.b(f16269a, "delete sorted content resource files");
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(list)) {
            return;
        }
        for (ContentResource contentResource : list) {
            File file = new File(this.f16273d, contentResource.a());
            ip ipVar = this.f16275f;
            boolean zA = ipVar == null ? false : ipVar.a(contentResource.a());
            if (lw.a()) {
                lw.a(f16269a, "deleteFromSortedContentResources, isAccessed: %s", Boolean.valueOf(zA));
            }
            if (!zA && file.exists()) {
                j -= a(file, set);
                lw.a(f16269a, "cachetype: %s current size: %s", this.f16275f.b(), Long.valueOf(j));
                if (j <= this.f16271b) {
                    lw.b(f16269a, "used cache space is lower than max size");
                    return;
                }
            } else if (zA) {
                lw.b(f16269a, "file %s is using, not delete", contentResource.a());
            } else {
                lw.b(f16269a, "file %s not exist, delete table entry", contentResource.a());
                a(contentResource.a(), false);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void d() {
        lw.b(f16269a, "clearAllExpiredFiles valid time: " + this.f16276g);
        long jCurrentTimeMillis = System.currentTimeMillis();
        File[] fileArrListFiles = this.f16273d.listFiles();
        if (fileArrListFiles != null) {
            for (File file : fileArrListFiles) {
                if (file.isFile() && file.lastModified() < jCurrentTimeMillis - this.f16276g) {
                    lw.a(f16269a, "remove old expired file, modify time: %s file: %s", Long.valueOf(file.lastModified()), com.huawei.openalliance.ad.ppskit.utils.dp.a(com.huawei.openalliance.ad.ppskit.utils.ao.g(file)));
                    if (com.huawei.openalliance.ad.ppskit.utils.ao.d(file)) {
                        lw.a(f16269a, "file delete success");
                        a(file.getName(), true);
                    }
                }
                if (file.isDirectory() && ((com.huawei.openalliance.ad.ppskit.constant.aw.hr.equals(this.f16275f.b()) && file.getName().startsWith(dm.f14754c)) || com.huawei.openalliance.ad.ppskit.constant.aw.iZ.equals(this.f16275f.b()))) {
                    lw.a(f16269a, "delete file: %s", com.huawei.openalliance.ad.ppskit.utils.dp.a(file.getName()));
                    com.huawei.openalliance.ad.ppskit.utils.ao.h(file);
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public long e() {
        File[] fileArrListFiles = this.f16273d.listFiles();
        long length = 0;
        if (fileArrListFiles != null) {
            for (File file : fileArrListFiles) {
                if (file.isFile()) {
                    length = file.length() + length;
                }
            }
        }
        return length;
    }

    private void e(final String str) {
        com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.iq.2
            @Override // java.lang.Runnable
            public void run() {
                HashSet hashSet = new HashSet();
                if (!de.a(str)) {
                    hashSet.add(str);
                }
                iq.this.d();
                long jE = iq.this.e();
                lw.b(iq.f16269a, "cacheType: %s current used size: %s maxSize: %s", iq.this.f16275f.b(), Long.valueOf(jE), Long.valueOf(iq.this.f16271b));
                if (jE > iq.this.f16271b) {
                    iq.this.a(jE, hashSet);
                }
                int iF = iq.this.f();
                lw.b(iq.f16269a, "cacheType: %s current used num: %s maxNum: %s", iq.this.f16275f.b(), Integer.valueOf(iF), Integer.valueOf(iq.this.f16272c));
                if (iF > iq.this.f16272c) {
                    iq.this.a(iF, (Set<String>) hashSet);
                }
            }
        }, 10, false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int f() {
        return a(this.f16273d.listFiles());
    }

    public File a() {
        return this.f16273d;
    }

    public void a(int i10) {
        lw.a(f16269a, "set max num: %s", Integer.valueOf(i10));
        this.f16272c = i10;
    }

    public void a(long j) {
        lw.a(f16269a, "set max size: %s", Long.valueOf(j));
        this.f16271b = j;
    }

    public void a(ip ipVar) {
        if (ipVar != null) {
            this.f16275f = ipVar;
        }
    }

    public void a(is isVar) {
        this.f16274e = isVar;
    }

    public void a(String str) {
        File file = new File(this.f16273d, str);
        if (file.exists()) {
            com.huawei.openalliance.ad.ppskit.utils.ao.c(file);
            is isVar = this.f16274e;
            if (isVar != null) {
                isVar.a(str, System.currentTimeMillis());
            }
        }
    }

    public void a(String str, int i10) {
        is isVar;
        if (!new File(this.f16273d, str).exists() || (isVar = this.f16274e) == null) {
            return;
        }
        isVar.a(str, i10);
    }

    public void a(String str, File file, ContentResource contentResource) {
        lw.b(f16269a, "put file: " + str);
        File file2 = new File(this.f16273d, str);
        if (com.huawei.openalliance.ad.ppskit.utils.ao.a(file, file2)) {
            long jCurrentTimeMillis = System.currentTimeMillis();
            boolean lastModified = file2.setLastModified(jCurrentTimeMillis);
            if (contentResource != null) {
                contentResource.a(jCurrentTimeMillis);
            }
            lw.b(f16269a, "set last modify result: " + lastModified);
            a(str, contentResource);
        }
        if (contentResource == null || contentResource.g() != 1) {
            e((String) null);
        } else {
            e(str);
        }
    }

    public int b(String str) {
        is isVar = this.f16274e;
        if (isVar != null) {
            return isVar.a(str);
        }
        return 0;
    }

    public long b() {
        return this.f16271b;
    }

    public void b(long j) {
        this.f16276g = j * 60000;
    }

    public void b(String str, int i10) {
        is isVar;
        if (!new File(this.f16273d, str).exists() || (isVar = this.f16274e) == null) {
            return;
        }
        isVar.b(str, i10);
    }

    public int c() {
        return this.f16272c;
    }

    public String c(String str) {
        try {
            return new File(this.f16273d, str).getCanonicalPath();
        } catch (IOException e10) {
            lw.c(f16269a, "getFilePath ".concat(e10.getClass().getSimpleName()));
            return "";
        }
    }

    public void d(final String str) {
        lw.b(f16269a, "remove key " + str);
        com.huawei.openalliance.ad.ppskit.utils.ao.b(new File(this.f16273d, str));
        com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.iq.1
            @Override // java.lang.Runnable
            public void run() {
                iq.this.a(str, false);
            }
        }, 10, false);
    }
}
