package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.metadata.AppCollectInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.InnerPackageInfo;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/* JADX INFO: loaded from: classes3.dex */
public class p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17237a = "AppDataCollectionManager";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f17238b = "install";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f17239c = "unInstall";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f17240d = "fullSdk";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static p f17241e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final byte[] f17242f = new byte[0];

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private Context f17243g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private kl f17244h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private js f17245i;

    private p(Context context) {
        this.f17243g = context.getApplicationContext();
        this.f17244h = com.huawei.openalliance.ad.ppskit.handlers.af.a(context);
        this.f17245i = com.huawei.openalliance.ad.ppskit.handlers.e.a(context);
    }

    public static p a(Context context) {
        p pVar;
        synchronized (f17242f) {
            try {
                if (f17241e == null) {
                    f17241e = new p(context);
                }
                pVar = f17241e;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return pVar;
    }

    private String a(boolean z10) {
        String strD = this.f17245i.d();
        if (!z10 && !TextUtils.isEmpty(strD)) {
            return strD;
        }
        lw.a(f17237a, "update UUID ");
        String strA = com.huawei.openalliance.ad.ppskit.utils.ay.a();
        this.f17245i.b(strA);
        return strA;
    }

    private List<String> a() {
        String strB = this.f17245i.b();
        if (TextUtils.isEmpty(strB)) {
            lw.b(f17237a, "local InstallList list is empty");
            return null;
        }
        try {
            return Arrays.asList(strB.split(","));
        } catch (Throwable unused) {
            lw.c(f17237a, "fromString Exception");
            return null;
        }
    }

    private void a(List<AppCollectInfo> list, List<String> list2, List<String> list3, boolean z10) {
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(list3) || z10) {
            return;
        }
        for (String str : list3) {
            if (com.huawei.openalliance.ad.ppskit.utils.br.a(list2) || !list2.contains(str)) {
                AppCollectInfo appCollectInfo = new AppCollectInfo();
                appCollectInfo.a(str);
                appCollectInfo.g(f17239c);
                appCollectInfo.h(f17240d);
                String strN = com.huawei.openalliance.ad.ppskit.utils.n.n(this.f17243g, str);
                if (de.a(strN)) {
                    strN = "";
                }
                appCollectInfo.b(strN);
                list.add(appCollectInfo);
            }
        }
    }

    private void a(List<AppCollectInfo> list, Set<InnerPackageInfo> set, List<String> list2, List<String> list3, boolean z10) {
        for (InnerPackageInfo innerPackageInfo : set) {
            String strA = innerPackageInfo.a();
            if (z10 || (!com.huawei.openalliance.ad.ppskit.utils.br.a(list3) && !list3.contains(strA))) {
                AppCollectInfo appCollectInfo = new AppCollectInfo();
                appCollectInfo.a(strA);
                appCollectInfo.g("install");
                appCollectInfo.h(f17240d);
                String strB = innerPackageInfo.b();
                if (de.a(strB)) {
                    strB = "";
                }
                appCollectInfo.b(strB);
                list.add(appCollectInfo);
            }
            list2.add(strA);
        }
    }

    private boolean a(long j, long j10, long j11) {
        if (j == 0 || j10 - j >= 60000 * j11) {
            return true;
        }
        lw.b(f17237a, "The reporting appinstall list interval is less than %s min", Long.valueOf(j11));
        return false;
    }

    private boolean a(String str, long j) {
        if (com.huawei.openalliance.ad.ppskit.handlers.af.a(this.f17243g).aK(str)) {
            return !a(this.f17245i.a(), j, (long) this.f17244h.aJ(str));
        }
        lw.b(f17237a, "clctInstAppList is off");
        return true;
    }

    private boolean a(String str, long j, List<String> list) {
        if (j - this.f17245i.c() <= ((long) this.f17244h.aY(str)) * 86400000 && !com.huawei.openalliance.ad.ppskit.utils.br.a(list)) {
            return false;
        }
        lw.a(f17237a, "report All App Install List ");
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized void c(String str) throws Throwable {
        try {
            try {
                lw.b(f17237a, "report App Install List");
                long jCurrentTimeMillis = System.currentTimeMillis();
                if (a(str, jCurrentTimeMillis)) {
                    return;
                }
                this.f17245i.b(System.currentTimeMillis());
                ArrayList arrayList = new ArrayList();
                try {
                    Set<InnerPackageInfo> hashSet = new HashSet<>();
                    List<String> arrayList2 = new ArrayList<>();
                    List<String> listA = a();
                    boolean zA = a(str, jCurrentTimeMillis, listA);
                    try {
                        a(arrayList, hashSet, arrayList2, listA, zA);
                        try {
                            String strA = a(zA);
                            a(arrayList, arrayList2, listA, zA);
                            lw.a(f17237a, "report App Install List size: %s", Integer.valueOf(arrayList.size()));
                            if (new sz(this.f17243g).a(str, arrayList, strA, zA, com.huawei.openalliance.ad.ppskit.constant.aw.gE, System.currentTimeMillis())) {
                                this.f17245i.a(de.a(arrayList2, ","));
                                if (zA) {
                                    this.f17245i.a(System.currentTimeMillis());
                                }
                            }
                        } catch (Throwable unused) {
                            lw.c(f17237a, "reportAppInstallList Exception");
                        }
                    } catch (Throwable unused2) {
                    }
                } catch (Throwable unused3) {
                }
            } catch (Throwable th2) {
                th = th2;
                throw th;
            }
        } catch (Throwable th3) {
            th = th3;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized void d(String str) {
        lw.b(f17237a, "report App Install List to Ads Server");
        new sz(this.f17243g).a(str, com.huawei.openalliance.ad.ppskit.utils.ah.j(), com.huawei.openalliance.ad.ppskit.constant.aw.gF);
    }

    public void a(final String str) {
        com.huawei.openalliance.ad.ppskit.utils.r.b(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.p.1
            @Override // java.lang.Runnable
            public void run() throws Throwable {
                p.this.c(str);
            }
        });
    }

    public void b(final String str) {
        com.huawei.openalliance.ad.ppskit.utils.r.b(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.p.2
            @Override // java.lang.Runnable
            public void run() {
                p.this.d(str);
            }
        });
    }
}
