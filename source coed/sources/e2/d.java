package e2;

import android.animation.Animator;
import android.animation.AnimatorInflater;
import android.animation.AnimatorSet;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.content.res.XmlResourceParser;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.drawable.Animatable;
import android.graphics.drawable.AnimatedVectorDrawable;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.util.AttributeSet;
import android.util.Log;
import android.util.TypedValue;
import android.util.Xml;
import com.google.android.material.checkbox.MaterialCheckBox;
import java.io.IOException;
import java.util.ArrayList;
import k0.j;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: loaded from: classes.dex */
public final class d extends h implements Animatable {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final /* synthetic */ int f21953g = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final b f21954b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Context f21955c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public e f21956d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ArrayList<e2.c> f21957e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final a f21958f;

    public class a implements Drawable.Callback {
        public a() {
        }

        @Override // android.graphics.drawable.Drawable.Callback
        public final void invalidateDrawable(Drawable drawable) {
            d.this.invalidateSelf();
        }

        @Override // android.graphics.drawable.Drawable.Callback
        public final void scheduleDrawable(Drawable drawable, Runnable runnable, long j) {
            d.this.scheduleSelf(runnable, j);
        }

        @Override // android.graphics.drawable.Drawable.Callback
        public final void unscheduleDrawable(Drawable drawable, Runnable runnable) {
            d.this.unscheduleSelf(runnable);
        }
    }

    public static class b extends Drawable.ConstantState {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public i f21960a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public AnimatorSet f21961b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public ArrayList<Animator> f21962c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public v.a<Animator, String> f21963d;

