package com.huawei.opendevice.open;

import android.app.ActionBar;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.res.Resources;
import android.database.Cursor;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Bundle;
import android.text.SpannableString;
import android.text.TextUtils;
import android.text.style.ForegroundColorSpan;
import android.text.style.TypefaceSpan;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.ImageView;
import android.widget.Switch;
import android.widget.TextView;
import androidx.appcompat.view.menu.r;
import com.huawei.openalliance.ad.constant.w;
import com.huawei.openalliance.ad.ppskit.am;
import com.huawei.openalliance.ad.ppskit.beans.metadata.OaidRecord;
import com.huawei.openalliance.ad.ppskit.constant.aq;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.constant.cy;
import com.huawei.openalliance.ad.ppskit.ez;
import com.huawei.openalliance.ad.ppskit.handlers.af;
import com.huawei.openalliance.ad.ppskit.lb;
import com.huawei.openalliance.ad.ppskit.le;
import com.huawei.openalliance.ad.ppskit.lf;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.s;
import com.huawei.openalliance.ad.ppskit.utils.ah;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import com.huawei.openalliance.ad.ppskit.zs;
import ha.f;
import ha.g;
import ha.j;
import ha.n;
import ha.p;
import ha.q;
import java.util.Locale;
import org.json.JSONException;
import org.json.JSONObject;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class OAIDSettingActivity extends BaseSettingActivity {

    /* JADX INFO: renamed from: t0, reason: collision with root package name */
    public static final /* synthetic */ int f20871t0 = 0;

    /* JADX INFO: renamed from: f0, reason: collision with root package name */
    public zs f20874f0;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public View f20882n0;
    public TextView o0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public Switch f20872d0 = null;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public boolean f20873e0 = false;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public TextView f20875g0 = null;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public TextView f20876h0 = null;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public View f20877i0 = null;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public TextView f20878j0 = null;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public View f20879k0 = null;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public View f20880l0 = null;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public View f20881m0 = null;

    /* JADX INFO: renamed from: p0, reason: collision with root package name */
    public boolean f20883p0 = false;

    /* JADX INFO: renamed from: q0, reason: collision with root package name */
    public boolean f20884q0 = false;

    /* JADX INFO: renamed from: r0, reason: collision with root package name */
    public boolean f20885r0 = false;

    /* JADX INFO: renamed from: s0, reason: collision with root package name */
    public final a f20886s0 = new a();

    public class a implements View.OnClickListener {
        public a() {
        }

        @Override // android.view.View.OnClickListener
        public final void onClick(View view) {
            lw.a("OAIDSettingActivity", "onclick");
            int id2 = view.getId();
            OAIDSettingActivity oAIDSettingActivity = OAIDSettingActivity.this;
            if (id2 != R.id.opendevice_oaid_reset_rl) {
                if (view.getId() == R.id.opendevice_oaid_more_rl) {
                    oAIDSettingActivity.startActivity(new Intent(oAIDSettingActivity, (Class<?>) OAIDMoreSettingActivity.class));
                }
            } else {
                int i10 = OAIDSettingActivity.f20871t0;
                String string = oAIDSettingActivity.getString(R.string.opendevice_dlg_title_reset_ad);
                new AlertDialog.Builder(oAIDSettingActivity).setTitle(string).setMessage(oAIDSettingActivity.getString(R.string.opendevice_dlg_msg_ad_reset)).setPositiveButton(oAIDSettingActivity.getString(R.string.opendevice_bt_reset), new g(oAIDSettingActivity)).setNegativeButton(oAIDSettingActivity.getString(R.string.opendevice_bt_cancel), new c()).show().getButton(-1).requestFocus();
            }
        }
    }

    public class b implements Runnable {

        public class a implements Runnable {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final /* synthetic */ boolean f20889a;

            public a(boolean z10) {
                this.f20889a = z10;
            }

            @Override // java.lang.Runnable
            public final void run() {
                b bVar = b.this;
                OAIDSettingActivity oAIDSettingActivity = OAIDSettingActivity.this;
                int i10 = OAIDSettingActivity.f20871t0;
                boolean z10 = this.f20889a;
                oAIDSettingActivity.S(z10);
                OAIDSettingActivity.this.f20872d0.setChecked(z10);
                OAIDSettingActivity.this.f20874f0.a(true);
            }
        }

        public b() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            boolean zEquals;
            OAIDSettingActivity oAIDSettingActivity = OAIDSettingActivity.this;
            if (oAIDSettingActivity.Z) {
                int i10 = q.f23912a;
                if (dh.l(oAIDSettingActivity)) {
                    zEquals = PpsOaidManager.getInstance(oAIDSettingActivity).isLimitTrackingForShow();
                } else {
                    Cursor cursorQuery = null;
                    try {
                        try {
                            try {
                                Uri uriF = dh.f(oAIDSettingActivity, cy.f14656g);
                                if (ay.a(oAIDSettingActivity, uriF)) {
                                    cursorQuery = oAIDSettingActivity.getContentResolver().query(uriF, null, null, null, null);
                                    if (cursorQuery == null || !cursorQuery.moveToFirst()) {
                                        if (cursorQuery != null) {
                                            cursorQuery.close();
                                        }
                                        zEquals = false;
                                    } else {
                                        zEquals = TextUtils.equals(Boolean.TRUE.toString(), cursorQuery.getString(cursorQuery.getColumnIndexOrThrow("limit_track")));
                                        cursorQuery.close();
                                    }
                                } else {
                                    lw.c("OaidAccessUtil", "provider uri invalid.");
                                    zEquals = true;
                                }
                            } catch (Exception e10) {
                                lw.c("OaidAccessUtil", "isLimitTrackingForShow ".concat(e10.getClass().getSimpleName()));
                                if (cursorQuery != null) {
                                }
                                zEquals = false;
                            }
                        } catch (IllegalArgumentException unused) {
                            lw.c("OaidAccessUtil", "isLimitTrackingForShow IllegalArgumentException");
                            if (cursorQuery != null) {
                            }
                            zEquals = false;
                        }
                    } catch (Throwable th2) {
                        if (cursorQuery != null) {
                            cursorQuery.close();
                        }
                        throw th2;
                    }
                }
            } else {
                zEquals = "1".equals(af.a(oAIDSettingActivity.getApplicationContext()).aX(oAIDSettingActivity.getPackageName()));
            }
            dn.a(new a(zEquals));
        }
    }

    public static class c implements DialogInterface.OnClickListener {
        @Override // android.content.DialogInterface.OnClickListener
        public final void onClick(DialogInterface dialogInterface, int i10) {
            dialogInterface.dismiss();
        }
    }

    public static class d implements lf<String> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public String f20891a;

        @Override // com.huawei.openalliance.ad.ppskit.lf
        public final void a(String str, lb<String> lbVar) {
            if (lbVar.b() != -1) {
                lw.b("OAIDSettingActivity", "Oaid setting event= " + this.f20891a);
            }
        }
    }

    public static void T(OAIDSettingActivity oAIDSettingActivity) {
        WindowManager.LayoutParams attributes = oAIDSettingActivity.getWindow().getAttributes();
        try {
            attributes.getClass().getDeclaredField("layoutInDisplayCutoutMode").setInt(attributes, 1);
            oAIDSettingActivity.getWindow().setAttributes(attributes);
        } catch (Throwable unused) {
            lw.c("OAIDSettingActivity", "setLayoutMode error");
        }
    }

    public final void S(boolean z10) {
        Drawable trackDrawable;
        int i10;
        Switch r10 = this.f20872d0;
        if (r10 == null || !this.f20830a0 || (trackDrawable = r10.getTrackDrawable()) == null) {
            return;
        }
        if (z10) {
            i10 = R.color.emui_accent;
        } else {
            i10 = i() ? R.color.hiad_switch_close_hm : R.color.hiad_switch_close;
        }
        trackDrawable.setColorFilter(getColor(i10), PorterDuff.Mode.DST_IN);
    }

    public final void U() {
        int i10;
        int iIndexOf;
        SpannableString spannableString;
        ActionBar actionBar = getActionBar();
        boolean zE = ah.e();
        boolean zC = s.c(this);
        if (i()) {
            j();
        }
        if (actionBar != null) {
            actionBar.setDisplayHomeAsUpEnabled(true);
            if (this.f20883p0 || !zC) {
                actionBar.setTitle(R.string.opendevice_hw_ad_service_new);
            } else if (zE) {
                actionBar.setTitle(R.string.opendevice_hw_ad_service);
            } else {
                actionBar.setTitle(R.string.opendevice_title_oaid);
            }
        } else if (this.f20883p0 || !zC) {
            setTitle(R.string.opendevice_hw_ad_service_new);
        } else if (zE) {
            setTitle(R.string.opendevice_hw_ad_service);
        } else {
            setTitle(R.string.opendevice_title_oaid);
        }
        ImageView imageView = (ImageView) findViewById(R.id.opendevice_reset_arrow_iv);
        ImageView imageView2 = (ImageView) findViewById(R.id.opendevice_more_setting_arrow_iv);
        if ((!zE || i()) && !s.h(this)) {
            i10 = i() ? dh.i() : R.drawable.opendevice_ic_public_arrow_right;
        } else {
            i10 = R.drawable.ic_opendevice_ic_public_arrow_right_emui10;
        }
        imageView.setImageResource(i10);
        imageView2.setImageResource(i10);
        this.o0 = (TextView) findViewById(R.id.opendevice_all_advertisers_tv);
        String string = getString(R.string.opendevice_all_advertisers);
        if (!TextUtils.isEmpty(string)) {
            this.o0.setText(string.toUpperCase(Locale.getDefault()));
        }
        this.f20872d0 = (Switch) findViewById(R.id.opendevice_limit_tracking_switch);
        if ((!this.f20884q0 || com.huawei.openalliance.ad.ppskit.utils.b.a(this)) && !ah.C(this)) {
            this.f20872d0.setTrackDrawable(getResources().getDrawable(R.drawable.hiad_switch_selector));
        }
        zs zsVar = new zs(new f(this));
        this.f20874f0 = zsVar;
        this.f20872d0.setOnCheckedChangeListener(zsVar);
        if ((this.f20884q0 || !this.Z) && !com.huawei.openalliance.ad.ppskit.utils.b.a(this)) {
            this.f20872d0.setChecked("1".equals(af.a(getApplicationContext()).aX(getPackageName())));
        } else {
            this.f20872d0.setClickable(false);
        }
        this.f20875g0 = (TextView) findViewById(R.id.opendevice_limit_tracking_tv);
        this.f20876h0 = (TextView) findViewById(R.id.opendevice_limit_tracking_desc_tv);
        View viewFindViewById = findViewById(R.id.opendevice_oaid_reset_rl);
        this.f20877i0 = viewFindViewById;
        a aVar = this.f20886s0;
        viewFindViewById.setOnClickListener(aVar);
        this.f20878j0 = (TextView) findViewById(R.id.opendevice_oaid_reset_tv);
        this.f20875g0.setText(R.string.opendevice_limit_ad_tracking);
        this.f20878j0.setText(R.string.opendevice_item_reset_ad);
        View viewFindViewById2 = findViewById(R.id.opendevice_oaid_more_rl);
        this.f20882n0 = viewFindViewById2;
        viewFindViewById2.setOnClickListener(aVar);
        if (!this.Z) {
            this.f20879k0 = findViewById(R.id.opendevice_item_divider1);
            this.f20880l0 = findViewById(R.id.opendevice_item_divider2);
            this.f20881m0 = findViewById(R.id.opendevice_fat_item_divider);
            this.f20877i0.setVisibility(8);
            this.f20882n0.setVisibility(8);
            this.f20879k0.setVisibility(8);
            this.f20880l0.setVisibility(8);
            this.f20881m0.setVisibility(0);
        }
        int i11 = R.color.hiad_emui_accent;
        try {
            if (this.Z) {
                int color = getResources().getColor(i() ? R.color.hiad_emui_accent : R.color.emui_accent);
                int iIndexOf2 = getString(R.string.opendevice_item_ad_reset_desc).indexOf("%1$s");
                String string2 = getString(R.string.opendevice_limit_ad_tracking_detail);
                SpannableString spannableString2 = new SpannableString(getString(R.string.opendevice_item_ad_reset_desc, string2));
                if (iIndexOf2 >= 0) {
                    n nVar = new n(this);
                    nVar.f23905b = AboutOaidActivity.class;
                    spannableString2.setSpan(new TypefaceSpan(w.cW), iIndexOf2, iIndexOf2 + string2.length(), 33);
                    spannableString2.setSpan(nVar, iIndexOf2, string2.length() + iIndexOf2, 33);
                    spannableString2.setSpan(new ForegroundColorSpan(color), iIndexOf2, string2.length() + iIndexOf2, 33);
                }
                this.f20876h0.setText(spannableString2);
                this.f20876h0.setMovementMethod(new p(color, color));
            } else {
                this.f20876h0.setText(getString(R.string.opendevice_item_reset_ad_des_new));
            }
        } catch (Resources.NotFoundException unused) {
            lw.d("OAIDSettingActivity", "getResources NotFoundException");
        }
        TextView textView = (TextView) findViewById(R.id.opendevice_oaid_privacy_tv);
        textView.setVisibility(0);
        try {
            if (!i()) {
                i11 = R.color.emui_accent;
            }
            int color2 = getResources().getColor(i11);
            String string3 = getString(R.string.opendevice_ad_privacy_statement);
            if (s.a(this).c()) {
                iIndexOf = getString(R.string.opendevice_privacy_desc).indexOf("%1$s");
                lw.a("OAIDSettingActivity", "privacy and isChina");
                spannableString = new SpannableString(getString(R.string.opendevice_privacy_desc, string3));
            } else {
                iIndexOf = getString(R.string.opendevice_privacy_oversea_desc).indexOf("%1$s");
                lw.a("OAIDSettingActivity", "privacy and isOverSea");
                spannableString = new SpannableString(getString(R.string.opendevice_privacy_oversea_desc, string3));
            }
            if (iIndexOf >= 0) {
                n nVar2 = new n(this);
                nVar2.f23905b = SimplePrivacyActivity.class;
                spannableString.setSpan(new TypefaceSpan(w.cW), iIndexOf, string3.length() + iIndexOf, 33);
                spannableString.setSpan(nVar2, iIndexOf, string3.length() + iIndexOf, 33);
                spannableString.setSpan(new ForegroundColorSpan(color2), iIndexOf, string3.length() + iIndexOf, 33);
            }
            textView.setText(spannableString);
            textView.setMovementMethod(new p(color2, color2));
        } catch (Resources.NotFoundException unused2) {
            lw.d("OAIDSettingActivity", "getResources NotFoundException");
        }
        a(am.K, OaidRecord.OPEN_OAID_SETTING_KEY);
    }

    public final boolean V() {
        boolean z10 = this.f20885r0 && !this.X;
        lw.b("OAIDSettingActivity", "is show ad info: " + z10);
        return z10;
    }

    @Override // com.huawei.opendevice.open.BaseSettingActivity, com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity
    public final void a() {
        lw.b("OAIDSettingActivity", "initLayout");
        if (i()) {
            setContentView(R.layout.opendevice_oaid_setting_hm);
            lw.b("OAIDSettingActivity", "hosVersionName: %s", this.f13758y.e());
        } else {
            setContentView(R.layout.opendevice_oaid_setting);
        }
        this.f13757x = (ViewGroup) findViewById(R.id.ll_content_root);
    }

    public final void a(String str, String str2) {
        if (this.X) {
            lw.b("OAIDSettingActivity", "reportEvent is oobe, return");
            return;
        }
        String strC = this.Z ? com.huawei.openalliance.ad.ppskit.utils.n.c(this) : getPackageName();
        d dVar = new d();
        dVar.f20891a = str;
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("content", str2);
            jSONObject.put("exception_id", str);
            jSONObject.put("sdk_version", aq.f14160a);
            jSONObject.put("package_name", strC);
            le.b(this).a(ez.aE, jSONObject.toString(), dVar, String.class);
        } catch (JSONException unused) {
            lw.c("OAIDSettingActivity", "reportAnalysisEvent JSONException");
            lb<String> lbVar = new lb();
            lbVar.a(-1);
            lbVar.a("reportAnalysisEvent JSONException");
            dVar.a(ez.aE, lbVar);
        }
    }

    @Override // com.huawei.opendevice.open.BaseSettingActivity
    public final int h() {
        if (this.f20883p0 || !s.c(this)) {
            return R.string.opendevice_hw_ad_service_new;
        }
        return (ah.e() || !i()) ? R.string.opendevice_hw_ad_service : R.string.opendevice_title_oaid;
    }

    @Override // com.huawei.opendevice.open.BaseSettingActivity
    public final boolean i() {
        return Q() && this.Z && n();
    }

    @Override // com.huawei.opendevice.open.BaseSettingActivity, com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity, com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public final void onCreate(Bundle bundle) {
        g();
        super.onCreate(bundle);
        this.f20884q0 = s.b(this);
        this.f20885r0 = s.a(this).a();
        lw.b("OAIDSettingActivity", "onCreate, isInHms: %s, isInnerDevice: %s, isChina: %s", Boolean.valueOf(this.Z), Boolean.valueOf(this.f20884q0), Boolean.valueOf(this.f20885r0));
        if (!this.Z && this.f20884q0 && ay.c(this)) {
            ay.b(this, aw.gG);
        } else {
            boolean z10 = this.Z;
            if (z10 || this.f20885r0) {
                if (z10) {
                    try {
                        boolean booleanExtra = getIntent().getBooleanExtra(aw.hu, false);
                        this.f20883p0 = booleanExtra;
                        lw.b("OAIDSettingActivity", "getIntent, from hms entrance: %s", Boolean.valueOf(booleanExtra));
                    } catch (RuntimeException e10) {
                        r.h(e10, "onCreate ", "OAIDSettingActivity");
                        return;
                    } catch (Throwable th2) {
                        androidx.appcompat.widget.q.e("onCreate ex: ", "OAIDSettingActivity", th2);
                        return;
                    }
                }
                T(this);
                com.huawei.openalliance.ad.ppskit.utils.r.f(new j(this));
                com.huawei.openalliance.ad.ppskit.utils.b.b(this);
                U();
                return;
            }
            ay.d(this);
        }
        finish();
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
        if (com.huawei.openalliance.ad.ppskit.utils.b.a(this)) {
            if (!ah.C(this)) {
                this.f20872d0.setTrackDrawable(getResources().getDrawable(R.drawable.hiad_switch_selector));
                this.f20873e0 = true;
            }
            this.f20872d0.setChecked(true);
            this.f20872d0.setClickable(false);
            return;
        }
        if (this.f20884q0) {
            if (!ah.C(this) && this.f20873e0) {
                this.f20872d0.setTrackDrawable(getResources().getDrawable(R.drawable.hiad_switch_selector_switchenable_emui));
                this.f20873e0 = false;
            }
            this.f20874f0.a(false);
            this.f20872d0.setClickable(true);
        }
        com.huawei.openalliance.ad.ppskit.utils.r.d(new b());
    }
}
