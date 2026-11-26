package com.huawei.hms.framework.network.grs;

import android.content.Context;
import android.os.SystemClock;
import android.text.TextUtils;
import com.huawei.hms.framework.common.ExecutorsUtils;
import com.huawei.hms.framework.common.Logger;
import com.huawei.hms.framework.common.StringUtils;
import com.huawei.hms.framework.network.grs.g.g;
import com.huawei.hms.framework.network.grs.g.h;
import com.huawei.openalliance.ad.ppskit.constant.k;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.Callable;
import java.util.concurrent.CancellationException;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.FutureTask;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.TimeoutException;

/* JADX INFO: loaded from: classes3.dex */
public class c {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final String f12961i = "c";
    private static final ExecutorService j = ExecutorsUtils.newSingleThreadExecutor("GRS_GrsClient-Init");

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private static long f12962k = -TimeUnit.DAYS.toMillis(2);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private GrsBaseInfo f12963a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Context f12964b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private g f12965c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private com.huawei.hms.framework.network.grs.e.a f12966d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private com.huawei.hms.framework.network.grs.e.c f12967e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private com.huawei.hms.framework.network.grs.e.c f12968f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private com.huawei.hms.framework.network.grs.a f12969g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private FutureTask<Boolean> f12970h;

    public class a implements Callable<Boolean> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ Context f12971a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ GrsBaseInfo f12972b;

        public a(Context context, GrsBaseInfo grsBaseInfo) {
            this.f12971a = context;
            this.f12972b = grsBaseInfo;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // java.util.concurrent.Callable
        public Boolean call() {
            c.this.f12965c = new g();
            c.this.f12967e = new com.huawei.hms.framework.network.grs.e.c(this.f12971a, GrsApp.getInstance().getBrand("_") + "share_pre_grs_conf_");
            c.this.f12968f = new com.huawei.hms.framework.network.grs.e.c(this.f12971a, GrsApp.getInstance().getBrand("_") + "share_pre_grs_services_");
            c cVar = c.this;
            cVar.f12966d = new com.huawei.hms.framework.network.grs.e.a(cVar.f12967e, c.this.f12968f, c.this.f12965c);
            c cVar2 = c.this;
            cVar2.f12969g = new com.huawei.hms.framework.network.grs.a(cVar2.f12963a, c.this.f12966d, c.this.f12965c, c.this.f12968f);
            if (com.huawei.hms.framework.network.grs.f.b.a(this.f12971a.getPackageName()) == null) {
                new com.huawei.hms.framework.network.grs.f.b(this.f12971a, true).a(this.f12972b);
            }
            String strC = new com.huawei.hms.framework.network.grs.g.j.c(this.f12972b, this.f12971a).c();
            Logger.v(c.f12961i, "scan serviceSet is: " + strC);
            String strA = c.this.f12968f.a(k.f15154k, "");
            String strA2 = h.a(strA, strC);
            if (!TextUtils.isEmpty(strA2)) {
                c.this.f12968f.b(k.f15154k, strA2);
                Logger.i(c.f12961i, "postList is:" + StringUtils.anonymizeMessage(strA2));
                Logger.i(c.f12961i, "currentServices:" + StringUtils.anonymizeMessage(strA));
                if (!strA2.equals(strA)) {
                    c.this.f12965c.a(c.this.f12963a.getGrsParasKey(true, true, this.f12971a));
                    c.this.f12965c.a(new com.huawei.hms.framework.network.grs.g.j.c(this.f12972b, this.f12971a), (String) null, c.this.f12968f);
                }
            }
            if (TimeUnit.MILLISECONDS.toHours(SystemClock.elapsedRealtime() - c.f12962k) > 24) {
                c cVar3 = c.this;
                cVar3.a(cVar3.f12967e.a());
                long unused = c.f12962k = SystemClock.elapsedRealtime();
            }
            c.this.f12966d.b(this.f12972b, this.f12971a);
            return Boolean.TRUE;
        }
    }

    public c(Context context, GrsBaseInfo grsBaseInfo) {
        this.f12970h = null;
        this.f12964b = context.getApplicationContext() != null ? context.getApplicationContext() : context;
        a(grsBaseInfo);
        GrsBaseInfo grsBaseInfo2 = this.f12963a;
        FutureTask<Boolean> futureTask = new FutureTask<>(new a(this.f12964b, grsBaseInfo2));
        this.f12970h = futureTask;
        j.execute(futureTask);
        Logger.i(f12961i, "GrsClient Instance is init, GRS SDK version: %s, GrsBaseInfoParam: app_name=%s, reg_country=%s, ser_country=%s, issue_country=%s", com.huawei.hms.framework.network.grs.h.a.a(), grsBaseInfo2.getAppName(), grsBaseInfo.getRegCountry(), grsBaseInfo.getSerCountry(), grsBaseInfo.getIssueCountry());
    }

    public c(GrsBaseInfo grsBaseInfo) {
        this.f12970h = null;
        a(grsBaseInfo);
    }