        @Override // android.graphics.drawable.Drawable.ConstantState
        public final int getChangingConfigurations() {
            return 0;
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        public final Drawable newDrawable() {
            throw new IllegalStateException("No constant state support for SDK < 24.");
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        public final Drawable newDrawable(Resources resources) {
            throw new IllegalStateException("No constant state support for SDK < 24.");
        }
    }

    public static class c extends Drawable.ConstantState {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Drawable.ConstantState f21964a;

        public c(Drawable.ConstantState constantState) {
            this.f21964a = constantState;
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        public final boolean canApplyTheme() {
            return this.f21964a.canApplyTheme();
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        public final int getChangingConfigurations() {
            return this.f21964a.getChangingConfigurations();
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        public final Drawable newDrawable() {
            d dVar = new d();
            Drawable drawableNewDrawable = this.f21964a.newDrawable();
            dVar.f21969a = drawableNewDrawable;
            drawableNewDrawable.setCallback(dVar.f21958f);
            return dVar;
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        public final Drawable newDrawable(Resources resources) {
            d dVar = new d();
            Drawable drawableNewDrawable = this.f21964a.newDrawable(resources);
            dVar.f21969a = drawableNewDrawable;
            drawableNewDrawable.setCallback(dVar.f21958f);
            return dVar;
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        public final Drawable newDrawable(Resources resources, Resources.Theme theme) {
            d dVar = new d();
            Drawable drawableNewDrawable = this.f21964a.newDrawable(resources, theme);
            dVar.f21969a = drawableNewDrawable;
            drawableNewDrawable.setCallback(dVar.f21958f);
            return dVar;
        }
    }

    public d() {
        this(null, 0);
    }

    public d(Context context, int i10) {
        this.f21956d = null;
        this.f21957e = null;
        this.f21958f = new a();
        this.f21955c = context;
        this.f21954b = new b();
    }

    public final void a(MaterialCheckBox.a aVar) {
        Drawable drawable = this.f21969a;
        if (drawable != null) {
            AnimatedVectorDrawable animatedVectorDrawable = (AnimatedVectorDrawable) drawable;
            if (aVar.f21952a == null) {
                aVar.f21952a = new e2.b(aVar);
            }
            animatedVectorDrawable.registerAnimationCallback(aVar.f21952a);
            return;
        }
        if (aVar == null) {
            return;
        }
        if (this.f21957e == null) {
            this.f21957e = new ArrayList<>();
        }
        if (this.f21957e.contains(aVar)) {
            return;
        }
        this.f21957e.add(aVar);
        if (this.f21956d == null) {
            this.f21956d = new e(this, 0);
        }
        this.f21954b.f21961b.addListener(this.f21956d);
    }

    @Override // e2.h, android.graphics.drawable.Drawable
    public final void applyTheme(Resources.Theme theme) {
        Drawable drawable = this.f21969a;
        if (drawable != null) {
            drawable.applyTheme(theme);
        }
    }

    public final void b(MaterialCheckBox.a aVar) {
        e eVar;
        Drawable drawable = this.f21969a;
        if (drawable != null) {
            AnimatedVectorDrawable animatedVectorDrawable = (AnimatedVectorDrawable) drawable;
            if (aVar.f21952a == null) {
                aVar.f21952a = new e2.b(aVar);
            }
            animatedVectorDrawable.unregisterAnimationCallback(aVar.f21952a);
        }
        ArrayList<e2.c> arrayList = this.f21957e;
        if (arrayList == null || aVar == null) {
            return;
        }
        arrayList.remove(aVar);
        if (this.f21957e.size() != 0 || (eVar = this.f21956d) == null) {
            return;
        }
        this.f21954b.f21961b.removeListener(eVar);
        this.f21956d = null;
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean canApplyTheme() {
        Drawable drawable = this.f21969a;
        if (drawable != null) {
            return drawable.canApplyTheme();
        }
        return false;
    }

    @Override // android.graphics.drawable.Drawable
    public final void draw(Canvas canvas) {
        Drawable drawable = this.f21969a;
        if (drawable != null) {
            drawable.draw(canvas);
            return;
        }
        b bVar = this.f21954b;
        bVar.f21960a.draw(canvas);
        if (bVar.f21961b.isStarted()) {
            invalidateSelf();
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final int getAlpha() {
        Drawable drawable = this.f21969a;
        return drawable != null ? drawable.getAlpha() : this.f21954b.f21960a.getAlpha();
    }

    @Override // android.graphics.drawable.Drawable
    public final int getChangingConfigurations() {
        Drawable drawable = this.f21969a;
        if (drawable != null) {
            return drawable.getChangingConfigurations();
        }
        int changingConfigurations = super.getChangingConfigurations();
        this.f21954b.getClass();
        return changingConfigurations;
    }

    @Override // android.graphics.drawable.Drawable
    public final ColorFilter getColorFilter() {
        Drawable drawable = this.f21969a;
        return drawable != null ? drawable.getColorFilter() : this.f21954b.f21960a.getColorFilter();
    }

    @Override // android.graphics.drawable.Drawable
    public final Drawable.ConstantState getConstantState() {
        if (this.f21969a == null || Build.VERSION.SDK_INT < 24) {
            return null;
        }
        return new c(this.f21969a.getConstantState());
    }

    @Override // android.graphics.drawable.Drawable
    public final int getIntrinsicHeight() {
        Drawable drawable = this.f21969a;
        return drawable != null ? drawable.getIntrinsicHeight() : this.f21954b.f21960a.getIntrinsicHeight();
    }

    @Override // android.graphics.drawable.Drawable
    public final int getIntrinsicWidth() {
        Drawable drawable = this.f21969a;
        return drawable != null ? drawable.getIntrinsicWidth() : this.f21954b.f21960a.getIntrinsicWidth();
    }

    @Override // android.graphics.drawable.Drawable
    public final int getOpacity() {
        Drawable drawable = this.f21969a;
        return drawable != null ? drawable.getOpacity() : this.f21954b.f21960a.getOpacity();
    }

    @Override // android.graphics.drawable.Drawable
    public final void inflate(Resources resources, XmlPullParser xmlPullParser, AttributeSet attributeSet) throws Throwable {
        inflate(resources, xmlPullParser, attributeSet, null);
    }

    @Override // android.graphics.drawable.Drawable
    public final void inflate(Resources resources, XmlPullParser xmlPullParser, AttributeSet attributeSet, Resources.Theme theme) throws Throwable {
        b bVar;
        Animator animatorA;
        i iVar;
        int next;
        Drawable drawable = this.f21969a;
        if (drawable != null) {
            drawable.inflate(resources, xmlPullParser, attributeSet, theme);
            return;
        }
        int eventType = xmlPullParser.getEventType();
        int depth = xmlPullParser.getDepth() + 1;
        while (true) {
            bVar = this.f21954b;
            if (eventType == 1 || (xmlPullParser.getDepth() < depth && eventType == 3)) {
                break;
            }
            if (eventType == 2) {
                String name = xmlPullParser.getName();
                if ("animated-vector".equals(name)) {
                    TypedArray typedArrayE = j.e(resources, theme, attributeSet, e2.a.f21945e);
                    int resourceId = typedArrayE.getResourceId(0, 0);
                    if (resourceId != 0) {
                        PorterDuff.Mode mode = i.j;
                        if (Build.VERSION.SDK_INT >= 24) {
                            iVar = new i();
                            ThreadLocal<TypedValue> threadLocal = k0.h.f26118a;
                            iVar.f21969a = resources.getDrawable(resourceId, theme);
                            new i.h(iVar.f21969a.getConstantState());
                        } else {
                            try {
                                XmlResourceParser xml = resources.getXml(resourceId);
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
                                iVar = new i();
                                iVar.inflate(resources, xml, attributeSetAsAttributeSet, theme);
                            } catch (IOException e10) {
                                Log.e("VectorDrawableCompat", "parser error", e10);
                                iVar = null;
                            } catch (XmlPullParserException e11) {
                                Log.e("VectorDrawableCompat", "parser error", e11);
                                iVar = null;
                            }
                        }
                        iVar.f21974f = false;
                        iVar.setCallback(this.f21958f);
                        i iVar2 = bVar.f21960a;
                        if (iVar2 != null) {
                            iVar2.setCallback(null);
                        }
                        bVar.f21960a = iVar;
                    }
                    typedArrayE.recycle();
                } else {
                    XmlResourceParser xmlResourceParser = null;
                    if ("target".equals(name)) {
                        TypedArray typedArrayObtainAttributes = resources.obtainAttributes(attributeSet, e2.a.f21946f);
                        String string = typedArrayObtainAttributes.getString(0);
                        int resourceId2 = typedArrayObtainAttributes.getResourceId(1, 0);
                        if (resourceId2 != 0) {
                            Context context = this.f21955c;
                            if (context == null) {
                                typedArrayObtainAttributes.recycle();
                                throw new IllegalStateException("Context can't be null when inflating animators");
                            }
                            if (Build.VERSION.SDK_INT >= 24) {
                                animatorA = AnimatorInflater.loadAnimator(context, resourceId2);
                            } else {
                                Resources resources2 = context.getResources();
                                Resources.Theme theme2 = context.getTheme();
                                try {
                                    try {
                                        XmlResourceParser animation = resources2.getAnimation(resourceId2);
                                        try {
                                            animatorA = f.a(context, resources2, theme2, animation, Xml.asAttributeSet(animation), null, 0);
                                            animation.close();
                                        } catch (IOException e12) {
                                            e = e12;
                                            Resources.NotFoundException notFoundException = new Resources.NotFoundException("Can't load animation resource ID #0x" + Integer.toHexString(resourceId2));
                                            notFoundException.initCause(e);
                                            throw notFoundException;
                                        } catch (XmlPullParserException e13) {
                                            e = e13;
                                            Resources.NotFoundException notFoundException2 = new Resources.NotFoundException("Can't load animation resource ID #0x" + Integer.toHexString(resourceId2));
                                            notFoundException2.initCause(e);
                                            throw notFoundException2;
                                        } catch (Throwable th2) {
                                            th = th2;
                                            xmlResourceParser = animation;
                                            if (xmlResourceParser != null) {
                                                xmlResourceParser.close();
                                            }
                                            throw th;
                                        }
                                    } catch (Throwable th3) {
                                        th = th3;
                                    }
                                } catch (IOException e14) {
                                    e = e14;
                                } catch (XmlPullParserException e15) {
                                    e = e15;
                                }
                            }
                            animatorA.setTarget(bVar.f21960a.f21970b.f22017b.f22015o.get(string));
                            if (bVar.f21962c == null) {
                                bVar.f21962c = new ArrayList<>();
                                bVar.f21963d = new v.a<>();
                            }
                            bVar.f21962c.add(animatorA);
                            bVar.f21963d.put(animatorA, string);
                        }
                        typedArrayObtainAttributes.recycle();
                    } else {
                        continue;
                    }
                }
            }
            eventType = xmlPullParser.next();
        }
        if (bVar.f21961b == null) {
            bVar.f21961b = new AnimatorSet();
        }
        bVar.f21961b.playTogether(bVar.f21962c);
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean isAutoMirrored() {
        Drawable drawable = this.f21969a;
        return drawable != null ? drawable.isAutoMirrored() : this.f21954b.f21960a.isAutoMirrored();
    }

    @Override // android.graphics.drawable.Animatable
    public final boolean isRunning() {
        Drawable drawable = this.f21969a;
        return drawable != null ? ((AnimatedVectorDrawable) drawable).isRunning() : this.f21954b.f21961b.isRunning();
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean isStateful() {
        Drawable drawable = this.f21969a;
        return drawable != null ? drawable.isStateful() : this.f21954b.f21960a.isStateful();
    }

    @Override // android.graphics.drawable.Drawable
    public final Drawable mutate() {
        Drawable drawable = this.f21969a;
        if (drawable != null) {
            drawable.mutate();
        }
        return this;
    }

    @Override // android.graphics.drawable.Drawable
    public final void onBoundsChange(Rect rect) {
        Drawable drawable = this.f21969a;
        if (drawable != null) {
            drawable.setBounds(rect);
        } else {
            this.f21954b.f21960a.setBounds(rect);
        }
    }

    @Override // e2.h, android.graphics.drawable.Drawable
    public final boolean onLevelChange(int i10) {
        Drawable drawable = this.f21969a;
        return drawable != null ? drawable.setLevel(i10) : this.f21954b.f21960a.setLevel(i10);
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean onStateChange(int[] iArr) {
        Drawable drawable = this.f21969a;
        return drawable != null ? drawable.setState(iArr) : this.f21954b.f21960a.setState(iArr);
    }

    @Override // android.graphics.drawable.Drawable
    public final void setAlpha(int i10) {
        Drawable drawable = this.f21969a;
        if (drawable != null) {
            drawable.setAlpha(i10);
        } else {
            this.f21954b.f21960a.setAlpha(i10);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final void setAutoMirrored(boolean z10) {
        Drawable drawable = this.f21969a;
        if (drawable != null) {
            drawable.setAutoMirrored(z10);
        } else {
            this.f21954b.f21960a.setAutoMirrored(z10);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final void setColorFilter(ColorFilter colorFilter) {
        Drawable drawable = this.f21969a;
        if (drawable != null) {
            drawable.setColorFilter(colorFilter);
        } else {
            this.f21954b.f21960a.setColorFilter(colorFilter);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final void setTint(int i10) {
        Drawable drawable = this.f21969a;
        if (drawable != null) {
            m0.a.d(drawable, i10);
        } else {
            this.f21954b.f21960a.setTint(i10);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final void setTintList(ColorStateList colorStateList) {
        Drawable drawable = this.f21969a;
        if (drawable != null) {
            m0.a.e(drawable, colorStateList);
        } else {
            this.f21954b.f21960a.setTintList(colorStateList);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final void setTintMode(PorterDuff.Mode mode) {
        Drawable drawable = this.f21969a;
        if (drawable != null) {
            m0.a.f(drawable, mode);
        } else {
            this.f21954b.f21960a.setTintMode(mode);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean setVisible(boolean z10, boolean z11) {
        Drawable drawable = this.f21969a;
        if (drawable != null) {
            return drawable.setVisible(z10, z11);
        }
        this.f21954b.f21960a.setVisible(z10, z11);
        return super.setVisible(z10, z11);
    }

    @Override // android.graphics.drawable.Animatable
    public final void start() {
        Drawable drawable = this.f21969a;
        if (drawable != null) {
            ((AnimatedVectorDrawable) drawable).start();
            return;
        }
        b bVar = this.f21954b;
        if (bVar.f21961b.isStarted()) {
            return;
        }
        bVar.f21961b.start();
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Animatable
    public final void stop() {
        Drawable drawable = this.f21969a;
        if (drawable != null) {
            ((AnimatedVectorDrawable) drawable).stop();
        } else {
            this.f21954b.f21961b.end();
        }
    }
}
