package com.huawei.openalliance.ad.ppskit.activity;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.ViewGroup;
import androidx.appcompat.widget.q;
import com.huawei.openalliance.ad.ppskit.aj;
import com.huawei.openalliance.ad.ppskit.beans.metadata.GlobalShareData;
import com.huawei.openalliance.ad.ppskit.download.local.d;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.handlers.af;
import com.huawei.openalliance.ad.ppskit.ic;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.s;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.bt;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.xs;
import d7.j;

/* JADX INFO: loaded from: classes3.dex */
public abstract class PPSBaseActivity extends SafeActivity {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f13756a = "PPSBaseActivity";

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    protected ViewGroup f13757x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    protected aj f13758y;

    private void g() {
        try {
            bt.a(this, 3);
            if (ay.b(this)) {
                xs.a(new j());
            }
            af.a(this).d();
            d.a(this);
            this.f13758y = s.a(this);
            a();
            h();
        } catch (Throwable th2) {
            lw.c(f13756a, "error occurs,".concat(th2.getClass().getSimpleName()));
            lw.a(5, th2);
        }
    }

    private void h() {
        dh.a(this.f13757x, this);
    }

    public abstract void a();

    public boolean a(Context context, String str) {
        boolean zA = ConfigSpHandler.a(context).a(str);
        lw.b(b(), "isCallerAppEnabledPpsService %s %s", str, Boolean.valueOf(zA));
        return zA;
    }

    public boolean a(Intent intent) {
        boolean z10 = ay.b(getApplicationContext()) && intent != null && intent.getBooleanExtra("add_flag_activity_new_task", false);
        if (lw.a()) {
            lw.a(b(), "isInHmsTask: %s", Boolean.valueOf(z10));
        }
        return z10;
    }

    public abstract String b();

    public void b_() {
    }

    public String c() {
        GlobalShareData globalShareDataB;
        String callingPackage = getCallingPackage();
        if (TextUtils.isEmpty(callingPackage)) {
            callingPackage = dh.b((Activity) this);
        }
        if (TextUtils.isEmpty(callingPackage) && (globalShareDataB = ic.b()) != null) {
            callingPackage = globalShareDataB.c();
        }
        if (TextUtils.isEmpty(callingPackage)) {
            try {
                return getIntent().getStringExtra("caller_package_name");
            } catch (Throwable th2) {
                q.e("get caller error:", b(), th2);
            }
        }
        return callingPackage;
    }

    public void c_() {
    }

    public void f() {
    }

    public boolean n() {
        return this.f13758y.f() || s.a() || s.h(this);
    }

    public void o() {
        try {
            if (Build.VERSION.SDK_INT >= 28 || !s.a(this).a(this) || !ay.b(getApplicationContext()) || this.f13757x == null) {
                return;
            }
            int iA = s.a(this).a(this.f13757x);
            if (lw.a()) {
                lw.a(f13756a, "notchHeight:%s", Integer.valueOf(iA));
            }
            ViewGroup viewGroup = this.f13757x;
            viewGroup.setPadding(viewGroup.getPaddingLeft(), iA, this.f13757x.getPaddingRight(), 0);
        } catch (Throwable th2) {
            q.e("adapterONotch error:", f13756a, th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        g();
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onNewIntent(Intent intent) {
        lw.b(b(), "onNewIntent");
        super.onNewIntent(intent);
        setIntent(intent);
        try {
            b_();
            f();
            g();
            c_();
        } catch (Throwable th2) {
            q.e("onNewIntent error occurs,", f13756a, th2);
        }
    }
}
