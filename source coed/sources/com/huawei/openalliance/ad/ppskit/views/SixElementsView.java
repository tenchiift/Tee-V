package com.huawei.openalliance.ad.ppskit.views;

import android.content.Context;
import android.content.res.TypedArray;
import android.text.SpannableString;
import android.text.TextPaint;
import android.text.TextUtils;
import android.text.method.LinkMovementMethod;
import android.text.style.AbsoluteSizeSpan;
import android.text.style.ClickableSpan;
import android.util.AttributeSet;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.huawei.openalliance.ad.ppskit.activity.LandingDetailsActivity;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import java.util.ArrayList;
import java.util.Locale;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class SixElementsView extends LinearLayout implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f19485a = "SixElementsView";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f19486b = 200;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int f19487c = 16;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final double f19488d = 0.35d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final double f19489e = 0.18d;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final String f19490f = "bo-cn";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final String f19491g = "｜";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final int f19492h = 0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final int f19493i = 1;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private static final int f19494k = 0;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private static final int f19495l = 1;
    private ContentRecord A;
    private AppInfo B;
    private int j;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private int f19496m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private float f19497n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private Context f19498o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private View f19499p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private TextView f19500q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private TextView f19501r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private TextView f19502s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private TextView f19503t;
    private TextView u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private TextView f19504v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private TextView f19505w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private TextView f19506x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private TextView f19507y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private TextView f19508z;

    /* JADX INFO: renamed from: com.huawei.openalliance.ad.ppskit.views.SixElementsView$4, reason: invalid class name */
    public static /* synthetic */ class AnonymousClass4 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f19514a;

        static {
            int[] iArr = new int[a.values().length];
            f19514a = iArr;
            try {
                iArr[a.DESC.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f19514a[a.PERMISSION.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f19514a[a.PRIVACY.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
        }
    }

    public enum a {
        DESC,
        PRIVACY,
        PERMISSION
    }

    public SixElementsView(Context context) {
        super(context);
        this.j = 0;
        this.f19496m = 0;
        this.f19497n = 0.0f;
        b(context, null);
    }

    public SixElementsView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.j = 0;
        this.f19496m = 0;
        this.f19497n = 0.0f;
        b(context, attributeSet);
    }

    public SixElementsView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.j = 0;
        this.f19496m = 0;
        this.f19497n = 0.0f;
        b(context, attributeSet);
    }

    private void a(SpannableString spannableString, String str) {
        ArrayList arrayList = new ArrayList();
        for (int i10 = 0; i10 < str.length(); i10++) {
            if (str.charAt(i10) == 65372) {
                arrayList.add(Integer.valueOf(i10));
            }
        }
        for (int i11 = 0; i11 < arrayList.size(); i11++) {
            spannableString.setSpan(new AbsoluteSizeSpan(this.f19498o.getResources().getDimensionPixelSize(R.dimen.hiad_text_10_sp)) { // from class: com.huawei.openalliance.ad.ppskit.views.SixElementsView.2
                @Override // android.text.style.AbsoluteSizeSpan, android.text.style.CharacterStyle
                public void updateDrawState(TextPaint textPaint) {
                    super.updateDrawState(textPaint);
                    textPaint.setColor(SixElementsView.this.f19498o.getResources().getColor(R.color.hiad_20_percent_black));
                    textPaint.setUnderlineText(false);
                }
            }, ((Integer) arrayList.get(i11)).intValue(), ((Integer) arrayList.get(i11)).intValue() + 1, 33);
        }
    }

    private void a(SpannableString spannableString, String str, String str2, final a aVar) {
        ClickableSpan clickableSpan = new ClickableSpan() { // from class: com.huawei.openalliance.ad.ppskit.views.SixElementsView.3
            @Override // android.text.style.ClickableSpan
            public void onClick(View view) {
                int i10 = AnonymousClass4.f19514a[aVar.ordinal()];
                if (i10 == 1) {
                    SixElementsView.this.g();
                } else if (i10 == 2) {
                    SixElementsView.this.f();
                } else {
                    if (i10 != 3) {
                        return;
                    }
                    SixElementsView.this.e();
                }
            }

            @Override // android.text.style.ClickableSpan, android.text.style.CharacterStyle
            public void updateDrawState(TextPaint textPaint) {
                super.updateDrawState(textPaint);
                textPaint.setColor(SixElementsView.this.f19498o.getResources().getColor(R.color.hiad_40_percent_black));
                textPaint.setUnderlineText(false);
            }
        };
        int iIndexOf = str.indexOf(str2);
        spannableString.setSpan(clickableSpan, iIndexOf, str2.length() + iIndexOf, 33);
    }

    private void a(TextView textView, int i10) {
        if (textView == null) {
            return;
        }
        textView.setTextSize(0, this.f19498o.getResources().getDimensionPixelSize(i10));
    }

    private void b() {
        if (Float.compare(this.f19497n, 0.0f) != 0) {
            this.f19500q.setTextSize(0, this.f19497n);
        }
        if (1 != this.j) {
            lw.b(f19485a, "supportElderly is not 0, do not adaptation.");
            return;
        }
        if (h()) {
            a(this.f19508z, R.dimen.hiad_10_dp);
            return;
        }
        a(this.f19501r, R.dimen.hiad_10_dp);
        a(this.f19502s, R.dimen.hiad_10_dp);
        a(this.f19503t, R.dimen.hiad_10_dp);
        a(this.u, R.dimen.hiad_10_dp);
        a(this.f19504v, R.dimen.hiad_10_dp);
        a(this.f19505w, R.dimen.hiad_10_dp);
        a(this.f19506x, R.dimen.hiad_10_dp);
        a(this.f19507y, R.dimen.hiad_10_dp);
    }

    private void b(Context context, AttributeSet attributeSet) {
        a(context, attributeSet);
        this.f19498o = context;
        if (h()) {
            View viewInflate = View.inflate(context, R.layout.six_elements_elderly_layout, this);
            this.f19499p = viewInflate;
            this.f19508z = (TextView) viewInflate.findViewById(R.id.six_elements_splicing);
        } else {
            this.f19499p = View.inflate(context, this.f19496m == 1 ? R.layout.six_elements_center_layout : R.layout.six_elements_layout, this);
            this.f19502s = (TextView) this.f19499p.findViewById(R.id.six_elements_version);
            TextView textView = (TextView) this.f19499p.findViewById(R.id.six_elements_desc);
            this.f19503t = textView;
            textView.setOnClickListener(this);
            TextView textView2 = (TextView) this.f19499p.findViewById(R.id.six_elements_privacy_policy);
            this.u = textView2;
            textView2.setOnClickListener(this);
            TextView textView3 = (TextView) this.f19499p.findViewById(R.id.six_elements_permission);
            this.f19504v = textView3;
            textView3.setOnClickListener(this);
            this.f19505w = (TextView) this.f19499p.findViewById(R.id.version_line);
            this.f19506x = (TextView) this.f19499p.findViewById(R.id.privacy_line);
            this.f19507y = (TextView) this.f19499p.findViewById(R.id.permission_line);
            setTextMaxWidth(this.f19499p);
        }
        this.f19500q = (TextView) this.f19499p.findViewById(R.id.six_elements_name);
        this.f19501r = (TextView) this.f19499p.findViewById(R.id.six_elements_develop_name);
        b();
    }

    private void c() {
        boolean z10 = true;
        if (TextUtils.isEmpty(this.B.getVersionName())) {
            this.f19502s.setVisibility(8);
        } else {
            this.f19502s.setVisibility(0);
            this.f19502s.setText(this.f19498o.getResources().getString(R.string.hiad_app_detail_version, this.B.getVersionName()));
        }
        boolean z11 = this.f19502s.getVisibility() == 0;
        boolean zI = i();
        this.f19503t.setVisibility(zI ? 0 : 8);
        this.f19505w.setVisibility(zI & z11 ? 0 : 8);
        boolean z12 = zI || z11;
        boolean zK = k();
        this.u.setVisibility(zK ? 0 : 8);
        this.f19506x.setVisibility(zK & z12 ? 0 : 8);
        if (!zK && !z12) {
            z10 = false;
        }
        boolean zJ = j();
        this.f19504v.setVisibility(zJ ? 0 : 8);
        this.f19507y.setVisibility((zJ && z10) ? 0 : 8);
    }

    private void d() {
        String string = this.f19498o.getResources().getString(R.string.hiad_app_detail_version, this.B.getVersionName());
        String string2 = this.f19498o.getResources().getString(R.string.hiad_introductory);
        String string3 = this.f19498o.getResources().getString(R.string.hiad_privacy_policy);
        String string4 = this.f19498o.getResources().getString(R.string.hiad_app_permission);
        StringBuilder sb2 = new StringBuilder();
        if (!TextUtils.isEmpty(this.B.getVersionName())) {
            sb2.append(string);
        }
        boolean zI = i();
        if (zI) {
            sb2.append(f19491g);
            sb2.append(string2);
        }
        boolean zK = k();
        if (zK) {
            sb2.append(f19491g);
            sb2.append(string3);
        }
        boolean zJ = j();
        if (zJ) {
            sb2.append(f19491g);
            sb2.append(string4);
        }
        SpannableString spannableString = new SpannableString(sb2.toString());
        if (zI) {
            a(spannableString, sb2.toString(), string2, a.DESC);
        }
        if (zK) {
            a(spannableString, sb2.toString(), string3, a.PRIVACY);
        }
        if (zJ) {
            a(spannableString, sb2.toString(), string4, a.PERMISSION);
        }
        a(spannableString, sb2.toString());
        this.f19508z.setText(spannableString);
        this.f19508z.setMovementMethod(LinkMovementMethod.getInstance());
        this.f19508z.setHighlightColor(this.f19498o.getResources().getColor(R.color.hiad_transparent));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void e() {
        if (TextUtils.isEmpty(this.B.M())) {
            lw.c(f19485a, "privacyUrl is empty.");
        } else {
            ay.a(this.f19498o, this.B.M());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void f() {
        if (TextUtils.isEmpty(this.B.N())) {
            com.huawei.openalliance.ad.ppskit.download.app.k.a(this.f19498o, this.B);
        } else {
            ay.a(this.f19498o, this.B.N());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void g() {
        ContentRecord contentRecord = this.A;
        if (contentRecord == null || contentRecord.P() == null || TextUtils.isEmpty(this.A.P().O())) {
            lw.b(f19485a, "start landing detail activity landingPageData detail url is empty.");
        } else {
            LandingDetailsActivity.a(this.f19498o, this.A);
        }
    }

    private boolean h() {
        return this.j == 0 && ay.h(this.f19498o);
    }

    private boolean i() {
        AppInfo appInfo = this.B;
        return (appInfo == null || TextUtils.isEmpty(appInfo.O())) ? false : true;
    }

    private boolean j() {
        AppInfo appInfo = this.B;
        if (appInfo != null) {
            return !TextUtils.isEmpty(appInfo.N()) || this.B.u();
        }
        return false;
    }

    private boolean k() {
        AppInfo appInfo;
        ContentRecord contentRecord = this.A;
        return (contentRecord == null || !contentRecord.ah() || (appInfo = this.B) == null || TextUtils.isEmpty(appInfo.getPackageName()) || TextUtils.isEmpty(this.B.M())) ? false : true;
    }

    private void setTextMaxWidth(final View view) {
        if (view == null) {
            lw.b(f19485a, "rootView is null..");
        } else {
            view.postDelayed(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.SixElementsView.1
                @Override // java.lang.Runnable
                public void run() {
                    int width = view.getWidth();
                    if (width == 0) {
                        lw.b(SixElementsView.f19485a, "do not get screen width.");
                        return;
                    }
                    double d10 = width;
                    int i10 = (int) (SixElementsView.f19488d * d10);
                    lw.b(SixElementsView.f19485a, "larger detail width is %d", Integer.valueOf(i10));
                    int i11 = (int) (d10 * SixElementsView.f19489e);
                    lw.b(SixElementsView.f19485a, "small detail width is %d", Integer.valueOf(i11));
                    SixElementsView.this.f19502s.setMaxWidth(i10);
                    SixElementsView.this.f19503t.setMaxWidth(i11);
                    SixElementsView.this.u.setMaxWidth(i11);
                    SixElementsView.this.f19504v.setMaxWidth(i11);
                    String lowerCase = dh.c(SixElementsView.this.f19498o).toLowerCase(Locale.getDefault());
                    lw.a(SixElementsView.f19485a, " languageCode=%s", lowerCase);
                    if (SixElementsView.f19490f.equals(lowerCase)) {
                        SixElementsView.this.f19502s.setIncludeFontPadding(true);
                        SixElementsView.this.f19503t.setIncludeFontPadding(true);
                        SixElementsView.this.u.setIncludeFontPadding(true);
                        SixElementsView.this.f19504v.setIncludeFontPadding(true);
                    }
                }
            }, 200L);
        }
    }

    public void a() {
        if (h()) {
            return;
        }
        setTextMaxWidth(this.f19499p);
    }

    public void a(Context context, AttributeSet attributeSet) {
        String str;
        if (attributeSet == null) {
            str = "attrs is null..";
        } else {
            TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, ga.d.f23389g);
            if (typedArrayObtainStyledAttributes != null) {
                try {
                    this.j = typedArrayObtainStyledAttributes.getInt(1, 0);
                    this.f19496m = typedArrayObtainStyledAttributes.getInt(0, 0);
                    this.f19497n = typedArrayObtainStyledAttributes.getDimension(2, this.j == 1 ? ay.a(context, 16.0f) : ay.d(context, 16.0f));
                    return;
                } finally {
                    typedArrayObtainStyledAttributes.recycle();
                }
            }
            str = "typedArray null..";
        }
        lw.a(f19485a, str);
    }

    public void a(ContentRecord contentRecord) {
        String str;
        if (contentRecord == null) {
            str = "landingPageData is null.";
        } else {
            this.A = contentRecord;
            AppInfo appInfoP = contentRecord.P();
            this.B = appInfoP;
            if (appInfoP != null) {
                this.f19500q.setText(!TextUtils.isEmpty(appInfoP.getAppName()) ? this.B.getAppName() : this.B.getAppDesc());
                this.f19501r.setText(this.B.getDeveloperName());
                if (h()) {
                    d();
                    return;
                } else {
                    c();
                    return;
                }
            }
            str = "appInfo is null.";
        }
        lw.c(f19485a, str);
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        int id2 = view.getId();
        if (id2 == R.id.six_elements_privacy_policy) {
            e();
        } else if (id2 == R.id.six_elements_permission) {
            f();
        } else if (id2 == R.id.six_elements_desc) {
            g();
        }
    }

    public void setTitleTextVisibility(int i10) {
        this.f19500q.setVisibility(i10);
    }
}
