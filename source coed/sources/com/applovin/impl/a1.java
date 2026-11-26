package com.applovin.impl;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.Dialog;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.DialogInterface;
import android.net.Uri;
import android.os.SystemClock;
import android.text.SpannableString;
import android.text.method.LinkMovementMethod;
import android.text.style.ClickableSpan;
import android.view.View;
import android.widget.TextView;
import com.applovin.impl.privacy.cmp.CmpServiceImpl;
import com.applovin.impl.sdk.utils.CollectionUtils;
import com.applovin.impl.sdk.utils.StringUtils;
import com.applovin.sdk.AppLovinCmpError;
import com.applovin.sdk.AppLovinSdkUtils;
import com.applovin.sdk.AppLovinWebViewActivity;
import com.applovin.sdk.R;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public class a1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final com.applovin.impl.sdk.l f6033a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final int f6034b;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private List f6036d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private String f6037e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private w0 f6038f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private v0.c f6039g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private w0 f6040h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private Dialog f6041i;
    private long j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private long f6042k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private long f6043l;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final u0 f6035c = new u0();

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private v0.b f6044m = new v0.b();

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private final com.applovin.impl.b f6045n = new a();

    public class a extends com.applovin.impl.b {
        public a() {
        }

        @Override // com.applovin.impl.b, android.app.Application.ActivityLifecycleCallbacks
        public void onActivityResumed(Activity activity) {
            super.onActivityResumed(activity);
            if ((activity instanceof AppLovinWebViewActivity) || a1.this.f6040h == null) {
                return;
            }
            if (a1.this.f6041i != null) {
                a1 a1Var = a1.this;
                if (!com.applovin.impl.d.d(a1Var.a(a1Var.f6041i))) {
                    a1.this.f6041i.dismiss();
                }
                a1.this.f6041i = null;
            }
            w0 w0Var = a1.this.f6040h;
            a1.this.f6040h = null;
            a1 a1Var2 = a1.this;
            a1Var2.a(a1Var2.f6038f, w0Var, activity);
        }
    }

    public class b implements DialogInterface.OnClickListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ boolean f6047a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ y0 f6048b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ w0 f6049c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        final /* synthetic */ Activity f6050d;

        public b(boolean z10, y0 y0Var, w0 w0Var, Activity activity) {
            this.f6047a = z10;
            this.f6048b = y0Var;
            this.f6049c = w0Var;
            this.f6050d = activity;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i10) {
            a1.this.f6040h = null;
            a1.this.f6041i = null;
            HashMap<String, String> mapHashMap = CollectionUtils.hashMap("duration_ms", String.valueOf(SystemClock.elapsedRealtime() - a1.this.f6043l));
            CollectionUtils.putStringIfValid("details", String.valueOf(this.f6047a), mapHashMap);
            a1.this.f6033a.x0().d(f2.f6606q, mapHashMap);
            w0 w0VarA = a1.this.a(this.f6048b.a());
            if (w0VarA == null) {
                a1.this.a("Destination state for TOS/PP alert is null");
                return;
            }
            a1.this.a(this.f6049c, w0VarA, this.f6050d);
            if (w0VarA.d() != w0.b.ALERT) {
                dialogInterface.dismiss();
            }
        }
    }

    public class c extends ClickableSpan {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ Uri f6052a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ Activity f6053b;

        public c(Uri uri, Activity activity) {
            this.f6052a = uri;
            this.f6053b = activity;
        }

        @Override // android.text.style.ClickableSpan
        public void onClick(View view) {
            q7.a(this.f6052a, this.f6053b, a1.this.f6033a);
        }
    }

    public class d extends ClickableSpan {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ Uri f6055a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ Activity f6056b;

        public d(Uri uri, Activity activity) {
            this.f6055a = uri;
            this.f6056b = activity;
        }

        @Override // android.text.style.ClickableSpan
        public void onClick(View view) {
            q7.a(this.f6055a, this.f6056b, a1.this.f6033a);
        }
    }

    public class e implements CmpServiceImpl.e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ long f6058a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ w0 f6059b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ Activity f6060c;

        public e(long j, w0 w0Var, Activity activity) {
            this.f6058a = j;
            this.f6059b = w0Var;
            this.f6060c = activity;
        }

        @Override // com.applovin.impl.privacy.cmp.CmpServiceImpl.e
        public void a(AppLovinCmpError appLovinCmpError) {
            a1.this.f6044m.a(appLovinCmpError);
            a1.this.a(appLovinCmpError, SystemClock.elapsedRealtime() - this.f6058a);
            a1.this.a(this.f6059b, this.f6060c, Boolean.valueOf(appLovinCmpError == null));
        }
    }

    public class f implements CmpServiceImpl.e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ long f6062a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ w0 f6063b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ Activity f6064c;

        public f(long j, w0 w0Var, Activity activity) {
            this.f6062a = j;
            this.f6063b = w0Var;
            this.f6064c = activity;
        }

        @Override // com.applovin.impl.privacy.cmp.CmpServiceImpl.e
        public void a(AppLovinCmpError appLovinCmpError) {
            a1.this.f6044m.a(appLovinCmpError);
            a1.this.a(appLovinCmpError, SystemClock.elapsedRealtime() - this.f6062a);
            a1.this.a(this.f6063b, this.f6064c, Boolean.valueOf(appLovinCmpError == null));
        }
    }

    public class g implements CmpServiceImpl.f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ long f6066a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ w0 f6067b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ Activity f6068c;

        public g(long j, w0 w0Var, Activity activity) {
            this.f6066a = j;
            this.f6067b = w0Var;
            this.f6068c = activity;
        }

        @Override // com.applovin.impl.privacy.cmp.CmpServiceImpl.f
        public void a(AppLovinCmpError appLovinCmpError) {
            HashMap<String, String> mapHashMap = CollectionUtils.hashMap("duration_ms", String.valueOf(SystemClock.elapsedRealtime() - this.f6066a));
            if (appLovinCmpError != null) {
                a1.this.f6044m.a(appLovinCmpError);
                mapHashMap.putAll(a1.this.a(appLovinCmpError));
                a1.this.f6033a.x0().d(f2.f6615v, mapHashMap);
            } else {
                a1.this.f6044m.c();
                a1.this.f6033a.x0().d(f2.f6617w, mapHashMap);
            }
            a1.this.b(this.f6067b, this.f6068c);
        }
    }

    public class h implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ w0 f6070a;

        public h(w0 w0Var) {
            this.f6070a = w0Var;
        }

        @Override // java.lang.Runnable
        public void run() {
            a1 a1Var = a1.this;
            a1Var.a(a1Var.f6038f, this.f6070a, a1.this.f6033a.w0());
        }
    }

    public a1(com.applovin.impl.sdk.l lVar) {
        this.f6033a = lVar;
        this.f6034b = ((Integer) lVar.a(z4.f9090l7)).intValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Activity a(Dialog dialog) {
        Context context = dialog.getContext();
        if (context instanceof Activity) {
            return (Activity) context;
        }
        if (!(context instanceof ContextWrapper)) {
            return null;
        }
        Context baseContext = ((ContextWrapper) context).getBaseContext();
        if (baseContext instanceof Activity) {
            return (Activity) baseContext;
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public w0 a(int i10) {
        List<w0> list = this.f6036d;
        if (list == null) {
            return null;
        }
        for (w0 w0Var : list) {
            if (i10 == w0Var.c()) {
                return w0Var;
            }
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public HashMap a(AppLovinCmpError appLovinCmpError) {
        HashMap<String, String> mapHashMap = CollectionUtils.hashMap("error_message", appLovinCmpError.getMessage());
        CollectionUtils.putStringIfValid("mediated_network_error_message", appLovinCmpError.getCmpMessage(), mapHashMap);
        CollectionUtils.putStringIfValid("error_code", String.valueOf(appLovinCmpError.getCode().getValue()), mapHashMap);
        CollectionUtils.putStringIfValid("mediated_network_error_code", String.valueOf(appLovinCmpError.getCmpCode()), mapHashMap);
        return mapHashMap;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(AlertDialog alertDialog, Activity activity, boolean z10, DialogInterface dialogInterface) {
        TextView textView = (TextView) alertDialog.findViewById(alertDialog.getContext().getResources().getIdentifier("android:id/alertTitle", null, null));
        textView.setLinkTextColor(textView.getCurrentTextColor());
        textView.setMovementMethod(LinkMovementMethod.getInstance());
        textView.setMaxLines(this.f6034b);
        textView.setMinHeight(AppLovinSdkUtils.dpToPx(activity, 48));
        this.f6043l = SystemClock.elapsedRealtime();
        this.f6033a.x0().d(f2.f6604p, CollectionUtils.hashMap("details", String.valueOf(z10)));
    }

    private void a(w0 w0Var) {
        this.f6035c.b();
        AppLovinSdkUtils.runOnUiThreadDelayed(new h(w0Var), TimeUnit.SECONDS.toMillis(1L));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(w0 w0Var, final Activity activity) {
        boolean z10;
        SpannableString spannableString;
        if (w0Var == null) {
            a("Consent flow state is null");
            return;
        }
        this.f6033a.Q();
        if (com.applovin.impl.sdk.p.a()) {
            this.f6033a.Q().a("ConsentFlowStateMachine", "Transitioning to state: " + w0Var);
        }
        long jElapsedRealtime = this.f6038f != null ? SystemClock.elapsedRealtime() - this.f6042k : 0L;
        this.f6042k = SystemClock.elapsedRealtime();
        this.f6035c.a(w0Var, jElapsedRealtime);
        if (w0Var.d() == w0.b.ALERT) {
            if (com.applovin.impl.d.d(activity)) {
                a(w0Var);
                return;
            }
            this.f6033a.G();
            x0 x0Var = (x0) w0Var;
            this.f6040h = x0Var;
            AlertDialog.Builder builder = new AlertDialog.Builder(activity);
            builder.setCancelable(false);
            Uri uriH = this.f6033a.y().h();
            final boolean z11 = uriH != null;
            for (y0 y0Var : x0Var.f()) {
                b bVar = new b(z11, y0Var, w0Var, activity);
                if (y0Var.c() == y0.a.POSITIVE) {
                    builder.setPositiveButton(y0Var.d(), bVar);
                } else if (y0Var.c() == y0.a.NEGATIVE) {
                    builder.setNegativeButton(y0Var.d(), bVar);
                } else {
                    builder.setNeutralButton(y0Var.d(), bVar);
                }
            }
            String strH = x0Var.h();
            if (StringUtils.isValidString(strH)) {
                spannableString = new SpannableString(strH);
                String strA = com.applovin.impl.sdk.l.a(R.string.applovin_terms_of_service_text);
                String strA2 = com.applovin.impl.sdk.l.a(R.string.applovin_privacy_policy_text);
                if (StringUtils.containsAtLeastOneSubstring(strH, Arrays.asList(strA, strA2))) {
                    if (z11) {
                        StringUtils.addLinks(spannableString, Pattern.compile(strA), new c(uriH, activity), true);
                    }
                    StringUtils.addLinks(spannableString, Pattern.compile(strA2), new d(this.f6033a.y().f(), activity), true);
                }
            } else {
                spannableString = null;
            }
            final AlertDialog alertDialogCreate = builder.setTitle(spannableString).setMessage(x0Var.g()).create();
            alertDialogCreate.setOnShowListener(new DialogInterface.OnShowListener() { // from class: com.applovin.impl.s8
                @Override // android.content.DialogInterface.OnShowListener
                public final void onShow(DialogInterface dialogInterface) {
                    this.f8104a.a(alertDialogCreate, activity, z11, dialogInterface);
                }
            });
            this.f6041i = alertDialogCreate;
            alertDialogCreate.show();
            this.f6044m.d();
            return;
        }
        if (w0Var.d() == w0.b.POST_ALERT) {
            if (!this.f6033a.y().k() || !this.f6033a.y().m()) {
                a(w0Var, activity, Boolean.FALSE);
                return;
            }
            if (com.applovin.impl.d.d(activity)) {
                a(w0Var);
                return;
            }
            this.f6033a.x0().a(f2.f6608r);
            long jElapsedRealtime2 = SystemClock.elapsedRealtime();
            this.f6033a.t();
            new e(jElapsedRealtime2, w0Var, activity);
            return;
        }
        if (w0Var.d() == w0.b.EVENT) {
            z0 z0Var = (z0) w0Var;
            z0Var.g();
            Map mapF = z0Var.f();
            if (mapF == null) {
                mapF = new HashMap(1);
            }
            mapF.put("flow_type", "unified");
            this.f6033a.G();
            b(z0Var, activity);
            return;
        }
        if (w0Var.d() == w0.b.CMP_LOAD) {
            if (com.applovin.impl.d.d(activity)) {
                a(w0Var);
                return;
            }
            if (this.f6033a.y().m()) {
                this.f6033a.t();
                a(w0Var, activity, Boolean.FALSE);
                return;
            } else {
                this.f6033a.x0().a(f2.f6608r);
                long jElapsedRealtime3 = SystemClock.elapsedRealtime();
                this.f6033a.t();
                new f(jElapsedRealtime3, w0Var, activity);
                return;
            }
        }
        if (w0Var.d() == w0.b.CMP_SHOW) {
            if (com.applovin.impl.d.d(activity)) {
                a(w0Var);
                return;
            }
            if (!this.f6033a.y().m()) {
                this.f6033a.G();
            }
            this.f6033a.x0().a(f2.u);
            long jElapsedRealtime4 = SystemClock.elapsedRealtime();
            this.f6033a.t();
            new g(jElapsedRealtime4, w0Var, activity);
            return;
        }
        if (w0Var.d() != w0.b.DECISION) {
            if (w0Var.d() == w0.b.REINIT) {
                b();
                return;
            }
            a("Invalid consent flow destination state: " + w0Var);
            return;
        }
        w0.a aVarA = w0Var.a();
        if (aVarA == w0.a.IS_AL_GDPR) {
            boolean zK = this.f6033a.y().k();
            this.f6035c.a(w0Var, zK, jElapsedRealtime);
            a(w0Var, activity, Boolean.valueOf(zK));
        } else if (aVarA == w0.a.IS_ELIGIBLE_FOR_TERMS_AND_PRIVACY_POLICY_ALERT) {
            z10 = !this.f6033a.B0() || ((Boolean) this.f6033a.a(b5.f6265t, Boolean.FALSE)).booleanValue();
            this.f6035c.a(w0Var, z10, jElapsedRealtime);
            a(w0Var, activity, Boolean.valueOf(z10));
        } else if (aVarA == w0.a.HAS_TERMS_OF_SERVICE_URI) {
            z10 = this.f6033a.y().h() != null;
            this.f6035c.a(w0Var, z10, jElapsedRealtime);
            a(w0Var, activity, Boolean.valueOf(z10));
        } else {
            a("Invalid consent flow decision type: " + aVarA);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(w0 w0Var, Activity activity, Boolean bool) {
        a(w0Var, a(w0Var.a(bool)), activity);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(w0 w0Var, w0 w0Var2, Activity activity) {
        this.f6038f = w0Var;
        c(w0Var2, activity);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(AppLovinCmpError appLovinCmpError, long j) {
        HashMap<String, String> mapHashMap = CollectionUtils.hashMap("duration_ms", String.valueOf(j));
        if (appLovinCmpError == null) {
            this.f6033a.x0().d(f2.f6610s, mapHashMap);
        } else {
            mapHashMap.putAll(a(appLovinCmpError));
            this.f6033a.x0().d(f2.f6612t, mapHashMap);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(String str) {
        m1.a(str, new Object[0]);
        this.f6033a.E().a(f2.X0, str, CollectionUtils.hashMap("details", "Last started states: " + this.f6037e + "\nLast successful state: " + this.f6038f));
        this.f6035c.b(str);
        v0.b bVar = this.f6044m;
        if (bVar != null) {
            bVar.a(new t0(t0.f8590e, str));
        }
        b();
    }

    private void b() {
        HashMap<String, String> mapHashMap = CollectionUtils.hashMap("duration_ms", String.valueOf(SystemClock.elapsedRealtime() - this.j));
        CollectionUtils.putStringIfValid("details", this.f6035c.toString(), mapHashMap);
        this.f6033a.x0().d(f2.f6619x, mapHashMap);
        this.f6036d = null;
        this.f6038f = null;
        this.j = 0L;
        this.f6042k = 0L;
        this.f6043l = 0L;
        this.f6035c.a();
        this.f6033a.e().b(this.f6045n);
        v0.c cVar = this.f6039g;
        if (cVar != null) {
            cVar.a(this.f6044m);
            this.f6039g = null;
        }
        this.f6044m = new v0.b();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(w0 w0Var, Activity activity) {
        a(w0Var, activity, (Boolean) null);
    }

    private void c(final w0 w0Var, final Activity activity) {
        AppLovinSdkUtils.runOnUiThread(new Runnable() { // from class: com.applovin.impl.t8
            @Override // java.lang.Runnable
            public final void run() {
                this.f8665a.a(w0Var, activity);
            }
        });
    }

    public void a(int i10, Activity activity, v0.c cVar) {
        if (this.f6036d != null) {
            this.f6033a.Q();
            if (com.applovin.impl.sdk.p.a()) {
                this.f6033a.Q().a("ConsentFlowStateMachine", "Unable to start states: " + this.f6036d);
            }
            this.f6033a.Q();
            if (com.applovin.impl.sdk.p.a()) {
                this.f6033a.Q().a("ConsentFlowStateMachine", "Consent flow already in progress for states: " + this.f6036d);
            }
            cVar.a(new v0.b(new t0(t0.f8589d, "Consent flow is already in progress.")));
            return;
        }
        List listA = b1.a(this.f6033a);
        this.f6036d = listA;
        this.f6037e = String.valueOf(listA);
        this.f6039g = cVar;
        w0 w0VarA = a(i10);
        this.f6033a.Q();
        if (com.applovin.impl.sdk.p.a()) {
            this.f6033a.Q().a("ConsentFlowStateMachine", "Starting consent flow with states: " + this.f6036d + "\nInitial state: " + w0VarA);
        }
        com.applovin.impl.sdk.l.a(activity).a(this.f6045n);
        this.f6033a.x0().a(f2.f6603o);
        this.j = SystemClock.elapsedRealtime();
        a((w0) null, w0VarA, activity);
    }

    public void a(Activity activity, v0.c cVar) {
        a(w0.a.IS_AL_GDPR.b(), activity, cVar);
    }

    public boolean a() {
        return this.f6036d != null;
    }
}
