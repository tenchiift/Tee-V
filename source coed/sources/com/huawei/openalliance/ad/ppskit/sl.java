package com.huawei.openalliance.ad.ppskit;

import android.annotation.SuppressLint;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.net.Uri;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.TextView;
import com.huawei.openalliance.ad.ppskit.activity.LandingDetailsActivity;
import com.huawei.openalliance.ad.ppskit.beans.metadata.MetaData;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.utils.cs;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import com.huawei.openalliance.ad.ppskit.utils.dt;
import com.unity3d.ads.adplayer.AndroidWebViewClient;
import com.unity3d.services.core.network.model.HttpRequest;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class sl extends nx<yq> implements sv<yq> {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f17566b = "sl";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Context f17567c;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private com.huawei.openalliance.ad.ppskit.inter.listeners.e f17569e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private ao f17570f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private aw f17571g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private String f17572h;
    private long j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private Long f17574k;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private boolean f17568d = false;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private Boolean f17573i = Boolean.FALSE;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private boolean f17575l = false;

    public static class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private WebView f17584a;

        public a(WebView webView) {
            this.f17584a = webView;
        }

        @Override // java.lang.Runnable
        public void run() {
            WebView webView = this.f17584a;
            if (webView != null) {
                webView.clearHistory();
            }
        }
    }

    public sl(Context context, ContentRecord contentRecord, yq yqVar) {
        this.f17567c = context;
        a((nz) yqVar);
        a(contentRecord);
        this.f17570f = new ao(context);
        this.f17571g = new aw(context);
    }

    public sl(Context context, yq yqVar) {
        this.f17567c = context;
        a((nz) yqVar);
        this.f17570f = new ao(context);
        this.f17571g = new aw(context);
    }

    private Intent a(Uri uri) {
        String str;
        String str2;
        try {
            String scheme = uri.getScheme();
            if (!scheme.equals("http") && !scheme.equals(HttpRequest.DEFAULT_SCHEME)) {
                if (!scheme.equals("intent")) {
                    return new Intent("android.intent.action.VIEW", uri);
                }
                Intent uri2 = Intent.parseUri(uri.toString(), 1);
                if (uri2.getData() != null) {
                    uri2 = uri2.setDataAndTypeAndNormalize(uri2.getData(), uri2.getType());
                }
                uri2.setComponent(null);
                uri2.setSelector(null);
                uri2.addCategory("android.intent.category.BROWSABLE");
                return uri2;
            }
            return null;
        } catch (RuntimeException unused) {
            str = f17566b;
            str2 = "getIntent RuntimeException";
            lw.c(str, str2);
            return null;
        } catch (Exception unused2) {
            str = f17566b;
            str2 = "getIntent Exception";
            lw.c(str, str2);
            return null;
        }
    }

    private com.huawei.openalliance.ad.ppskit.utils.n.a a(Intent intent) {
        Set<com.huawei.openalliance.ad.ppskit.utils.n.a> setA = com.huawei.openalliance.ad.ppskit.utils.n.a(this.f17567c, intent);
        if (setA != null && !setA.isEmpty() && (setA.size() <= 1 || !s.b(this.f17567c))) {
            Iterator<com.huawei.openalliance.ad.ppskit.utils.n.a> it = setA.iterator();
            if (it.hasNext()) {
                return it.next();
            }
        }
        return null;
    }

    private void a(WebView webView, final com.huawei.openalliance.ad.ppskit.utils.n.a aVar, final Intent intent) {
        View viewInflate = LayoutInflater.from(this.f17567c).inflate(R.layout.hiad_adscore_open_app_dialog, (ViewGroup) null);
        CheckBox checkBox = (CheckBox) viewInflate.findViewById(R.id.hiad_open_app_nomore_remind);
        TextView textView = (TextView) viewInflate.findViewById(R.id.hiad_open_app_tips);
        String strB = aVar.b();
        if (TextUtils.isEmpty(strB) || !s.b(this.f17567c)) {
            strB = this.f17567c.getString(R.string.hiad_default_app_name);
            checkBox.setVisibility(8);
        }
        textView.setText(this.f17567c.getString(R.string.hiad_landing_page_open_app, strB));
        checkBox.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.huawei.openalliance.ad.ppskit.sl.2
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z10) {
                sl.this.f17568d = z10;
            }
        });
        AlertDialog.Builder builder = new AlertDialog.Builder(this.f17567c);
        builder.setView(viewInflate);
        builder.setPositiveButton(R.string.hiad_dialog_allow, new DialogInterface.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.sl.3
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i10) {
                sl.this.e();
                dh.a(sl.this.f17567c, intent);
                if (sl.this.f17568d) {
                    com.huawei.openalliance.ad.ppskit.handlers.af.a(sl.this.f17567c).c(sl.this.f17572h, aVar.a(), true);
                }
            }
        });
        builder.setNeutralButton(R.string.hiad_dialog_reject, new DialogInterface.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.sl.4
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i10) {
                sl.this.h();
                if (sl.this.f17568d) {
                    com.huawei.openalliance.ad.ppskit.handlers.af.a(sl.this.f17567c).c(sl.this.f17572h, aVar.a(), false);
                }
            }
        });
        AlertDialog alertDialogCreate = builder.create();
        if (!(webView.getContext() instanceof Activity)) {
            alertDialogCreate.getWindow().setType(2003);
        }
        alertDialogCreate.show();
    }

    private void a(final Object obj) {
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.sl.1
            @Override // java.lang.Runnable
            public void run() {
                cs.a(obj, sl.this.f17192a.S());
            }
        });
    }

    private boolean a(Intent intent, Set<String> set, String str) {
        boolean z10;
        Iterator<String> it = set.iterator();
        while (true) {
            z10 = false;
            if (!it.hasNext()) {
                break;
            }
            String[] strArrSplit = it.next().split(":");
            if (strArrSplit.length >= 2 && (strArrSplit[0].equalsIgnoreCase(str) || strArrSplit[0].equalsIgnoreCase("*"))) {
                z10 = true;
                intent.setPackage(strArrSplit[1]);
                if (com.huawei.openalliance.ad.ppskit.constant.aw.f14273ec.equalsIgnoreCase(str)) {
                    this.f17573i = Boolean.TRUE;
                }
                if (a(intent) != null) {
                    break;
                }
            }
        }
        return z10;
    }

    private boolean a(String str, Context context) {
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        if (!com.huawei.openalliance.ad.ppskit.handlers.af.a(context).C(de.j(str))) {
            return false;
        }
        lw.b(f17566b, "url is blocked");
        c();
        return true;
    }

    private Intent b(Intent intent) {
        Intent intent2 = new Intent(intent);
        String scheme = intent2.getScheme();
        Set<String> setJ = j();
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(setJ) || !a(intent2, setJ, scheme)) {
            Set<String> setH = com.huawei.openalliance.ad.ppskit.handlers.af.a(this.f17567c).H(this.f17572h);
            if (com.huawei.openalliance.ad.ppskit.utils.br.a(setH)) {
                return null;
            }
            if (!a(intent2, setH, scheme)) {
                if (this.f17573i.booleanValue() || !com.huawei.openalliance.ad.ppskit.constant.aw.f14273ec.equalsIgnoreCase(scheme) || !com.huawei.openalliance.ad.ppskit.utils.n.a(this.f17567c, "com.huawei.appmarket")) {
                    return null;
                }
                intent2.setPackage("com.huawei.appmarket");
                return intent2;
            }
        }
        return intent2;
    }

    private Set<String> j() {
        MetaData metaDataD;
        ContentRecord contentRecord = this.f17192a;
        if (contentRecord != null && (metaDataD = contentRecord.d()) != null) {
            List<String> listD = metaDataD.D();
            if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listD)) {
                return new HashSet(listD);
            }
        }
        return new HashSet();
    }

    public String a(String str) {
        return str;
    }

    @Override // com.huawei.openalliance.ad.ppskit.sv
    public void a() {
        com.huawei.openalliance.ad.ppskit.inter.listeners.e eVar = this.f17569e;
        if (eVar != null) {
            eVar.a();
        } else {
            th.h(this.f17567c, this.f17192a);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.sv
    public void a(int i10) {
        long jCurrentTimeMillis;
        if (this.f17574k != null) {
            jCurrentTimeMillis = System.currentTimeMillis() - this.f17574k.longValue();
            this.f17574k = null;
        } else if (this.j > 0) {
            jCurrentTimeMillis = System.currentTimeMillis() - this.j;
            this.j = 0L;
        } else {
            jCurrentTimeMillis = 0;
        }
        long j = (this.f17192a.a() != 7 || this.f17575l) ? jCurrentTimeMillis : 0L;
        if (lw.a()) {
            lw.a(f17566b, "onWebClose, webCloseTime, duration: %s", Long.valueOf(j));
        }
        com.huawei.openalliance.ad.ppskit.inter.listeners.e eVar = this.f17569e;
        if (eVar == null) {
            th.a(this.f17567c, this.f17192a, i10, j);
        } else {
            eVar.a(i10);
            this.f17569e.a(i10, j);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.sv
    public void a(int i10, int i11) {
        this.f17571g.a(i10, i11, this.f17192a);
    }

    @Override // com.huawei.openalliance.ad.ppskit.sv
    public void a(WebView webView) {
        String str;
        String simpleName;
        String str2;
        if (webView == null) {
            return;
        }
        dt.a(webView);
        WebSettings settings = webView.getSettings();
        a(settings);
        try {
            String userAgentString = settings.getUserAgentString();
            if (userAgentString != null && userAgentString.indexOf(com.huawei.openalliance.ad.ppskit.constant.aw.cQ) < 0) {
                userAgentString = userAgentString.concat(" HuaweiPPS/3.4.66.300");
                settings.setUserAgentString(userAgentString);
            }
            lw.a(f17566b, "UserAgent:%s", userAgentString);
        } catch (RuntimeException e10) {
            str = f17566b;
            simpleName = e10.getClass().getSimpleName();
            str2 = "add useragent RuntimeException:";
            lw.d(str, str2.concat(simpleName));
        } catch (Exception e11) {
            str = f17566b;
            simpleName = e11.getClass().getSimpleName();
            str2 = "add useragent Exception:";
            lw.d(str, str2.concat(simpleName));
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.sv
    public final void a(ContentRecord contentRecord) {
        if (contentRecord != null) {
            this.f17192a = contentRecord;
            this.f17572h = contentRecord.ac();
            ao aoVar = this.f17570f;
            if (aoVar != null) {
                aoVar.b(contentRecord.aj());
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.sv
    public void a(com.huawei.openalliance.ad.ppskit.inter.listeners.e eVar) {
        this.f17569e = eVar;
    }

    @Override // com.huawei.openalliance.ad.ppskit.sv
    @SuppressLint({"JavascriptInterface"})
    public void a(Object obj, String str, WebView webView) {
        if (webView != null) {
            lw.a(f17566b, "inject js");
            webView.addJavascriptInterface(obj, str);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.sv
    public void a(String str, WebView webView) {
        if (!de.a(str)) {
            if (!str.startsWith(com.huawei.openalliance.ad.ppskit.constant.et.f14872b) && !str.startsWith(com.huawei.openalliance.ad.ppskit.constant.et.f14871a)) {
                str = com.huawei.openalliance.ad.ppskit.constant.et.f14872b.concat(str);
            }
            str = a(str);
        }
        if (webView != null) {
            if (a(str, webView.getContext())) {
                str = AndroidWebViewClient.BLANK_PAGE;
            }
            webView.loadUrl(str);
            dn.a(new a(webView), 1000L);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.sv
    public void a(String str, String str2, String str3) {
        this.f17570f.a(str, str2, str3, this.f17192a);
    }

    @Override // com.huawei.openalliance.ad.ppskit.sv
    public boolean a(WebView webView, Uri uri) {
        Intent intentA = a(uri);
        if (intentA == null) {
            if (!com.huawei.openalliance.ad.ppskit.handlers.af.a(this.f17567c).C(de.j(uri.toString()))) {
                return false;
            }
            c();
            return true;
        }
        if (com.huawei.openalliance.ad.ppskit.utils.f.a(this.f17192a)) {
            return true;
        }
        try {
            Intent intentB = b(intentA);
            if (intentB != null) {
                d();
                intentA = intentB;
            }
            com.huawei.openalliance.ad.ppskit.utils.n.a aVarA = a(intentA);
            if (aVarA == null) {
                lw.b(f17566b, "shouldOverrideUrlLoading, queryIntentActivities failed");
                return true;
            }
            String strA = aVarA.a();
            if (s.b(this.f17567c) && !com.huawei.openalliance.ad.ppskit.handlers.af.a(this.f17567c).B(strA)) {
                lw.b(f17566b, "shouldOverrideUrlLoading, whilelist check failed");
                return true;
            }
            Boolean boolE = com.huawei.openalliance.ad.ppskit.handlers.af.a(this.f17567c).e(this.f17572h, strA);
            intentA.setClipData(com.huawei.openalliance.ad.ppskit.constant.aw.ko);
            if (boolE != null) {
                if (boolE.booleanValue()) {
                    this.f17567c.startActivity(intentA);
                }
                return true;
            }
            if (com.huawei.openalliance.ad.ppskit.handlers.af.a(this.f17567c).F(this.f17572h)) {
                a(webView, aVarA, intentA);
            } else {
                this.f17567c.startActivity(intentA);
            }
            return true;
        } catch (RuntimeException | Exception unused) {
            lw.c(f17566b, "shouldOverrideUrlLoading error");
            return false;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.sv
    public void b() {
        com.huawei.openalliance.ad.ppskit.inter.listeners.e eVar = this.f17569e;
        if (eVar != null) {
            eVar.b();
            return;
        }
        if (lw.a()) {
            lw.a(f17566b, "onWebloadFinish");
        }
        if (this.f17574k == null) {
            this.f17574k = Long.valueOf(System.currentTimeMillis());
        }
        Context context = this.f17567c;
        if (context instanceof LandingDetailsActivity) {
            return;
        }
        th.i(context, this.f17192a);
    }

    @Override // com.huawei.openalliance.ad.ppskit.sv
    public void b(long j) {
        if (lw.a()) {
            lw.a(f17566b, "setWebOpenTime, webOpenTime= %s", Long.valueOf(j));
        }
        this.j = j;
        this.f17574k = null;
    }

    @Override // com.huawei.openalliance.ad.ppskit.sv
    public void c() {
        this.f17570f.a(this.f17192a);
    }

    @Override // com.huawei.openalliance.ad.ppskit.sv
    public void c(long j) {
        this.f17574k = Long.valueOf(j);
        this.f17575l = true;
    }

    @Override // com.huawei.openalliance.ad.ppskit.sv
    public void d() {
        this.f17570f.b(this.f17192a);
    }

    @Override // com.huawei.openalliance.ad.ppskit.sv
    public void e() {
        this.f17571g.c(this.f17192a);
    }

    @Override // com.huawei.openalliance.ad.ppskit.sv
    public void h() {
        this.f17571g.d(this.f17192a);
    }

    /* JADX WARN: Code duplicated, block: B:15:0x002e  */
    /* JADX WARN: Code duplicated, block: B:18:0x0035  */
    @Override // com.huawei.openalliance.ad.ppskit.sv
    public long i() {
        long j;
        long jCurrentTimeMillis;
        long jLongValue;
        long j10;
        if (this.f17574k == null) {
            if (this.j > 0) {
                jCurrentTimeMillis = System.currentTimeMillis();
                jLongValue = this.j;
            } else {
                j = 0;
            }
            j10 = (this.f17192a.a() == 7 || this.f17575l) ? j : 0L;
            if (lw.a()) {
                lw.a(f17566b, "getWebHasShownTime, webShowTime, duration: %s", Long.valueOf(j10));
            }
            return j10;
        }
        jCurrentTimeMillis = System.currentTimeMillis();
        jLongValue = this.f17574k.longValue();
        j = jCurrentTimeMillis - jLongValue;
        if (this.f17192a.a() == 7) {
        }
        if (lw.a()) {
            lw.a(f17566b, "getWebHasShownTime, webShowTime, duration: %s", Long.valueOf(j10));
        }
        return j10;
    }
}
