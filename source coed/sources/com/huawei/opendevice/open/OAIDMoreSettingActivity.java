package com.huawei.opendevice.open;

import android.app.ActionBar;
import android.content.Context;
import android.content.Intent;
import android.content.res.Resources;
import android.os.Bundle;
import android.text.SpannableString;
import android.text.style.ForegroundColorSpan;
import android.text.style.TypefaceSpan;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.Switch;
import android.widget.TextView;
import com.huawei.openalliance.ad.constant.w;
import com.huawei.openalliance.ad.ppskit.am;
import com.huawei.openalliance.ad.ppskit.constant.aq;
import com.huawei.openalliance.ad.ppskit.fc;
import com.huawei.openalliance.ad.ppskit.lb;
import com.huawei.openalliance.ad.ppskit.le;
import com.huawei.openalliance.ad.ppskit.lf;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.s;
import com.huawei.openalliance.ad.ppskit.utils.ah;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import com.huawei.openalliance.ad.ppskit.utils.n;
import com.huawei.openalliance.ad.ppskit.zs;
import ha.d;
import ha.e;
import ha.p;
import ha.q;
import ha.r;
import org.json.JSONException;
import org.json.JSONObject;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class OAIDMoreSettingActivity extends BaseSettingActivity {

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public static final /* synthetic */ int f20858k0 = 0;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public zs f20860e0;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public TextView f20862g0;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public TextView f20863h0;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public View f20864i0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public Switch f20859d0 = null;

    /* JADX INFO: renamed from: f0, reason: collision with root package name */
    public TextView f20861f0 = null;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public final a f20865j0 = new a();

    public class a implements View.OnClickListener {
        public a() {
        }

        @Override // android.view.View.OnClickListener
        public final void onClick(View view) {
            if (view.getId() == R.id.opendevice_view_ad_ll) {
                OAIDMoreSettingActivity oAIDMoreSettingActivity = OAIDMoreSettingActivity.this;
                oAIDMoreSettingActivity.startActivity(new Intent(oAIDMoreSettingActivity, (Class<?>) PpsAdActivity.class));
            }
        }
    }

    public class b implements Runnable {

        public class a implements Runnable {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final /* synthetic */ boolean f20868a;

            public a(boolean z10) {
                this.f20868a = z10;
            }

            @Override // java.lang.Runnable
            public final void run() {
                b bVar = b.this;
                OAIDMoreSettingActivity.this.f20859d0.setChecked(this.f20868a);
                OAIDMoreSettingActivity.this.f20860e0.a(true);
            }
        }

        public b() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            dn.a(new a(q.f(OAIDMoreSettingActivity.this)));
        }
    }

    public static class c implements lf<String> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public String f20870a;

        @Override // com.huawei.openalliance.ad.ppskit.lf
        public final void a(String str, lb<String> lbVar) {
            if (lbVar.b() != -1) {
                lw.b("OAIDMoreSettingActivity", "oaidMoreSettingException-event: ".concat(this.f20870a));
            }
        }
    }

    public static void T(OAIDMoreSettingActivity oAIDMoreSettingActivity) {
        WindowManager.LayoutParams attributes = oAIDMoreSettingActivity.getWindow().getAttributes();
        try {
            attributes.getClass().getDeclaredField("layoutInDisplayCutoutMode").setInt(attributes, 1);
            oAIDMoreSettingActivity.getWindow().setAttributes(attributes);
        } catch (Throwable unused) {
            lw.c("OAIDMoreSettingActivity", "setLayoutMode error");
        }
    }

    public final void S(Context context, String str, boolean z10) {
        if (this.X) {
            lw.b("OAIDMoreSettingActivity", "reportEvent is oobe, return");
            return;
        }
        String string = Boolean.toString(z10);
        String strC = n.c(context);
        c cVar = new c();
        cVar.f20870a = str;
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("content", string);
            jSONObject.put("exception_id", str);
            jSONObject.put("sdk_version", aq.f14160a);
            jSONObject.put("package_name", strC);
            le.b(this).a(fc.f15680a, jSONObject.toString(), cVar, String.class);
        } catch (JSONException unused) {
            lw.c("OAIDMoreSettingActivity", "reportAnalysisEvent JSONException");
            lb<String> lbVar = new lb();
            lbVar.a(-1);
            lbVar.a("reportAnalysisEvent JSONException");
            cVar.a(fc.f15680a, lbVar);
        }
    }

    public final void U() {
        int i10;
        ActionBar actionBar = getActionBar();
        if (actionBar != null) {
            actionBar.setDisplayHomeAsUpEnabled(true);
            actionBar.setTitle(R.string.opendevice_item_more_settings);
        }
        boolean zE = ah.e();
        ImageView imageView = (ImageView) findViewById(R.id.opendevice_view_ad_arrow_iv);
        if ((!zE || i()) && !s.h(this)) {
            i10 = i() ? dh.i() : R.drawable.opendevice_ic_public_arrow_right;
        } else {
            i10 = R.drawable.ic_opendevice_ic_public_arrow_right_emui10;
        }
        imageView.setImageResource(i10);
        if (this.Y) {
            findViewById(R.id.opendevice_collection_ly).setVisibility(8);
            findViewById(R.id.line1).setVisibility(8);
            if (Q() && this.Z && this.f13758y.f()) {
                View viewFindViewById = findViewById(R.id.opendevice_view_ad_ll);
                LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams) viewFindViewById.getLayoutParams();
                int iA = ay.a(this, 4.0f);
                layoutParams.setMargins(0, iA, 0, iA);
                viewFindViewById.setLayoutParams(layoutParams);
            }
        } else {
            View viewFindViewById2 = findViewById(R.id.opendevice_limit_recommend_ll);
            if (viewFindViewById2 != null) {
                viewFindViewById2.setVisibility(8);
            }
            View viewFindViewById3 = findViewById(R.id.line2);
            if (viewFindViewById3 != null) {
                viewFindViewById3.setVisibility(8);
            }
            findViewById(R.id.opendevice_collection_ly).setVisibility(0);
            this.f20859d0 = (Switch) findViewById(R.id.opendevice_disable_collection_switch);
            S(this, am.S, q.f(this));
            zs zsVar = new zs(new e(this));
            this.f20860e0 = zsVar;
            this.f20859d0.setOnCheckedChangeListener(zsVar);
            if (l()) {
                this.f20859d0.setTrackDrawable(getResources().getDrawable(R.drawable.hiad_switch_selector_switchenable_emui));
            }
            this.f20861f0 = (TextView) findViewById(R.id.opendevice_disable_collection_desc_tv);
            try {
                int color = getResources().getColor(R.color.hiad_emui_accent);
                int iIndexOf = getString(R.string.opendevice_item_disable_collection_ad_desc).indexOf("%1$s");
                String string = getString(R.string.opendevice_here);
                SpannableString spannableString = new SpannableString(getString(R.string.opendevice_item_disable_collection_ad_desc, string));
                if (iIndexOf >= 0) {
                    ha.n nVar = new ha.n(this);
                    nVar.f23905b = OAIDStatisticPrivacyActivity.class;
                    spannableString.setSpan(new TypefaceSpan(w.cW), iIndexOf, string.length() + iIndexOf, 33);
                    spannableString.setSpan(nVar, iIndexOf, string.length() + iIndexOf, 33);
                    spannableString.setSpan(new ForegroundColorSpan(color), iIndexOf, string.length() + iIndexOf, 33);
                }
                this.f20861f0.setText(spannableString);
                this.f20861f0.setMovementMethod(new p(color, color));
            } catch (Resources.NotFoundException unused) {
                lw.d("OAIDMoreSettingActivity", "getResources NotFoundException");
            }
        }
        this.f20862g0 = (TextView) findViewById(R.id.opendevice_oaid_name_tv);
        this.f20863h0 = (TextView) findViewById(R.id.opendevice_oaid_value_tv);
        double dA = dh.a((Context) this, dh.y(this));
        this.f20862g0.setMaxWidth(((int) (0.6667d * dA)) - ay.a(this, 40.0f));
        this.f20863h0.setMinWidth((int) (dA * 0.3333d));
        if (this.X) {
            this.f20863h0.setTextIsSelectable(false);
        } else {
            this.f20863h0.setTextIsSelectable(true);
        }
        try {
            this.f20863h0.setText(q.c(this));
        } catch (r unused2) {
            lw.d("OAIDMoreSettingActivity", "getOaid PpsOpenDeviceException");
        }
        ((TextView) findViewById(R.id.opendevice_oaid_desc_tv)).setText(R.string.opendevice_item_oaid_desc);
        View viewFindViewById4 = findViewById(R.id.opendevice_view_ad_ll);
        this.f20864i0 = viewFindViewById4;
        if (!this.X) {
            viewFindViewById4.setVisibility(0);
            this.f20864i0.setOnClickListener(this.f20865j0);
        } else {
            viewFindViewById4.setVisibility(8);
            if (findViewById(R.id.line2) != null) {
                findViewById(R.id.line2).setVisibility(8);
            }
        }
    }

    @Override // com.huawei.opendevice.open.BaseSettingActivity, com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity
    public final void a() {
        if (i()) {
            setContentView(R.layout.opendevice_oaid_setting_more_hm);
            lw.b("OAIDMoreSettingActivity", "hosVersionName: %s", this.f13758y.e());
        } else {
            setContentView(R.layout.opendevice_oaid_setting_more);
        }
        this.f13757x = (ViewGroup) findViewById(R.id.ll_content_root);
    }

    @Override // com.huawei.opendevice.open.BaseSettingActivity
    public final int h() {
        return R.string.opendevice_item_more_settings;
    }

    @Override // com.huawei.opendevice.open.BaseSettingActivity
    public final boolean i() {
        return Q() && this.Z && n();
    }

    @Override // com.huawei.opendevice.open.BaseSettingActivity, com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity, com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public final void onCreate(Bundle bundle) {
        g();
        super.onCreate(bundle);
        try {
            s.b(this);
            T(this);
            U();
            com.huawei.openalliance.ad.ppskit.utils.r.f(new d(this));
        } catch (RuntimeException e10) {
            androidx.appcompat.view.menu.r.h(e10, "onCreate ", "OAIDMoreSettingActivity");
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onCreate ex: ", "OAIDMoreSettingActivity", th2);
        }
    }

    @Override // com.huawei.opendevice.open.BaseSettingActivity, android.app.Activity
    public final boolean onOptionsItemSelected(MenuItem menuItem) {
        if (menuItem.getItemId() != 16908332) {
            return super.onOptionsItemSelected(menuItem);
        }
        super.onBackPressed();
        return true;
    }

    @Override // com.huawei.opendevice.open.BaseSettingActivity, com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public final void onResume() {
        super.onResume();
        zs zsVar = this.f20860e0;
        if (zsVar != null) {
            zsVar.a(false);
            com.huawei.openalliance.ad.ppskit.utils.r.a(new b());
        }
        try {
            this.f20863h0.setText(q.c(this));
        } catch (r unused) {
            lw.d("OAIDMoreSettingActivity", "getOaid PpsOpenDeviceException");
        }
    }
}
