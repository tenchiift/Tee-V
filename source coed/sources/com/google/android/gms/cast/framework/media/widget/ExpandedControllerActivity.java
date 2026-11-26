package com.google.android.gms.cast.framework.media.widget;

import ag.l;
import android.annotation.TargetApi;
import android.app.Activity;
import android.content.res.TypedArray;
import android.graphics.Bitmap;
import android.graphics.PorterDuff;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.RemoteException;
import android.renderscript.Allocation;
import android.renderscript.RenderScript;
import android.renderscript.ScriptIntrinsicBlur;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import android.view.MenuItem;
import android.view.View;
import android.widget.ImageView;
import android.widget.ProgressBar;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.annotation.RecentlyNonNull;
import androidx.appcompat.app.AppCompatActivity;
import androidx.appcompat.app.AppCompatDelegateImpl;
import androidx.appcompat.app.a;
import androidx.appcompat.app.c0;
import androidx.appcompat.widget.Toolbar;
import cd.h0;
import com.google.android.gms.cast.AdBreakClipInfo;
import com.google.android.gms.cast.CastDevice;
import com.google.android.gms.cast.MediaInfo;
import com.google.android.gms.cast.MediaMetadata;
import com.google.android.gms.cast.MediaStatus;
import com.google.android.gms.cast.framework.media.ImageHints;
import com.google.android.gms.internal.cast.a0;
import com.google.android.gms.internal.cast.c2;
import com.google.android.gms.internal.cast.c3;
import com.google.android.gms.internal.cast.j;
import com.google.android.gms.internal.cast.k;
import com.google.android.gms.internal.cast.n;
import com.google.android.gms.internal.cast.p;
import com.google.android.gms.internal.cast.r;
import com.google.android.gms.internal.cast.s;
import com.google.android.gms.internal.cast.t;
import com.google.android.gms.internal.cast.u;
import com.google.android.gms.internal.cast.v;
import com.google.android.gms.internal.cast.x;
import com.google.android.gms.internal.cast.y;
import com.google.android.gms.internal.cast.z;
import j7.c;
import j7.g;
import java.util.Timer;
import k7.d;
import l7.b;
import m7.e;
import m7.f;
import n7.h;
import n7.i;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public abstract class ExpandedControllerActivity extends AppCompatActivity {
    public static final /* synthetic */ int V = 0;
    public int A;
    public TextView B;
    public CastSeekBar C;
    public ImageView D;
    public ImageView E;
    public int[] F;
    public View H;
    public View I;
    public ImageView J;
    public TextView K;
    public TextView L;
    public TextView M;
    public TextView N;
    public b O;
    public m7.b P;
    public g Q;
    public boolean R;
    public boolean S;
    public Timer T;
    public String U;
    public int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f10615k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f10616l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f10617m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f10618n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f10619o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f10620p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f10621q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f10622r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f10623s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f10624t;
    public int u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f10625v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public int f10626w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f10627x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public int f10628y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public int f10629z;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final l f10613h = new l(this);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final h f10614i = new h(this);
    public final ImageView[] G = new ImageView[4];

    public final d k() {
        c cVarC = this.Q.c();
        if (cVarC == null || !cVarC.c()) {
            return null;
        }
        return cVarC.i();
    }

    public final void l(View view, int i10, int i11, m7.b bVar) {
        ImageView imageView = (ImageView) view.findViewById(i10);
        if (i11 == R.id.cast_button_type_empty) {
            imageView.setVisibility(4);
            return;
        }
        if (i11 == R.id.cast_button_type_play_pause_toggle) {
            imageView.setBackgroundResource(this.j);
            Drawable drawableA = i.a(this, this.f10627x, this.f10616l);
            Drawable drawableA2 = i.a(this, this.f10627x, this.f10615k);
            Drawable drawableA3 = i.a(this, this.f10627x, this.f10617m);
            imageView.setImageDrawable(drawableA2);
            bVar.getClass();
            t7.g.b("Must be called from the main thread.");
            c3.a(c2.PAUSE_CONTROLLER);
            imageView.setOnClickListener(new m7.d(bVar));
            bVar.s(imageView, new s(imageView, bVar.f28252a, drawableA2, drawableA, drawableA3));
            return;
        }
        if (i11 == R.id.cast_button_type_skip_previous) {
            imageView.setBackgroundResource(this.j);
            imageView.setImageDrawable(i.a(this, this.f10627x, this.f10618n));
            imageView.setContentDescription(getResources().getString(R.string.cast_skip_prev));
            bVar.getClass();
            t7.g.b("Must be called from the main thread.");
            imageView.setOnClickListener(new f(bVar));
            bVar.s(imageView, new v(imageView));
            return;
        }
        if (i11 == R.id.cast_button_type_skip_next) {
            imageView.setBackgroundResource(this.j);
            imageView.setImageDrawable(i.a(this, this.f10627x, this.f10619o));
            imageView.setContentDescription(getResources().getString(R.string.cast_skip_next));
            bVar.getClass();
            t7.g.b("Must be called from the main thread.");
            imageView.setOnClickListener(new e(bVar));
            bVar.s(imageView, new u(imageView));
            return;
        }
        if (i11 == R.id.cast_button_type_rewind_30_seconds) {
            imageView.setBackgroundResource(this.j);
            imageView.setImageDrawable(i.a(this, this.f10627x, this.f10620p));
            imageView.setContentDescription(getResources().getString(R.string.cast_rewind_30));
            bVar.getClass();
            t7.g.b("Must be called from the main thread.");
            imageView.setOnClickListener(new m7.h(bVar));
            bVar.s(imageView, new t(imageView, bVar.f28256e));
            return;
        }
        if (i11 == R.id.cast_button_type_forward_30_seconds) {
            imageView.setBackgroundResource(this.j);
            imageView.setImageDrawable(i.a(this, this.f10627x, this.f10621q));
            imageView.setContentDescription(getResources().getString(R.string.cast_forward_30));
            bVar.getClass();
            t7.g.b("Must be called from the main thread.");
            imageView.setOnClickListener(new m7.g(bVar));
            bVar.s(imageView, new com.google.android.gms.internal.cast.l(imageView, bVar.f28256e));
            return;
        }
        if (i11 == R.id.cast_button_type_mute_toggle) {
            imageView.setBackgroundResource(this.j);
            imageView.setImageDrawable(i.a(this, this.f10627x, this.f10622r));
            bVar.getClass();
            t7.g.b("Must be called from the main thread.");
            imageView.setOnClickListener(new m7.c(bVar));
            bVar.s(imageView, new r(imageView, bVar.f28252a));
            return;
        }
        if (i11 == R.id.cast_button_type_closed_caption) {
            imageView.setBackgroundResource(this.j);
            imageView.setImageDrawable(i.a(this, this.f10627x, this.f10623s));
            bVar.getClass();
            t7.g.b("Must be called from the main thread.");
            imageView.setOnClickListener(new m7.i(bVar));
            bVar.s(imageView, new k(imageView, bVar.f28252a));
        }
    }

    public final void m(d dVar) {
        MediaStatus mediaStatusG;
        if (this.R || (mediaStatusG = dVar.g()) == null || dVar.k()) {
            return;
        }
        this.M.setVisibility(8);
        this.N.setVisibility(8);
        AdBreakClipInfo adBreakClipInfoF = mediaStatusG.f();
        if (adBreakClipInfoF != null) {
            long j = adBreakClipInfoF.j;
            if (j != -1) {
                if (!this.S) {
                    n7.g gVar = new n7.g(this, dVar);
                    Timer timer = new Timer();
                    this.T = timer;
                    timer.scheduleAtFixedRate(gVar, 0L, 500L);
                    this.S = true;
                }
                float fC = j - dVar.c();
                if (fC > 0.0f) {
                    this.N.setVisibility(0);
                    this.N.setText(getResources().getString(R.string.cast_expanded_controller_skip_ad_text, Integer.valueOf((int) Math.ceil(fC / 1000.0f))));
                    this.M.setClickable(false);
                } else {
                    if (this.S) {
                        this.T.cancel();
                        this.S = false;
                    }
                    this.M.setVisibility(0);
                    this.M.setClickable(true);
                }
            }
        }
    }

    public final void n() {
        c cVarC = this.Q.c();
        if (cVarC != null) {
            t7.g.b("Must be called from the main thread.");
            CastDevice castDevice = cVarC.j;
            if (castDevice != null) {
                String str = castDevice.f10366d;
                if (!TextUtils.isEmpty(str)) {
                    this.B.setText(getResources().getString(R.string.cast_casting_to_device, str));
                    return;
                }
            }
        }
        this.B.setText("");
    }

    /* JADX WARN: Code duplicated, block: B:23:0x0040  */
    /* JADX WARN: Code duplicated, block: B:29:0x0051 A[PHI: r4
      0x0051: PHI (r4v5 java.lang.String) = (r4v3 java.lang.String), (r4v4 java.lang.String) binds: [B:28:0x004f, B:31:0x0059] A[DONT_GENERATE, DONT_INLINE]] */
    public final void o() {
        MediaInfo mediaInfoF;
        MediaMetadata mediaMetadata;
        a aVarJ;
        d dVarK = k();
        if (dVarK == null || !dVarK.j() || (mediaInfoF = dVarK.f()) == null || (mediaMetadata = mediaInfoF.f10400d) == null || (aVarJ = j()) == null) {
            return;
        }
        aVarJ.q(mediaMetadata.f("com.google.android.gms.cast.metadata.TITLE"));
        Bundle bundle = mediaMetadata.f10436b;
        String str = "com.google.android.gms.cast.metadata.SUBTITLE";
        if (!bundle.containsKey("com.google.android.gms.cast.metadata.SUBTITLE")) {
            int i10 = mediaMetadata.f10437c;
            if (i10 == 1) {
                str = "com.google.android.gms.cast.metadata.STUDIO";
            } else if (i10 == 2) {
                str = "com.google.android.gms.cast.metadata.SERIES_TITLE";
            } else if (i10 != 3) {
                if (i10 == 4) {
                    str = "com.google.android.gms.cast.metadata.ARTIST";
                }
            } else if (bundle.containsKey("com.google.android.gms.cast.metadata.ARTIST")) {
                str = "com.google.android.gms.cast.metadata.ARTIST";
            } else {
                String str2 = "com.google.android.gms.cast.metadata.ALBUM_ARTIST";
                if (bundle.containsKey("com.google.android.gms.cast.metadata.ALBUM_ARTIST")) {
                    str = str2;
                } else {
                    str2 = "com.google.android.gms.cast.metadata.COMPOSER";
                    if (bundle.containsKey("com.google.android.gms.cast.metadata.COMPOSER")) {
                        str = str2;
                    }
                }
            }
        }
        aVarJ.p(mediaMetadata.f(str));
    }

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        g gVarB = j7.b.c(this).b();
        this.Q = gVarB;
        if (gVarB.c() == null) {
            finish();
        }
        m7.b bVar = new m7.b(this);
        this.P = bVar;
        t7.g.b("Must be called from the main thread.");
        bVar.f28257f = this.f10614i;
        setContentView(R.layout.cast_expanded_controller_activity);
        TypedArray typedArrayObtainStyledAttributes = obtainStyledAttributes(new int[]{R.attr.selectableItemBackgroundBorderless});
        this.j = typedArrayObtainStyledAttributes.getResourceId(0, 0);
        typedArrayObtainStyledAttributes.recycle();
        TypedArray typedArrayObtainStyledAttributes2 = obtainStyledAttributes(null, j7.e.f25593a, R.attr.castExpandedControllerStyle, R.style.CastExpandedController);
        this.f10627x = typedArrayObtainStyledAttributes2.getResourceId(7, 0);
        this.f10615k = typedArrayObtainStyledAttributes2.getResourceId(16, 0);
        this.f10616l = typedArrayObtainStyledAttributes2.getResourceId(15, 0);
        this.f10617m = typedArrayObtainStyledAttributes2.getResourceId(26, 0);
        this.f10618n = typedArrayObtainStyledAttributes2.getResourceId(25, 0);
        this.f10619o = typedArrayObtainStyledAttributes2.getResourceId(24, 0);
        this.f10620p = typedArrayObtainStyledAttributes2.getResourceId(17, 0);
        this.f10621q = typedArrayObtainStyledAttributes2.getResourceId(12, 0);
        this.f10622r = typedArrayObtainStyledAttributes2.getResourceId(14, 0);
        this.f10623s = typedArrayObtainStyledAttributes2.getResourceId(8, 0);
        int resourceId = typedArrayObtainStyledAttributes2.getResourceId(9, 0);
        if (resourceId != 0) {
            TypedArray typedArrayObtainTypedArray = getResources().obtainTypedArray(resourceId);
            if (typedArrayObtainTypedArray.length() != 4) {
                throw new IllegalArgumentException();
            }
            this.F = new int[typedArrayObtainTypedArray.length()];
            for (int i10 = 0; i10 < typedArrayObtainTypedArray.length(); i10++) {
                this.F[i10] = typedArrayObtainTypedArray.getResourceId(i10, 0);
            }
            typedArrayObtainTypedArray.recycle();
        } else {
            this.F = new int[]{R.id.cast_button_type_empty, R.id.cast_button_type_empty, R.id.cast_button_type_empty, R.id.cast_button_type_empty};
        }
        this.f10626w = typedArrayObtainStyledAttributes2.getColor(11, 0);
        this.f10624t = getResources().getColor(typedArrayObtainStyledAttributes2.getResourceId(4, 0));
        this.u = getResources().getColor(typedArrayObtainStyledAttributes2.getResourceId(3, 0));
        this.f10625v = getResources().getColor(typedArrayObtainStyledAttributes2.getResourceId(6, 0));
        this.f10628y = typedArrayObtainStyledAttributes2.getResourceId(5, 0);
        this.f10629z = typedArrayObtainStyledAttributes2.getResourceId(1, 0);
        this.A = typedArrayObtainStyledAttributes2.getResourceId(2, 0);
        int resourceId2 = typedArrayObtainStyledAttributes2.getResourceId(10, 0);
        if (resourceId2 != 0) {
            this.U = getApplicationContext().getResources().getString(resourceId2);
        }
        typedArrayObtainStyledAttributes2.recycle();
        View viewFindViewById = findViewById(R.id.expanded_controller_layout);
        m7.b bVar2 = this.P;
        this.D = (ImageView) viewFindViewById.findViewById(R.id.background_image_view);
        this.E = (ImageView) viewFindViewById.findViewById(R.id.blurred_background_image_view);
        View viewFindViewById2 = viewFindViewById.findViewById(R.id.background_place_holder_image_view);
        DisplayMetrics displayMetrics = new DisplayMetrics();
        getWindowManager().getDefaultDisplay().getMetrics(displayMetrics);
        ImageView imageView = this.D;
        ImageHints imageHints = new ImageHints(4, displayMetrics.widthPixels, displayMetrics.heightPixels);
        bVar2.getClass();
        bg.g gVar = bVar2.f28256e;
        t7.g.b("Must be called from the main thread.");
        bVar2.s(imageView, new n(imageView, bVar2.f28252a, imageHints, viewFindViewById2));
        this.B = (TextView) viewFindViewById.findViewById(R.id.status_text);
        ProgressBar progressBar = (ProgressBar) viewFindViewById.findViewById(R.id.loading_indicator);
        Drawable indeterminateDrawable = progressBar.getIndeterminateDrawable();
        int i11 = this.f10626w;
        if (i11 != 0) {
            indeterminateDrawable.setColorFilter(i11, PorterDuff.Mode.SRC_IN);
        }
        t7.g.b("Must be called from the main thread.");
        bVar2.s(progressBar, new p(progressBar));
        TextView textView = (TextView) viewFindViewById.findViewById(R.id.start_text);
        TextView textView2 = (TextView) viewFindViewById.findViewById(R.id.end_text);
        CastSeekBar castSeekBar = (CastSeekBar) viewFindViewById.findViewById(R.id.cast_seek_bar);
        this.C = castSeekBar;
        t7.g.b("Must be called from the main thread.");
        c3.a(c2.SEEK_CONTROLLER);
        castSeekBar.f10600f = new h0(bVar2);
        bVar2.s(castSeekBar, new j(castSeekBar, gVar));
        m7.a zVar = new z(textView, gVar);
        t7.g.b("Must be called from the main thread.");
        bVar2.s(textView, zVar);
        m7.a xVar = new x(textView2, gVar);
        t7.g.b("Must be called from the main thread.");
        bVar2.s(textView2, xVar);
        View viewFindViewById3 = viewFindViewById.findViewById(R.id.live_indicators);
        m7.b bVar3 = this.P;
        y yVar = new y(viewFindViewById3, bVar3.f28256e);
        t7.g.b("Must be called from the main thread.");
        bVar3.s(viewFindViewById3, yVar);
        RelativeLayout relativeLayout = (RelativeLayout) viewFindViewById.findViewById(R.id.tooltip_container);
        a0 a0Var = new a0(relativeLayout, this.C, this.P.f28256e);
        m7.b bVar4 = this.P;
        bVar4.getClass();
        t7.g.b("Must be called from the main thread.");
        bVar4.s(relativeLayout, a0Var);
        this.P.f28255d.add(a0Var);
        ImageView imageView2 = (ImageView) viewFindViewById.findViewById(R.id.button_0);
        ImageView[] imageViewArr = this.G;
        imageViewArr[0] = imageView2;
        imageViewArr[1] = (ImageView) viewFindViewById.findViewById(R.id.button_1);
        imageViewArr[2] = (ImageView) viewFindViewById.findViewById(R.id.button_2);
        imageViewArr[3] = (ImageView) viewFindViewById.findViewById(R.id.button_3);
        l(viewFindViewById, R.id.button_0, this.F[0], bVar2);
        l(viewFindViewById, R.id.button_1, this.F[1], bVar2);
        l(viewFindViewById, R.id.button_play_pause_toggle, R.id.cast_button_type_play_pause_toggle, bVar2);
        l(viewFindViewById, R.id.button_2, this.F[2], bVar2);
        l(viewFindViewById, R.id.button_3, this.F[3], bVar2);
        View viewFindViewById4 = findViewById(R.id.ad_container);
        this.H = viewFindViewById4;
        this.J = (ImageView) viewFindViewById4.findViewById(R.id.ad_image_view);
        this.I = this.H.findViewById(R.id.ad_background_image_view);
        TextView textView3 = (TextView) this.H.findViewById(R.id.ad_label);
        this.L = textView3;
        textView3.setTextColor(this.f10625v);
        this.L.setBackgroundColor(this.f10624t);
        this.K = (TextView) this.H.findViewById(R.id.ad_in_progress_label);
        this.N = (TextView) findViewById(R.id.ad_skip_text);
        TextView textView4 = (TextView) findViewById(R.id.ad_skip_button);
        this.M = textView4;
        textView4.setOnClickListener(new n7.f(this));
        Toolbar toolbar = (Toolbar) findViewById(R.id.toolbar);
        AppCompatDelegateImpl appCompatDelegateImpl = (AppCompatDelegateImpl) i();
        Object obj = appCompatDelegateImpl.j;
        if (obj instanceof Activity) {
            appCompatDelegateImpl.F();
            a aVar = appCompatDelegateImpl.f1316o;
            if (aVar instanceof c0) {
                throw new IllegalStateException("This Activity already has an action bar supplied by the window decor. Do not request Window.FEATURE_SUPPORT_ACTION_BAR and set windowActionBar to false in your theme to use a Toolbar instead.");
            }
            appCompatDelegateImpl.f1317p = null;
            if (aVar != null) {
                aVar.h();
            }
            appCompatDelegateImpl.f1316o = null;
            if (toolbar != null) {
                androidx.appcompat.app.z zVar2 = new androidx.appcompat.app.z(toolbar, ((Activity) obj).getTitle(), appCompatDelegateImpl.f1314m);
                appCompatDelegateImpl.f1316o = zVar2;
                appCompatDelegateImpl.f1314m.f1333b = zVar2.f1474c;
                toolbar.setBackInvokedCallbackEnabled(true);
            } else {
                appCompatDelegateImpl.f1314m.f1333b = null;
            }
            appCompatDelegateImpl.g();
        }
        a aVarJ = j();
        if (aVarJ != null) {
            aVarJ.m(true);
            aVarJ.n();
        }
        n();
        o();
        TextView textView5 = this.K;
        if (textView5 != null && this.A != 0) {
            if (Build.VERSION.SDK_INT >= 23) {
                textView5.setTextAppearance(this.f10629z);
            } else {
                textView5.setTextAppearance(getApplicationContext(), this.f10629z);
            }
            this.K.setTextColor(this.u);
            this.K.setText(this.A);
        }
        b bVar5 = new b(getApplicationContext(), new ImageHints(-1, this.J.getWidth(), this.J.getHeight()));
        this.O = bVar5;
        bVar5.f27504e = new n7.e(this);
        c3.a(c2.CAF_EXPANDED_CONTROLLER);
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    public final void onDestroy() {
        b bVar = this.O;
        bVar.b();
        bVar.f27504e = null;
        m7.b bVar2 = this.P;
        if (bVar2 != null) {
            t7.g.b("Must be called from the main thread.");
            bVar2.f28257f = null;
            m7.b bVar3 = this.P;
            bVar3.getClass();
            t7.g.b("Must be called from the main thread.");
            bVar3.q();
            bVar3.f28254c.clear();
            g gVar = bVar3.f28253b;
            if (gVar != null) {
                gVar.e(bVar3);
            }
            bVar3.f28257f = null;
        }
        super.onDestroy();
    }

    @Override // android.app.Activity
    public final boolean onOptionsItemSelected(@RecentlyNonNull MenuItem menuItem) {
        if (menuItem.getItemId() != 16908332) {
            return true;
        }
        finish();
        return true;
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public final void onPause() {
        j7.b.c(this).b().e(this.f10613h);
        super.onPause();
    }

    /* JADX WARN: Code duplicated, block: B:13:0x004a  */
    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public final void onResume() {
        boolean zM;
        j7.b.c(this).b().a(this.f10613h);
        c cVarC = j7.b.c(this).b().c();
        boolean z10 = true;
        if (cVarC == null) {
            finish();
        } else if (!cVarC.c()) {
            t7.g.b("Must be called from the main thread.");
            j7.s sVar = cVarC.f25596a;
            if (sVar != null) {
                try {
                    zM = sVar.m();
                } catch (RemoteException unused) {
                    j7.f.f25595b.b("Unable to call %s on %s.", "isConnecting", j7.s.class.getSimpleName());
                    zM = false;
                }
            } else {
                zM = false;
            }
            if (!zM) {
                finish();
            }
        }
        d dVarK = k();
        if (dVarK != null && dVarK.j()) {
            z10 = false;
        }
        this.R = z10;
        n();
        p();
        super.onResume();
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public final void onWindowFocusChanged(boolean z10) {
        super.onWindowFocusChanged(z10);
        if (z10) {
            getWindow().getDecorView().setSystemUiVisibility(getWindow().getDecorView().getSystemUiVisibility() ^ 4102);
            setImmersive(true);
        }
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$ArrayArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @TargetApi(23)
    public final void p() {
        MediaStatus mediaStatusG;
        String string;
        Drawable drawable;
        Bitmap bitmap;
        d dVarK = k();
        if (dVarK == null || (mediaStatusG = dVarK.g()) == null) {
            return;
        }
        String str = null;
        if (!mediaStatusG.f10479r) {
            this.N.setVisibility(8);
            this.M.setVisibility(8);
            this.H.setVisibility(8);
            this.E.setVisibility(8);
            this.E.setImageBitmap(null);
            return;
        }
        if (this.E.getVisibility() == 8 && (drawable = this.D.getDrawable()) != null && (drawable instanceof BitmapDrawable) && (bitmap = ((BitmapDrawable) drawable).getBitmap()) != null) {
            o7.b bVar = i.f28924a;
            bVar.a("Begin blurring bitmap %s, original width = %d, original height = %d.", bitmap, Integer.valueOf(bitmap.getWidth()), Integer.valueOf(bitmap.getHeight()));
            int iRound = Math.round(bitmap.getWidth() * 0.25f);
            int iRound2 = Math.round(bitmap.getHeight() * 0.25f);
            Bitmap bitmapCreateScaledBitmap = Bitmap.createScaledBitmap(bitmap, iRound, iRound2, false);
            Bitmap bitmapCreateBitmap = Bitmap.createBitmap(iRound, iRound2, bitmapCreateScaledBitmap.getConfig());
            RenderScript renderScriptCreate = RenderScript.create(this);
            Allocation allocationCreateFromBitmap = Allocation.createFromBitmap(renderScriptCreate, bitmapCreateScaledBitmap);
            Allocation allocationCreateTyped = Allocation.createTyped(renderScriptCreate, allocationCreateFromBitmap.getType());
            ScriptIntrinsicBlur scriptIntrinsicBlurCreate = ScriptIntrinsicBlur.create(renderScriptCreate, allocationCreateFromBitmap.getElement());
            scriptIntrinsicBlurCreate.setInput(allocationCreateFromBitmap);
            scriptIntrinsicBlurCreate.setRadius(7.5f);
            scriptIntrinsicBlurCreate.forEach(allocationCreateTyped);
            allocationCreateTyped.copyTo(bitmapCreateBitmap);
            renderScriptCreate.destroy();
            bVar.a("End blurring bitmap %s, original width = %d, original height = %d.", bitmapCreateScaledBitmap, Integer.valueOf(iRound), Integer.valueOf(iRound2));
            if (bitmapCreateBitmap != null) {
                this.E.setImageBitmap(bitmapCreateBitmap);
                this.E.setVisibility(0);
            }
        }
        AdBreakClipInfo adBreakClipInfoF = mediaStatusG.f();
        if (adBreakClipInfoF != null) {
            String str2 = adBreakClipInfoF.f10332b;
            str = adBreakClipInfoF.f10339i;
            string = str2;
        } else {
            string = null;
        }
        if (!TextUtils.isEmpty(str)) {
            this.O.a(Uri.parse(str));
            this.I.setVisibility(8);
        } else if (TextUtils.isEmpty(this.U)) {
            this.K.setVisibility(0);
            this.I.setVisibility(0);
            this.J.setVisibility(8);
        } else {
            this.O.a(Uri.parse(this.U));
            this.I.setVisibility(8);
        }
        TextView textView = this.L;
        if (TextUtils.isEmpty(string)) {
            string = getResources().getString(R.string.cast_ad_label);
        }
        textView.setText(string);
        if (Build.VERSION.SDK_INT >= 23) {
            this.L.setTextAppearance(this.f10628y);
        } else {
            this.L.setTextAppearance(this, this.f10628y);
        }
        this.H.setVisibility(0);
        m(dVarK);
    }
}
