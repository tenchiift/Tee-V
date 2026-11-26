package androidx.constraintlayout.widget;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.view.View;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public class Placeholder extends View {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f2385a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public View f2386b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f2387c;

    public View getContent() {
        return this.f2386b;
    }

    public int getEmptyVisibility() {
        return this.f2387c;
    }

    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        if (isInEditMode()) {
            canvas.drawRGB(223, 223, 223);
            Paint paint = new Paint();
            paint.setARGB(SnappyFramed.STREAM_IDENTIFIER_FLAG, 210, 210, 210);
            paint.setTextAlign(Paint.Align.CENTER);
            paint.setTypeface(Typeface.create(Typeface.DEFAULT, 0));
            Rect rect = new Rect();
            canvas.getClipBounds(rect);
            paint.setTextSize(rect.height());
            int iHeight = rect.height();
            int iWidth = rect.width();
            paint.setTextAlign(Paint.Align.LEFT);
            paint.getTextBounds(aw.f3do, 0, 1, rect);
            canvas.drawText(aw.f3do, ((iWidth / 2.0f) - (rect.width() / 2.0f)) - rect.left, ((rect.height() / 2.0f) + (iHeight / 2.0f)) - rect.bottom, paint);
        }
    }

    public void setContentId(int i10) {
        View viewFindViewById;
        if (this.f2385a == i10) {
            return;
        }
        View view = this.f2386b;
        if (view != null) {
            view.setVisibility(0);
            ((ConstraintLayout.a) this.f2386b.getLayoutParams()).f2337f0 = false;
            this.f2386b = null;
        }
        this.f2385a = i10;
        if (i10 == -1 || (viewFindViewById = ((View) getParent()).findViewById(i10)) == null) {
            return;
        }
        viewFindViewById.setVisibility(8);
    }

    public void setEmptyVisibility(int i10) {
        this.f2387c = i10;
    }
}
