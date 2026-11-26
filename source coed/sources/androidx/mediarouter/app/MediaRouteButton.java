package androidx.mediarouter.app;

import android.R;
import android.app.Activity;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.pm.ActivityInfo;
import android.content.pm.ApplicationInfo;
import android.content.pm.ResolveInfo;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.drawable.AnimationDrawable;
import android.graphics.drawable.Drawable;
import android.os.AsyncTask;
import android.os.Bundle;
import android.text.TextUtils;
import android.util.Log;
import android.util.SparseArray;
import android.view.ContextThemeWrapper;
import android.view.View;
import androidx.appcompat.widget.w0;
import androidx.fragment.app.FragmentActivity;
import androidx.fragment.app.FragmentManager;
import androidx.mediarouter.media.n0;
import androidx.mediarouter.media.v;
import androidx.mediarouter.media.w;
import java.util.ArrayList;
import java.util.Iterator;
import t0.i0;

/* JADX INFO: loaded from: classes.dex */
public class MediaRouteButton extends View {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static a f3105p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final SparseArray<Drawable.ConstantState> f3106q = new SparseArray<>(2);

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final int[] f3107r = {R.attr.state_checked};

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final int[] f3108s = {R.attr.state_checkable};

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final w f3109a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final b f3110b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public v f3111c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public j f3112d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f3113e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f3114f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public c f3115g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Drawable f3116h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f3117i;
    public int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ColorStateList f3118k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final int f3119l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f3120m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f3121n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f3122o;

    public static final class a extends BroadcastReceiver {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Context f3123a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public boolean f3124b = true;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final ArrayList f3125c = new ArrayList();

        public a(Context context) {
            this.f3123a = context;
        }

        @Override // android.content.BroadcastReceiver
        public final void onReceive(Context context, Intent intent) {
            if ("android.net.conn.CONNECTIVITY_CHANGE".equals(intent.getAction())) {
                int i10 = 0;
                boolean z10 = !intent.getBooleanExtra("noConnectivity", false);
                if (this.f3124b != z10) {
                    this.f3124b = z10;
                    ArrayList arrayList = this.f3125c;
                    int size = arrayList.size();
                    while (i10 < size) {
                        Object obj = arrayList.get(i10);
                        i10++;
                        ((MediaRouteButton) obj).c();
                    }
                }
            }
        }
    }

    public final class b extends w.a {
        public b() {
        }

        @Override // androidx.mediarouter.media.w.a
        public final void a(w wVar) {
            MediaRouteButton.this.b();
        }

        @Override // androidx.mediarouter.media.w.a
        public final void b(w wVar) {
            MediaRouteButton.this.b();
        }

        @Override // androidx.mediarouter.media.w.a
        public final void c(w wVar) {
            MediaRouteButton.this.b();
        }

        @Override // androidx.mediarouter.media.w.a
        public final void d(w wVar, w.g gVar) {
            MediaRouteButton.this.b();
        }

        @Override // androidx.mediarouter.media.w.a
        public final void e(w wVar, w.g gVar) {
            MediaRouteButton.this.b();
        }

        @Override // androidx.mediarouter.media.w.a
        public final void f(w wVar, w.g gVar) {
            MediaRouteButton.this.b();
        }

        @Override // androidx.mediarouter.media.w.a
        public final void g(w.g gVar) {
            MediaRouteButton.this.b();
        }

        @Override // androidx.mediarouter.media.w.a
        public final void i() {
            MediaRouteButton.this.b();
        }
    }

    public final class c extends AsyncTask<Void, Void, Drawable> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f3127a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Context f3128b;

        public c(int i10, Context context) {
            this.f3127a = i10;
            this.f3128b = context;
        }

        @Override // android.os.AsyncTask
        public final Drawable doInBackground(Void[] voidArr) {
            SparseArray<Drawable.ConstantState> sparseArray = MediaRouteButton.f3106q;
            int i10 = this.f3127a;
            if (sparseArray.get(i10) == null) {
                return this.f3128b.getResources().getDrawable(i10);
            }
            return null;
        }

        @Override // android.os.AsyncTask
        public final void onCancelled(Drawable drawable) {
            Drawable drawable2 = drawable;
            if (drawable2 != null) {
                MediaRouteButton.f3106q.put(this.f3127a, drawable2.getConstantState());
            }
            MediaRouteButton.this.f3115g = null;
        }

