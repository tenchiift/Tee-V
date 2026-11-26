package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import android.util.Pair;
import com.applovin.impl.mediation.ads.d;
import com.huawei.openalliance.ad.ppskit.utils.dk;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: loaded from: classes3.dex */
public class xq implements com.huawei.openalliance.ad.ppskit.utils.be {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f20165a = "NonHmsOaidAccessor";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f20166b = 2;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int f20167c = 2;

    private static void a(final com.huawei.openalliance.ad.ppskit.utils.cp cpVar, final Context context) {
        com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.xq.1
            @Override // java.lang.Runnable
            public void run() {
                xr.a(context).a(new xr.b() { // from class: com.huawei.openalliance.ad.ppskit.xq.1.1
                    @Override // com.huawei.openalliance.ad.ppskit.xr.b
                    public void a() {
                        lw.b(xq.f20165a, "onOaidAcquireFailed");
                        com.huawei.openalliance.ad.ppskit.utils.cp cpVar2 = cpVar;
                        if (cpVar2 != null) {
                            cpVar2.a((String) null, (Boolean) null);
                        }
                    }

                    @Override // com.huawei.openalliance.ad.ppskit.xr.b
                    public void a(String str, boolean z10) {
                        lw.b(xq.f20165a, "onOaidAcquired");
                        com.huawei.openalliance.ad.ppskit.utils.cp cpVar2 = cpVar;
                        if (cpVar2 != null) {
                            cpVar2.a(str, Boolean.valueOf(z10));
                        }
                    }
                });
            }
        });
    }

    private static boolean a(Context context) {
        String packageName = context.getPackageName();
        kl klVarA = com.huawei.openalliance.ad.ppskit.handlers.af.a(context);
        long jBo = klVarA.bo(packageName);
        long jBd = ((long) klVarA.bd(packageName)) * 60000;
        if (System.currentTimeMillis() - jBo >= jBd) {
            klVarA.i(packageName, System.currentTimeMillis());
            return false;
        }
        StringBuilder sbD = d.d("request QAID time limit, timeInter=", jBd, ", lastTime=");
        sbD.append(jBo);
        sbD.append(" callerPkg: ");
        sbD.append(packageName);
        lw.a(f20165a, sbD.toString());
        return true;
    }

    private static Pair<String, Boolean> b(Context context) {
        com.huawei.openalliance.ad.ppskit.utils.cp cpVarA = com.huawei.openalliance.ad.ppskit.utils.cp.a(context);
        lw.b(f20165a, "thirdDevice, get oaid.");
        Pair<String, Boolean> pairL = cpVarA.l();
        if (a(context)) {
            return pairL;
        }
        String strA = dk.a(context);
        if (TextUtils.isEmpty(strA)) {
            return null;
        }
        lw.b(f20165a, "oaid acquired.");
        Boolean bool = Boolean.FALSE;
        cpVarA.a(strA, bool);
        return new Pair<>(strA, bool);
    }

    private static void b(final com.huawei.openalliance.ad.ppskit.utils.cp cpVar, final Context context) {
        com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.xq.2
            @Override // java.lang.Runnable
            public void run() {
                final AtomicInteger atomicInteger = new AtomicInteger(0);
                le.b(context).a(ez.X, "", new lf<String>() { // from class: com.huawei.openalliance.ad.ppskit.xq.2.1
                    @Override // com.huawei.openalliance.ad.ppskit.lf
                    public void a(String str, lb<String> lbVar) {
                        atomicInteger.incrementAndGet();
                        if (lbVar.b() != 200) {
                            lw.b(xq.f20165a, "requestUuid failed");
                            return;
                        }
                        lw.b(xq.f20165a, "requestUuid success");
                        cpVar.j((String) lbVar.a());
                        AtomicInteger atomicInteger2 = atomicInteger;
                        AnonymousClass2 anonymousClass2 = AnonymousClass2.this;
                        xq.b(atomicInteger2, cpVar, context);
                    }
                }, String.class);
                if (s.b(context)) {
                    xr.a(context).a(new xr.b() { // from class: com.huawei.openalliance.ad.ppskit.xq.2.2
                        @Override // com.huawei.openalliance.ad.ppskit.xr.b
                        public void a() {
                            lw.b(xq.f20165a, "onOaidAcquireFailed");
                            cpVar.a((String) null, (Boolean) null);
                        }

                        @Override // com.huawei.openalliance.ad.ppskit.xr.b
                        public void a(String str, boolean z10) {
                            lw.b(xq.f20165a, "onOaidAcquired");
                            cpVar.a(str, Boolean.valueOf(z10));
                            atomicInteger.incrementAndGet();
                            AtomicInteger atomicInteger2 = atomicInteger;
                            AnonymousClass2 anonymousClass2 = AnonymousClass2.this;
                            xq.b(atomicInteger2, cpVar, context);
                        }
                    });
                    return;
                }
                String strA = dk.a(context);
                if (TextUtils.isEmpty(strA)) {
                    lw.b(xq.f20165a, "resetCloneId, oaid acquire failed.");
                    cpVar.a((String) null, (Boolean) null);
                } else {
                    lw.b(xq.f20165a, "resetCloneId, oaid acquired.");
                    cpVar.a(strA, Boolean.FALSE);
                    atomicInteger.incrementAndGet();
                    xq.b(atomicInteger, cpVar, context);
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void b(AtomicInteger atomicInteger, com.huawei.openalliance.ad.ppskit.utils.cp cpVar, Context context) {
        if (atomicInteger.get() >= 2) {
            cpVar.i(com.huawei.openalliance.ad.ppskit.utils.ah.i(context));
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.utils.be
    public Pair<String, Boolean> a(Context context, String str) {
        if (context == null) {
            return null;
        }
        if (!com.huawei.openalliance.ad.ppskit.handlers.af.a(context).c()) {
            lw.b(f20165a, "not enable user info, skip oaid.");
            return null;
        }
        com.huawei.openalliance.ad.ppskit.utils.cp cpVarA = com.huawei.openalliance.ad.ppskit.utils.cp.a(context);
        lw.b(f20165a, "query oaid");
        if (s.b(context)) {
            Pair<String, Boolean> pairA = xv.a(context);
            if (pairA != null && !a(context)) {
                lw.b(f20165a, "read from setting");
                a(s.a(context).c() ? cpVarA : null, context.getApplicationContext());
            }
            if (pairA != null) {
                return pairA;
            }
        } else {
            Pair<String, Boolean> pairB = b(context);
            if (pairB != null) {
                return pairB;
            }
        }
        if (!s.a(context).c()) {
            return null;
        }
        String strI = com.huawei.openalliance.ad.ppskit.utils.ah.i(context);
        if (TextUtils.isEmpty(cpVarA.m())) {
            cpVarA.i(strI);
        }
        if (!TextUtils.isEmpty(strI) && !strI.equalsIgnoreCase(cpVarA.m())) {
            b(cpVarA, context.getApplicationContext());
            return null;
        }
        if (s.b(context) && !com.huawei.openalliance.ad.ppskit.handlers.af.a(context).c(context.getPackageName(), com.huawei.openalliance.ad.ppskit.constant.cp.f14557c, 2)) {
            lw.b(f20165a, "start to request oaid");
            com.huawei.openalliance.ad.ppskit.handlers.af.a(context).z(context.getPackageName(), com.huawei.openalliance.ad.ppskit.constant.cp.f14557c);
            a(cpVarA, context.getApplicationContext());
        }
        lw.b(f20165a, "read from cache");
        return cpVarA.l();
    }
}