    private void a(GrsBaseInfo grsBaseInfo) {
        try {
            this.f12963a = grsBaseInfo.m186clone();
        } catch (CloneNotSupportedException e10) {
            Logger.w(f12961i, "GrsClient catch CloneNotSupportedException", e10);
            this.f12963a = grsBaseInfo.copy();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(Map<String, ?> map) {
        if (map == null || map.isEmpty()) {
            Logger.v(f12961i, "sp's content is empty.");
            return;
        }
        for (String str : map.keySet()) {
            if (str.endsWith("time")) {
                String strA = this.f12967e.a(str, "");
                long j10 = 0;
                if (!TextUtils.isEmpty(strA) && strA.matches("\\d+")) {
                    try {
                        j10 = Long.parseLong(strA);
                    } catch (NumberFormatException e10) {
                        Logger.w(f12961i, "convert expire time from String to Long catch NumberFormatException.", e10);
                    }
                }
                if (!b(j10)) {
                    Logger.i(f12961i, "init interface auto clear some invalid sp's data.");
                    String strSubstring = str.substring(0, str.length() - 4);
                    String strD = a9.a.d(strSubstring, "ETag");
                    this.f12967e.a(strSubstring);
                    this.f12967e.a(str);
                    this.f12967e.a(strD);
                }
            }
        }
    }

    private boolean b(long j10) {
        return System.currentTimeMillis() - j10 <= 604800000;
    }

    private boolean e() {
        String str;
        String str2;
        FutureTask<Boolean> futureTask = this.f12970h;
        if (futureTask == null) {
            return false;
        }
        try {
            return futureTask.get(8L, TimeUnit.SECONDS).booleanValue();
        } catch (InterruptedException e10) {
            e = e10;
            str = f12961i;
            str2 = "init compute task interrupted.";
            Logger.w(str, str2, e);
            return false;
        } catch (CancellationException unused) {
            Logger.i(f12961i, "init compute task canceled.");
            return false;
        } catch (ExecutionException e11) {
            e = e11;
            str = f12961i;
            str2 = "init compute task failed.";
            Logger.w(str, str2, e);
            return false;
        } catch (TimeoutException unused2) {
            Logger.w(f12961i, "init compute task timed out");
            return false;
        } catch (Exception e12) {
            e = e12;
            str = f12961i;
            str2 = "init compute task occur unknown Exception";
            Logger.w(str, str2, e);
            return false;
        }
    }

    public String a(String str, String str2) {
        if (this.f12963a == null || str == null || str2 == null) {
            Logger.w(f12961i, "invalid para!");
            return null;
        }
        if (e()) {
            return this.f12969g.a(str, str2, this.f12964b);
        }
        return null;
    }

    public Map<String, String> a(String str) {
        if (this.f12963a != null && str != null) {
            return e() ? this.f12969g.a(str, this.f12964b) : new HashMap();
        }
        Logger.w(f12961i, "invalid para!");
        return new HashMap();
    }

    public void a() {
        if (e()) {
            String grsParasKey = this.f12963a.getGrsParasKey(true, true, this.f12964b);
            this.f12967e.a(grsParasKey);
            this.f12967e.a(grsParasKey + "time");
            this.f12967e.a(grsParasKey + "ETag");
            this.f12965c.a(grsParasKey);
        }
    }

    public void a(String str, IQueryUrlsCallBack iQueryUrlsCallBack) {
        if (iQueryUrlsCallBack == null) {
            Logger.w(f12961i, "IQueryUrlsCallBack is must not null for process continue.");
            return;
        }
        if (this.f12963a == null || str == null) {
            iQueryUrlsCallBack.onCallBackFail(-6);
        } else if (e()) {
            this.f12969g.a(str, iQueryUrlsCallBack, this.f12964b);
        } else {
            Logger.i(f12961i, "grs init task has not completed.");
            iQueryUrlsCallBack.onCallBackFail(-7);
        }
    }

    public void a(String str, String str2, IQueryUrlCallBack iQueryUrlCallBack) {
        if (iQueryUrlCallBack == null) {
            Logger.w(f12961i, "IQueryUrlCallBack is must not null for process continue.");
            return;
        }
        if (this.f12963a == null || str == null || str2 == null) {
            iQueryUrlCallBack.onCallBackFail(-6);
        } else if (e()) {
            this.f12969g.a(str, str2, iQueryUrlCallBack, this.f12964b);
        } else {
            Logger.i(f12961i, "grs init task has not completed.");
            iQueryUrlCallBack.onCallBackFail(-7);
        }
    }

    public boolean a(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && c.class == obj.getClass() && (obj instanceof c)) {
            return this.f12963a.compare(((c) obj).f12963a);
        }
        return false;
    }

    public boolean b() {
        GrsBaseInfo grsBaseInfo;
        Context context;
        if (!e() || (grsBaseInfo = this.f12963a) == null || (context = this.f12964b) == null) {
            return false;
        }
        this.f12966d.a(grsBaseInfo, context);
        return true;
    }
}