        @Override // android.os.AsyncTask
        public final void onPostExecute(Drawable drawable) {
            Drawable drawableNewDrawable = drawable;
            int i10 = this.f3127a;
            MediaRouteButton mediaRouteButton = MediaRouteButton.this;
            if (drawableNewDrawable != null) {
                MediaRouteButton.f3106q.put(i10, drawableNewDrawable.getConstantState());
                mediaRouteButton.f3115g = null;
            } else {
                Drawable.ConstantState constantState = MediaRouteButton.f3106q.get(i10);
                if (constantState != null) {
                    drawableNewDrawable = constantState.newDrawable();
                }
                mediaRouteButton.f3115g = null;
            }
            mediaRouteButton.setRemoteIndicatorDrawableInternal(drawableNewDrawable);
        }
    }

    public MediaRouteButton(Context context) {
        Drawable.ConstantState constantState;
        ContextThemeWrapper contextThemeWrapper = new ContextThemeWrapper(context, q.e(context));
        int iG = q.g(studio.scillarium.ottnavigator.R.attr.mediaRouteTheme, contextThemeWrapper);
        super(iG != 0 ? new ContextThemeWrapper(contextThemeWrapper, iG) : contextThemeWrapper, null, studio.scillarium.ottnavigator.R.attr.mediaRouteButtonStyle);
        this.f3111c = v.f3534c;
        this.f3112d = j.f3238a;
        this.f3114f = 0;
        Context context2 = getContext();
        int[] iArr = q1.a.f31130a;
        TypedArray typedArrayObtainStyledAttributes = context2.obtainStyledAttributes(null, iArr, studio.scillarium.ottnavigator.R.attr.mediaRouteButtonStyle, 0);
        i0.p(this, context2, iArr, null, typedArrayObtainStyledAttributes, studio.scillarium.ottnavigator.R.attr.mediaRouteButtonStyle);
        if (isInEditMode()) {
            this.f3109a = null;
            this.f3110b = null;
            this.f3116h = getResources().getDrawable(typedArrayObtainStyledAttributes.getResourceId(3, 0));
            return;
        }
        this.f3109a = w.c(context2);
        this.f3110b = new b();
        if (f3105p == null) {
            f3105p = new a(context2.getApplicationContext());
        }
        this.f3118k = typedArrayObtainStyledAttributes.getColorStateList(4);
        this.f3119l = typedArrayObtainStyledAttributes.getDimensionPixelSize(0, 0);
        this.f3120m = typedArrayObtainStyledAttributes.getDimensionPixelSize(1, 0);
        int resourceId = typedArrayObtainStyledAttributes.getResourceId(3, 0);
        this.f3117i = typedArrayObtainStyledAttributes.getResourceId(2, 0);
        typedArrayObtainStyledAttributes.recycle();
        int i10 = this.f3117i;
        SparseArray<Drawable.ConstantState> sparseArray = f3106q;
        if (i10 != 0 && (constantState = sparseArray.get(i10)) != null) {
            setRemoteIndicatorDrawable(constantState.newDrawable());
        }
        if (this.f3116h == null) {
            if (resourceId != 0) {
                Drawable.ConstantState constantState2 = sparseArray.get(resourceId);
                if (constantState2 != null) {
                    setRemoteIndicatorDrawableInternal(constantState2.newDrawable());
                } else {
                    c cVar = new c(resourceId, getContext());
                    this.f3115g = cVar;
                    cVar.executeOnExecutor(AsyncTask.SERIAL_EXECUTOR, new Void[0]);
                }
            } else {
                a();
            }
        }
        f();
        setClickable(true);
    }

    private Activity getActivity() {
        for (Context context = getContext(); context instanceof ContextWrapper; context = ((ContextWrapper) context).getBaseContext()) {
            if (context instanceof Activity) {
                return (Activity) context;
            }
        }
        return null;
    }

    private FragmentManager getFragmentManager() {
        Activity activity = getActivity();
        if (activity instanceof FragmentActivity) {
            return ((FragmentActivity) activity).g();
        }
        return null;
    }

    public final void a() {
        if (this.f3117i > 0) {
            c cVar = this.f3115g;
            if (cVar != null) {
                cVar.cancel(false);
            }
            c cVar2 = new c(this.f3117i, getContext());
            this.f3115g = cVar2;
            this.f3117i = 0;
            cVar2.executeOnExecutor(AsyncTask.SERIAL_EXECUTOR, new Void[0]);
        }
    }

    public final void b() {
        boolean z10;
        this.f3109a.getClass();
        w.g gVarE = w.e();
        int i10 = (gVarE.c() || !gVarE.g(this.f3111c)) ? 0 : gVarE.f3617h;
        if (this.j != i10) {
            this.j = i10;
            z10 = true;
        } else {
            z10 = false;
        }
        if (z10) {
            f();
            refreshDrawableState();
        }
        if (i10 == 1) {
            a();
        }
        if (this.f3113e) {
            setEnabled(this.f3121n || w.f(this.f3111c, 1));
        }
        Drawable drawable = this.f3116h;
        if (drawable == null || !(drawable.getCurrent() instanceof AnimationDrawable)) {
            return;
        }
        AnimationDrawable animationDrawable = (AnimationDrawable) this.f3116h.getCurrent();
        if (this.f3113e) {
            if ((z10 || i10 == 1) && !animationDrawable.isRunning()) {
                animationDrawable.start();
                return;
            }
            return;
        }
        if (i10 == 2) {
            if (animationDrawable.isRunning()) {
                animationDrawable.stop();
            }
            animationDrawable.selectDrawable(animationDrawable.getNumberOfFrames() - 1);
        }
    }

    public final void c() {
        int i10 = this.f3114f;
        if (i10 == 0 && !this.f3121n && !f3105p.f3124b) {
            i10 = 4;
        }
        super.setVisibility(i10);
        Drawable drawable = this.f3116h;
        if (drawable != null) {
            drawable.setVisible(getVisibility() == 0, false);
        }
    }

    public final boolean d() {
        ApplicationInfo applicationInfo;
        if (!this.f3113e) {
            return false;
        }
        this.f3109a.getClass();
        w.b();
        w.d dVar = w.f3556d;
        n0 n0Var = dVar.f3575n;
        if (n0Var == null) {
            return e();
        }
        if (n0Var.f3432a) {
            if (dVar == null ? false : dVar.f3564b) {
                Context context = getContext();
                Intent intentPutExtra = new Intent().setAction("com.android.settings.panel.action.MEDIA_OUTPUT").putExtra("com.android.settings.panel.extra.PACKAGE_NAME", context.getPackageName()).putExtra("key_media_session_token", w.d());
                Iterator<ResolveInfo> it = context.getPackageManager().queryIntentActivities(intentPutExtra, 0).iterator();
                while (it.hasNext()) {
                    ActivityInfo activityInfo = it.next().activityInfo;
                    if (activityInfo != null && (applicationInfo = activityInfo.applicationInfo) != null && (applicationInfo.flags & 129) != 0) {
                        context.startActivity(intentPutExtra);
                        return true;
                    }
                }
            }
        }
        return e();
    }

    @Override // android.view.View
    public final void drawableStateChanged() {
        super.drawableStateChanged();
        if (this.f3116h != null) {
            this.f3116h.setState(getDrawableState());
            invalidate();
        }
    }

    public final boolean e() {
        FragmentManager fragmentManager = getFragmentManager();
        if (fragmentManager == null) {
            throw new IllegalStateException("The activity must be a subclass of FragmentActivity");
        }
        this.f3109a.getClass();
        w.g gVarE = w.e();
        if (gVarE.c() || !gVarE.g(this.f3111c)) {
            if (fragmentManager.E("android.support.v7.mediarouter:MediaRouteChooserDialogFragment") != null) {
                Log.w("MediaRouteButton", "showDialog(): Route chooser dialog already showing!");
                return false;
            }
            this.f3112d.getClass();
            androidx.mediarouter.app.b bVar = new androidx.mediarouter.app.b();
            v vVar = this.f3111c;
            if (vVar == null) {
                throw new IllegalArgumentException("selector must not be null");
            }
            bVar.R();
            if (!bVar.f3172n0.equals(vVar)) {
                bVar.f3172n0 = vVar;
                Bundle bundle = bVar.f2809f;
                if (bundle == null) {
                    bundle = new Bundle();
                }
                bundle.putBundle("selector", vVar.f3535a);
                bVar.O(bundle);
                androidx.appcompat.app.w wVar = bVar.f3171m0;
                if (wVar != null) {
                    if (bVar.f3170l0) {
                        ((l) wVar).f(vVar);
                    } else {
                        ((androidx.mediarouter.app.a) wVar).f(vVar);
                    }
                }
            }
            androidx.fragment.app.a aVar = new androidx.fragment.app.a(fragmentManager);
            aVar.c(0, bVar, "android.support.v7.mediarouter:MediaRouteChooserDialogFragment", 1);
            aVar.f(true);
            return true;
        }
        if (fragmentManager.E("android.support.v7.mediarouter:MediaRouteControllerDialogFragment") != null) {
            Log.w("MediaRouteButton", "showDialog(): Route controller dialog already showing!");
            return false;
        }
        this.f3112d.getClass();
        i iVar = new i();
        v vVar2 = this.f3111c;
        if (vVar2 == null) {
            throw new IllegalArgumentException("selector must not be null");
        }
        if (iVar.f3237n0 == null) {
            Bundle bundle2 = iVar.f2809f;
            if (bundle2 != null) {
                iVar.f3237n0 = v.b(bundle2.getBundle("selector"));
            }
            if (iVar.f3237n0 == null) {
                iVar.f3237n0 = v.f3534c;
            }
        }
        if (!iVar.f3237n0.equals(vVar2)) {
            iVar.f3237n0 = vVar2;
            Bundle bundle3 = iVar.f2809f;
            if (bundle3 == null) {
                bundle3 = new Bundle();
            }
            bundle3.putBundle("selector", vVar2.f3535a);
            iVar.O(bundle3);
            androidx.appcompat.app.w wVar2 = iVar.f3236m0;
            if (wVar2 != null && iVar.f3235l0) {
                ((n) wVar2).h(vVar2);
            }
        }
        androidx.fragment.app.a aVar2 = new androidx.fragment.app.a(fragmentManager);
        aVar2.c(0, iVar, "android.support.v7.mediarouter:MediaRouteControllerDialogFragment", 1);
        aVar2.f(true);
        return true;
    }

    public final void f() {
        int i10;
        int i11 = this.j;
        if (i11 != 1) {
            i10 = i11 != 2 ? studio.scillarium.ottnavigator.R.string.mr_cast_button_disconnected : studio.scillarium.ottnavigator.R.string.mr_cast_button_connected;
        } else {
            i10 = studio.scillarium.ottnavigator.R.string.mr_cast_button_connecting;
        }
        String string = getContext().getString(i10);
        setContentDescription(string);
        if (!this.f3122o || TextUtils.isEmpty(string)) {
            string = null;
        }
        w0.a(this, string);
    }

    public j getDialogFactory() {
        return this.f3112d;
    }

    public v getRouteSelector() {
        return this.f3111c;
    }

    @Override // android.view.View
    public final void jumpDrawablesToCurrentState() {
        super.jumpDrawablesToCurrentState();
        Drawable drawable = this.f3116h;
        if (drawable != null) {
            drawable.jumpToCurrentState();
        }
    }

    @Override // android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (isInEditMode()) {
            return;
        }
        this.f3113e = true;
        if (!this.f3111c.c()) {
            this.f3109a.a(this.f3111c, this.f3110b, 0);
        }
        b();
        a aVar = f3105p;
        ArrayList arrayList = aVar.f3125c;
        if (arrayList.size() == 0) {
            IntentFilter intentFilter = new IntentFilter();
            intentFilter.addAction("android.net.conn.CONNECTIVITY_CHANGE");
            aVar.f3123a.registerReceiver(aVar, intentFilter);
        }
        arrayList.add(this);
    }

    @Override // android.view.View
    public final int[] onCreateDrawableState(int i10) {
        int[] iArrOnCreateDrawableState = super.onCreateDrawableState(i10 + 1);
        if (this.f3109a != null) {
            w.b();
            n0 n0Var = w.f3556d.f3575n;
            if (!(n0Var != null ? n0Var.f3434c.getBoolean("androidx.mediarouter.media.MediaRouterParams.FIXED_CAST_ICON") : false)) {
                int i11 = this.j;
                if (i11 == 1) {
                    View.mergeDrawableStates(iArrOnCreateDrawableState, f3108s);
                    return iArrOnCreateDrawableState;
                }
                if (i11 == 2) {
                    View.mergeDrawableStates(iArrOnCreateDrawableState, f3107r);
                    return iArrOnCreateDrawableState;
                }
            }
        }
        return iArrOnCreateDrawableState;
    }

    @Override // android.view.View
    public final void onDetachedFromWindow() {
        if (!isInEditMode()) {
            this.f3113e = false;
            if (!this.f3111c.c()) {
                this.f3109a.g(this.f3110b);
            }
            a aVar = f3105p;
            ArrayList arrayList = aVar.f3125c;
            arrayList.remove(this);
            if (arrayList.size() == 0) {
                aVar.f3123a.unregisterReceiver(aVar);
            }
        }
        super.onDetachedFromWindow();
    }

    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if (this.f3116h != null) {
            int paddingLeft = getPaddingLeft();
            int width = getWidth() - getPaddingRight();
            int paddingTop = getPaddingTop();
            int height = getHeight() - getPaddingBottom();
            int intrinsicWidth = this.f3116h.getIntrinsicWidth();
            int intrinsicHeight = this.f3116h.getIntrinsicHeight();
            int i10 = (((width - paddingLeft) - intrinsicWidth) / 2) + paddingLeft;
            int i11 = (((height - paddingTop) - intrinsicHeight) / 2) + paddingTop;
            this.f3116h.setBounds(i10, i11, intrinsicWidth + i10, intrinsicHeight + i11);
            this.f3116h.draw(canvas);
        }
    }

    @Override // android.view.View
    public final void onMeasure(int i10, int i11) {
        int paddingRight;
        int size = View.MeasureSpec.getSize(i10);
        int size2 = View.MeasureSpec.getSize(i11);
        int mode = View.MeasureSpec.getMode(i10);
        int mode2 = View.MeasureSpec.getMode(i11);
        Drawable drawable = this.f3116h;
        int paddingBottom = 0;
        if (drawable != null) {
            paddingRight = getPaddingRight() + getPaddingLeft() + drawable.getIntrinsicWidth();
        } else {
            paddingRight = 0;
        }
        int iMax = Math.max(this.f3119l, paddingRight);
        Drawable drawable2 = this.f3116h;
        if (drawable2 != null) {
            paddingBottom = getPaddingBottom() + getPaddingTop() + drawable2.getIntrinsicHeight();
        }
        int iMax2 = Math.max(this.f3120m, paddingBottom);
        if (mode == Integer.MIN_VALUE) {
            size = Math.min(size, iMax);
        } else if (mode != 1073741824) {
            size = iMax;
        }
        if (mode2 == Integer.MIN_VALUE) {
            size2 = Math.min(size2, iMax2);
        } else if (mode2 != 1073741824) {
            size2 = iMax2;
        }
        setMeasuredDimension(size, size2);
    }

    @Override // android.view.View
    public final boolean performClick() {
        boolean zPerformClick = super.performClick();
        if (!zPerformClick) {
            playSoundEffect(0);
        }
        a();
        return d() || zPerformClick;
    }

    public void setAlwaysVisible(boolean z10) {
        if (z10 != this.f3121n) {
            this.f3121n = z10;
            c();
            b();
        }
    }

    public void setCheatSheetEnabled(boolean z10) {
        if (z10 != this.f3122o) {
            this.f3122o = z10;
            f();
        }
    }

    public void setDialogFactory(j jVar) {
        if (jVar == null) {
            throw new IllegalArgumentException("factory must not be null");
        }
        this.f3112d = jVar;
    }

    public void setRemoteIndicatorDrawable(Drawable drawable) {
        this.f3117i = 0;
        setRemoteIndicatorDrawableInternal(drawable);
    }

    public void setRemoteIndicatorDrawableInternal(Drawable drawable) {
        Drawable drawable2;
        c cVar = this.f3115g;
        if (cVar != null) {
            cVar.cancel(false);
        }
        Drawable drawable3 = this.f3116h;
        if (drawable3 != null) {
            drawable3.setCallback(null);
            unscheduleDrawable(this.f3116h);
        }
        if (drawable != null) {
            ColorStateList colorStateList = this.f3118k;
            if (colorStateList != null) {
                drawable = m0.a.g(drawable.mutate());
                drawable.setTintList(colorStateList);
            }
            drawable.setCallback(this);
            drawable.setState(getDrawableState());
            drawable.setVisible(getVisibility() == 0, false);
        }
        this.f3116h = drawable;
        refreshDrawableState();
        if (this.f3113e && (drawable2 = this.f3116h) != null && (drawable2.getCurrent() instanceof AnimationDrawable)) {
            AnimationDrawable animationDrawable = (AnimationDrawable) this.f3116h.getCurrent();
            int i10 = this.j;
            if (i10 == 1) {
                if (animationDrawable.isRunning()) {
                    return;
                }
                animationDrawable.start();
            } else if (i10 == 2) {
                if (animationDrawable.isRunning()) {
                    animationDrawable.stop();
                }
                animationDrawable.selectDrawable(animationDrawable.getNumberOfFrames() - 1);
            }
        }
    }

    public void setRouteSelector(v vVar) {
        if (vVar == null) {
            throw new IllegalArgumentException("selector must not be null");
        }
        if (this.f3111c.equals(vVar)) {
            return;
        }
        if (this.f3113e) {
            boolean zC = this.f3111c.c();
            b bVar = this.f3110b;
            w wVar = this.f3109a;
            if (!zC) {
                wVar.g(bVar);
            }
            if (!vVar.c()) {
                wVar.a(vVar, bVar, 0);
            }
        }
        this.f3111c = vVar;
        b();
    }

    @Override // android.view.View
    public void setVisibility(int i10) {
        this.f3114f = i10;
        c();
    }

    @Override // android.view.View
    public final boolean verifyDrawable(Drawable drawable) {
        return super.verifyDrawable(drawable) || drawable == this.f3116h;
    }
}
