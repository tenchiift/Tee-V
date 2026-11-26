package t8;

import android.content.res.ColorStateList;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.InsetDrawable;
import android.graphics.drawable.LayerDrawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Build;
import com.google.android.material.button.MaterialButton;
import d1.f;
import l9.h;
import l9.k;
import l9.o;
import l9.q;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final MaterialButton f34390a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public k f34391b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public q f34392c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public f f34393d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public h.d f34394e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f34395f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f34396g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f34397h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f34398i;
    public int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f34399k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public PorterDuff.Mode f34400l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public ColorStateList f34401m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public ColorStateList f34402n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public ColorStateList f34403o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public h f34404p;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f34408t;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public RippleDrawable f34409v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public int f34410w;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f34405q = false;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f34406r = false;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public boolean f34407s = false;
    public boolean u = true;

    public b(MaterialButton materialButton, k kVar) {
        this.f34390a = materialButton;
        this.f34391b = kVar;
    }

    public final h a(boolean z10) {
        RippleDrawable rippleDrawable = this.f34409v;
        if (rippleDrawable == null || rippleDrawable.getNumberOfLayers() <= 0) {
            return null;
        }
        return (h) ((LayerDrawable) ((InsetDrawable) this.f34409v.getDrawable(0)).getDrawable()).getDrawable(!z10 ? 1 : 0);
    }

    public final void b(int i10, int i11) {
        MaterialButton materialButton = this.f34390a;
        int paddingStart = materialButton.getPaddingStart();
        int paddingTop = materialButton.getPaddingTop();
        int paddingEnd = materialButton.getPaddingEnd();
        int paddingBottom = materialButton.getPaddingBottom();
        int i12 = this.f34397h;
        int i13 = this.f34398i;
        this.f34398i = i11;
        this.f34397h = i10;
        if (!this.f34406r) {
            c();
        }
        materialButton.setPaddingRelative(paddingStart, (paddingTop + i10) - i12, paddingEnd, (paddingBottom + i11) - i13);
    }

    public final void c() {
        h hVar = new h(this.f34391b);
        q qVar = this.f34392c;
        if (qVar != null) {
            hVar.p(qVar);
        }
        f fVar = this.f34393d;
        if (fVar != null) {
            hVar.m(fVar);
        }
        h.d dVar = this.f34394e;
        if (dVar != null) {
            hVar.E = dVar;
        }
        MaterialButton materialButton = this.f34390a;
        hVar.l(materialButton.getContext());
        hVar.setTintList(this.f34401m);
        PorterDuff.Mode mode = this.f34400l;
        if (mode != null) {
            hVar.setTintMode(mode);
        }
        float f10 = this.f34399k;
        ColorStateList colorStateList = this.f34402n;
        hVar.f27530b.f27564k = f10;
        hVar.invalidateSelf();
        h.c cVar = hVar.f27530b;
        if (cVar.f27559e != colorStateList) {
            cVar.f27559e = colorStateList;
            hVar.onStateChange(hVar.getState());
        }
        h hVar2 = new h(this.f34391b);
        q qVar2 = this.f34392c;
        if (qVar2 != null) {
            hVar2.p(qVar2);
        }
        f fVar2 = this.f34393d;
        if (fVar2 != null) {
            hVar2.m(fVar2);
        }
        hVar2.setTint(0);
        float f11 = this.f34399k;
        int iD = this.f34405q ? ah.a.d(R.attr.colorSurface, materialButton) : 0;
        hVar2.f27530b.f27564k = f11;
        hVar2.invalidateSelf();
        ColorStateList colorStateListValueOf = ColorStateList.valueOf(iD);
        h.c cVar2 = hVar2.f27530b;
        if (cVar2.f27559e != colorStateListValueOf) {
            cVar2.f27559e = colorStateListValueOf;
            hVar2.onStateChange(hVar2.getState());
        }
        h hVar3 = new h(this.f34391b);
        this.f34404p = hVar3;
        q qVar3 = this.f34392c;
        if (qVar3 != null) {
            hVar3.p(qVar3);
        }
        f fVar3 = this.f34393d;
        if (fVar3 != null) {
            this.f34404p.m(fVar3);
        }
        this.f34404p.setTint(-1);
        RippleDrawable rippleDrawable = new RippleDrawable(j9.a.c(this.f34403o), new InsetDrawable((Drawable) new LayerDrawable(new Drawable[]{hVar2, hVar}), this.f34395f, this.f34397h, this.f34396g, this.f34398i), this.f34404p);
        this.f34409v = rippleDrawable;
        materialButton.setInternalBackground(rippleDrawable);
        h hVarA = a(false);
        if (hVarA != null) {
            hVarA.n(this.f34410w);
            hVarA.setState(materialButton.getDrawableState());
        }
    }

    public final void d() {
        o oVar;
        if (Build.VERSION.SDK_INT < 23 && !this.f34406r) {
            MaterialButton materialButton = this.f34390a;
            int paddingStart = materialButton.getPaddingStart();
            int paddingTop = materialButton.getPaddingTop();
            int paddingEnd = materialButton.getPaddingEnd();
            int paddingBottom = materialButton.getPaddingBottom();
            c();
            materialButton.setPaddingRelative(paddingStart, paddingTop, paddingEnd, paddingBottom);
            return;
        }
        h hVarA = a(false);
        if (hVarA != null) {
            q qVar = this.f34392c;
            if (qVar != null) {
                hVarA.p(qVar);
            } else {
                hVarA.setShapeAppearanceModel(this.f34391b);
            }
            f fVar = this.f34393d;
            if (fVar != null) {
                hVarA.m(fVar);
            }
        }
        h hVarA2 = a(true);
        if (hVarA2 != null) {
            q qVar2 = this.f34392c;
            if (qVar2 != null) {
                hVarA2.p(qVar2);
            } else {
                hVarA2.setShapeAppearanceModel(this.f34391b);
            }
            f fVar2 = this.f34393d;
            if (fVar2 != null) {
                hVarA2.m(fVar2);
            }
        }
        RippleDrawable rippleDrawable = this.f34409v;
        if (rippleDrawable == null || rippleDrawable.getNumberOfLayers() <= 1) {
            oVar = null;
        } else {
            oVar = this.f34409v.getNumberOfLayers() > 2 ? (o) this.f34409v.getDrawable(2) : (o) this.f34409v.getDrawable(1);
        }
        if (oVar != null) {
            oVar.setShapeAppearanceModel(this.f34391b);
            if (oVar instanceof h) {
                h hVar = (h) oVar;
                q qVar3 = this.f34392c;
                if (qVar3 != null) {
                    hVar.p(qVar3);
                }
                f fVar3 = this.f34393d;
                if (fVar3 != null) {
                    hVar.m(fVar3);
                }
            }
        }
    }

    public final void e() {
        h hVarA = a(false);
        h hVarA2 = a(true);
        if (hVarA != null) {
            float f10 = this.f34399k;
            ColorStateList colorStateList = this.f34402n;
            hVarA.f27530b.f27564k = f10;
            hVarA.invalidateSelf();
            h.c cVar = hVarA.f27530b;
            if (cVar.f27559e != colorStateList) {
                cVar.f27559e = colorStateList;
                hVarA.onStateChange(hVarA.getState());
            }
            if (hVarA2 != null) {
                float f11 = this.f34399k;
                int iD = this.f34405q ? ah.a.d(R.attr.colorSurface, this.f34390a) : 0;
                hVarA2.f27530b.f27564k = f11;
                hVarA2.invalidateSelf();
                ColorStateList colorStateListValueOf = ColorStateList.valueOf(iD);
                h.c cVar2 = hVarA2.f27530b;
                if (cVar2.f27559e != colorStateListValueOf) {
                    cVar2.f27559e = colorStateListValueOf;
                    hVarA2.onStateChange(hVarA2.getState());
                }
            }
        }
    }
}
