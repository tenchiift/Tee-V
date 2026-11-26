package com.huawei.openalliance.ad.ppskit.activity;

import android.annotation.TargetApi;
import android.app.ActionBar;
import android.os.Bundle;
import android.util.TypedValue;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.TextView;
import android.widget.Toolbar;
import androidx.appcompat.widget.q;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.s;
import com.huawei.openalliance.ad.ppskit.utils.de;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public abstract class BasePureWebActivity extends PPSBaseActivity {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f13616a = "BasePureWebActivity";

    private void a(ActionBar actionBar) {
        if (actionBar == null || !h()) {
            return;
        }
        actionBar.setDisplayShowTitleEnabled(true);
        actionBar.setDisplayHomeAsUpEnabled(true);
        if (e() == 0 && de.a(d())) {
            return;
        }
        if (s.b(this)) {
            if (de.a(d())) {
                actionBar.setTitle(e());
                return;
            } else {
                actionBar.setTitle(d());
                return;
            }
        }
        View viewInflate = getLayoutInflater().inflate(R.layout.action_bar_title_layout, (ViewGroup) null);
        actionBar.setDisplayShowCustomEnabled(true);
        actionBar.setCustomView(viewInflate);
        a(viewInflate);
        if (de.a(d())) {
            ((TextView) findViewById(R.id.custom_action_bar_title)).setText(e());
        } else {
            ((TextView) findViewById(R.id.custom_action_bar_title)).setText(d());
        }
    }

    @TargetApi(21)
    private void a(final View view) {
        try {
            FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -2);
            final Toolbar toolbar = (Toolbar) view.getParent();
            if (toolbar != null) {
                toolbar.setLayoutParams(layoutParams);
            }
            view.post(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.activity.BasePureWebActivity.1
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        TypedValue typedValue = new TypedValue();
                        int iMax = Math.max(view.getHeight(), BasePureWebActivity.this.getTheme().resolveAttribute(android.R.attr.actionBarSize, typedValue, true) ? TypedValue.complexToDimensionPixelSize(typedValue.data, BasePureWebActivity.this.getResources().getDisplayMetrics()) : 0);
                        if (iMax > 0) {
                            toolbar.setMinimumHeight(iMax);
                        }
                    } catch (Throwable unused) {
                        lw.c(BasePureWebActivity.f13616a, "set toolBar min height error.");
                    }
                }
            });
        } catch (Throwable unused) {
            lw.c(f13616a, "setCustomToolBar error.");
        }
    }

    private void g() {
        a(getActionBar());
    }

    private boolean h() {
        return true;
    }

    public String d() {
        return "";
    }

    public int e() {
        return 0;
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity, com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        g();
    }

    @Override // android.app.Activity
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        try {
            if (menuItem.getItemId() != 16908332) {
                return super.onOptionsItemSelected(menuItem);
            }
            super.onBackPressed();
            return true;
        } catch (Throwable th2) {
            q.e("onOptionsItemSelected ex: ", f13616a, th2);
            return false;
        }
    }
}
