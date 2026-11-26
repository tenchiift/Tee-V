package k;

import android.animation.ObjectAnimator;
import android.animation.TimeInterpolator;
import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.content.res.XmlResourceParser;
import android.graphics.drawable.Animatable;
import android.graphics.drawable.AnimationDrawable;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.util.StateSet;
import androidx.appcompat.widget.h0;
import k0.j;
import org.iq80.snappy.SnappyFramed;
import org.xmlpull.v1.XmlPullParserException;
import v.h;
import v.i;

/* JADX INFO: loaded from: classes.dex */
public final class a extends k.d implements m0.c {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public b f26038p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public f f26039q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f26040r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f26041s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f26042t;

    /* JADX INFO: renamed from: k.a$a, reason: collision with other inner class name */
    public static class C0257a extends f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Animatable f26043a;

        public C0257a(Animatable animatable) {
            this.f26043a = animatable;
        }

        @Override // k.a.f
        public final void c() {
            this.f26043a.start();
        }

        @Override // k.a.f
        public final void d() {
            this.f26043a.stop();
        }
    }

    public static class b extends k.d.a {
        public v.d<Long> I;
        public h<Integer> J;

        public b(b bVar, a aVar, Resources resources) {
            super(bVar, aVar, resources);
            if (bVar != null) {
                this.H = bVar.H;
            } else {
                this.H = new int[this.f26070g.length][];
            }
            if (bVar != null) {
                this.I = bVar.I;
                this.J = bVar.J;
            } else {
                this.I = new v.d();
                this.J = new h();
            }
        }

        @Override // k.d.a, k.b.c
        public final void e() {
            this.I = this.I.clone();
            this.J = this.J.clone();
        }

        public final int g(int i10) {
            Object obj;
            if (i10 < 0) {
                return 0;
            }
            h<Integer> hVar = this.J;
            Object obj2 = 0;
            int iA = w.a.a(hVar.f34885b, hVar.f34887d, i10);
            if (iA >= 0 && (obj = hVar.f34886c[iA]) != i.f34888a) {
                obj2 = obj;
            }
            return ((Integer) obj2).intValue();
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        public final Drawable newDrawable() {
            return new a(this, null);
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        public final Drawable newDrawable(Resources resources) {
            return new a(this, resources);
        }
    }

    public static class c extends f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final e2.d f26044a;

        public c(e2.d dVar) {
            this.f26044a = dVar;
        }

        @Override // k.a.f
        public final void c() {
            this.f26044a.start();
        }

        @Override // k.a.f
        public final void d() {
            this.f26044a.stop();
        }
    }

    public static class d extends f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ObjectAnimator f26045a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final boolean f26046b;

        public d(AnimationDrawable animationDrawable, boolean z10, boolean z11) {
            int numberOfFrames = animationDrawable.getNumberOfFrames();
            int i10 = z10 ? numberOfFrames - 1 : 0;
            int i11 = z10 ? 0 : numberOfFrames - 1;
            e eVar = new e();
            int numberOfFrames2 = animationDrawable.getNumberOfFrames();
            eVar.f26048b = numberOfFrames2;
            int[] iArr = eVar.f26047a;
            if (iArr == null || iArr.length < numberOfFrames2) {
                eVar.f26047a = new int[numberOfFrames2];
            }
            int[] iArr2 = eVar.f26047a;
            int i12 = 0;
            for (int i13 = 0; i13 < numberOfFrames2; i13++) {
                int duration = animationDrawable.getDuration(z10 ? (numberOfFrames2 - i13) - 1 : i13);
                iArr2[i13] = duration;
                i12 += duration;
            }
            eVar.f26049c = i12;
            ObjectAnimator objectAnimatorOfInt = ObjectAnimator.ofInt(animationDrawable, "currentIndex", i10, i11);
            objectAnimatorOfInt.setAutoCancel(true);
            objectAnimatorOfInt.setDuration(eVar.f26049c);
            objectAnimatorOfInt.setInterpolator(eVar);
            this.f26046b = z11;
            this.f26045a = objectAnimatorOfInt;
        }

        @Override // k.a.f
        public final boolean a() {
            return this.f26046b;
        }

        @Override // k.a.f
        public final void b() {
            this.f26045a.reverse();
        }

        @Override // k.a.f
        public final void c() {
            this.f26045a.start();
        }

        @Override // k.a.f
        public final void d() {
            this.f26045a.cancel();
        }
    }

    public static class e implements TimeInterpolator {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int[] f26047a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f26048b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f26049c;

        @Override // android.animation.TimeInterpolator
        public final float getInterpolation(float f10) {
            int i10 = (int) ((f10 * this.f26049c) + 0.5f);
            int i11 = this.f26048b;
            int[] iArr = this.f26047a;
            int i12 = 0;
            while (i12 < i11) {
                int i13 = iArr[i12];
                if (i10 < i13) {
                    break;
                }
                i10 -= i13;
                i12++;
            }
            return (i12 / i11) + (i12 < i11 ? i10 / this.f26049c : 0.0f);
        }
    }

    public static abstract class f {
        public boolean a() {
            return false;
        }

        public void b() {
        }

        public abstract void c();

        public abstract void d();
    }

    public a(b bVar, Resources resources) {
        this.f26055e = SnappyFramed.STREAM_IDENTIFIER_FLAG;
        this.f26057g = -1;
        this.f26040r = -1;
        this.f26041s = -1;
        e(new b(bVar, this, resources));
        onStateChange(getState());
        jumpToCurrentState();
    }

    public static a f(Context context, Resources resources, XmlResourceParser xmlResourceParser, AttributeSet attributeSet, Resources.Theme theme) throws Throwable {
        int depth;
        Drawable drawableF;
        int next;
        int next2;
        Context context2 = context;
        Resources resources2 = resources;
        String name = xmlResourceParser.getName();
        if (!name.equals("animated-selector")) {
            throw new XmlPullParserException(xmlResourceParser.getPositionDescription() + ": invalid animated-selector tag " + name);
        }
        a aVar = new a(null, null);
        TypedArray typedArrayE = j.e(resources2, theme, attributeSet, l.b.f27031a);
        int i10 = 1;
        aVar.setVisible(typedArrayE.getBoolean(1, true), true);
        b bVar = aVar.f26038p;
        bVar.f26067d |= l.a.b(typedArrayE);
        int i11 = 2;
        bVar.f26072i = typedArrayE.getBoolean(2, bVar.f26072i);
        int i12 = 3;
        bVar.f26074l = typedArrayE.getBoolean(3, bVar.f26074l);
        bVar.f26086y = typedArrayE.getInt(4, bVar.f26086y);
        bVar.f26087z = typedArrayE.getInt(5, bVar.f26087z);
        boolean z10 = false;
        aVar.setDither(typedArrayE.getBoolean(0, bVar.f26084w));
        k.b.c cVar = aVar.f26051a;
        if (resources2 != null) {
            cVar.f26065b = resources2;
            int i13 = resources2.getDisplayMetrics().densityDpi;
            if (i13 == 0) {
                i13 = 160;
            }
            int i14 = cVar.f26066c;
            cVar.f26066c = i13;
            if (i14 != i13) {
                cVar.f26075m = false;
                cVar.j = false;
            }
        } else {
            cVar.getClass();
        }
        typedArrayE.recycle();
        int depth2 = xmlResourceParser.getDepth() + 1;
        while (true) {
            int next3 = xmlResourceParser.next();
            if (next3 == i10 || ((depth = xmlResourceParser.getDepth()) < depth2 && next3 == i12)) {
                break;
            }
            if (next3 == i11 && depth <= depth2) {
                if (xmlResourceParser.getName().equals("item")) {
                    TypedArray typedArrayE2 = j.e(resources2, theme, attributeSet, l.b.f27032b);
                    int resourceId = typedArrayE2.getResourceId(z10 ? 1 : 0, z10 ? 1 : 0);
                    int resourceId2 = typedArrayE2.getResourceId(i10, -1);
                    drawableF = resourceId2 > 0 ? h0.d().f(resourceId2, context2) : null;
                    typedArrayE2.recycle();
                    int attributeCount = attributeSet.getAttributeCount();
                    int[] iArr = new int[attributeCount];
                    int i15 = 0;
                    for (int i16 = 0; i16 < attributeCount; i16++) {
                        int attributeNameResource = attributeSet.getAttributeNameResource(i16);
                        if (attributeNameResource != 0 && attributeNameResource != 16842960 && attributeNameResource != 16843161) {
                            int i17 = i15 + 1;
                            if (!attributeSet.getAttributeBooleanValue(i16, z10)) {
                                attributeNameResource = -attributeNameResource;
                            }
                            iArr[i15] = attributeNameResource;
                            i15 = i17;
                        }
                    }
                    int[] iArrTrimStateSet = StateSet.trimStateSet(iArr, i15);
                    if (drawableF == null) {
                        do {
                            next2 = xmlResourceParser.next();
                        } while (next2 == 4);
                        if (next2 != 2) {
                            throw new XmlPullParserException(xmlResourceParser.getPositionDescription() + ": <item> tag requires a 'drawable' attribute or child tag defining a drawable");
                        }
                        if (xmlResourceParser.getName().equals("vector")) {
                            drawableF = new e2.i();
                            drawableF.inflate(resources2, xmlResourceParser, attributeSet, theme);
                        } else {
                            drawableF = l.a.a(resources, xmlResourceParser, attributeSet, theme);
                        }
                    }
                    if (drawableF == null) {
                        throw new XmlPullParserException(xmlResourceParser.getPositionDescription() + ": <item> tag requires a 'drawable' attribute or child tag defining a drawable");
                    }
                    b bVar2 = aVar.f26038p;
                    int iA = bVar2.a(drawableF);
                    bVar2.H[iA] = iArrTrimStateSet;
                    bVar2.J.e(iA, Integer.valueOf(resourceId));
                } else {
                    if (xmlResourceParser.getName().equals("transition")) {
                        TypedArray typedArrayE3 = j.e(resources2, theme, attributeSet, l.b.f27033c);
                        int resourceId3 = typedArrayE3.getResourceId(2, -1);
                        int resourceId4 = typedArrayE3.getResourceId(1, -1);
                        int resourceId5 = typedArrayE3.getResourceId(z10 ? 1 : 0, -1);
                        drawableF = resourceId5 > 0 ? h0.d().f(resourceId5, context2) : null;
                        boolean z11 = typedArrayE3.getBoolean(3, z10);
                        typedArrayE3.recycle();
                        if (drawableF == null) {
                            do {
                                next = xmlResourceParser.next();
                            } while (next == 4);
                            if (next != 2) {
                                throw new XmlPullParserException(xmlResourceParser.getPositionDescription() + ": <transition> tag requires a 'drawable' attribute or child tag defining a drawable");
                            }
                            if (xmlResourceParser.getName().equals("animated-vector")) {
                                drawableF = new e2.d(context2, z10 ? 1 : 0);
                                drawableF.inflate(resources2, xmlResourceParser, attributeSet, theme);
                            } else {
                                drawableF = l.a.a(resources, xmlResourceParser, attributeSet, theme);
                            }
                        }
                        if (drawableF == null) {
                            throw new XmlPullParserException(xmlResourceParser.getPositionDescription() + ": <transition> tag requires a 'drawable' attribute or child tag defining a drawable");
                        }
                        if (resourceId3 == -1 || resourceId4 == -1) {
                            throw new XmlPullParserException(xmlResourceParser.getPositionDescription() + ": <transition> tag requires 'fromId' & 'toId' attributes");
                        }
                        b bVar3 = aVar.f26038p;
                        int iA2 = bVar3.a(drawableF);
                        long j = resourceId3;
                        long j10 = resourceId4;
                        long j11 = (j << 32) | j10;
                        long j12 = z11 ? 8589934592L : 0L;
                        long j13 = iA2;
                        bVar3.I.a(Long.valueOf(j13 | j12), j11);
                        if (z11) {
                            bVar3.I.a(Long.valueOf(4294967296L | j13 | j12), (j10 << 32) | j);
                        }
                        context2 = context;
                        resources2 = resources;
                        i10 = 1;
                        z10 = false;
                    } else {
                        context2 = context;
                        resources2 = resources;
                    }
                    i11 = 2;
                    i12 = 3;
                }
                i10 = 1;
                i11 = 2;
                i12 = 3;
            }
        }
        aVar.onStateChange(aVar.getState());
        return aVar;
    }

    @Override // k.b
    public final k.b.c b() {
        return new b(this.f26038p, this, null);
    }

    @Override // k.d, k.b
    public final void e(k.b.c cVar) {
        super.e(cVar);
        if (cVar instanceof b) {
            this.f26038p = (b) cVar;
        }
    }

    @Override // k.b, android.graphics.drawable.Drawable
    public final void jumpToCurrentState() {
        super.jumpToCurrentState();
        f fVar = this.f26039q;
        if (fVar != null) {
            fVar.d();
            this.f26039q = null;
            d(this.f26040r);
            this.f26040r = -1;
            this.f26041s = -1;
        }
    }

    @Override // k.d, k.b, android.graphics.drawable.Drawable
    public final Drawable mutate() {
        if (!this.f26042t) {
            super.mutate();
            this.f26038p.e();
            this.f26042t = true;
        }
        return this;
    }

    /* JADX WARN: Code duplicated, block: B:43:0x00cb  */
    /* JADX WARN: Code duplicated, block: B:45:0x00d1  */
    @Override // k.d, android.graphics.drawable.Drawable
    public final boolean onStateChange(int[] iArr) {
        int iG;
        f c0257a;
        b bVar = this.f26038p;
        int iF = bVar.f(iArr);
        if (iF < 0) {
            iF = bVar.f(StateSet.WILD_CARD);
        }
        int i10 = this.f26057g;
        boolean z10 = false;
        if (iF != i10) {
            f fVar = this.f26039q;
            if (fVar == null) {
                this.f26039q = null;
                this.f26041s = -1;
                this.f26040r = -1;
                b bVar2 = this.f26038p;
                int iG2 = bVar2.g(i10);
                iG = bVar2.g(iF);
                if (iG == 0 && iG2 != 0) {
                    long j = ((long) iG) | (((long) iG2) << 32);
                    int iLongValue = (int) ((Long) bVar2.I.e(j)).longValue();
                    if (iLongValue >= 0) {
                        boolean z11 = (((Long) bVar2.I.e(j)).longValue() & 8589934592L) != 0;
                        d(iLongValue);
                        Object obj = this.f26053c;
                        if (obj instanceof AnimationDrawable) {
                            c0257a = new d((AnimationDrawable) obj, (((Long) bVar2.I.e(j)).longValue() & 4294967296L) != 0, z11);
                        } else if (obj instanceof e2.d) {
                            c0257a = new c((e2.d) obj);
                        } else if (obj instanceof Animatable) {
                            c0257a = new C0257a((Animatable) obj);
                        } else if (d(iF)) {
                            z10 = true;
                        }
                        c0257a.c();
                        this.f26039q = c0257a;
                        this.f26041s = i10;
                        this.f26040r = iF;
                        z10 = true;
                    } else if (d(iF)) {
                        z10 = true;
                    }
                } else if (d(iF)) {
                    z10 = true;
                }
            } else {
                if (iF != this.f26040r) {
                    if (iF == this.f26041s && fVar.a()) {
                        fVar.b();
                        this.f26040r = this.f26041s;
                        this.f26041s = iF;
                    } else {
                        i10 = this.f26040r;
                        fVar.d();
                        this.f26039q = null;
                        this.f26041s = -1;
                        this.f26040r = -1;
                        b bVar3 = this.f26038p;
                        int iG3 = bVar3.g(i10);
                        iG = bVar3.g(iF);
                        if (iG == 0) {
                            if (d(iF)) {
                            }
                        } else if (d(iF)) {
                        }
                    }
                }
                z10 = true;
            }
        }
        Drawable drawable = this.f26053c;
        return drawable != null ? drawable.setState(iArr) | z10 : z10;
    }

    @Override // k.b, android.graphics.drawable.Drawable
    public final boolean setVisible(boolean z10, boolean z11) {
        boolean visible = super.setVisible(z10, z11);
        f fVar = this.f26039q;
        if (fVar != null && (visible || z11)) {
            if (z10) {
                fVar.c();
                return visible;
            }
            jumpToCurrentState();
        }
        return visible;
    }
}
