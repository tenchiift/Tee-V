package com.huawei.hms.framework.network.grs.g;

import android.content.Context;
import android.os.SystemClock;
import android.text.TextUtils;
import androidx.appcompat.app.t;
import com.huawei.hms.framework.common.Logger;
import com.huawei.hms.framework.network.grs.GrsBaseInfo;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.constant.et;
import j$.util.concurrent.ConcurrentHashMap;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.concurrent.CancellationException;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Future;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.TimeoutException;
import org.json.JSONArray;

/* JADX INFO: loaded from: classes3.dex */
public class c {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private static final String f13008l = "c";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final GrsBaseInfo f13009a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Context f13010b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final com.huawei.hms.framework.network.grs.e.a f13011c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private d f13012d;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final com.huawei.hms.framework.network.grs.g.j.c f13017i;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final Map<String, Future<d>> f13013e = new ConcurrentHashMap(16);

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final List<d> f13014f = new CopyOnWriteArrayList();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final JSONArray f13015g = new JSONArray();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final List<String> f13016h = new CopyOnWriteArrayList();
    private String j = "";

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private long f13018k = 1;

    public c(com.huawei.hms.framework.network.grs.g.j.c cVar, com.huawei.hms.framework.network.grs.e.a aVar) {
        this.f13017i = cVar;
        this.f13009a = cVar.b();
        this.f13010b = cVar.a();
        this.f13011c = aVar;
        b();
        c();
    }

    /* JADX WARN: Code duplicated, block: B:36:0x0094 A[LOOP:0: B:3:0x0004->B:36:0x0094, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:47:0x008c A[SYNTHETIC] */
    private d a(ExecutorService executorService, List<String> list, String str, com.huawei.hms.framework.network.grs.e.c cVar) {
        String str2;
        com.huawei.hms.framework.network.grs.e.c cVar2;
        boolean z10;
        ExecutionException executionException;
        d dVar = null;
        int i10 = 0;
        while (i10 < list.size()) {
            String str3 = list.get(i10);
            if (TextUtils.isEmpty(str3)) {
                str2 = str;
                cVar2 = cVar;
            } else {
                str2 = str;
                cVar2 = cVar;
                Future<d> futureSubmit = executorService.submit(new a(str3, i10, this, this.f13010b, str2, this.f13009a, cVar2).g());
                this.f13013e.put(str3, futureSubmit);
                z10 = true;
                try {
                    d dVar2 = futureSubmit.get(this.f13018k, TimeUnit.SECONDS);
                    if (dVar2 != null) {
                        try {
                            if (dVar2.o() || dVar2.m()) {
                                Logger.i(f13008l, "grs request return body is not null and is OK.");
                                dVar = dVar2;
                            }
                        } catch (InterruptedException e10) {
                            e = e10;
                            dVar = dVar2;
                            Logger.w(f13008l, "the current thread was interrupted while waiting", e);
                        } catch (CancellationException unused) {
                            dVar = dVar2;
                            Logger.i(f13008l, "{requestServer} the computation was cancelled");
                        } catch (ExecutionException e11) {
                            executionException = e11;
                            dVar = dVar2;
                            Logger.w(f13008l, "the computation threw an ExecutionException", executionException);
                        } catch (TimeoutException unused2) {
                            dVar = dVar2;
                            Logger.w(f13008l, "the wait timed out");
                        }
                        if (z10) {
                            Logger.v(f13008l, "needBreak is true so need break current circulation");
                            break;
                        }
                        i10++;
                        str = str2;
                        cVar = cVar2;
                    }
                    dVar = dVar2;
                } catch (InterruptedException e12) {
                    e = e12;
                } catch (CancellationException unused3) {
                } catch (ExecutionException e13) {
                    executionException = e13;
                } catch (TimeoutException unused4) {
                }
            }
            z10 = false;
            if (z10) {
                Logger.v(f13008l, "needBreak is true so need break current circulation");
                break;
            }
            i10++;
            str = str2;
            cVar = cVar2;
        }
        return b(dVar);
    }

    private void a(String str, String str2) {
        StringBuilder sbF = t.f(str2, str);
        String grsReqParamJoint = this.f13009a.getGrsReqParamJoint(false, false, d(), this.f13010b);
        if (!TextUtils.isEmpty(grsReqParamJoint)) {
            sbF.append(aw.f3do);
            sbF.append(grsReqParamJoint);
        }
        this.f13016h.add(sbF.toString());
    }

