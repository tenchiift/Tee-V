package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.XmlResourceParser;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;
import android.os.Build;
import android.util.AttributeSet;
import android.util.Log;
import android.util.TypedValue;
import android.util.Xml;
import java.lang.ref.WeakReference;
import java.util.WeakHashMap;
import org.xmlpull.v1.XmlPullParserException;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class h0 {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static h0 f2069i;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public WeakHashMap<Context, v.h<ColorStateList>> f2070a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public v.g<String, e> f2071b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public v.h<String> f2072c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final WeakHashMap<Context, v.d<WeakReference<Drawable.ConstantState>>> f2073d = new WeakHashMap<>(0);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public TypedValue f2074e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f2075f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public androidx.appcompat.widget.f.a f2076g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final PorterDuff.Mode f2068h = PorterDuff.Mode.SRC_IN;
    public static final c j = new c(6);

    public static class a implements e {
        @Override // androidx.appcompat.widget.h0.e
        public final Drawable a(Context context, XmlResourceParser xmlResourceParser, AttributeSet attributeSet, Resources.Theme theme) {
            try {
                return k.a.f(context, context.getResources(), xmlResourceParser, attributeSet, theme);
            } catch (Exception e10) {
                Log.e("AsldcInflateDelegate", "Exception while inflating <animated-selector>", e10);
                return null;
            }
        }
    }

    public static class b implements e {
        @Override // androidx.appcompat.widget.h0.e
        public final Drawable a(Context context, XmlResourceParser xmlResourceParser, AttributeSet attributeSet, Resources.Theme theme) throws Throwable {
            try {
                Resources resources = context.getResources();
                e2.d dVar = new e2.d(context, 0);
                dVar.inflate(resources, xmlResourceParser, attributeSet, theme);
                return dVar;
            } catch (Exception e10) {
                Log.e("AvdcInflateDelegate", "Exception while inflating <animated-vector>", e10);
                return null;
            }
        }
    }

    public static class c extends v.f<Integer, PorterDuffColorFilter> {
    }

    public static class d implements e {
        @Override // androidx.appcompat.widget.h0.e
        public final Drawable a(Context context, XmlResourceParser xmlResourceParser, AttributeSet attributeSet, Resources.Theme theme) {
            String classAttribute = attributeSet.getClassAttribute();
            if (classAttribute != null) {
                try {
                    Drawable drawable = (Drawable) d.class.getClassLoader().loadClass(classAttribute).asSubclass(Drawable.class).getDeclaredConstructor(null).newInstance(null);
                    l.a.c(drawable, context.getResources(), xmlResourceParser, attributeSet, theme);
                    return drawable;
                } catch (Exception e10) {
                    Log.e("DrawableDelegate", "Exception while inflating <drawable>", e10);
                }
            }
            return null;
        }
    }

    public interface e {
        Drawable a(Context context, XmlResourceParser xmlResourceParser, AttributeSet attributeSet, Resources.Theme theme);
    }

    public static class f implements e {
        @Override // androidx.appcompat.widget.h0.e
        public final Drawable a(Context context, XmlResourceParser xmlResourceParser, AttributeSet attributeSet, Resources.Theme theme) {
            try {
                Resources resources = context.getResources();
                e2.i iVar = new e2.i();
                iVar.inflate(resources, xmlResourceParser, attributeSet, theme);
                return iVar;
            } catch (Exception e10) {
                Log.e("VdcInflateDelegate", "Exception while inflating <vector>", e10);
                return null;
            }
        }
    }

    public static synchronized h0 d() {
        try {
            if (f2069i == null) {
                h0 h0Var = new h0();
                f2069i = h0Var;
                j(h0Var);
            }
        } catch (Throwable th2) {
            throw th2;
        }
        return f2069i;
    }

    public static synchronized PorterDuffColorFilter h(int i10, PorterDuff.Mode mode) {
        PorterDuffColorFilter porterDuffColorFilter;
        c cVar = j;
        cVar.getClass();
        int i11 = (31 + i10) * 31;
        porterDuffColorFilter = (PorterDuffColorFilter) cVar.b(Integer.valueOf(mode.hashCode() + i11));
        if (porterDuffColorFilter == null) {
            porterDuffColorFilter = new PorterDuffColorFilter(i10, mode);
        }
        return porterDuffColorFilter;
    }

    public static void j(h0 h0Var) {
        if (Build.VERSION.SDK_INT < 24) {
            h0Var.a("vector", new f());
            h0Var.a("animated-vector", new b());
            h0Var.a("animated-selector", new a());
            h0Var.a("drawable", new d());
        }
    }

    public final void a(String str, e eVar) {
        if (this.f2071b == null) {
            this.f2071b = new v.g();
        }
        this.f2071b.put(str, eVar);
    }

    public final synchronized void b(Context context, long j10, Drawable drawable) {
        try {
            Drawable.ConstantState constantState = drawable.getConstantState();
            if (constantState != null) {
                v.d<WeakReference<Drawable.ConstantState>> dVar = this.f2073d.get(context);
                if (dVar == null) {
                    dVar = new v.d();
                    this.f2073d.put(context, dVar);
                }
                dVar.g(new WeakReference(constantState), j10);
            }
        } catch (Throwable th2) {
            throw th2;
        }
    }

    public final Drawable c(int i10, Context context) {
        if (this.f2074e == null) {
            this.f2074e = new TypedValue();
        }
        TypedValue typedValue = this.f2074e;
        context.getResources().getValue(i10, typedValue, true);
        long j10 = (((long) typedValue.assetCookie) << 32) | ((long) typedValue.data);
        Drawable drawableE = e(context, j10);
        if (drawableE != null) {
            return drawableE;
        }
        LayerDrawable layerDrawableC = null;
        if (this.f2076g != null) {
            if (i10 == R.drawable.abc_cab_background_top_material) {
                layerDrawableC = new LayerDrawable(new Drawable[]{f(R.drawable.abc_cab_background_internal_bg, context), f(R.drawable.abc_cab_background_top_mtrl_alpha, context)});
            } else if (i10 == R.drawable.abc_ratingbar_material) {
                layerDrawableC = androidx.appcompat.widget.f.a.c(this, context, R.dimen.abc_star_big);
            } else if (i10 == R.drawable.abc_ratingbar_indicator_material) {
                layerDrawableC = androidx.appcompat.widget.f.a.c(this, context, R.dimen.abc_star_medium);
            } else if (i10 == R.drawable.abc_ratingbar_small_material) {
                layerDrawableC = androidx.appcompat.widget.f.a.c(this, context, R.dimen.abc_star_small);
            }
        }
        if (layerDrawableC != null) {
            layerDrawableC.setChangingConfigurations(typedValue.changingConfigurations);
            b(context, j10, layerDrawableC);
        }
        return layerDrawableC;
    }

    public final synchronized Drawable e(Context context, long j10) {
        v.d<WeakReference<Drawable.ConstantState>> dVar = this.f2073d.get(context);
        if (dVar == null) {
            return null;
        }
        WeakReference weakReference = (WeakReference) dVar.d(j10);
        if (weakReference != null) {
            Drawable.ConstantState constantState = (Drawable.ConstantState) weakReference.get();
            if (constantState != null) {
                return constantState.newDrawable(context.getResources());
            }
            int iB = w.a.b(dVar.f34871b, dVar.f34873d, j10);
            if (iB >= 0) {
                Object[] objArr = dVar.f34872c;
                Object obj = objArr[iB];
                Object obj2 = v.e.f34874a;
                if (obj != obj2) {
                    objArr[iB] = obj2;
                    dVar.f34870a = true;
                }
            }
        }
        return null;
    }

    public final synchronized Drawable f(int i10, Context context) {
        return g(context, false, i10);
    }

    public final synchronized Drawable g(Context context, boolean z10, int i10) {
        Drawable drawableK;
        try {
            if (!this.f2075f) {
                this.f2075f = true;
                Drawable drawableF = f(R.drawable.abc_vector_test, context);
                if (drawableF == null || (!(drawableF instanceof e2.i) && !"android.graphics.drawable.VectorDrawable".equals(drawableF.getClass().getName()))) {
                    this.f2075f = false;
                    throw new IllegalStateException("This app has been built with an incorrect configuration. Please configure your build for VectorDrawableCompat.");
                }
            }
            drawableK = k(i10, context);
            if (drawableK == null) {
                drawableK = c(i10, context);
            }
            if (drawableK == null) {
                drawableK = context.getDrawable(i10);
            }
            if (drawableK != null) {
                drawableK = n(context, i10, z10, drawableK);
            }
            if (drawableK != null) {
                b0.a(drawableK);
            }
        } catch (Throwable th2) {
            throw th2;
        }
        return drawableK;
    }

    public final synchronized ColorStateList i(int i10, Context context) {
        ColorStateList colorStateList;
        v.h<ColorStateList> hVar;
        WeakHashMap<Context, v.h<ColorStateList>> weakHashMap = this.f2070a;
        ColorStateList colorStateListD = null;
        colorStateList = (weakHashMap == null || (hVar = weakHashMap.get(context)) == null) ? null : (ColorStateList) hVar.c(i10);
        if (colorStateList == null) {
            androidx.appcompat.widget.f.a aVar = this.f2076g;
            if (aVar != null) {
                colorStateListD = aVar.d(i10, context);
            }
            if (colorStateListD != null) {
                if (this.f2070a == null) {
                    this.f2070a = new WeakHashMap<>();
                }
                v.h<ColorStateList> hVar2 = this.f2070a.get(context);
                if (hVar2 == null) {
                    hVar2 = new v.h();
                    this.f2070a.put(context, hVar2);
                }
                hVar2.a(i10, colorStateListD);
            }
            colorStateList = colorStateListD;
        }
        return colorStateList;
    }

    public final Drawable k(int i10, Context context) {
        int next;
        v.g<String, e> gVar = this.f2071b;
        if (gVar == null || gVar.isEmpty()) {
            return null;
        }
        v.h<String> hVar = this.f2072c;
        if (hVar != null) {
            String str = (String) hVar.c(i10);
            if ("appcompat_skip_skip".equals(str)) {
                return null;
            }
            if (str != null && this.f2071b.get(str) == null) {
                return null;
            }
        } else {
            this.f2072c = new v.h();
        }
        if (this.f2074e == null) {
            this.f2074e = new TypedValue();
        }
        TypedValue typedValue = this.f2074e;
        Resources resources = context.getResources();
        resources.getValue(i10, typedValue, true);
        long j10 = (((long) typedValue.assetCookie) << 32) | ((long) typedValue.data);
        Drawable drawableE = e(context, j10);
        if (drawableE != null) {
            return drawableE;
        }
        CharSequence charSequence = typedValue.string;
        if (charSequence != null && charSequence.toString().endsWith(".xml")) {
            try {
                XmlResourceParser xml = resources.getXml(i10);
                AttributeSet attributeSetAsAttributeSet = Xml.asAttributeSet(xml);
                do {
                    next = xml.next();
                    if (next == 2) {
                        break;
                    }
                } while (next != 1);
                if (next != 2) {
                    throw new XmlPullParserException("No start tag found");
                }
                String name = xml.getName();
                this.f2072c.a(i10, name);
                e eVar = (e) this.f2071b.get(name);
                if (eVar != null) {
                    drawableE = eVar.a(context, xml, attributeSetAsAttributeSet, context.getTheme());
                }
                if (drawableE != null) {
                    drawableE.setChangingConfigurations(typedValue.changingConfigurations);
                    b(context, j10, drawableE);
                }
            } catch (Exception e10) {
                Log.e("ResourceManagerInternal", "Exception while inflating drawable", e10);
            }
        }
        if (drawableE == null) {
            this.f2072c.a(i10, "appcompat_skip_skip");
        }
        return drawableE;
    }

    public final synchronized void l(Context context) {
        v.d<WeakReference<Drawable.ConstantState>> dVar = this.f2073d.get(context);
        if (dVar != null) {
            dVar.b();
        }
    }

    public final synchronized void m(androidx.appcompat.widget.f.a aVar) {
        this.f2076g = aVar;
    }

    /* JADX WARN: Code duplicated, block: B:49:0x00eb  */
    /* JADX WARN: Code duplicated, block: B:51:0x00fc  */
    public final Drawable n(Context context, int i10, boolean z10, Drawable drawable) {
        int i11;
        int iRound;
        boolean z11;
        Drawable drawableMutate;
        ColorStateList colorStateListI = i(i10, context);
        PorterDuff.Mode mode = null;
        if (colorStateListI != null) {
            Drawable drawableG = m0.a.g(drawable.mutate());
            drawableG.setTintList(colorStateListI);
            if (this.f2076g != null && i10 == R.drawable.abc_switch_thumb_material) {
                mode = PorterDuff.Mode.MULTIPLY;
            }
            if (mode != null) {
                drawableG.setTintMode(mode);
            }
            return drawableG;
        }
        if (this.f2076g != null) {
            if (i10 == R.drawable.abc_seekbar_track_material) {
                LayerDrawable layerDrawable = (LayerDrawable) drawable;
                Drawable drawableFindDrawableByLayerId = layerDrawable.findDrawableByLayerId(android.R.id.background);
                int iC = l0.c(R.attr.colorControlNormal, context);
                PorterDuff.Mode mode2 = androidx.appcompat.widget.f.f2026b;
                androidx.appcompat.widget.f.a.e(drawableFindDrawableByLayerId, iC, mode2);
                androidx.appcompat.widget.f.a.e(layerDrawable.findDrawableByLayerId(android.R.id.secondaryProgress), l0.c(R.attr.colorControlNormal, context), mode2);
                androidx.appcompat.widget.f.a.e(layerDrawable.findDrawableByLayerId(android.R.id.progress), l0.c(R.attr.colorControlActivated, context), mode2);
                return drawable;
            }
            if (i10 == R.drawable.abc_ratingbar_material || i10 == R.drawable.abc_ratingbar_indicator_material || i10 == R.drawable.abc_ratingbar_small_material) {
                LayerDrawable layerDrawable2 = (LayerDrawable) drawable;
                Drawable drawableFindDrawableByLayerId2 = layerDrawable2.findDrawableByLayerId(android.R.id.background);
                int iB = l0.b(R.attr.colorControlNormal, context);
                PorterDuff.Mode mode3 = androidx.appcompat.widget.f.f2026b;
                androidx.appcompat.widget.f.a.e(drawableFindDrawableByLayerId2, iB, mode3);
                androidx.appcompat.widget.f.a.e(layerDrawable2.findDrawableByLayerId(android.R.id.secondaryProgress), l0.c(R.attr.colorControlActivated, context), mode3);
                androidx.appcompat.widget.f.a.e(layerDrawable2.findDrawableByLayerId(android.R.id.progress), l0.c(R.attr.colorControlActivated, context), mode3);
                return drawable;
            }
        }
        androidx.appcompat.widget.f.a aVar = this.f2076g;
        boolean z12 = false;
        if (aVar != null) {
            PorterDuff.Mode mode4 = androidx.appcompat.widget.f.f2026b;
            if (androidx.appcompat.widget.f.a.a(i10, aVar.f2029a)) {
                i11 = R.attr.colorControlNormal;
            } else if (androidx.appcompat.widget.f.a.a(i10, aVar.f2031c)) {
                i11 = R.attr.colorControlActivated;
            } else {
                if (androidx.appcompat.widget.f.a.a(i10, aVar.f2032d)) {
                    mode4 = PorterDuff.Mode.MULTIPLY;
                } else {
                    if (i10 == R.drawable.abc_list_divider_mtrl_alpha) {
                        iRound = Math.round(40.8f);
                        i11 = android.R.attr.colorForeground;
                        z11 = true;
                    } else if (i10 != R.drawable.abc_dialog_material_background) {
                        i11 = 0;
                        iRound = -1;
                        z11 = false;
                    }
                    if (z11) {
                        drawableMutate = drawable.mutate();
                        drawableMutate.setColorFilter(androidx.appcompat.widget.f.c(l0.c(i11, context), mode4));
                        if (iRound != -1) {
                            drawableMutate.setAlpha(iRound);
                        }
                        z12 = true;
                    }
                }
                i11 = android.R.attr.colorBackground;
            }
            iRound = -1;
            z11 = true;
            if (z11) {
                drawableMutate = drawable.mutate();
                drawableMutate.setColorFilter(androidx.appcompat.widget.f.c(l0.c(i11, context), mode4));
                if (iRound != -1) {
                    drawableMutate.setAlpha(iRound);
                }
                z12 = true;
            }
        }
        if (z12 || !z10) {
            return drawable;
        }
        return null;
    }
}
