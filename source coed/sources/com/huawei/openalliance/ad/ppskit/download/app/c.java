package com.huawei.openalliance.ad.ppskit.download.app;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.res.Resources;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.view.View;
import android.view.Window;
import android.widget.CheckBox;
import android.widget.RadioGroup;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.widget.q;
import com.huawei.openalliance.ad.ppskit.am;
import com.huawei.openalliance.ad.ppskit.aw;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.handlers.af;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.tf;
import com.huawei.openalliance.ad.ppskit.utils.ah;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.di;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class c extends AlertDialog {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    static final String f15274a = "AppAllowInstallDialog";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private b f15275b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private boolean f15276c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private AppInfo f15277d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private ContentRecord f15278e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private Context f15279f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private aw f15280g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private Handler f15281h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private a f15282i;

    public class a extends BroadcastReceiver {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private static final String f15289b = "reason";

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private static final String f15290c = "homekey";

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private static final String f15291d = "recentapps";

        public a() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            try {
                String action = intent.getAction();
                if (TextUtils.isEmpty(action) || !action.equals("android.intent.action.CLOSE_SYSTEM_DIALOGS")) {
                    return;
                }
                String stringExtra = intent.getStringExtra("reason");
                lw.a(c.f15274a, "systemReason:%s", stringExtra);
                if (TextUtils.isEmpty(stringExtra)) {
                    return;
                }
                if (stringExtra.equalsIgnoreCase(f15290c)) {
                    lw.a(c.f15274a, "closedialog SYSTEM_HOME_KEY");
                } else if (!stringExtra.equalsIgnoreCase(f15291d)) {
                    return;
                } else {
                    lw.b(c.f15274a, "closedialog SYSTEM_RECENT_APPS");
                }
                c.this.e();
            } catch (Throwable th2) {
                q.e("onReceive ex: ", c.f15274a, th2);
            }
        }
    }

    public interface b {
        void a();

        void b();
    }

    public c(Context context, ContentRecord contentRecord, b bVar) {
        super(context);
        this.f15276c = true;
        this.f15279f = context;
        this.f15278e = contentRecord;
        this.f15275b = bVar;
        if (contentRecord != null) {
            this.f15277d = contentRecord.P();
        }
        this.f15280g = new aw(context);
    }

    public static int a(int i10, int i11, boolean z10) {
        if (i10 > 3) {
            i10 -= 3;
        }
        int i12 = i11 == 1 ? 1 : 0;
        int i13 = !z10 ? 2 : 0;
        lw.a(f15274a, "pure mode is %s, install permission is %s", Integer.valueOf(i11), Boolean.valueOf(z10));
        return i10 & (i12 | i13);
    }

    private void a() {
        ((TextView) findViewById(R.id.hiad_allow_install_title)).setText(getContext().getResources().getString(R.string.hiad_app_allow_continue_install));
        ((TextView) findViewById(R.id.hiad_allow_install_close)).setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.download.app.c.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                c.this.f15280g.c(c.this.f15278e, am.bB);
                c cVar = c.this;
                cVar.a(cVar.f15276c);
                c.this.dismiss();
            }
        });
        ((TextView) findViewById(R.id.hiad_allow_install_message)).setText(b());
        final RadioGroup radioGroup = (RadioGroup) findViewById(R.id.hiad_allow_install_remind_again_parent);
        final CheckBox checkBox = (CheckBox) findViewById(R.id.hiad_allow_install_remind_again);
        checkBox.setChecked(this.f15276c);
        checkBox.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.download.app.c.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (c.this.f15276c) {
                    radioGroup.clearCheck();
                } else {
                    checkBox.setChecked(true);
                }
                c cVar = c.this;
                cVar.f15276c = true ^ cVar.f15276c;
            }
        });
        TextView textView = (TextView) findViewById(R.id.hiad_allow_install_accept);
        textView.setText(!de.a(this.f15277d.K()) ? this.f15277d.K() : this.f15279f.getResources().getString(R.string.hiad_app_allow_continue_btn));
        textView.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.download.app.c.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (c.this.f15275b != null) {
                    c.this.f15280g.c(c.this.f15278e, am.bC);
                    c.this.f15275b.a();
                }
                c cVar = c.this;
                cVar.a(cVar.f15276c);
                c.this.dismiss();
            }
        });
    }

    private void a(Context context) {
        b(context);
        this.f15281h = new Handler(Looper.myLooper());
        this.f15282i = new a();
        context.registerReceiver(this.f15282i, new IntentFilter("android.intent.action.CLOSE_SYSTEM_DIALOGS"), "android.permission.WRITE_SECURE_SETTINGS", null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(boolean z10) {
        if (this.f15278e != null) {
            af.a(this.f15279f).h(this.f15278e.ac(), !z10);
        }
    }

    private String b() {
        Resources resources;
        int i10;
        String string;
        Resources resources2;
        int i11;
        String string2;
        Resources resources3;
        int i12;
        String string3;
        ContentRecord contentRecord = this.f15278e;
        if (contentRecord == null) {
            return "";
        }
        int iA = tf.A(contentRecord.T());
        if (de.a(this.f15277d.H())) {
            if (this.f15277d.G() > 0) {
                resources = this.f15279f.getResources();
                i10 = R.string.hiad_app_allow_permi;
            } else {
                resources = this.f15279f.getResources();
                i10 = R.string.hiad_app_allow_permi_t;
            }
            string = resources.getString(i10);
        } else {
            string = this.f15277d.H();
        }
        if (de.a(this.f15277d.I())) {
            if (this.f15277d.G() > 0) {
                resources2 = this.f15279f.getResources();
                i11 = R.string.hiad_app_allow_pure_mode;
            } else {
                resources2 = this.f15279f.getResources();
                i11 = R.string.hiad_app_allow_pure_mode_t;
            }
            string2 = resources2.getString(i11);
        } else {
            string2 = this.f15277d.I();
        }
        if (de.a(this.f15277d.J())) {
            if (this.f15277d.G() > 0) {
                resources3 = this.f15279f.getResources();
                i12 = R.string.hiad_app_allow_install_pure;
            } else {
                resources3 = this.f15279f.getResources();
                i12 = R.string.hiad_app_allow_install_pure_t;
            }
            string3 = resources3.getString(i12);
        } else {
            string3 = this.f15277d.J();
        }
        int iA2 = a(iA, dh.K(this.f15279f), di.a(this.f15279f, this.f15278e.ac()));
        if (iA2 == 1) {
            return string2;
        }
        if (iA2 != 2) {
            return iA2 != 3 ? "" : string3;
        }
        return string;
    }

    private void b(Context context) {
        a aVar = this.f15282i;
        if (aVar != null) {
            context.unregisterReceiver(aVar);
            this.f15282i = null;
        }
    }

    private boolean c() {
        if (this.f15278e != null) {
            return af.a(this.f15279f).bP(this.f15278e.ac());
        }
        return true;
    }

    private void d() {
        b bVar = this.f15275b;
        if (bVar != null) {
            bVar.b();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void e() {
        Handler handler = this.f15281h;
        if (handler != null) {
            handler.postDelayed(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.download.app.c.4
                @Override // java.lang.Runnable
                public void run() {
                    c.this.f15280g.c(c.this.f15278e, am.bD);
                    c cVar = c.this;
                    cVar.a(cVar.f15276c);
                    c.this.dismiss();
                }
            }, 300L);
        }
    }

    @Override // android.app.Dialog, android.content.DialogInterface
    public void dismiss() {
        b(this.f15279f);
        lw.b(f15274a, "dialog is dismissed");
        super.dismiss();
        d();
    }

    @Override // android.app.AlertDialog, android.app.Dialog
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        Window window = getWindow();
        if (window != null) {
            if (!(this.f15279f instanceof Activity)) {
                window.setType(Build.VERSION.SDK_INT >= 26 ? 2038 : 2003);
            }
            window.setBackgroundDrawableResource(R.color.hiad_0_percent_black);
            if (ah.k(this.f15279f)) {
                window.setGravity(80);
            }
            setCancelable(false);
            setContentView(R.layout.hiad_app_allow_install_dialog_cotent);
            a();
        }
    }

    @Override // android.app.Dialog
    public void show() {
        lw.b(f15274a, "show appAllowInstallDialog");
        if (!c()) {
            lw.b(f15274a, "don't remind again!");
            b bVar = this.f15275b;
            if (bVar != null) {
                bVar.a();
                d();
                return;
            }
            return;
        }
        if (ay.b(this.f15279f)) {
            a(this.f15279f);
        }
        if (this.f15278e == null || this.f15277d == null || b().length() <= 0) {
            return;
        }
        if (this.f15277d.G() == 0) {
            lw.b(f15274a, "show toast popUp!");
            Toast.makeText(this.f15279f.getApplicationContext(), b(), 0).show();
            this.f15280g.c(this.f15278e, am.bz);
            d();
            return;
        }
        try {
            lw.b(f15274a, "show dialog popUp!");
            super.show();
            this.f15280g.c(this.f15278e, am.bA);
        } catch (Exception unused) {
            d();
            lw.c(f15274a, "error occurs while showing dialog");
        }
    }
}