    private d b(d dVar) throws ExecutionException, InterruptedException, TimeoutException {
        String str;
        String str2;
        for (Map.Entry<String, Future<d>> entry : this.f13013e.entrySet()) {
            if (dVar != null && (dVar.o() || dVar.m())) {
                break;
            }
            try {
                dVar = entry.getValue().get(40000L, TimeUnit.MILLISECONDS);
            } catch (InterruptedException e10) {
                e = e10;
                str = f13008l;
                str2 = "{checkResponse} when check result, find InterruptedException, check others";
                Logger.w(str, str2, e);
            } catch (CancellationException unused) {
                Logger.i(f13008l, "{checkResponse} when check result, find CancellationException, check others");
            } catch (ExecutionException e11) {
                e = e11;
                str = f13008l;
                str2 = "{checkResponse} when check result, find ExecutionException, check others";
                Logger.w(str, str2, e);
            } catch (TimeoutException unused2) {
                Logger.w(f13008l, "{checkResponse} when check result, find TimeoutException, cancel current request task");
                if (!entry.getValue().isCancelled()) {
                    entry.getValue().cancel(true);
                }
            }
        }
        return dVar;
    }

    private void b() {
        com.huawei.hms.framework.network.grs.g.j.d dVarA = com.huawei.hms.framework.network.grs.g.i.a.a(this.f13010b);
        if (dVarA == null) {
            Logger.w(f13008l, "g*s***_se****er_conf*** maybe has a big error");
            return;
        }
        a(dVarA);
        List<String> listA = dVarA.a();
        if (listA == null || listA.size() <= 0) {
            Logger.v(f13008l, "maybe grs_base_url config with [],please check.");
            return;
        }
        if (listA.size() > 10) {
            throw new IllegalArgumentException("grs_base_url's count is larger than MAX value 10");
        }
        String strB = dVarA.b();
        if (listA.size() > 0) {
            for (String str : listA) {
                if (str.startsWith(et.f14872b)) {
                    a(strB, str);
                } else {
                    Logger.w(f13008l, "grs server just support https scheme url,please check.");
                }
            }
        }
        Logger.v(f13008l, "request to GRS server url is {%s}", this.f13016h);
    }

    private void c() {
        String grsParasKey = this.f13009a.getGrsParasKey(true, true, this.f13010b);
        this.j = this.f13011c.a().a(grsParasKey + "ETag", "");
    }

    private String d() {
        com.huawei.hms.framework.network.grs.f.b bVarA = com.huawei.hms.framework.network.grs.f.b.a(this.f13010b.getPackageName());
        com.huawei.hms.framework.network.grs.local.model.a aVarA = bVarA != null ? bVarA.a() : null;
        if (aVarA == null) {
            return "";
        }
        String strA = aVarA.a();
        Logger.v(f13008l, "get appName from local assets is{%s}", strA);
        return strA;
    }

    public d a(ExecutorService executorService, String str, com.huawei.hms.framework.network.grs.e.c cVar) {
        if (this.f13016h.isEmpty()) {
            return null;
        }
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        d dVarA = a(executorService, this.f13016h, str, cVar);
        Logger.v(f13008l, "use 2.0 interface return http's code is：{%s}", Integer.valueOf(dVarA == null ? 0 : dVarA.b()));
        e.a(new ArrayList(this.f13014f), SystemClock.elapsedRealtime() - jElapsedRealtime, this.f13015g, this.f13010b);
        this.f13014f.clear();
        return dVarA;
    }

    public String a() {
        return this.j;
    }

    public synchronized void a(d dVar) {
        try {
            this.f13014f.add(dVar);
            d dVar2 = this.f13012d;
            if (dVar2 == null || (!dVar2.o() && !this.f13012d.m())) {
                if (dVar.n()) {
                    Logger.i(f13008l, "GRS server open 503 limiting strategy.");
                    com.huawei.hms.framework.network.grs.h.d.a(this.f13009a.getGrsParasKey(true, true, this.f13010b), new com.huawei.hms.framework.network.grs.h.d.a(dVar.k(), SystemClock.elapsedRealtime()));
                    return;
                }
                if (dVar.m()) {
                    Logger.i(f13008l, "GRS server open 304 Not Modified.");
                }
                if (!dVar.o() && !dVar.m()) {
                    Logger.v(f13008l, "grsResponseResult has exception so need return");
                    return;
                }
                this.f13012d = dVar;
                this.f13011c.a(this.f13009a, dVar, this.f13010b, this.f13017i);
                for (Map.Entry<String, Future<d>> entry : this.f13013e.entrySet()) {
                    if (!entry.getKey().equals(dVar.l()) && !entry.getValue().isCancelled()) {
                        Logger.i(f13008l, "future cancel");
                        entry.getValue().cancel(true);
                    }
                }
                return;
            }
            Logger.v(f13008l, "grsResponseResult is ok");
        } catch (Throwable th2) {
            throw th2;
        }
    }

    public void a(com.huawei.hms.framework.network.grs.g.j.d dVar) {
    }
}
