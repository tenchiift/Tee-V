package androidx.mediarouter.app;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.util.AttributeSet;
import android.view.animation.Interpolator;
import android.widget.ListView;
import androidx.appcompat.view.menu.r;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
final class OverlayListView extends ListView {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList f3141a;

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final BitmapDrawable f3142a;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final Rect f3144c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public Interpolator f3145d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public long f3146e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final Rect f3147f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f3148g;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public long f3150i;
        public boolean j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public boolean f3151k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public c f3152l;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public float f3143b = 1.0f;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public float f3149h = 1.0f;

        public a(BitmapDrawable bitmapDrawable, Rect rect) {
            this.f3142a = bitmapDrawable;
            this.f3147f = rect;
            Rect rect2 = new Rect(rect);
            this.f3144c = rect2;
            if (bitmapDrawable != null) {
                bitmapDrawable.setAlpha((int) (this.f3143b * 255.0f));
                bitmapDrawable.setBounds(rect2);
            }
        }
    }

    public OverlayListView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f3141a = new ArrayList();
    }

    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        boolean z10;
        super.onDraw(canvas);
        ArrayList arrayList = this.f3141a;
        if (arrayList.size() > 0) {
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                a aVar = (a) it.next();
                BitmapDrawable bitmapDrawable = aVar.f3142a;
                if (bitmapDrawable != null) {
                    bitmapDrawable.draw(canvas);
                }
                long drawingTime = getDrawingTime();
                BitmapDrawable bitmapDrawable2 = aVar.f3142a;
                Rect rect = aVar.f3144c;
                if (aVar.f3151k) {
                    z10 = false;
                } else {
                    float fMax = aVar.j ? Math.max(0.0f, Math.min(1.0f, (drawingTime - aVar.f3150i) / aVar.f3146e)) : 0.0f;
                    Interpolator interpolator = aVar.f3145d;
                    float interpolation = interpolator == null ? fMax : interpolator.getInterpolation(fMax);
                    int i10 = (int) (aVar.f3148g * interpolation);
                    Rect rect2 = aVar.f3147f;
                    rect.top = rect2.top + i10;
                    rect.bottom = rect2.bottom + i10;
                    float fD = r.d(aVar.f3149h, 1.0f, interpolation, 1.0f);
                    aVar.f3143b = fD;
                    if (bitmapDrawable2 != null) {
                        bitmapDrawable2.setAlpha((int) (fD * 255.0f));
                        bitmapDrawable2.setBounds(rect);
                    }
                    if (aVar.j && fMax >= 1.0f) {
                        aVar.f3151k = true;
                        c cVar = aVar.f3152l;
                        if (cVar != null) {
                            f fVar = cVar.f3174b;
                            fVar.I.remove(cVar.f3173a);
                            fVar.E.notifyDataSetChanged();
                        }
                    }
                    z10 = !aVar.f3151k;
                }
                if (!z10) {
                    it.remove();
                }
            }
        }
    }
}
