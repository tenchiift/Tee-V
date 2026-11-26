package com.huawei.openalliance.ad.ppskit.activity;

import a9.b;
import android.content.Context;
import android.content.Intent;
import android.text.TextUtils;
import android.webkit.JavascriptInterface;
import androidx.appcompat.view.menu.r;
import androidx.appcompat.widget.q;
import com.huawei.openalliance.ad.ppskit.am;
import com.huawei.openalliance.ad.ppskit.aw;
import com.huawei.openalliance.ad.ppskit.handlers.af;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.msgnotify.c;
import com.huawei.openalliance.ad.ppskit.s;
import com.huawei.openalliance.ad.ppskit.t;
import com.huawei.openalliance.ad.ppskit.utils.ServerConfig;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.dp;
import com.huawei.openalliance.ad.ppskit.utils.n;
import com.huawei.openalliance.ad.ppskit.yk;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class SplashFeedbackActivity extends BasePureWebActivity {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f13824a = "SplashFeedbackActivity";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f13825b = "haid_h5_content_server";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f13826c = "/cch5/pps-jssdk/h5-splashfeedback/index.html";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private yk f13827d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private String f13828e;

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private Context f13831a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private int f13832b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private String f13833c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private String f13834d;

        public a(Context context, String str, int i10, String str2) {
            this.f13831a = context;
            this.f13834d = str;
            this.f13832b = i10;
            this.f13833c = str2;
        }

        @JavascriptInterface
        public void back() {
            lw.a(SplashFeedbackActivity.f13824a, "back");
            Context context = this.f13831a;
            if (context instanceof PPSBaseActivity) {
                ((PPSBaseActivity) context).finishAndRemoveTask();
            }
        }

        @JavascriptInterface
        public String getSplashFeedbackBtnText() {
            return this.f13833c;
        }

        @JavascriptInterface
        public boolean isDarkMode() {
            return dh.s(this.f13831a);
        }

        @JavascriptInterface
        public boolean openLinkInBrowser(String str) {
            return ay.a(this.f13831a, str);
        }

        /* JADX WARN: Code duplicated, block: B:20:0x00b9  */
        /* JADX WARN: Code duplicated, block: B:22:0x00d6  */
        /* JADX WARN: Code duplicated, block: B:23:0x00dc  */
        @JavascriptInterface
        public void submit(String str, int i10) {
            String strA;
            String str2;
            Intent intent;
            lw.a(SplashFeedbackActivity.f13824a, "submit:%s %s", str, Integer.valueOf(i10));
            aw awVar = new aw(this.f13831a.getApplicationContext());
            awVar.a(this.f13834d, am.by, "" + this.f13832b, r.f(i10, ""), de.d(str));
            if (i10 == 1) {
                awVar.a(this.f13834d, am.bx, "", "", "");
                Map map = new HashMap();
                if (!TextUtils.isEmpty(af.a(this.f13831a).bS(this.f13834d))) {
                    map = bq.a(af.a(this.f13831a).bS(this.f13834d));
                }
                int i11 = this.f13832b;
                if (i11 == 1 || i11 == 4) {
                    strA = de.a(Long.valueOf(System.currentTimeMillis()));
                    str2 = "swipe";
                } else if (i11 == 2 || i11 == 3) {
                    strA = de.a(Long.valueOf(System.currentTimeMillis()));
                    str2 = "twist";
                } else {
                    af.a(this.f13831a).u(this.f13834d, map.toString());
                    if (!n.a(this.f13834d)) {
                        intent = new Intent(com.huawei.openalliance.ad.ppskit.constant.aw.jy);
                        intent.setPackage(this.f13834d);
                        intent.putExtra(com.huawei.openalliance.ad.ppskit.constant.aw.jz, map.toString());
                        if (ay.b(this.f13831a)) {
                            this.f13831a.sendBroadcast(intent);
                        } else {
                            c.a(this.f13831a, this.f13834d, "splash_interact_close_config_receive", intent);
                        }
                    }
                }
                map.put(str2, strA);
                af.a(this.f13831a).u(this.f13834d, map.toString());
                if (!n.a(this.f13834d)) {
                    intent = new Intent(com.huawei.openalliance.ad.ppskit.constant.aw.jy);
                    intent.setPackage(this.f13834d);
                    intent.putExtra(com.huawei.openalliance.ad.ppskit.constant.aw.jz, map.toString());
                    if (ay.b(this.f13831a)) {
                        this.f13831a.sendBroadcast(intent);
                    } else {
                        c.a(this.f13831a, this.f13834d, "splash_interact_close_config_receive", intent);
                    }
                }
            }
            back();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String b(String str, Context context) {
        if (de.a(str)) {
            return "";
        }
        return str + "?language=" + b.c(Locale.getDefault().getLanguage().toLowerCase(Locale.getDefault()), com.huawei.openalliance.ad.ppskit.constant.aw.ky, Locale.getDefault().getCountry().toUpperCase(Locale.getDefault())) + com.huawei.openalliance.ad.ppskit.constant.aw.dy + dh.e(context) + com.huawei.openalliance.ad.ppskit.constant.aw.ds + System.currentTimeMillis();
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity
    public void a() {
        lw.a(f13824a, "initLayout");
        setContentView(R.layout.pure_web_activity_layout);
        String strC = c();
        new aw(getApplicationContext()).a(strC, am.bw, "", "", "");
        int intExtra = getIntent().getIntExtra("splash_clickable_type", 0);
        this.f13828e = af.a(this).bR(strC);
        yk ykVar = (yk) findViewById(R.id.webview);
        this.f13827d = ykVar;
        ykVar.a(new a(this, strC, intExtra, this.f13828e), com.huawei.openalliance.ad.ppskit.constant.aw.ju);
        com.huawei.openalliance.ad.ppskit.utils.r.b(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.activity.SplashFeedbackActivity.1
            @Override // java.lang.Runnable
            public void run() {
                String strA = t.a(this).a(this, ServerConfig.a(), t.a(this).a(), ServerConfig.c(), "h5Server");
                String strA2 = de.a(SplashFeedbackActivity.this, SplashFeedbackActivity.f13825b);
                if (TextUtils.isEmpty(strA) && s.a(SplashFeedbackActivity.this).c()) {
                    lw.b(SplashFeedbackActivity.f13824a, "grs url return null or empty, use local defalut url.");
                    strA = strA2;
                }
                String strB = SplashFeedbackActivity.b(a9.a.d(strA, SplashFeedbackActivity.f13826c), SplashFeedbackActivity.this);
                if (TextUtils.isEmpty(strB)) {
                    lw.b(SplashFeedbackActivity.f13824a, "url is null");
                    SplashFeedbackActivity.this.finish();
                } else {
                    lw.b(SplashFeedbackActivity.f13824a, "url= %s", dp.a(strB));
                    SplashFeedbackActivity.this.f13827d.a(strB);
                }
            }
        });
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity
    public String b() {
        return f13824a;
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity
    public String c() {
        String stringExtra;
        try {
            stringExtra = getIntent().getStringExtra("caller_package_name");
        } catch (Throwable th2) {
            q.e("get caller error:", b(), th2);
            stringExtra = null;
        }
        return !TextUtils.isEmpty(stringExtra) ? stringExtra : super.c();
    }
}
