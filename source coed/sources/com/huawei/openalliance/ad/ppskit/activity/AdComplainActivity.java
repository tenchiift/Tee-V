package com.huawei.openalliance.ad.ppskit.activity;

import android.text.TextUtils;
import android.view.MenuItem;
import android.webkit.JavascriptInterface;
import com.applovin.impl.v8;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.constant.ft;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.oa;
import com.huawei.openalliance.ad.ppskit.s;
import com.huawei.openalliance.ad.ppskit.t;
import com.huawei.openalliance.ad.ppskit.utils.an;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.r;
import com.huawei.openalliance.ad.ppskit.yk;
import java.util.Locale;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class AdComplainActivity extends BasePureWebActivity {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f13563a = "AdComplainActivity";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static String f13564b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private yk f13565c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private String f13566d;

    public static class a {
        private a() {
        }

        @JavascriptInterface
        public String complainAddInfo() {
            lw.a(AdComplainActivity.f13563a, "add info: %s", AdComplainActivity.a_());
            return AdComplainActivity.a_();
        }
    }

    public static void a(String str) {
        f13564b = str;
    }

    public static String a_() {
        return f13564b;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String b(String str) {
        return de.a(str) ? "" : v8.d(str, Locale.getDefault().getLanguage().toLowerCase(Locale.getDefault()), aw.ky, Locale.getDefault().getCountry().toLowerCase(Locale.getDefault()));
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity
    public void a() {
        lw.b(f13563a, "initLayout");
        setContentView(R.layout.pure_web_activity_layout);
        SafeIntent safeIntent = new SafeIntent(getIntent());
        String stringExtra = safeIntent.getStringExtra("complainH5Title");
        this.f13566d = stringExtra;
        if (stringExtra == null) {
            this.f13566d = "";
        }
        String stringExtra2 = safeIntent.getStringExtra("slotid");
        String stringExtra3 = safeIntent.getStringExtra("content_id");
        a(an.a(getApplicationContext(), safeIntent.getStringExtra("package_name"), stringExtra2, stringExtra3, safeIntent.getIntExtra("apiVer", 2)));
        this.f13565c = (yk) findViewById(R.id.webview);
        this.f13565c.a(new a(), aw.ku);
        final String strA = t.a(this).a();
        r.b(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.activity.AdComplainActivity.1
            @Override // java.lang.Runnable
            public void run() {
                String strA2 = ConfigSpHandler.a(this).a(ft.f15028x, strA);
                if (TextUtils.isEmpty(strA2) && s.a(AdComplainActivity.this).c()) {
                    lw.b(AdComplainActivity.f13563a, "grs url return null or empty, use local defalut url.");
                    strA2 = oa.a(this, ft.f15028x);
                }
                String strB = AdComplainActivity.this.b(strA2);
                if (TextUtils.isEmpty(strB)) {
                    lw.c(AdComplainActivity.f13563a, "url is empty");
                    AdComplainActivity.this.finish();
                } else {
                    lw.a(AdComplainActivity.f13563a, "fullUrl= %s", strB);
                    lw.b(AdComplainActivity.f13563a, "fullUrl= %s", de.b(strB));
                    AdComplainActivity.this.f13565c.a(strB);
                }
            }
        });
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity
    public String b() {
        return null;
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.BasePureWebActivity
    public String d() {
        return this.f13566d;
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.BasePureWebActivity, android.app.Activity
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        if (menuItem.getItemId() != 16908332) {
            return super.onOptionsItemSelected(menuItem);
        }
        finish();
        return false;
    }
}
