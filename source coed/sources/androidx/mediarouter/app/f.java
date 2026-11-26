package androidx.mediarouter.app;

import android.app.PendingIntent;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.media.MediaMetadata;
import android.net.Uri;
import android.os.AsyncTask;
import android.os.Bundle;
import android.os.Parcel;
import android.os.SystemClock;
import android.support.v4.media.MediaDescriptionCompat;
import android.support.v4.media.MediaMetadataCompat;
import android.support.v4.media.session.MediaControllerCompat;
import android.support.v4.media.session.MediaSessionCompat;
import android.support.v4.media.session.PlaybackStateCompat;
import android.text.TextUtils;
import android.util.Log;
import android.view.ContextThemeWrapper;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityManager;
import android.view.animation.AccelerateDecelerateInterpolator;
import android.view.animation.AlphaAnimation;
import android.view.animation.Animation;
import android.view.animation.AnimationSet;
import android.view.animation.AnimationUtils;
import android.view.animation.Interpolator;
import android.view.animation.Transformation;
import android.view.animation.TranslateAnimation;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListAdapter;
import android.widget.RelativeLayout;
import android.widget.SeekBar;
import android.widget.TextView;
import androidx.mediarouter.media.v;
import androidx.mediarouter.media.w;
import j$.util.DesugarCollections;
import j$.util.Objects;
import java.io.BufferedInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.URL;
import java.net.URLConnection;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.concurrent.TimeUnit;
import org.iq80.snappy.SnappyFramed;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class f extends androidx.appcompat.app.g {
    public static final int o0;
    public RelativeLayout A;
    public LinearLayout B;
    public View C;
    public OverlayListView D;
    public m E;
    public ArrayList F;
    public HashSet G;
    public HashSet H;
    public HashSet I;
    public SeekBar J;
    public l K;
    public w.g L;
    public int M;
    public int N;
    public int O;
    public final int P;
    public HashMap Q;
    public MediaControllerCompat R;
    public final j S;
    public PlaybackStateCompat T;
    public MediaDescriptionCompat U;
    public i V;
    public Bitmap W;
    public Uri X;
    public boolean Y;
    public Bitmap Z;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public int f3177a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public boolean f3178b0;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public boolean f3179c0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public boolean f3180d0;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public boolean f3181e0;

    /* JADX INFO: renamed from: f0, reason: collision with root package name */
    public boolean f3182f0;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final w f3183g;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public int f3184g0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final k f3185h;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public int f3186h0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final w.g f3187i;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public int f3188i0;
    public final Context j;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public Interpolator f3189j0;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f3190k;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public final Interpolator f3191k0;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f3192l;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public final Interpolator f3193l0;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f3194m;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public final AccessibilityManager f3195m0;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public Button f3196n;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public final a f3197n0;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public Button f3198o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public ImageButton f3199p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public MediaRouteExpandCollapseButton f3200q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public FrameLayout f3201r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public LinearLayout f3202s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public FrameLayout f3203t;
    public ImageView u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public TextView f3204v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public TextView f3205w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public TextView f3206x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final boolean f3207y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public LinearLayout f3208z;

    public class a implements Runnable {
        public a() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            f fVar = f.this;
            fVar.h(true);
            fVar.D.requestLayout();
            fVar.D.getViewTreeObserver().addOnGlobalLayoutListener(new androidx.mediarouter.app.d(fVar));
        }
    }

    public class b implements View.OnClickListener {
        public b() {
        }

        @Override // android.view.View.OnClickListener
        public final void onClick(View view) {
            f.this.dismiss();
        }
    }

    public class c implements View.OnClickListener {
        @Override // android.view.View.OnClickListener
        public final void onClick(View view) {
        }
    }

    public class d implements View.OnClickListener {
        public d() {
        }

        @Override // android.view.View.OnClickListener
        public final void onClick(View view) {
            PendingIntent sessionActivity;
            f fVar = f.this;
            MediaControllerCompat mediaControllerCompat = fVar.R;
            if (mediaControllerCompat == null || (sessionActivity = mediaControllerCompat.f1162a.f1164a.getSessionActivity()) == null) {
                return;
            }
            try {
                sessionActivity.send();
                fVar.dismiss();
            } catch (PendingIntent.CanceledException unused) {
                Log.e("MediaRouteCtrlDialog", sessionActivity + " was not sent, it had been canceled.");
            }
        }
    }

    public class e implements View.OnClickListener {
        public e() {
        }

        @Override // android.view.View.OnClickListener
        public final void onClick(View view) {
            f fVar = f.this;
            boolean z10 = fVar.f3180d0;
            fVar.f3180d0 = !z10;
            if (!z10) {
                fVar.D.setVisibility(0);
            }
            fVar.f3189j0 = fVar.f3180d0 ? fVar.f3191k0 : fVar.f3193l0;
            fVar.q(true);
        }
    }

    /* JADX INFO: renamed from: androidx.mediarouter.app.f$f, reason: collision with other inner class name */
    public class ViewTreeObserverOnGlobalLayoutListenerC0028f implements ViewTreeObserver.OnGlobalLayoutListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ boolean f3213a;

        public ViewTreeObserverOnGlobalLayoutListenerC0028f(boolean z10) {
            this.f3213a = z10;
        }

        @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
        public final void onGlobalLayout() {
            int iJ;
            HashMap map;
            HashMap map2;
            Bitmap bitmap;
            f fVar = f.this;
            fVar.f3203t.getViewTreeObserver().removeGlobalOnLayoutListener(this);
            if (fVar.f3181e0) {
                fVar.f3182f0 = true;
                return;
            }
            w.g gVar = fVar.f3187i;
            int i10 = fVar.f3208z.getLayoutParams().height;
            f.l(-1, fVar.f3208z);
            fVar.r(fVar.g());
            View decorView = fVar.getWindow().getDecorView();
            decorView.measure(View.MeasureSpec.makeMeasureSpec(fVar.getWindow().getAttributes().width, 1073741824), 0);
            f.l(i10, fVar.f3208z);
            if (!(fVar.u.getDrawable() instanceof BitmapDrawable) || (bitmap = ((BitmapDrawable) fVar.u.getDrawable()).getBitmap()) == null) {
                iJ = 0;
            } else {
                iJ = fVar.j(bitmap.getWidth(), bitmap.getHeight());
                fVar.u.setScaleType(bitmap.getWidth() >= bitmap.getHeight() ? ImageView.ScaleType.FIT_XY : ImageView.ScaleType.FIT_CENTER);
            }
            int iK = fVar.k(fVar.g());
            int size = fVar.F.size();
            int size2 = gVar.d() ? DesugarCollections.unmodifiableList(gVar.u).size() * fVar.N : 0;
            if (size > 0) {
                size2 += fVar.P;
            }
            int iMin = Math.min(size2, fVar.O);
            if (!fVar.f3180d0) {
                iMin = 0;
            }
            int iMax = Math.max(iJ, iMin) + iK;
            Rect rect = new Rect();
            decorView.getWindowVisibleDisplayFrame(rect);
            int iHeight = rect.height() - (fVar.f3202s.getMeasuredHeight() - fVar.f3203t.getMeasuredHeight());
            if (iJ <= 0 || iMax > iHeight) {
                if (fVar.f3208z.getMeasuredHeight() + fVar.D.getLayoutParams().height >= fVar.f3203t.getMeasuredHeight()) {
                    fVar.u.setVisibility(8);
                }
                iMax = iMin + iK;
                iJ = 0;
            } else {
                fVar.u.setVisibility(0);
                f.l(iJ, fVar.u);
            }
            if (!fVar.g() || iMax > iHeight) {
                fVar.A.setVisibility(8);
            } else {
                fVar.A.setVisibility(0);
            }
            fVar.r(fVar.A.getVisibility() == 0);
            int iK2 = fVar.k(fVar.A.getVisibility() == 0);
            int iMax2 = Math.max(iJ, iMin) + iK2;
            if (iMax2 > iHeight) {
                iMin -= iMax2 - iHeight;
            } else {
                iHeight = iMax2;
            }
            fVar.f3208z.clearAnimation();
            fVar.D.clearAnimation();
            fVar.f3203t.clearAnimation();
            boolean z10 = this.f3213a;
            if (z10) {
                fVar.f(iK2, fVar.f3208z);
                fVar.f(iMin, fVar.D);
                fVar.f(iHeight, fVar.f3203t);
            } else {
                f.l(iK2, fVar.f3208z);
                f.l(iMin, fVar.D);
                f.l(iHeight, fVar.f3203t);
            }
            f.l(rect.height(), fVar.f3201r);
            List listUnmodifiableList = DesugarCollections.unmodifiableList(gVar.u);
            if (listUnmodifiableList.isEmpty()) {
                fVar.F.clear();
                fVar.E.notifyDataSetChanged();
                return;
            }
            if (new HashSet(fVar.F).equals(new HashSet(listUnmodifiableList))) {
                fVar.E.notifyDataSetChanged();
                return;
            }
            if (z10) {
                OverlayListView overlayListView = fVar.D;
                m mVar = fVar.E;
                map = new HashMap();
                int firstVisiblePosition = overlayListView.getFirstVisiblePosition();
                for (int i11 = 0; i11 < overlayListView.getChildCount(); i11++) {
                    w.g item = mVar.getItem(firstVisiblePosition + i11);
                    View childAt = overlayListView.getChildAt(i11);
                    map.put(item, new Rect(childAt.getLeft(), childAt.getTop(), childAt.getRight(), childAt.getBottom()));
                }
            } else {
                map = null;
            }
            if (z10) {
                Context context = fVar.j;
                OverlayListView overlayListView2 = fVar.D;
                m mVar2 = fVar.E;
                map2 = new HashMap();
                int firstVisiblePosition2 = overlayListView2.getFirstVisiblePosition();
                for (int i12 = 0; i12 < overlayListView2.getChildCount(); i12++) {
                    w.g item2 = mVar2.getItem(firstVisiblePosition2 + i12);
                    View childAt2 = overlayListView2.getChildAt(i12);
                    Bitmap bitmapCreateBitmap = Bitmap.createBitmap(childAt2.getWidth(), childAt2.getHeight(), Bitmap.Config.ARGB_8888);
                    childAt2.draw(new Canvas(bitmapCreateBitmap));
                    map2.put(item2, new BitmapDrawable(context.getResources(), bitmapCreateBitmap));
                }
            } else {
                map2 = null;
            }
            ArrayList arrayList = fVar.F;
            HashSet hashSet = new HashSet(listUnmodifiableList);
            hashSet.removeAll(arrayList);
            fVar.G = hashSet;
            HashSet hashSet2 = new HashSet(fVar.F);
            hashSet2.removeAll(listUnmodifiableList);
            fVar.H = hashSet2;
            fVar.F.addAll(0, fVar.G);
            fVar.F.removeAll(fVar.H);
            fVar.E.notifyDataSetChanged();
            if (z10 && fVar.f3180d0) {
                if (fVar.H.size() + fVar.G.size() > 0) {
                    fVar.D.setEnabled(false);
                    fVar.D.requestLayout();
                    fVar.f3181e0 = true;
                    fVar.D.getViewTreeObserver().addOnGlobalLayoutListener(new androidx.mediarouter.app.g(fVar, map, map2));
                    return;
                }
            }
            fVar.G = null;
            fVar.H = null;
        }
    }

    public class g extends Animation {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ int f3215a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ int f3216b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ View f3217c;

        public g(View view, int i10, int i11) {
            this.f3215a = i10;
            this.f3216b = i11;
            this.f3217c = view;
        }

        @Override // android.view.animation.Animation
        public final void applyTransformation(float f10, Transformation transformation) {
            int i10 = this.f3216b;
            int i11 = this.f3215a;
            f.l(i11 - ((int) ((i11 - i10) * f10)), this.f3217c);
        }
    }

    public final class h implements View.OnClickListener {
        public h() {
        }

        @Override // android.view.View.OnClickListener
        public final void onClick(View view) {
            int i10;
            PlaybackStateCompat playbackStateCompat;
            f fVar = f.this;
            Context context = fVar.j;
            AccessibilityManager accessibilityManager = fVar.f3195m0;
            int id2 = view.getId();
            if (id2 == 16908313 || id2 == 16908314) {
                if (fVar.f3187i.f()) {
                    w wVar = fVar.f3183g;
                    i10 = id2 == 16908313 ? 2 : 1;
                    wVar.getClass();
                    w.h(i10);
                }
                fVar.dismiss();
                return;
            }
            if (id2 != R.id.mr_control_playback_ctrl) {
                if (id2 == R.id.mr_close) {
                    fVar.dismiss();
                    return;
                }
                return;
            }
            MediaControllerCompat mediaControllerCompat = fVar.R;
            if (mediaControllerCompat == null || (playbackStateCompat = fVar.T) == null) {
                return;
            }
            int i11 = 0;
            i10 = playbackStateCompat.f1213a != 3 ? 0 : 1;
            if (i10 != 0 && (playbackStateCompat.f1217e & 514) != 0) {
                ((MediaControllerCompat.d) mediaControllerCompat.f1162a.a()).f1177a.pause();
                i11 = R.string.mr_controller_pause;
            } else if (i10 != 0 && (playbackStateCompat.f1217e & 1) != 0) {
                ((MediaControllerCompat.d) mediaControllerCompat.f1162a.a()).f1177a.stop();
                i11 = R.string.mr_controller_stop;
            } else if (i10 == 0 && (playbackStateCompat.f1217e & 516) != 0) {
                ((MediaControllerCompat.d) mediaControllerCompat.f1162a.a()).f1177a.play();
                i11 = R.string.mr_controller_play;
            }
            if (accessibilityManager == null || !accessibilityManager.isEnabled() || i11 == 0) {
                return;
            }
            AccessibilityEvent accessibilityEventObtain = AccessibilityEvent.obtain(16384);
            accessibilityEventObtain.setPackageName(context.getPackageName());
            accessibilityEventObtain.setClassName(h.class.getName());
            accessibilityEventObtain.getText().add(context.getString(i11));
            accessibilityManager.sendAccessibilityEvent(accessibilityEventObtain);
        }
    }

    public class i extends AsyncTask<Void, Void, Bitmap> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Bitmap f3219a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Uri f3220b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f3221c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public long f3222d;

        public i() {
            MediaDescriptionCompat mediaDescriptionCompat = f.this.U;
            Bitmap bitmap = mediaDescriptionCompat == null ? null : mediaDescriptionCompat.f1146e;
            if (bitmap != null && bitmap.isRecycled()) {
                Log.w("MediaRouteCtrlDialog", "Can't fetch the given art bitmap because it's already recycled.");
                bitmap = null;
            }
            this.f3219a = bitmap;
            MediaDescriptionCompat mediaDescriptionCompat2 = f.this.U;
            this.f3220b = mediaDescriptionCompat2 != null ? mediaDescriptionCompat2.f1147f : null;
        }

        public final BufferedInputStream a(Uri uri) throws IOException {
            InputStream inputStreamOpenInputStream;
            String lowerCase = uri.getScheme().toLowerCase();
            if ("android.resource".equals(lowerCase) || "content".equals(lowerCase) || "file".equals(lowerCase)) {
                inputStreamOpenInputStream = f.this.j.getContentResolver().openInputStream(uri);
            } else {
                URLConnection uRLConnectionOpenConnection = new URL(uri.toString()).openConnection();
                int i10 = f.o0;
                uRLConnectionOpenConnection.setConnectTimeout(i10);
                uRLConnectionOpenConnection.setReadTimeout(i10);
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
            Bitmap bitmapDecodeStream = this.f3219a;
            if (bitmapDecodeStream == null) {
                Uri uri = this.f3220b;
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
                                        options.inSampleSize = Math.max(1, Integer.highestOneBit(options.outHeight / f.this.j(options.outWidth, options.outHeight)));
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
                this.f3221c = DesugarCollections.unmodifiableList(list).isEmpty() ? 0 : ((r1.b.d) DesugarCollections.unmodifiableList(list).get(0)).f31887d;
            }
            return bitmapDecodeStream;
        }

        @Override // android.os.AsyncTask
        public final void onPostExecute(Bitmap bitmap) {
            Bitmap bitmap2 = bitmap;
            f fVar = f.this;
            fVar.V = null;
            Bitmap bitmap3 = fVar.W;
            Bitmap bitmap4 = this.f3219a;
            boolean zEquals = Objects.equals(bitmap3, bitmap4);
            Uri uri = this.f3220b;
            if (zEquals && Objects.equals(fVar.X, uri)) {
                return;
            }
            fVar.W = bitmap4;
            fVar.Z = bitmap2;
            fVar.X = uri;
            fVar.f3177a0 = this.f3221c;
            fVar.Y = true;
            fVar.n(SystemClock.uptimeMillis() - this.f3222d > 120);
        }

        @Override // android.os.AsyncTask
        public final void onPreExecute() {
            this.f3222d = SystemClock.uptimeMillis();
            f fVar = f.this;
            fVar.Y = false;
            fVar.Z = null;
            fVar.f3177a0 = 0;
        }
    }

    public final class j extends MediaControllerCompat.a {
        public j() {
        }

        @Override // android.support.v4.media.session.MediaControllerCompat.a
        public final void a(MediaMetadataCompat mediaMetadataCompat) {
            MediaDescriptionCompat mediaDescriptionCompatA = mediaMetadataCompat == null ? null : mediaMetadataCompat.a();
            f fVar = f.this;
            fVar.U = mediaDescriptionCompatA;
            fVar.o();
            fVar.n(false);
        }

        @Override // android.support.v4.media.session.MediaControllerCompat.a
        public final void b(PlaybackStateCompat playbackStateCompat) {
            f fVar = f.this;
            fVar.T = playbackStateCompat;
            fVar.n(false);
        }

        @Override // android.support.v4.media.session.MediaControllerCompat.a
        public final void c() {
            f fVar = f.this;
            MediaControllerCompat mediaControllerCompat = fVar.R;
            if (mediaControllerCompat != null) {
                mediaControllerCompat.c(fVar.S);
                fVar.R = null;
            }
        }
    }

    public final class k extends w.a {
        public k() {
        }

        @Override // androidx.mediarouter.media.w.a
        public final void e(w wVar, w.g gVar) {
            f.this.n(true);
        }

        @Override // androidx.mediarouter.media.w.a
        public final void i() {
            f.this.n(false);
        }

        @Override // androidx.mediarouter.media.w.a
        public final void k(w.g gVar) {
            f fVar = f.this;
            SeekBar seekBar = (SeekBar) fVar.Q.get(gVar);
            int i10 = gVar.f3623o;
            int i11 = f.o0;
            if (seekBar == null || fVar.L == gVar) {
                return;
            }
            seekBar.setProgress(i10);
        }
    }

    public class l implements SeekBar.OnSeekBarChangeListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final a f3226a = new a();

        public class a implements Runnable {
            public a() {
            }

            @Override // java.lang.Runnable
            public final void run() {
                f fVar = f.this;
                if (fVar.L != null) {
                    fVar.L = null;
                    if (fVar.f3178b0) {
                        fVar.n(fVar.f3179c0);
                    }
                }
            }
        }

        public l() {
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public final void onProgressChanged(SeekBar seekBar, int i10, boolean z10) {
            if (z10) {
                w.g gVar = (w.g) seekBar.getTag();
                int i11 = f.o0;
                gVar.i(i10);
            }
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public final void onStartTrackingTouch(SeekBar seekBar) {
            f fVar = f.this;
            if (fVar.L != null) {
                fVar.J.removeCallbacks(this.f3226a);
            }
            fVar.L = (w.g) seekBar.getTag();
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public final void onStopTrackingTouch(SeekBar seekBar) {
            f.this.J.postDelayed(this.f3226a, 500L);
        }
    }

    public class m extends ArrayAdapter<w.g> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final float f3229a;

        public m(Context context, ArrayList arrayList) {
            super(context, 0, arrayList);
            this.f3229a = q.c(context);
        }

        @Override // android.widget.ArrayAdapter, android.widget.Adapter
        public final View getView(int i10, View view, ViewGroup viewGroup) {
            f fVar = f.this;
            if (view == null) {
                view = LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.mr_controller_volume_item, viewGroup, false);
            } else {
                f.l(fVar.N, (LinearLayout) view.findViewById(R.id.volume_item_container));
                View viewFindViewById = view.findViewById(R.id.mr_volume_item_icon);
                ViewGroup.LayoutParams layoutParams = viewFindViewById.getLayoutParams();
                int i11 = fVar.M;
                layoutParams.width = i11;
                layoutParams.height = i11;
                viewFindViewById.setLayoutParams(layoutParams);
            }
            w.g item = getItem(i10);
            if (item != null) {
                boolean z10 = item.f3616g;
                TextView textView = (TextView) view.findViewById(R.id.mr_name);
                textView.setEnabled(z10);
                textView.setText(item.f3613d);
                MediaRouteVolumeSlider mediaRouteVolumeSlider = (MediaRouteVolumeSlider) view.findViewById(R.id.mr_volume_slider);
                Context context = viewGroup.getContext();
                OverlayListView overlayListView = fVar.D;
                int iB = q.b(context);
                int iAlpha = Color.alpha(iB);
                int i12 = SnappyFramed.STREAM_IDENTIFIER_FLAG;
                if (iAlpha != 255) {
                    iB = l0.a.g(iB, ((Integer) overlayListView.getTag()).intValue());
                }
                mediaRouteVolumeSlider.a(iB, iB);
                mediaRouteVolumeSlider.setTag(item);
                fVar.Q.put(item, mediaRouteVolumeSlider);
                mediaRouteVolumeSlider.b(!z10);
                mediaRouteVolumeSlider.setEnabled(z10);
                if (z10) {
                    if (fVar.f3207y && item.f3622n == 1) {
                        mediaRouteVolumeSlider.setMax(item.f3624p);
                        mediaRouteVolumeSlider.setProgress(item.f3623o);
                        mediaRouteVolumeSlider.setOnSeekBarChangeListener(fVar.K);
                    } else {
                        mediaRouteVolumeSlider.setMax(100);
                        mediaRouteVolumeSlider.setProgress(100);
                        mediaRouteVolumeSlider.setEnabled(false);
                    }
                }
                ImageView imageView = (ImageView) view.findViewById(R.id.mr_volume_item_icon);
                if (!z10) {
                    i12 = (int) (this.f3229a * 255.0f);
                }
                imageView.setAlpha(i12);
                ((LinearLayout) view.findViewById(R.id.volume_item_container)).setVisibility(fVar.I.contains(item) ? 4 : 0);
                HashSet hashSet = fVar.G;
                if (hashSet != null && hashSet.contains(item)) {
                    AlphaAnimation alphaAnimation = new AlphaAnimation(0.0f, 0.0f);
                    alphaAnimation.setDuration(0L);
                    alphaAnimation.setFillEnabled(true);
                    alphaAnimation.setFillAfter(true);
                    view.clearAnimation();
                    view.startAnimation(alphaAnimation);
                }
            }
            return view;
        }

        @Override // android.widget.BaseAdapter, android.widget.ListAdapter
        public final boolean isEnabled(int i10) {
            return false;
        }
    }

    static {
        Log.isLoggable("MediaRouteCtrlDialog", 3);
        o0 = (int) TimeUnit.SECONDS.toMillis(30L);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public f(Context context) {
        ContextThemeWrapper contextThemeWrapperA = q.a(context, true);
        int iG = q.g(R.attr.mediaRouteTheme, contextThemeWrapperA);
        super(contextThemeWrapperA, iG == 0 ? q.e(contextThemeWrapperA) : iG);
        this.f3207y = true;
        this.f3197n0 = new a();
        Context context2 = getContext();
        this.j = context2;
        this.S = new j();
        this.f3183g = w.c(context2);
        this.f3185h = new k();
        this.f3187i = w.e();
        m(w.d());
        this.P = context2.getResources().getDimensionPixelSize(R.dimen.mr_controller_volume_group_list_padding_top);
        this.f3195m0 = (AccessibilityManager) context2.getSystemService("accessibility");
        this.f3191k0 = AnimationUtils.loadInterpolator(contextThemeWrapperA, R.interpolator.mr_linear_out_slow_in);
        this.f3193l0 = AnimationUtils.loadInterpolator(contextThemeWrapperA, R.interpolator.mr_fast_out_slow_in);
        new AccelerateDecelerateInterpolator();
    }

    public static void l(int i10, View view) {
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        layoutParams.height = i10;
        view.setLayoutParams(layoutParams);
    }

    public final void f(int i10, View view) {
        g gVar = new g(view, view.getLayoutParams().height, i10);
        gVar.setDuration(this.f3184g0);
        gVar.setInterpolator(this.f3189j0);
        view.startAnimation(gVar);
    }

    public final boolean g() {
        return (this.U == null && this.T == null) ? false : true;
    }

    public final void h(boolean z10) {
        HashSet hashSet;
        int firstVisiblePosition = this.D.getFirstVisiblePosition();
        for (int i10 = 0; i10 < this.D.getChildCount(); i10++) {
            View childAt = this.D.getChildAt(i10);
            w.g item = this.E.getItem(firstVisiblePosition + i10);
            if (!z10 || (hashSet = this.G) == null || !hashSet.contains(item)) {
                ((LinearLayout) childAt.findViewById(R.id.volume_item_container)).setVisibility(0);
                AnimationSet animationSet = new AnimationSet(true);
                AlphaAnimation alphaAnimation = new AlphaAnimation(1.0f, 1.0f);
                alphaAnimation.setDuration(0L);
                animationSet.addAnimation(alphaAnimation);
                new TranslateAnimation(0.0f, 0.0f, 0.0f, 0.0f).setDuration(0L);
                animationSet.setFillAfter(true);
                animationSet.setFillEnabled(true);
                childAt.clearAnimation();
                childAt.startAnimation(animationSet);
            }
        }
        ArrayList arrayList = this.D.f3141a;
        int size = arrayList.size();
        int i11 = 0;
        while (i11 < size) {
            Object obj = arrayList.get(i11);
            i11++;
            OverlayListView.a aVar = (OverlayListView.a) obj;
            aVar.j = true;
            aVar.f3151k = true;
            androidx.mediarouter.app.c cVar = aVar.f3152l;
            if (cVar != null) {
                f fVar = cVar.f3174b;
                fVar.I.remove(cVar.f3173a);
                fVar.E.notifyDataSetChanged();
            }
        }
        if (z10) {
            return;
        }
        i(false);
    }

    public final void i(boolean z10) {
        this.G = null;
        this.H = null;
        this.f3181e0 = false;
        if (this.f3182f0) {
            this.f3182f0 = false;
            q(z10);
        }
        this.D.setEnabled(true);
    }

    public final int j(int i10, int i11) {
        return i10 >= i11 ? (int) (((this.f3194m * i11) / i10) + 0.5f) : (int) (((this.f3194m * 9.0f) / 16.0f) + 0.5f);
    }

    public final int k(boolean z10) {
        if (!z10 && this.B.getVisibility() != 0) {
            return 0;
        }
        int paddingBottom = this.f3208z.getPaddingBottom() + this.f3208z.getPaddingTop();
        if (z10) {
            paddingBottom += this.A.getMeasuredHeight();
        }
        if (this.B.getVisibility() == 0) {
            paddingBottom += this.B.getMeasuredHeight();
        }
        return (z10 && this.B.getVisibility() == 0) ? this.C.getMeasuredHeight() + paddingBottom : paddingBottom;
    }

    public final void m(MediaSessionCompat.Token token) {
        MediaMetadataCompat mediaMetadataCompatCreateFromParcel;
        MediaControllerCompat mediaControllerCompat = this.R;
        j jVar = this.S;
        if (mediaControllerCompat != null) {
            mediaControllerCompat.c(jVar);
            this.R = null;
        }
        if (token != null && this.f3192l) {
            MediaControllerCompat mediaControllerCompat2 = new MediaControllerCompat(this.j, token);
            this.R = mediaControllerCompat2;
            mediaControllerCompat2.b(jVar);
            MediaMetadata metadata = this.R.f1162a.f1164a.getMetadata();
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
            this.U = mediaMetadataCompatCreateFromParcel != null ? mediaMetadataCompatCreateFromParcel.a() : null;
            this.T = this.R.a();
            o();
            n(false);
        }
    }

    /* JADX WARN: Code duplicated, block: B:102:0x017f  */
    /* JADX WARN: Code duplicated, block: B:105:0x0186  */
    /* JADX WARN: Code duplicated, block: B:70:0x0111  */
    /* JADX WARN: Code duplicated, block: B:71:0x0113  */
    /* JADX WARN: Code duplicated, block: B:74:0x011c  */
    /* JADX WARN: Code duplicated, block: B:75:0x011e  */
    /* JADX WARN: Code duplicated, block: B:78:0x0127  */
    /* JADX WARN: Code duplicated, block: B:84:0x0132  */
    /* JADX WARN: Code duplicated, block: B:90:0x014f A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:91:0x0151  */
    /* JADX WARN: Code duplicated, block: B:94:0x0163 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:95:0x0165  */
    /* JADX WARN: Code duplicated, block: B:98:0x0177  */
    public final void n(boolean z10) {
        boolean z11;
        boolean z12;
        int i10;
        int i11;
        PlaybackStateCompat playbackStateCompat;
        int i12;
        boolean z13;
        Context context;
        int i13;
        int i14;
        boolean z14 = true;
        if (this.L != null) {
            this.f3178b0 = true;
            this.f3179c0 = z10 | this.f3179c0;
            return;
        }
        this.f3178b0 = false;
        this.f3179c0 = false;
        w.g gVar = this.f3187i;
        if (!gVar.f() || gVar.c()) {
            dismiss();
            return;
        }
        if (this.f3190k) {
            this.f3206x.setText(gVar.f3613d);
            this.f3196n.setVisibility(gVar.f3618i ? 0 : 8);
            if (this.Y) {
                Bitmap bitmap = this.Z;
                if (bitmap == null || !bitmap.isRecycled()) {
                    this.u.setImageBitmap(this.Z);
                    this.u.setBackgroundColor(this.f3177a0);
                } else {
                    Log.w("MediaRouteCtrlDialog", "Can't set artwork image with recycled bitmap: " + this.Z);
                }
                this.Y = false;
                this.Z = null;
                this.f3177a0 = 0;
            }
            if (!this.f3207y || gVar.f3622n != 1) {
                this.B.setVisibility(8);
            } else if (this.B.getVisibility() == 8) {
                this.B.setVisibility(0);
                this.J.setMax(gVar.f3624p);
                this.J.setProgress(gVar.f3623o);
                this.f3200q.setVisibility(gVar.d() ? 0 : 8);
            }
            if (g()) {
                MediaDescriptionCompat mediaDescriptionCompat = this.U;
                CharSequence charSequence = mediaDescriptionCompat == null ? null : mediaDescriptionCompat.f1143b;
                boolean zIsEmpty = TextUtils.isEmpty(charSequence);
                MediaDescriptionCompat mediaDescriptionCompat2 = this.U;
                CharSequence charSequence2 = mediaDescriptionCompat2 != null ? mediaDescriptionCompat2.f1144c : null;
                boolean zIsEmpty2 = TextUtils.isEmpty(charSequence2);
                if (gVar.f3625q != -1) {
                    this.f3204v.setText(R.string.mr_controller_casting_screen);
                } else {
                    PlaybackStateCompat playbackStateCompat2 = this.T;
                    if (playbackStateCompat2 == null || playbackStateCompat2.f1213a == 0) {
                        this.f3204v.setText(R.string.mr_controller_no_media_selected);
                    } else {
                        if (zIsEmpty && zIsEmpty2) {
                            this.f3204v.setText(R.string.mr_controller_no_info_available);
                        } else {
                            if (zIsEmpty) {
                                z11 = false;
                            } else {
                                this.f3204v.setText(charSequence);
                                z11 = true;
                            }
                            if (zIsEmpty2) {
                                z12 = false;
                            } else {
                                this.f3205w.setText(charSequence2);
                                z12 = true;
                            }
                        }
                        TextView textView = this.f3204v;
                        if (z11) {
                            i10 = 0;
                        } else {
                            i10 = 8;
                        }
                        textView.setVisibility(i10);
                        TextView textView2 = this.f3205w;
                        if (z12) {
                            i11 = 0;
                        } else {
                            i11 = 8;
                        }
                        textView2.setVisibility(i11);
                        playbackStateCompat = this.T;
                        if (playbackStateCompat != null) {
                            i12 = playbackStateCompat.f1213a;
                            if (i12 != 6 || i12 == 3) {
                                z13 = true;
                            } else {
                                z13 = false;
                            }
                            context = this.f3199p.getContext();
                            if (!z13 && (this.T.f1217e & 514) != 0) {
                                i13 = R.attr.mediaRoutePauseDrawable;
                                i14 = R.string.mr_controller_pause;
                            } else if (!z13 && (this.T.f1217e & 1) != 0) {
                                i13 = R.attr.mediaRouteStopDrawable;
                                i14 = R.string.mr_controller_stop;
                            } else if (!z13 || (this.T.f1217e & 516) == 0) {
                                z14 = false;
                                i13 = 0;
                                i14 = 0;
                            } else {
                                i13 = R.attr.mediaRoutePlayDrawable;
                                i14 = R.string.mr_controller_play;
                            }
                            this.f3199p.setVisibility(z14 ? 0 : 8);
                            if (z14) {
                                this.f3199p.setImageResource(q.g(i13, context));
                                this.f3199p.setContentDescription(context.getResources().getText(i14));
                            }
                        }
                    }
                }
                z11 = true;
                z12 = false;
                TextView textView3 = this.f3204v;
                if (z11) {
                    i10 = 0;
                } else {
                    i10 = 8;
                }
                textView3.setVisibility(i10);
                TextView textView4 = this.f3205w;
                if (z12) {
                    i11 = 0;
                } else {
                    i11 = 8;
                }
                textView4.setVisibility(i11);
                playbackStateCompat = this.T;
                if (playbackStateCompat != null) {
                    i12 = playbackStateCompat.f1213a;
                    if (i12 != 6) {
                        z13 = true;
                    } else {
                        z13 = true;
                    }
                    context = this.f3199p.getContext();
                    if (!z13) {
                        if (!z13) {
                            if (z13) {
                                z14 = false;
                                i13 = 0;
                                i14 = 0;
                            } else {
                                z14 = false;
                                i13 = 0;
                                i14 = 0;
                            }
                        } else if (z13) {
                            z14 = false;
                            i13 = 0;
                            i14 = 0;
                        } else {
                            z14 = false;
                            i13 = 0;
                            i14 = 0;
                        }
                    } else if (!z13) {
                        if (z13) {
                            z14 = false;
                            i13 = 0;
                            i14 = 0;
                        } else {
                            z14 = false;
                            i13 = 0;
                            i14 = 0;
                        }
                    } else if (z13) {
                        z14 = false;
                        i13 = 0;
                        i14 = 0;
                    } else {
                        z14 = false;
                        i13 = 0;
                        i14 = 0;
                    }
                    this.f3199p.setVisibility(z14 ? 0 : 8);
                    if (z14) {
                        this.f3199p.setImageResource(q.g(i13, context));
                        this.f3199p.setContentDescription(context.getResources().getText(i14));
                    }
                }
            }
            q(z10);
        }
    }

    public final void o() {
        MediaDescriptionCompat mediaDescriptionCompat = this.U;
        Bitmap bitmap = mediaDescriptionCompat == null ? null : mediaDescriptionCompat.f1146e;
        Uri uri = mediaDescriptionCompat != null ? mediaDescriptionCompat.f1147f : null;
        i iVar = this.V;
        Bitmap bitmap2 = iVar == null ? this.W : iVar.f3219a;
        Uri uri2 = iVar == null ? this.X : iVar.f3220b;
        if (bitmap2 == bitmap) {
            if (bitmap2 != null) {
                return;
            }
            if (uri2 != null && uri2.equals(uri)) {
                return;
            }
            if (uri2 == null && uri == null) {
                return;
            }
        }
        i iVar2 = this.V;
        if (iVar2 != null) {
            iVar2.cancel(true);
        }
        i iVar3 = new i();
        this.V = iVar3;
        iVar3.execute(new Void[0]);
    }

    @Override // android.app.Dialog, android.view.Window.Callback
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        this.f3192l = true;
        this.f3183g.a(v.f3534c, this.f3185h, 2);
        m(w.d());
    }

    @Override // androidx.appcompat.app.g, androidx.appcompat.app.w, e.k, android.app.Dialog
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        getWindow().setBackgroundDrawableResource(android.R.color.transparent);
        setContentView(R.layout.mr_controller_material_dialog_b);
        findViewById(android.R.id.button3).setVisibility(8);
        h hVar = new h();
        FrameLayout frameLayout = (FrameLayout) findViewById(R.id.mr_expandable_area);
        this.f3201r = frameLayout;
        frameLayout.setOnClickListener(new b());
        LinearLayout linearLayout = (LinearLayout) findViewById(R.id.mr_dialog_area);
        this.f3202s = linearLayout;
        linearLayout.setOnClickListener(new c());
        Context context = this.j;
        int iF = q.f(R.attr.colorPrimary, context);
        if (l0.a.d(iF, q.f(android.R.attr.colorBackground, context)) < 3.0d) {
            iF = q.f(R.attr.colorAccent, context);
        }
        Button button = (Button) findViewById(android.R.id.button2);
        this.f3196n = button;
        button.setText(R.string.mr_controller_disconnect);
        this.f3196n.setTextColor(iF);
        this.f3196n.setOnClickListener(hVar);
        Button button2 = (Button) findViewById(android.R.id.button1);
        this.f3198o = button2;
        button2.setText(R.string.mr_controller_stop_casting);
        this.f3198o.setTextColor(iF);
        this.f3198o.setOnClickListener(hVar);
        this.f3206x = (TextView) findViewById(R.id.mr_name);
        ((ImageButton) findViewById(R.id.mr_close)).setOnClickListener(hVar);
        this.f3203t = (FrameLayout) findViewById(R.id.mr_default_control);
        d dVar = new d();
        ImageView imageView = (ImageView) findViewById(R.id.mr_art);
        this.u = imageView;
        imageView.setOnClickListener(dVar);
        findViewById(R.id.mr_control_title_container).setOnClickListener(dVar);
        this.f3208z = (LinearLayout) findViewById(R.id.mr_media_main_control);
        this.C = findViewById(R.id.mr_control_divider);
        this.A = (RelativeLayout) findViewById(R.id.mr_playback_control);
        this.f3204v = (TextView) findViewById(R.id.mr_control_title);
        this.f3205w = (TextView) findViewById(R.id.mr_control_subtitle);
        ImageButton imageButton = (ImageButton) findViewById(R.id.mr_control_playback_ctrl);
        this.f3199p = imageButton;
        imageButton.setOnClickListener(hVar);
        LinearLayout linearLayout2 = (LinearLayout) findViewById(R.id.mr_volume_control);
        this.B = linearLayout2;
        linearLayout2.setVisibility(8);
        SeekBar seekBar = (SeekBar) findViewById(R.id.mr_volume_slider);
        this.J = seekBar;
        w.g gVar = this.f3187i;
        seekBar.setTag(gVar);
        l lVar = new l();
        this.K = lVar;
        this.J.setOnSeekBarChangeListener(lVar);
        this.D = (OverlayListView) findViewById(R.id.mr_volume_group_list);
        this.F = new ArrayList();
        m mVar = new m(this.D.getContext(), this.F);
        this.E = mVar;
        this.D.setAdapter((ListAdapter) mVar);
        this.I = new HashSet();
        LinearLayout linearLayout3 = this.f3208z;
        OverlayListView overlayListView = this.D;
        boolean zD = gVar.d();
        int iF2 = q.f(R.attr.colorPrimary, context);
        int iF3 = q.f(R.attr.colorPrimaryDark, context);
        if (zD && q.b(context) == -570425344) {
            iF3 = iF2;
            iF2 = -1;
        }
        linearLayout3.setBackgroundColor(iF2);
        overlayListView.setBackgroundColor(iF3);
        linearLayout3.setTag(Integer.valueOf(iF2));
        overlayListView.setTag(Integer.valueOf(iF3));
        MediaRouteVolumeSlider mediaRouteVolumeSlider = (MediaRouteVolumeSlider) this.J;
        LinearLayout linearLayout4 = this.f3208z;
        int iB = q.b(context);
        if (Color.alpha(iB) != 255) {
            iB = l0.a.g(iB, ((Integer) linearLayout4.getTag()).intValue());
        }
        mediaRouteVolumeSlider.a(iB, iB);
        HashMap map = new HashMap();
        this.Q = map;
        map.put(gVar, this.J);
        MediaRouteExpandCollapseButton mediaRouteExpandCollapseButton = (MediaRouteExpandCollapseButton) findViewById(R.id.mr_group_expand_collapse);
        this.f3200q = mediaRouteExpandCollapseButton;
        mediaRouteExpandCollapseButton.f3135i = new e();
        this.f3189j0 = this.f3180d0 ? this.f3191k0 : this.f3193l0;
        this.f3184g0 = context.getResources().getInteger(R.integer.mr_controller_volume_group_list_animation_duration_ms);
        this.f3186h0 = context.getResources().getInteger(R.integer.mr_controller_volume_group_list_fade_in_duration_ms);
        this.f3188i0 = context.getResources().getInteger(R.integer.mr_controller_volume_group_list_fade_out_duration_ms);
        this.f3190k = true;
        p();
    }

    @Override // android.app.Dialog, android.view.Window.Callback
    public final void onDetachedFromWindow() {
        this.f3183g.g(this.f3185h);
        m(null);
        this.f3192l = false;
        super.onDetachedFromWindow();
    }

    @Override // androidx.appcompat.app.g, android.app.Dialog, android.view.KeyEvent.Callback
    public final boolean onKeyDown(int i10, KeyEvent keyEvent) {
        if (i10 != 25 && i10 != 24) {
            return super.onKeyDown(i10, keyEvent);
        }
        this.f3187i.j(i10 == 25 ? -1 : 1);
        return true;
    }

    @Override // androidx.appcompat.app.g, android.app.Dialog, android.view.KeyEvent.Callback
    public final boolean onKeyUp(int i10, KeyEvent keyEvent) {
        if (i10 == 25 || i10 == 24) {
            return true;
        }
        return super.onKeyUp(i10, keyEvent);
    }

    public final void p() {
        Context context = this.j;
        int iA = androidx.mediarouter.app.k.a(context);
        getWindow().setLayout(iA, -2);
        View decorView = getWindow().getDecorView();
        this.f3194m = (iA - decorView.getPaddingLeft()) - decorView.getPaddingRight();
        Resources resources = context.getResources();
        this.M = resources.getDimensionPixelSize(R.dimen.mr_controller_volume_group_list_item_icon_size);
        this.N = resources.getDimensionPixelSize(R.dimen.mr_controller_volume_group_list_item_height);
        this.O = resources.getDimensionPixelSize(R.dimen.mr_controller_volume_group_list_max_height);
        this.W = null;
        this.X = null;
        o();
        n(false);
    }

    public final void q(boolean z10) {
        this.f3203t.requestLayout();
        this.f3203t.getViewTreeObserver().addOnGlobalLayoutListener(new ViewTreeObserverOnGlobalLayoutListenerC0028f(z10));
    }

    public final void r(boolean z10) {
        int i10 = 0;
        this.C.setVisibility((this.B.getVisibility() == 0 && z10) ? 0 : 8);
        LinearLayout linearLayout = this.f3208z;
        if (this.B.getVisibility() == 8 && !z10) {
            i10 = 8;
        }
        linearLayout.setVisibility(i10);
    }
}
