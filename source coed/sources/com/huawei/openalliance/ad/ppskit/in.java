package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.constant.dm;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentResource;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import java.io.File;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class in implements is {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f16157a = "DiskCacheFileOperation";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Context f16158b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private String f16159c;

    public in(Context context, String str) {
        this.f16158b = context.getApplicationContext();
        this.f16159c = str;
    }

    private void c(String str) {
        try {
            com.huawei.openalliance.ad.ppskit.utils.ao.h(ip.a(this.f16158b, this.f16159c).getCanonicalPath() + File.separator + dm.f14754c + str);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("Exception delete ar unzip dir:", f16157a, th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.is
    public int a(String str) {
        List<ContentResource> listB = com.huawei.openalliance.ad.ppskit.handlers.o.a(this.f16158b).b(str, this.f16159c);
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(listB)) {
            return 0;
        }
        Iterator<ContentResource> it = listB.iterator();
        if (it.hasNext()) {
            return it.next().j();
        }
        return 0;
    }

    @Override // com.huawei.openalliance.ad.ppskit.is
    public void a(final String str, final int i10) {
        com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.in.3
            @Override // java.lang.Runnable
            public void run() {
                com.huawei.openalliance.ad.ppskit.handlers.o oVarA = com.huawei.openalliance.ad.ppskit.handlers.o.a(in.this.f16158b);
                List<ContentResource> listB = oVarA.b(str, in.this.f16159c);
                if (com.huawei.openalliance.ad.ppskit.utils.br.a(listB)) {
                    return;
                }
                Iterator<ContentResource> it = listB.iterator();
                while (it.hasNext()) {
                    it.next().b(i10);
                }
                oVarA.c(listB);
            }
        }, 10, false);
    }

    @Override // com.huawei.openalliance.ad.ppskit.is
    public void a(final String str, final long j) {
        com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.in.2
            @Override // java.lang.Runnable
            public void run() {
                com.huawei.openalliance.ad.ppskit.handlers.o oVarA = com.huawei.openalliance.ad.ppskit.handlers.o.a(in.this.f16158b);
                List<ContentResource> listB = oVarA.b(str, in.this.f16159c);
                if (com.huawei.openalliance.ad.ppskit.utils.br.a(listB)) {
                    return;
                }
                Iterator<ContentResource> it = listB.iterator();
                while (it.hasNext()) {
                    it.next().a(j);
                }
                oVarA.c(listB);
            }
        }, 10, false);
    }

    @Override // com.huawei.openalliance.ad.ppskit.is
    public void a(String str, final ContentResource contentResource) {
        if (contentResource != null) {
            com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.in.1
                @Override // java.lang.Runnable
                public void run() {
                    com.huawei.openalliance.ad.ppskit.handlers.o.a(in.this.f16158b).a(contentResource, in.this.f16159c);
                }
            }, 10, false);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.is
    public void a(String str, boolean z10, String str2) {
        String str3;
        if (TextUtils.isEmpty(str)) {
            str3 = "fileName is empty";
        } else {
            lw.b(f16157a, "onFileRemoved: %s", str);
            List<ContentResource> listB = com.huawei.openalliance.ad.ppskit.handlers.o.a(this.f16158b).b(str, str2);
            if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listB)) {
                lw.b(f16157a, "contentResources is not empty");
                if (z10) {
                    new av(this.f16158b).a(listB);
                }
                com.huawei.openalliance.ad.ppskit.handlers.o.a(this.f16158b).a(str, str2);
                for (ContentResource contentResource : listB) {
                    if (dm.f14754c.equalsIgnoreCase(contentResource.i())) {
                        lw.b(f16157a, "AR deleteUnzipDir");
                        c(str);
                    } else if (contentResource.d() == 1 || contentResource.d() == 18) {
                        if (TextUtils.equals(str2, com.huawei.openalliance.ad.ppskit.constant.aw.hr)) {
                            com.huawei.openalliance.ad.ppskit.handlers.m.a(this.f16158b).c(contentResource.c(), "fileRemoved");
                        }
                    }
                }
                return;
            }
            str3 = "contentResources is empty";
        }
        lw.b(f16157a, str3);
    }

    @Override // com.huawei.openalliance.ad.ppskit.is
    public List<ContentResource> b(String str) {
        com.huawei.openalliance.ad.ppskit.handlers.o oVarA = com.huawei.openalliance.ad.ppskit.handlers.o.a(this.f16158b);
        return 1 == ConfigSpHandler.a(this.f16158b).S() ? oVarA.c(str) : oVarA.a(str);
    }

    @Override // com.huawei.openalliance.ad.ppskit.is
    public void b(final String str, final int i10) {
        com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.in.4
            @Override // java.lang.Runnable
            public void run() {
                com.huawei.openalliance.ad.ppskit.handlers.o oVarA = com.huawei.openalliance.ad.ppskit.handlers.o.a(in.this.f16158b);
                List<ContentResource> listB = oVarA.b(str, in.this.f16159c);
                if (com.huawei.openalliance.ad.ppskit.utils.br.a(listB)) {
                    return;
                }
                Iterator<ContentResource> it = listB.iterator();
                while (it.hasNext()) {
                    it.next().e(i10);
                }
                oVarA.c(listB);
            }
        }, 10, false);
    }
}
