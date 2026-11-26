package z8;

import android.R;
import android.app.Dialog;
import android.graphics.Rect;
import android.graphics.RectF;
import android.os.Build;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;

/* JADX INFO: loaded from: classes.dex */
public final class a implements View.OnTouchListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Dialog f37383a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f37384b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f37385c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f37386d;

    public a(Dialog dialog, Rect rect) {
        this.f37383a = dialog;
        this.f37384b = rect.left;
        this.f37385c = rect.top;
        this.f37386d = ViewConfiguration.get(dialog.getContext()).getScaledWindowTouchSlop();
    }

    @Override // android.view.View.OnTouchListener
    public final boolean onTouch(View view, MotionEvent motionEvent) {
        View viewFindViewById = view.findViewById(R.id.content);
        int left = viewFindViewById.getLeft() + this.f37384b;
        int width = viewFindViewById.getWidth() + left;
        int top = viewFindViewById.getTop() + this.f37385c;
        if (new RectF(left, top, width, viewFindViewById.getHeight() + top).contains(motionEvent.getX(), motionEvent.getY())) {
            return false;
        }
        MotionEvent motionEventObtain = MotionEvent.obtain(motionEvent);
        if (motionEvent.getAction() == 1) {
            motionEventObtain.setAction(4);
        }
        if (Build.VERSION.SDK_INT < 28) {
            motionEventObtain.setAction(0);
            int i10 = this.f37386d;
            motionEventObtain.setLocation((-i10) - 1, (-i10) - 1);
        }
        view.performClick();
        return this.f37383a.onTouchEvent(motionEventObtain);
    }
}
