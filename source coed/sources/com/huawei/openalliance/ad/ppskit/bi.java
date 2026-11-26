package com.huawei.openalliance.ad.ppskit;

import android.text.TextUtils;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class bi {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f14031a = "ApiCommandManager";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static bi f14032b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final byte[] f14033c = new byte[0];

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final Map<String, fa> f14034d = new HashMap();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final Map<String, Class<? extends fa>> f14035e;

    private bi() {
        HashMap map = new HashMap();
        this.f14035e = map;
        map.put("reqConfig", ej.class);
        map.put(ez.f15655h, eh.class);
        map.put("reqSplashAd", ek.class);
        map.put(ez.f15650c, eg.class);
        map.put(ez.f15652e, ed.class);
        map.put(ez.j, da.class);
        map.put(ez.f15657k, ex.class);
        map.put(ez.f15658l, el.class);
        map.put("reportShowEvent", he.class);
        map.put("reportShowStartEvent", hf.class);
        map.put("rptSoundBtnEvent", hg.class);
        map.put("rptVideoStateEvent", hi.class);
        map.put("rptClickEvent", gx.class);
        map.put("rptCloseEvt", gz.class);
        map.put("rptIntentOpenEvt", hb.class);
        map.put("rptAppOpenEvt", gw.class);
        map.put(ez.f15668w, gp.class);
        map.put(ez.f15669x, gl.class);
        map.put(ez.f15670y, gn.class);
        map.put(ez.f15671z, gc.class);
        map.put(ez.A, gh.class);
        map.put(ez.B, gm.class);
        map.put(ez.D, gr.class);
        map.put(ez.f15654g, ee.class);
        map.put(ez.J, ei.class);
        map.put(ez.E, ff.class);
        map.put(ez.F, fg.class);
        map.put("downSourceFetcher", ge.class);
        map.put(ez.H, es.class);
        map.put(ez.I, et.class);
        map.put("openDetailPage", cr.class);
        map.put(ez.L, eq.class);
        map.put("reportWebOpen", hl.class);
        map.put("reportWebClose", hj.class);
        map.put("reportWebLoadFinish", hk.class);
        map.put(ez.P, gk.class);
        map.put(ez.R, gq.class);
        map.put("apistatistics", fi.class);
        map.put("adOnRewarded", gu.class);
        map.put(ez.V, eb.class);
        map.put(ez.f15651d, ef.class);
        map.put(ez.W, ep.class);
        map.put("rptAdServe", gv.class);
        map.put(ez.Q, ga.class);
        map.put(ez.f15641aa, fs.class);
        map.put(ez.f15642ab, gs.class);
        map.put("message_notify_handler", cl.class);
        map.put("message_notify_send", cm.class);
        map.put("rptInnerErrorEvent", fp.class);
        map.put("rptVideoStartCostTime", fx.class);
        map.put(ez.f15647ag, fw.class);
        map.put("checkCachedVideo", bu.class);
        map.put(ez.aj, fu.class);
        map.put("rptLandingEvent", hc.class);
        map.put("rptReqAgPendingIntent", fr.class);
        map.put("rptAgApiCalledEvt", fh.class);
        map.put(ez.an, bo.class);
        map.put("openArDetailPage", co.class);
        map.put(ez.ap, cp.class);
        map.put(ez.aq, cq.class);
        map.put("rptKitVersion", di.class);
        map.put("queryAppPermissions", ea.class);
        map.put(ez.ax, cf.class);
        map.put(ez.ay, fv.class);
        map.put("rptImageLoadFailedEvent", fo.class);
        map.put(ez.aA, ce.class);
        map.put("rptExLinkedEvent", fn.class);
        map.put("rptArLandingPageResult", fj.class);
        map.put("rptSplashAdTagClick", ft.class);
        map.put(ez.f15649b, bn.class);
        map.put("consentlookup", ck.class);
        map.put(fc.f15684e, dr.class);
        map.put(ez.aE, hn.class);
        map.put("queryAdContentData", cx.class);
        map.put("delContentById", by.class);
        map.put(ez.aH, cg.class);
        map.put(ez.aI, gf.class);
        map.put(ez.f15653f, dz.class);
        map.put(ez.aL, bm.class);
        map.put(ez.as, dj.class);
        map.put(ez.aK, fm.class);
        map.put(ez.at, cw.class);
        map.put(ez.au, cn.class);
        map.put(ez.aM, fd.class);
        map.put("rptAppInstallEvt", hd.class);
        map.put(ez.aJ, dp.class);
        map.put("preRequest", cu.class);
        map.put(ez.aO, cv.class);
        map.put(ez.C, gd.class);
        map.put(ez.aP, gg.class);
        map.put("reportClickPlayEvent", gy.class);
        map.put("rptFeedbackAction", fl.class);
        map.put("rptFeedbackEvt", ha.class);
        map.put("rptVastProgress", hh.class);
        map.put(ez.S, go.class);
        map.put("queryContentPath", dg.class);
        map.put("downTContent", cc.class);
        map.put("rptDynamicLoaderResult", fk.class);
        map.put(ez.aV, fq.class);
        map.put("triggerQueryCachedContent", ev.class);
        map.put("openTransparencyPage", ct.class);
    }

    public static bi a() {
        bi biVar;
        synchronized (f14033c) {
            try {
                if (f14032b == null) {
                    f14032b = new bi();
                }
                biVar = f14032b;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return biVar;
    }

    public fa a(String str) {
        StringBuilder sb2;
        String string;
        if (!TextUtils.isEmpty(str)) {
            fa faVarNewInstance = this.f14034d.get(str);
            if (faVarNewInstance == null) {
                lw.a(f14031a, "create command %s", str);
                Class<? extends fa> cls = this.f14035e.get(str);
                if (cls == null) {
                    sb2 = new StringBuilder("no class found for cmd: ");
                } else {
                    try {
                        faVarNewInstance = cls.newInstance();
                    } catch (Throwable th2) {
                        lw.c(f14031a, "get cmd %s: %s", str, th2.getClass().getSimpleName());
                    }
                    if (faVarNewInstance == null) {
                        sb2 = new StringBuilder("no instance created for cmd: ");
                    } else {
                        this.f14034d.put(str, faVarNewInstance);
                    }
                }
                sb2.append(str);
                string = sb2.toString();
            }
            return faVarNewInstance;
        }
        string = "get cmd, method is empty";
        lw.c(f14031a, string);
        return null;
    }

    public void a(String str, Class<? extends fa> cls) {
        lw.a(f14031a, "registerCommand %s", str);
        this.f14035e.put(str, cls);
    }

    public void b() {
        this.f14034d.clear();
    }
}
