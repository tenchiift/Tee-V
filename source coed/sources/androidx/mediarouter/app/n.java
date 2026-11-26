package androidx.mediarouter.app;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.drawable.Drawable;
import android.media.MediaMetadata;
import android.net.Uri;
import android.os.AsyncTask;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import android.os.Parcel;
import android.os.SystemClock;
import android.renderscript.Allocation;
import android.renderscript.Element;
import android.renderscript.RenderScript;
import android.renderscript.ScriptIntrinsicBlur;
import android.support.v4.media.MediaDescriptionCompat;
import android.support.v4.media.MediaMetadataCompat;
import android.support.v4.media.session.MediaControllerCompat;
import android.support.v4.media.session.MediaSessionCompat;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import android.util.Log;
import android.util.TypedValue;
import android.view.ContextThemeWrapper;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.AccelerateDecelerateInterpolator;
import android.view.animation.Animation;
import android.view.animation.Transformation;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.ProgressBar;
import android.widget.RelativeLayout;
import android.widget.SeekBar;
import android.widget.TextView;
import androidx.appcompat.app.w;
import androidx.mediarouter.media.v;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import j$.util.DesugarCollections;
import j$.util.Objects;
import java.io.BufferedInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.URL;
import java.net.URLConnection;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class n extends w {
    public static final /* synthetic */ int S = 0;
    public boolean A;
    public ImageButton B;
    public Button C;
    public ImageView D;
    public View E;
    public ImageView F;
    public TextView G;
    public TextView H;
    public String I;
    public MediaControllerCompat J;
    public final e K;
    public MediaDescriptionCompat L;
    public d M;
    public Bitmap N;
    public Uri O;
    public boolean P;
    public Bitmap Q;
    public int R;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final androidx.mediarouter.media.w f3270f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final g f3271g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public v f3272h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public androidx.mediarouter.media.w.g f3273i;
    public final ArrayList j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ArrayList f3274k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ArrayList f3275l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final ArrayList f3276m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final Context f3277n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f3278o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f3279p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public long f3280q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final a f3281r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public RecyclerView f3282s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public h f3283t;
    public j u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public HashMap f3284v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public androidx.mediarouter.media.w.g f3285w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public HashMap f3286x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public boolean f3287y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public boolean f3288z;

    public class a extends Handler {
        public a() {
        }

        @Override // android.os.Handler
        public final void handleMessage(Message message) {
            int i10 = message.what;
            n nVar = n.this;
            if (i10 == 1) {
                nVar.l();
            } else if (i10 == 2 && nVar.f3285w != null) {
                nVar.f3285w = null;
                nVar.m();
            }
        }
    }

    public class b implements View.OnClickListener {
        public b() {
        }

        @Override // android.view.View.OnClickListener
        public final void onClick(View view) {
            n.this.dismiss();
        }
    }

    public class c implements View.OnClickListener {
        public c() {
        }

        @Override // android.view.View.OnClickListener
        public final void onClick(View view) {
            n nVar = n.this;
            if (nVar.f3273i.f()) {
                nVar.f3270f.getClass();
                androidx.mediarouter.media.w.h(2);
            }
            nVar.dismiss();
        }
    }

    public class d extends AsyncTask<Void, Void, Bitmap> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Bitmap f3292a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Uri f3293b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f3294c;

        public d() {
            MediaDescriptionCompat mediaDescriptionCompat = n.this.L;
            Bitmap bitmap = mediaDescriptionCompat == null ? null : mediaDescriptionCompat.f1146e;
            if (bitmap != null && bitmap.isRecycled()) {
                Log.w("MediaRouteCtrlDialog", "Can't fetch the given art bitmap because it's already recycled.");
                bitmap = null;
            }
            this.f3292a = bitmap;
            MediaDescriptionCompat mediaDescriptionCompat2 = n.this.L;
            this.f3293b = mediaDescriptionCompat2 != null ? mediaDescriptionCompat2.f1147f : null;
        }

        public final BufferedInputStream a(Uri uri) throws IOException {
            InputStream inputStreamOpenInputStream;
            String lowerCase = uri.getScheme().toLowerCase();
            if ("android.resource".equals(lowerCase) || "content".equals(lowerCase) || "file".equals(lowerCase)) {
                inputStreamOpenInputStream = n.this.f3277n.getContentResolver().openInputStream(uri);
            } else {
                URLConnection uRLConnectionOpenConnection = new URL(uri.toString()).openConnection();
                uRLConnectionOpenConnection.setConnectTimeout(30000);
                uRLConnectionOpenConnection.setReadTimeout(30000);
                inputStreamOpenInputStream = uRLConnectionOpenConnection.getInputStream();
            }
            if (inputStreamOpenInputStream == null) {
                return null;
            }
            return new BufferedInputStream(inputStreamOpenInputStream);
        }

        /* JADX WARN: Not initialized variable reg: 5, insn: 0x002f: MOVE (r3 I:??[OBJECT, ARRAY]) = (r5 I:??[OBJECT, ARRAY]), block:B:14:0x002f */
        @Override // android.os.AsyncTask
        public final Bitmap doInBackground(Void[] voidArr) throws Throwable {
            InputStream inputStream;
            BufferedInputStream bufferedInputStreamA;
            InputStream inputStream2 = null;
            Bitmap bitmapDecodeStream = this.f3292a;
            if (bitmapDecodeStream == null) {
                Uri uri = this.f3293b;
                try {
                    if (uri != null) {
                        try {
                            bufferedInputStreamA = a(uri);
                            try {
                                try {
                                    if (bufferedInputStreamA == null) {
                                        Log.w("MediaRouteCtrlDialog", "Unable to open: " + uri);
                                        if (bufferedInputStreamA != null) {
                                        }
                                        return null;
                                    }
                                    BitmapFactory.Options options = new BitmapFactory.Options();
                                    options.inJustDecodeBounds = true;
                                    BitmapFactory.decodeStream(bufferedInputStreamA, null, options);
                                    if (options.outWidth != 0 && options.outHeight != 0) {
                                        try {
                                            bufferedInputStreamA.reset();
                                        } catch (IOException unused) {
                                            bufferedInputStreamA.close();
                                            bufferedInputStreamA = a(uri);
                                            if (bufferedInputStreamA == null) {
                                                Log.w("MediaRouteCtrlDialog", "Unable to open: " + uri);
                                                if (bufferedInputStreamA == null) {
                                                    return null;
                                                }
                                            }
                                            bufferedInputStreamA.close();
                                            return null;
                                        }
                                        options.inJustDecodeBounds = false;
                                        options.inSampleSize = Math.max(1, Integer.highestOneBit(options.outHeight / n.this.f3277n.getResources().getDimensionPixelSize(R.dimen.mr_cast_meta_art_size)));
                                        if (isCancelled()) {
                                            bufferedInputStreamA.close();
                                            return null;
                                        }
                                        bitmapDecodeStream = BitmapFactory.decodeStream(bufferedInputStreamA, null, options);
                                        try {
                                            bufferedInputStreamA.close();
                                        } catch (IOException unused2) {
                                        }
                                    }
                                    bufferedInputStreamA.close();
                                    return null;
                                } catch (IOException unused3) {
                                    return null;
                                }
                            } catch (IOException e10) {
                                e = e10;
                                Log.w("MediaRouteCtrlDialog", "Unable to open: " + uri, e);
                                if (bufferedInputStreamA != null) {
                                    try {
                                        bufferedInputStreamA.close();
                                    } catch (IOException unused4) {
                                    }
                                }
                                bitmapDecodeStream = null;
                            }
                        } catch (IOException e11) {
                            e = e11;
                            bufferedInputStreamA = null;
                        } catch (Throwable th2) {
                            th = th2;
                            if (inputStream2 != null) {
                                try {
                                    inputStream2.close();
                                } catch (IOException unused5) {
                                }
                            }
                            throw th;
                        }
                    } else {
                        bitmapDecodeStream = null;
                    }
                } catch (Throwable th3) {
                    th = th3;
                    inputStream2 = inputStream;
                }
            }
            if (bitmapDecodeStream != null && bitmapDecodeStream.isRecycled()) {
                Log.w("MediaRouteCtrlDialog", "Can't use recycled bitmap: " + bitmapDecodeStream);
                return null;
            }
            if (bitmapDecodeStream != null && bitmapDecodeStream.getWidth() < bitmapDecodeStream.getHeight()) {
                r1.b.C0325b c0325b = new r1.b.C0325b(bitmapDecodeStream);
                c0325b.f31880c = 1;
                List<r1.b.d> list = c0325b.a().f31873a;
                this.f3294c = DesugarCollections.unmodifiableList(list).isEmpty() ? 0 : ((r1.b.d) DesugarCollections.unmodifiableList(list).get(0)).f31887d;
            }
            return bitmapDecodeStream;
        }

        @Override // android.os.AsyncTask
        public final void onPostExecute(Bitmap bitmap) {
            Bitmap bitmap2 = bitmap;
            n nVar = n.this;
            nVar.M = null;
            Bitmap bitmap3 = nVar.N;
            Bitmap bitmap4 = this.f3292a;
            boolean zEquals = Objects.equals(bitmap3, bitmap4);
            Uri uri = this.f3293b;
            if (zEquals && Objects.equals(nVar.O, uri)) {
                return;
            }
            nVar.N = bitmap4;
            nVar.Q = bitmap2;
            nVar.O = uri;
            nVar.R = this.f3294c;
            nVar.P = true;
            nVar.j();
        }

        @Override // android.os.AsyncTask
        public final void onPreExecute() {
            n nVar = n.this;
            nVar.P = false;
            nVar.Q = null;
            nVar.R = 0;
        }
    }

    public final class e extends MediaControllerCompat.a {
        public e() {
        }

        @Override // android.support.v4.media.session.MediaControllerCompat.a
        public final void a(MediaMetadataCompat mediaMetadataCompat) {
            MediaDescriptionCompat mediaDescriptionCompatA = mediaMetadataCompat == null ? null : mediaMetadataCompat.a();
            n nVar = n.this;
            nVar.L = mediaDescriptionCompatA;
            nVar.f();
            nVar.j();
        }

        @Override // android.support.v4.media.session.MediaControllerCompat.a
        public final void c() {
            n nVar = n.this;
            MediaControllerCompat mediaControllerCompat = nVar.J;
            if (mediaControllerCompat != null) {
                mediaControllerCompat.c(nVar.K);
                nVar.J = null;
            }
        }
    }

    public abstract class f extends RecyclerView.d0 {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public androidx.mediarouter.media.w.g f3297b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final ImageButton f3298c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final MediaRouteVolumeSlider f3299d;

        public class a implements View.OnClickListener {
            public a() {
            }

            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                int iMax;
                f fVar = f.this;
                n nVar = n.this;
                if (nVar.f3285w != null) {
                    nVar.f3281r.removeMessages(2);
                }
                nVar.f3285w = fVar.f3297b;
                boolean zIsActivated = view.isActivated();
                boolean z10 = !zIsActivated;
                if (zIsActivated) {
                    Integer num = (Integer) nVar.f3286x.get(fVar.f3297b.f3612c);
                    iMax = num == null ? 1 : Math.max(1, num.intValue());
                } else {
                    iMax = 0;
                }
                fVar.b(z10);
                fVar.f3299d.setProgress(iMax);
                fVar.f3297b.i(iMax);
                nVar.f3281r.sendEmptyMessageDelayed(2, 500L);
            }
        }

        public f(View view, ImageButton imageButton, MediaRouteVolumeSlider mediaRouteVolumeSlider) {
            int iB;
            int iB2;
            super(view);
            this.f3298c = imageButton;
            this.f3299d = mediaRouteVolumeSlider;
            Context context = n.this.f3277n;
            Drawable drawableG = m0.a.g(context.getDrawable(R.drawable.mr_cast_mute_button));
            if (q.h(context)) {
                drawableG.setTint(j0.a.b(R.color.mr_dynamic_dialog_icon_light, context));
            }
            imageButton.setImageDrawable(drawableG);
            if (q.h(context)) {
                iB = j0.a.b(R.color.mr_cast_progressbar_progress_and_thumb_light, context);
                iB2 = j0.a.b(R.color.mr_cast_progressbar_background_light, context);
            } else {
                iB = j0.a.b(R.color.mr_cast_progressbar_progress_and_thumb_dark, context);
                iB2 = j0.a.b(R.color.mr_cast_progressbar_background_dark, context);
            }
            mediaRouteVolumeSlider.a(iB, iB2);
        }

        public final void a(androidx.mediarouter.media.w.g gVar) {
            this.f3297b = gVar;
            int i10 = gVar.f3623o;
            boolean z10 = i10 == 0;
            ImageButton imageButton = this.f3298c;
            imageButton.setActivated(z10);
            imageButton.setOnClickListener(new a());
            androidx.mediarouter.media.w.g gVar2 = this.f3297b;
            MediaRouteVolumeSlider mediaRouteVolumeSlider = this.f3299d;
            mediaRouteVolumeSlider.setTag(gVar2);
            mediaRouteVolumeSlider.setMax(gVar.f3624p);
            mediaRouteVolumeSlider.setProgress(i10);
            mediaRouteVolumeSlider.setOnSeekBarChangeListener(n.this.u);
        }

        public final void b(boolean z10) {
            ImageButton imageButton = this.f3298c;
            if (imageButton.isActivated() == z10) {
                return;
            }
            imageButton.setActivated(z10);
            n nVar = n.this;
            if (z10) {
                nVar.f3286x.put(this.f3297b.f3612c, Integer.valueOf(this.f3299d.getProgress()));
            } else {
                nVar.f3286x.remove(this.f3297b.f3612c);
            }
        }
    }

    public final class g extends androidx.mediarouter.media.w.a {
        public g() {
        }

        @Override // androidx.mediarouter.media.w.a
        public final void d(androidx.mediarouter.media.w wVar, androidx.mediarouter.media.w.g gVar) {
            n.this.l();
        }

        @Override // androidx.mediarouter.media.w.a
        public final void e(androidx.mediarouter.media.w wVar, androidx.mediarouter.media.w.g gVar) {
            androidx.mediarouter.media.w.g.a aVarA;
            androidx.mediarouter.media.p.b.C0031b c0031b;
            n nVar = n.this;
            if (gVar == nVar.f3273i) {
                androidx.mediarouter.media.p.e eVar = androidx.mediarouter.media.w.f3556d.f3579r;
                if ((eVar instanceof androidx.mediarouter.media.p.b ? (androidx.mediarouter.media.p.b) eVar : null) != null) {
                    androidx.mediarouter.media.w.f fVar = gVar.f3610a;
                    fVar.getClass();
                    androidx.mediarouter.media.w.b();
                    for (androidx.mediarouter.media.w.g gVar2 : DesugarCollections.unmodifiableList(fVar.f3607b)) {
                        if (!DesugarCollections.unmodifiableList(nVar.f3273i.u).contains(gVar2) && (aVarA = nVar.f3273i.a(gVar2)) != null && (c0031b = aVarA.f3630a) != null && c0031b.f3460d && !nVar.f3274k.contains(gVar2)) {
                            nVar.m();
                            nVar.k();
                            return;
                        }
                    }
                }
            }
            nVar.l();
        }

        @Override // androidx.mediarouter.media.w.a
        public final void f(androidx.mediarouter.media.w wVar, androidx.mediarouter.media.w.g gVar) {
            n.this.l();
        }

        @Override // androidx.mediarouter.media.w.a
        public final void g(androidx.mediarouter.media.w.g gVar) {
            n nVar = n.this;
            nVar.f3273i = gVar;
            nVar.m();
            nVar.k();
        }

        @Override // androidx.mediarouter.media.w.a
        public final void i() {
            n.this.l();
        }

        @Override // androidx.mediarouter.media.w.a
        public final void k(androidx.mediarouter.media.w.g gVar) {
            f fVar;
            int i10 = n.S;
            n nVar = n.this;
            if (nVar.f3285w == gVar || (fVar = (f) nVar.f3284v.get(gVar.f3612c)) == null) {
                return;
            }
            int i11 = fVar.f3297b.f3623o;
            fVar.b(i11 == 0);
            fVar.f3299d.setProgress(i11);
        }
    }

    public final class h extends RecyclerView.f<RecyclerView.d0> {

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final ArrayList<f> f3303i = new ArrayList<>();
        public final LayoutInflater j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public final Drawable f3304k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public final Drawable f3305l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public final Drawable f3306m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public final Drawable f3307n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public f f3308o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public final int f3309p;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public final AccelerateDecelerateInterpolator f3310q;

        public class a extends Animation {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final /* synthetic */ int f3312a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ int f3313b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public final /* synthetic */ View f3314c;

            public a(View view, int i10, int i11) {
                this.f3312a = i10;
                this.f3313b = i11;
                this.f3314c = view;
            }

            @Override // android.view.animation.Animation
            public final void applyTransformation(float f10, Transformation transformation) {
                int i10 = this.f3312a;
                int i11 = this.f3313b;
                int i12 = i11 + ((int) ((i10 - i11) * f10));
                int i13 = n.S;
                View view = this.f3314c;
                ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
                layoutParams.height = i12;
                view.setLayoutParams(layoutParams);
            }
        }

        public class b implements Animation.AnimationListener {
            public b() {
            }

            @Override // android.view.animation.Animation.AnimationListener
            public final void onAnimationEnd(Animation animation) {
                n nVar = n.this;
                nVar.f3287y = false;
                nVar.m();
            }

            @Override // android.view.animation.Animation.AnimationListener
            public final void onAnimationRepeat(Animation animation) {
            }

            @Override // android.view.animation.Animation.AnimationListener
            public final void onAnimationStart(Animation animation) {
                n.this.f3287y = true;
            }
        }

        public class c extends RecyclerView.d0 {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final View f3316b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public final ImageView f3317c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public final ProgressBar f3318d;

            /* JADX INFO: renamed from: e, reason: collision with root package name */
            public final TextView f3319e;

            /* JADX INFO: renamed from: f, reason: collision with root package name */
            public final float f3320f;

            /* JADX INFO: renamed from: g, reason: collision with root package name */
            public androidx.mediarouter.media.w.g f3321g;

            public c(View view) {
                super(view);
                this.f3316b = view;
                this.f3317c = (ImageView) view.findViewById(R.id.mr_cast_group_icon);
                ProgressBar progressBar = (ProgressBar) view.findViewById(R.id.mr_cast_group_progress_bar);
                this.f3318d = progressBar;
                this.f3319e = (TextView) view.findViewById(R.id.mr_cast_group_name);
                n nVar = n.this;
                this.f3320f = q.c(nVar.f3277n);
                q.i(nVar.f3277n, progressBar);
            }
        }

        public class d extends f {

            /* JADX INFO: renamed from: f, reason: collision with root package name */
            public final TextView f3323f;

            /* JADX INFO: renamed from: g, reason: collision with root package name */
            public final int f3324g;

            /* JADX WARN: Illegal instructions before constructor call */
            public d(View view) {
                n nVar = n.this;
                super(view, (ImageButton) view.findViewById(R.id.mr_cast_mute_button), (MediaRouteVolumeSlider) view.findViewById(R.id.mr_cast_volume_slider));
                this.f3323f = (TextView) view.findViewById(R.id.mr_group_volume_route_name);
                Resources resources = nVar.f3277n.getResources();
                DisplayMetrics displayMetrics = resources.getDisplayMetrics();
                TypedValue typedValue = new TypedValue();
                resources.getValue(R.dimen.mr_dynamic_volume_group_list_item_height, typedValue, true);
                this.f3324g = (int) typedValue.getDimension(displayMetrics);
            }
        }

        public class e extends RecyclerView.d0 {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final TextView f3326b;

            public e(View view) {
                super(view);
                this.f3326b = (TextView) view.findViewById(R.id.mr_cast_header_name);
            }
        }

        public class f {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final Object f3327a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final int f3328b;

            public f(Object obj, int i10) {
                this.f3327a = obj;
                this.f3328b = i10;
            }
        }

        public class g extends f {

            /* JADX INFO: renamed from: f, reason: collision with root package name */
            public final View f3329f;

            /* JADX INFO: renamed from: g, reason: collision with root package name */
            public final ImageView f3330g;

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public final ProgressBar f3331h;

            /* JADX INFO: renamed from: i, reason: collision with root package name */
            public final TextView f3332i;
            public final RelativeLayout j;

            /* JADX INFO: renamed from: k, reason: collision with root package name */
            public final CheckBox f3333k;

            /* JADX INFO: renamed from: l, reason: collision with root package name */
            public final float f3334l;

            /* JADX INFO: renamed from: m, reason: collision with root package name */
            public final int f3335m;

            /* JADX INFO: renamed from: n, reason: collision with root package name */
            public final a f3336n;

            public class a implements View.OnClickListener {
                public a() {
                }

                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    androidx.mediarouter.media.p.b.C0031b c0031b;
                    androidx.mediarouter.media.p.b.C0031b c0031b2;
                    g gVar = g.this;
                    h hVar = h.this;
                    boolean zC = gVar.c(gVar.f3297b);
                    boolean z10 = !zC;
                    boolean zD = gVar.f3297b.d();
                    if (zC) {
                        androidx.mediarouter.media.w wVar = n.this.f3270f;
                        androidx.mediarouter.media.w.g gVar2 = gVar.f3297b;
                        wVar.getClass();
                        androidx.mediarouter.media.w.b();
                        androidx.mediarouter.media.w.d dVar = androidx.mediarouter.media.w.f3556d;
                        if (!(dVar.f3579r instanceof androidx.mediarouter.media.p.b)) {
                            throw new IllegalStateException("There is no currently selected dynamic group route.");
                        }
                        androidx.mediarouter.media.w.g.a aVarA = dVar.f3578q.a(gVar2);
                        if (!DesugarCollections.unmodifiableList(dVar.f3578q.u).contains(gVar2) || aVarA == null || ((c0031b = aVarA.f3630a) != null && !c0031b.f3459c)) {
                            Log.w("MediaRouter", "Ignoring attempt to remove a non-unselectable member route : " + gVar2);
                        } else if (DesugarCollections.unmodifiableList(dVar.f3578q.u).size() <= 1) {
                            Log.w("MediaRouter", "Ignoring attempt to remove the last member route.");
                        } else {
                            ((androidx.mediarouter.media.p.b) dVar.f3579r).o(gVar2.f3611b);
                        }
                    } else {
                        androidx.mediarouter.media.w wVar2 = n.this.f3270f;
                        androidx.mediarouter.media.w.g gVar3 = gVar.f3297b;
                        wVar2.getClass();
                        androidx.mediarouter.media.w.b();
                        androidx.mediarouter.media.w.d dVar2 = androidx.mediarouter.media.w.f3556d;
                        if (!(dVar2.f3579r instanceof androidx.mediarouter.media.p.b)) {
                            throw new IllegalStateException("There is no currently selected dynamic group route.");
                        }
                        androidx.mediarouter.media.w.g.a aVarA2 = dVar2.f3578q.a(gVar3);
                        if (DesugarCollections.unmodifiableList(dVar2.f3578q.u).contains(gVar3) || aVarA2 == null || (c0031b2 = aVarA2.f3630a) == null || !c0031b2.f3460d) {
                            Log.w("MediaRouter", "Ignoring attempt to add a non-groupable route to dynamic group : " + gVar3);
                        } else {
                            ((androidx.mediarouter.media.p.b) dVar2.f3579r).n(gVar3.f3611b);
                        }
                    }
                    gVar.d(z10, !zD);
                    if (zD) {
                        List listUnmodifiableList = DesugarCollections.unmodifiableList(n.this.f3273i.u);
                        for (androidx.mediarouter.media.w.g gVar4 : DesugarCollections.unmodifiableList(gVar.f3297b.u)) {
                            if (listUnmodifiableList.contains(gVar4) != z10) {
                                f fVar = (f) n.this.f3284v.get(gVar4.f3612c);
                                if (fVar instanceof g) {
                                    ((g) fVar).d(z10, true);
                                }
                            }
                        }
                    }
                    n nVar = n.this;
                    androidx.mediarouter.media.w.g gVar5 = gVar.f3297b;
                    List listUnmodifiableList2 = DesugarCollections.unmodifiableList(nVar.f3273i.u);
                    int iMax = Math.max(1, listUnmodifiableList2.size());
                    if (gVar5.d()) {
                        Iterator it = DesugarCollections.unmodifiableList(gVar5.u).iterator();
                        while (it.hasNext()) {
                            if (listUnmodifiableList2.contains((androidx.mediarouter.media.w.g) it.next()) != z10) {
                                iMax += !zC ? 1 : -1;
                            }
                        }
                    } else {
                        iMax += zC ? -1 : 1;
                    }
                    boolean z11 = DesugarCollections.unmodifiableList(nVar.f3273i.u).size() > 1;
                    boolean z12 = iMax >= 2;
                    if (z11 != z12) {
                        RecyclerView.d0 d0VarI = nVar.f3282s.I(0);
                        if (d0VarI instanceof d) {
                            d dVar3 = (d) d0VarI;
                            hVar.a(z12 ? dVar3.f3324g : 0, dVar3.itemView);
                        }
                    }
                }
            }

            /* JADX WARN: Illegal instructions before constructor call */
            public g(View view) {
                n nVar = n.this;
                super(view, (ImageButton) view.findViewById(R.id.mr_cast_mute_button), (MediaRouteVolumeSlider) view.findViewById(R.id.mr_cast_volume_slider));
                this.f3336n = new a();
                this.f3329f = view;
                this.f3330g = (ImageView) view.findViewById(R.id.mr_cast_route_icon);
                ProgressBar progressBar = (ProgressBar) view.findViewById(R.id.mr_cast_route_progress_bar);
                this.f3331h = progressBar;
                this.f3332i = (TextView) view.findViewById(R.id.mr_cast_route_name);
                this.j = (RelativeLayout) view.findViewById(R.id.mr_cast_volume_layout);
                CheckBox checkBox = (CheckBox) view.findViewById(R.id.mr_cast_checkbox);
                this.f3333k = checkBox;
                Context context = nVar.f3277n;
                Drawable drawableG = m0.a.g(context.getDrawable(R.drawable.mr_cast_checkbox));
                if (q.h(context)) {
                    drawableG.setTint(j0.a.b(R.color.mr_dynamic_dialog_icon_light, context));
                }
                checkBox.setButtonDrawable(drawableG);
                q.i(context, progressBar);
                this.f3334l = q.c(context);
                Resources resources = context.getResources();
                DisplayMetrics displayMetrics = resources.getDisplayMetrics();
                TypedValue typedValue = new TypedValue();
                resources.getValue(R.dimen.mr_dynamic_dialog_row_height, typedValue, true);
                this.f3335m = (int) typedValue.getDimension(displayMetrics);
            }

            public final boolean c(androidx.mediarouter.media.w.g gVar) {
                if (gVar.f()) {
                    return true;
                }
                androidx.mediarouter.media.w.g.a aVarA = n.this.f3273i.a(gVar);
                if (aVarA == null) {
                    return false;
                }
                androidx.mediarouter.media.p.b.C0031b c0031b = aVarA.f3630a;
                return (c0031b != null ? c0031b.f3458b : 1) == 3;
            }

            public final void d(boolean z10, boolean z11) {
                CheckBox checkBox = this.f3333k;
                checkBox.setEnabled(false);
                this.f3329f.setEnabled(false);
                checkBox.setChecked(z10);
                if (z10) {
                    this.f3330g.setVisibility(4);
                    this.f3331h.setVisibility(0);
                }
                if (z11) {
                    h.this.a(z10 ? this.f3335m : 0, this.j);
                }
            }
        }

        public h() {
            Context context = n.this.f3277n;
            this.j = LayoutInflater.from(context);
            this.f3304k = q.d(R.attr.mediaRouteDefaultIconDrawable, context);
            this.f3305l = q.d(R.attr.mediaRouteTvIconDrawable, context);
            this.f3306m = q.d(R.attr.mediaRouteSpeakerIconDrawable, context);
            this.f3307n = q.d(R.attr.mediaRouteSpeakerGroupIconDrawable, context);
            this.f3309p = context.getResources().getInteger(R.integer.mr_cast_volume_slider_layout_animation_duration_ms);
            this.f3310q = new AccelerateDecelerateInterpolator();
            d();
        }

        public final void a(int i10, View view) {
            a aVar = new a(view, i10, view.getLayoutParams().height);
            aVar.setAnimationListener(new b());
            aVar.setDuration(this.f3309p);
            aVar.setInterpolator(this.f3310q);
            view.startAnimation(aVar);
        }

        public final Drawable b(androidx.mediarouter.media.w.g gVar) {
            Uri uri = gVar.f3615f;
            if (uri != null) {
                try {
                    Drawable drawableCreateFromStream = Drawable.createFromStream(n.this.f3277n.getContentResolver().openInputStream(uri), null);
                    if (drawableCreateFromStream != null) {
                        return drawableCreateFromStream;
                    }
                } catch (IOException e10) {
                    Log.w("MediaRouteCtrlDialog", "Failed to load " + uri, e10);
                }
            }
            int i10 = gVar.f3621m;
            if (i10 == 1) {
                return this.f3305l;
            }
            if (i10 != 2) {
                return gVar.d() ? this.f3307n : this.f3304k;
            }
            return this.f3306m;
        }

        public final void c() {
            androidx.mediarouter.media.p.b.C0031b c0031b;
            n nVar = n.this;
            ArrayList arrayList = nVar.f3276m;
            arrayList.clear();
            ArrayList arrayList2 = nVar.f3274k;
            ArrayList arrayList3 = new ArrayList();
            androidx.mediarouter.media.w.f fVar = nVar.f3273i.f3610a;
            fVar.getClass();
            androidx.mediarouter.media.w.b();
            for (androidx.mediarouter.media.w.g gVar : DesugarCollections.unmodifiableList(fVar.f3607b)) {
                androidx.mediarouter.media.w.g.a aVarA = nVar.f3273i.a(gVar);
                if (aVarA != null && (c0031b = aVarA.f3630a) != null && c0031b.f3460d) {
                    arrayList3.add(gVar);
                }
            }
            HashSet hashSet = new HashSet(arrayList2);
            hashSet.removeAll(arrayList3);
            arrayList.addAll(hashSet);
            notifyDataSetChanged();
        }

        public final void d() {
            ArrayList<f> arrayList = this.f3303i;
            arrayList.clear();
            n nVar = n.this;
            ArrayList arrayList2 = nVar.f3275l;
            Context context = nVar.f3277n;
            ArrayList arrayList3 = nVar.f3274k;
            this.f3308o = new f(nVar.f3273i, 1);
            ArrayList arrayList4 = nVar.j;
            boolean z10 = false;
            if (arrayList4.isEmpty()) {
                arrayList.add(new f(nVar.f3273i, 3));
            } else {
                int size = arrayList4.size();
                int i10 = 0;
                while (i10 < size) {
                    Object obj = arrayList4.get(i10);
                    i10++;
                    arrayList.add(new f((androidx.mediarouter.media.w.g) obj, 3));
                }
            }
            if (!arrayList3.isEmpty()) {
                int size2 = arrayList3.size();
                boolean z11 = false;
                int i11 = 0;
                while (i11 < size2) {
                    Object obj2 = arrayList3.get(i11);
                    i11++;
                    androidx.mediarouter.media.w.g gVar = (androidx.mediarouter.media.w.g) obj2;
                    if (!arrayList4.contains(gVar)) {
                        if (!z11) {
                            nVar.f3273i.getClass();
                            androidx.mediarouter.media.p.e eVar = androidx.mediarouter.media.w.f3556d.f3579r;
                            androidx.mediarouter.media.p.b bVar = eVar instanceof androidx.mediarouter.media.p.b ? (androidx.mediarouter.media.p.b) eVar : null;
                            String strK = bVar != null ? bVar.k() : null;
                            if (TextUtils.isEmpty(strK)) {
                                strK = context.getString(R.string.mr_dialog_groupable_header);
                            }
                            arrayList.add(new f(strK, 2));
                            z11 = true;
                        }
                        arrayList.add(new f(gVar, 3));
                    }
                }
            }
            if (!arrayList2.isEmpty()) {
                int size3 = arrayList2.size();
                int i12 = 0;
                while (i12 < size3) {
                    Object obj3 = arrayList2.get(i12);
                    i12++;
                    androidx.mediarouter.media.w.g gVar2 = (androidx.mediarouter.media.w.g) obj3;
                    androidx.mediarouter.media.w.g gVar3 = nVar.f3273i;
                    if (gVar3 != gVar2) {
                        if (!z10) {
                            gVar3.getClass();
                            androidx.mediarouter.media.p.e eVar2 = androidx.mediarouter.media.w.f3556d.f3579r;
                            androidx.mediarouter.media.p.b bVar2 = eVar2 instanceof androidx.mediarouter.media.p.b ? (androidx.mediarouter.media.p.b) eVar2 : null;
                            String strL = bVar2 != null ? bVar2.l() : null;
                            if (TextUtils.isEmpty(strL)) {
                                strL = context.getString(R.string.mr_dialog_transferable_header);
                            }
                            arrayList.add(new f(strL, 2));
                            z10 = true;
                        }
                        arrayList.add(new f(gVar2, 4));
                    }
                }
            }
            c();
        }

        @Override // androidx.recyclerview.widget.RecyclerView.f
        public final int getItemCount() {
            return this.f3303i.size() + 1;
        }

        @Override // androidx.recyclerview.widget.RecyclerView.f
        public final int getItemViewType(int i10) {
            f fVar;
            if (i10 == 0) {
                fVar = this.f3308o;
            } else {
                fVar = this.f3303i.get(i10 - 1);
            }
            return fVar.f3328b;
        }

        @Override // androidx.recyclerview.widget.RecyclerView.f
        public final void onBindViewHolder(RecyclerView.d0 d0Var, int i10) {
            androidx.mediarouter.media.w.g.a aVarA;
            androidx.mediarouter.media.p.b.C0031b c0031b;
            ArrayList<f> arrayList = this.f3303i;
            int i11 = (i10 == 0 ? this.f3308o : arrayList.get(i10 - 1)).f3328b;
            f fVar = i10 == 0 ? this.f3308o : arrayList.get(i10 - 1);
            n nVar = n.this;
            int i12 = 0;
            if (i11 == 1) {
                nVar.f3284v.put(((androidx.mediarouter.media.w.g) fVar.f3327a).f3612c, (f) d0Var);
                d dVar = (d) d0Var;
                View view = dVar.itemView;
                i12 = DesugarCollections.unmodifiableList(n.this.f3273i.u).size() > 1 ? dVar.f3324g : 0;
                ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
                layoutParams.height = i12;
                view.setLayoutParams(layoutParams);
                androidx.mediarouter.media.w.g gVar = (androidx.mediarouter.media.w.g) fVar.f3327a;
                dVar.a(gVar);
                dVar.f3323f.setText(gVar.f3613d);
                return;
            }
            if (i11 == 2) {
                e eVar = (e) d0Var;
                eVar.getClass();
                eVar.f3326b.setText(fVar.f3327a.toString());
                return;
            }
            if (i11 != 3) {
                if (i11 != 4) {
                    Log.w("MediaRouteCtrlDialog", "Cannot bind item to ViewHolder because of wrong view type");
                    return;
                }
                c cVar = (c) d0Var;
                View view2 = cVar.f3316b;
                androidx.mediarouter.media.w.g gVar2 = (androidx.mediarouter.media.w.g) fVar.f3327a;
                cVar.f3321g = gVar2;
                ImageView imageView = cVar.f3317c;
                imageView.setVisibility(0);
                cVar.f3318d.setVisibility(4);
                h hVar = h.this;
                List listUnmodifiableList = DesugarCollections.unmodifiableList(n.this.f3273i.u);
                view2.setAlpha((listUnmodifiableList.size() == 1 && listUnmodifiableList.get(0) == gVar2) ? cVar.f3320f : 1.0f);
                view2.setOnClickListener(new o(cVar));
                imageView.setImageDrawable(hVar.b(gVar2));
                cVar.f3319e.setText(gVar2.f3613d);
                return;
            }
            nVar.f3284v.put(((androidx.mediarouter.media.w.g) fVar.f3327a).f3612c, (f) d0Var);
            g gVar3 = (g) d0Var;
            float f10 = gVar3.f3334l;
            g.a aVar = gVar3.f3336n;
            ImageView imageView2 = gVar3.f3330g;
            View view3 = gVar3.f3329f;
            CheckBox checkBox = gVar3.f3333k;
            androidx.mediarouter.media.w.g gVar4 = (androidx.mediarouter.media.w.g) fVar.f3327a;
            h hVar2 = h.this;
            n nVar2 = n.this;
            if (gVar4 == nVar2.f3273i && DesugarCollections.unmodifiableList(gVar4.u).size() > 0) {
                for (androidx.mediarouter.media.w.g gVar5 : DesugarCollections.unmodifiableList(gVar4.u)) {
                    if (!nVar2.f3274k.contains(gVar5)) {
                        gVar4 = gVar5;
                        break;
                    }
                }
            }
            gVar3.a(gVar4);
            imageView2.setImageDrawable(hVar2.b(gVar4));
            gVar3.f3332i.setText(gVar4.f3613d);
            checkBox.setVisibility(0);
            boolean zC = gVar3.c(gVar4);
            boolean z10 = !nVar2.f3276m.contains(gVar4) && (!gVar3.c(gVar4) || DesugarCollections.unmodifiableList(nVar2.f3273i.u).size() >= 2) && (!gVar3.c(gVar4) || ((aVarA = nVar2.f3273i.a(gVar4)) != null && ((c0031b = aVarA.f3630a) == null || c0031b.f3459c)));
            checkBox.setChecked(zC);
            gVar3.f3331h.setVisibility(4);
            imageView2.setVisibility(0);
            view3.setEnabled(z10);
            checkBox.setEnabled(z10);
            gVar3.f3298c.setEnabled(z10 || zC);
            gVar3.f3299d.setEnabled(z10 || zC);
            view3.setOnClickListener(aVar);
            checkBox.setOnClickListener(aVar);
            RelativeLayout relativeLayout = gVar3.j;
            if (zC && !gVar3.f3297b.d()) {
                i12 = gVar3.f3335m;
            }
            ViewGroup.LayoutParams layoutParams2 = relativeLayout.getLayoutParams();
            layoutParams2.height = i12;
            relativeLayout.setLayoutParams(layoutParams2);
            view3.setAlpha((z10 || zC) ? 1.0f : f10);
            checkBox.setAlpha((z10 || !zC) ? 1.0f : f10);
        }

        @Override // androidx.recyclerview.widget.RecyclerView.f
        public final RecyclerView.d0 onCreateViewHolder(ViewGroup viewGroup, int i10) {
            LayoutInflater layoutInflater = this.j;
            if (i10 == 1) {
                return new d(layoutInflater.inflate(R.layout.mr_cast_group_volume_item, viewGroup, false));
            }
            if (i10 == 2) {
                return new e(layoutInflater.inflate(R.layout.mr_cast_header_item, viewGroup, false));
            }
            if (i10 == 3) {
                return new g(layoutInflater.inflate(R.layout.mr_cast_route_item, viewGroup, false));
            }
            if (i10 == 4) {
                return new c(layoutInflater.inflate(R.layout.mr_cast_group_item, viewGroup, false));
            }
            Log.w("MediaRouteCtrlDialog", "Cannot create ViewHolder because of wrong view type");
            return null;
        }

        @Override // androidx.recyclerview.widget.RecyclerView.f
        public final void onViewRecycled(RecyclerView.d0 d0Var) {
            super.onViewRecycled(d0Var);
            n.this.f3284v.values().remove(d0Var);
        }
    }

    public static final class i implements Comparator<androidx.mediarouter.media.w.g> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final i f3339a = new i();

        @Override // java.util.Comparator
        public final int compare(androidx.mediarouter.media.w.g gVar, androidx.mediarouter.media.w.g gVar2) {
            return gVar.f3613d.compareToIgnoreCase(gVar2.f3613d);
        }
    }

    public class j implements SeekBar.OnSeekBarChangeListener {
        public j() {
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public final void onProgressChanged(SeekBar seekBar, int i10, boolean z10) {
            if (z10) {
                androidx.mediarouter.media.w.g gVar = (androidx.mediarouter.media.w.g) seekBar.getTag();
                f fVar = (f) n.this.f3284v.get(gVar.f3612c);
                if (fVar != null) {
                    fVar.b(i10 == 0);
                }
                gVar.i(i10);
            }
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public final void onStartTrackingTouch(SeekBar seekBar) {
            n nVar = n.this;
            if (nVar.f3285w != null) {
                nVar.f3281r.removeMessages(2);
            }
            nVar.f3285w = (androidx.mediarouter.media.w.g) seekBar.getTag();
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public final void onStopTrackingTouch(SeekBar seekBar) {
            n.this.f3281r.sendEmptyMessageDelayed(2, 500L);
        }
    }

    static {
        Log.isLoggable("MediaRouteCtrlDialog", 3);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public n(Context context) {
        ContextThemeWrapper contextThemeWrapperA = q.a(context, false);
        int iG = q.g(R.attr.mediaRouteTheme, contextThemeWrapperA);
        super(contextThemeWrapperA, iG == 0 ? q.e(contextThemeWrapperA) : iG);
        this.f3272h = v.f3534c;
        this.j = new ArrayList();
        this.f3274k = new ArrayList();
        this.f3275l = new ArrayList();
        this.f3276m = new ArrayList();
        this.f3281r = new a();
        Context context2 = getContext();
        this.f3277n = context2;
        this.f3270f = androidx.mediarouter.media.w.c(context2);
        this.f3271g = new g();
        this.f3273i = androidx.mediarouter.media.w.e();
        this.K = new e();
        g(androidx.mediarouter.media.w.d());
    }

    public final void e(List<androidx.mediarouter.media.w.g> list) {
        for (int size = list.size() - 1; size >= 0; size--) {
            androidx.mediarouter.media.w.g gVar = list.get(size);
            if (gVar.c() || !gVar.f3616g || !gVar.g(this.f3272h) || this.f3273i == gVar) {
                list.remove(size);
            }
        }
    }

    public final void f() {
        MediaDescriptionCompat mediaDescriptionCompat = this.L;
        Bitmap bitmap = mediaDescriptionCompat == null ? null : mediaDescriptionCompat.f1146e;
        Uri uri = mediaDescriptionCompat != null ? mediaDescriptionCompat.f1147f : null;
        d dVar = this.M;
        Bitmap bitmap2 = dVar == null ? this.N : dVar.f3292a;
        Uri uri2 = dVar == null ? this.O : dVar.f3293b;
        if (bitmap2 != bitmap || (bitmap2 == null && !Objects.equals(uri2, uri))) {
            d dVar2 = this.M;
            if (dVar2 != null) {
                dVar2.cancel(true);
            }
            d dVar3 = new d();
            this.M = dVar3;
            dVar3.execute(new Void[0]);
        }
    }

    public final void g(MediaSessionCompat.Token token) {
        MediaMetadataCompat mediaMetadataCompatCreateFromParcel;
        MediaControllerCompat mediaControllerCompat = this.J;
        e eVar = this.K;
        if (mediaControllerCompat != null) {
            mediaControllerCompat.c(eVar);
            this.J = null;
        }
        if (token != null && this.f3279p) {
            MediaControllerCompat mediaControllerCompat2 = new MediaControllerCompat(this.f3277n, token);
            this.J = mediaControllerCompat2;
            mediaControllerCompat2.b(eVar);
            MediaMetadata metadata = this.J.f1162a.f1164a.getMetadata();
            if (metadata != null) {
                v.a<String, Integer> aVar = MediaMetadataCompat.f1151d;
                Parcel parcelObtain = Parcel.obtain();
                metadata.writeToParcel(parcelObtain, 0);
                parcelObtain.setDataPosition(0);
                mediaMetadataCompatCreateFromParcel = MediaMetadataCompat.CREATOR.createFromParcel(parcelObtain);
                parcelObtain.recycle();
                mediaMetadataCompatCreateFromParcel.f1156b = metadata;
            } else {
                mediaMetadataCompatCreateFromParcel = null;
            }
            this.L = mediaMetadataCompatCreateFromParcel != null ? mediaMetadataCompatCreateFromParcel.a() : null;
            f();
            j();
        }
    }

    public final void h(v vVar) {
        if (vVar == null) {
            throw new IllegalArgumentException("selector must not be null");
        }
        if (this.f3272h.equals(vVar)) {
            return;
        }
        this.f3272h = vVar;
        if (this.f3279p) {
            androidx.mediarouter.media.w wVar = this.f3270f;
            g gVar = this.f3271g;
            wVar.g(gVar);
            wVar.a(vVar, gVar, 1);
            k();
        }
    }

    public final void i() {
        Context context = this.f3277n;
        getWindow().setLayout(!context.getResources().getBoolean(R.bool.is_tablet) ? -1 : k.a(context), context.getResources().getBoolean(R.bool.is_tablet) ? -2 : -1);
        this.N = null;
        this.O = null;
        f();
        j();
        l();
    }

    /* JADX WARN: Code duplicated, block: B:29:0x00a0  */
    /* JADX WARN: Code duplicated, block: B:34:0x00ab  */
    /* JADX WARN: Code duplicated, block: B:36:0x00ae  */
    /* JADX WARN: Instruction removed from duplicated block: B:36:0x00ae, please report this as an issue */
    public final void j() {
        Bitmap bitmap;
        if ((this.f3285w != null || this.f3287y) ? true : !this.f3278o) {
            this.A = true;
            return;
        }
        this.A = false;
        if (!this.f3273i.f() || this.f3273i.c()) {
            dismiss();
        }
        if (this.P) {
            Bitmap bitmap2 = this.Q;
            if ((bitmap2 != null && bitmap2.isRecycled()) || this.Q == null) {
                bitmap = this.Q;
                if (bitmap == null && bitmap.isRecycled()) {
                    Log.w("MediaRouteCtrlDialog", "Can't set artwork image with recycled bitmap: " + this.Q);
                }
                this.F.setVisibility(8);
                this.E.setVisibility(8);
                this.D.setImageBitmap(null);
            } else {
                this.F.setVisibility(0);
                this.F.setImageBitmap(this.Q);
                this.F.setBackgroundColor(this.R);
                this.E.setVisibility(0);
                Bitmap bitmap3 = this.Q;
                RenderScript renderScriptCreate = RenderScript.create(this.f3277n);
                Allocation allocationCreateFromBitmap = Allocation.createFromBitmap(renderScriptCreate, bitmap3);
                Allocation allocationCreateTyped = Allocation.createTyped(renderScriptCreate, allocationCreateFromBitmap.getType());
                ScriptIntrinsicBlur scriptIntrinsicBlurCreate = ScriptIntrinsicBlur.create(renderScriptCreate, Element.U8_4(renderScriptCreate));
                scriptIntrinsicBlurCreate.setRadius(10.0f);
                scriptIntrinsicBlurCreate.setInput(allocationCreateFromBitmap);
                scriptIntrinsicBlurCreate.forEach(allocationCreateTyped);
                Bitmap bitmapCopy = bitmap3.copy(bitmap3.getConfig(), true);
                allocationCreateTyped.copyTo(bitmapCopy);
                allocationCreateFromBitmap.destroy();
                allocationCreateTyped.destroy();
                scriptIntrinsicBlurCreate.destroy();
                renderScriptCreate.destroy();
                this.D.setImageBitmap(bitmapCopy);
            }
        } else {
            bitmap = this.Q;
            if (bitmap == null && bitmap.isRecycled()) {
                Log.w("MediaRouteCtrlDialog", "Can't set artwork image with recycled bitmap: " + this.Q);
            }
            this.F.setVisibility(8);
            this.E.setVisibility(8);
            this.D.setImageBitmap(null);
        }
        this.P = false;
        this.Q = null;
        this.R = 0;
        MediaDescriptionCompat mediaDescriptionCompat = this.L;
        CharSequence charSequence = mediaDescriptionCompat == null ? null : mediaDescriptionCompat.f1143b;
        boolean zIsEmpty = TextUtils.isEmpty(charSequence);
        MediaDescriptionCompat mediaDescriptionCompat2 = this.L;
        CharSequence charSequence2 = mediaDescriptionCompat2 != null ? mediaDescriptionCompat2.f1144c : null;
        boolean zIsEmpty2 = TextUtils.isEmpty(charSequence2);
        if (zIsEmpty) {
            this.G.setText(this.I);
        } else {
            this.G.setText(charSequence);
        }
        if (zIsEmpty2) {
            this.H.setVisibility(8);
        } else {
            this.H.setText(charSequence2);
            this.H.setVisibility(0);
        }
    }

    public final void k() {
        ArrayList arrayList = this.j;
        arrayList.clear();
        ArrayList arrayList2 = this.f3274k;
        arrayList2.clear();
        ArrayList arrayList3 = this.f3275l;
        arrayList3.clear();
        arrayList.addAll(DesugarCollections.unmodifiableList(this.f3273i.u));
        androidx.mediarouter.media.w.f fVar = this.f3273i.f3610a;
        fVar.getClass();
        androidx.mediarouter.media.w.b();
        for (androidx.mediarouter.media.w.g gVar : DesugarCollections.unmodifiableList(fVar.f3607b)) {
            androidx.mediarouter.media.w.g.a aVarA = this.f3273i.a(gVar);
            if (aVarA != null) {
                androidx.mediarouter.media.p.b.C0031b c0031b = aVarA.f3630a;
                if (c0031b != null && c0031b.f3460d) {
                    arrayList2.add(gVar);
                }
                if (c0031b != null && c0031b.f3461e) {
                    arrayList3.add(gVar);
                }
            }
        }
        e(arrayList2);
        e(arrayList3);
        i iVar = i.f3339a;
        Collections.sort(arrayList, iVar);
        Collections.sort(arrayList2, iVar);
        Collections.sort(arrayList3, iVar);
        this.f3283t.d();
    }

    public final void l() {
        if (this.f3279p) {
            if (SystemClock.uptimeMillis() - this.f3280q < 300) {
                a aVar = this.f3281r;
                aVar.removeMessages(1);
                aVar.sendEmptyMessageAtTime(1, this.f3280q + 300);
                return;
            }
            if ((this.f3285w != null || this.f3287y) ? true : !this.f3278o) {
                this.f3288z = true;
                return;
            }
            this.f3288z = false;
            if (!this.f3273i.f() || this.f3273i.c()) {
                dismiss();
            }
            this.f3280q = SystemClock.uptimeMillis();
            this.f3283t.c();
        }
    }

    public final void m() {
        if (this.f3288z) {
            l();
        }
        if (this.A) {
            j();
        }
    }

    @Override // android.app.Dialog, android.view.Window.Callback
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        this.f3279p = true;
        this.f3270f.a(this.f3272h, this.f3271g, 1);
        k();
        g(androidx.mediarouter.media.w.d());
    }

    @Override // androidx.appcompat.app.w, e.k, android.app.Dialog
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.mr_cast_dialog);
        View decorView = getWindow().getDecorView();
        Context context = this.f3277n;
        decorView.setBackgroundColor(j0.a.b(q.h(context) ? R.color.mr_dynamic_dialog_background_light : R.color.mr_dynamic_dialog_background_dark, context));
        ImageButton imageButton = (ImageButton) findViewById(R.id.mr_cast_close_button);
        this.B = imageButton;
        imageButton.setColorFilter(-1);
        this.B.setOnClickListener(new b());
        Button button = (Button) findViewById(R.id.mr_cast_stop_button);
        this.C = button;
        button.setTextColor(-1);
        this.C.setOnClickListener(new c());
        this.f3283t = new h();
        RecyclerView recyclerView = (RecyclerView) findViewById(R.id.mr_cast_list);
        this.f3282s = recyclerView;
        recyclerView.setAdapter(this.f3283t);
        this.f3282s.setLayoutManager(new LinearLayoutManager(1));
        this.u = new j();
        this.f3284v = new HashMap();
        this.f3286x = new HashMap();
        this.D = (ImageView) findViewById(R.id.mr_cast_meta_background);
        this.E = findViewById(R.id.mr_cast_meta_black_scrim);
        this.F = (ImageView) findViewById(R.id.mr_cast_meta_art);
        TextView textView = (TextView) findViewById(R.id.mr_cast_meta_title);
        this.G = textView;
        textView.setTextColor(-1);
        TextView textView2 = (TextView) findViewById(R.id.mr_cast_meta_subtitle);
        this.H = textView2;
        textView2.setTextColor(-1);
        this.I = context.getResources().getString(R.string.mr_cast_dialog_title_view_placeholder);
        this.f3278o = true;
        i();
    }

    @Override // android.app.Dialog, android.view.Window.Callback
    public final void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        this.f3279p = false;
        this.f3270f.g(this.f3271g);
        this.f3281r.removeCallbacksAndMessages(null);
        g(null);
    }
}
