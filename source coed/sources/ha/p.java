package ha;

import android.text.Layout;
import android.text.Selection;
import android.text.Spannable;
import android.text.method.LinkMovementMethod;
import android.text.method.Touch;
import android.text.style.ClickableSpan;
import android.text.style.ForegroundColorSpan;
import android.view.MotionEvent;
import android.widget.TextView;

/* JADX INFO: loaded from: classes3.dex */
public final class p extends LinkMovementMethod {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f23910a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f23911b;

    public p(int i10, int i11) {
        this.f23911b = i10;
        this.f23910a = i11;
    }

    public static ClickableSpan[] a(TextView textView, Spannable spannable, MotionEvent motionEvent) {
        int x2 = (int) motionEvent.getX();
        int y8 = (int) motionEvent.getY();
        int totalPaddingLeft = x2 - textView.getTotalPaddingLeft();
        int totalPaddingTop = y8 - textView.getTotalPaddingTop();
        int scrollX = textView.getScrollX() + totalPaddingLeft;
        int scrollY = textView.getScrollY() + totalPaddingTop;
        Layout layout = textView.getLayout();
        int offsetForHorizontal = layout.getOffsetForHorizontal(layout.getLineForVertical(scrollY), scrollX);
        return (ClickableSpan[]) spannable.getSpans(offsetForHorizontal, offsetForHorizontal, ClickableSpan.class);
    }

    @Override // android.text.method.LinkMovementMethod, android.text.method.ScrollingMovementMethod, android.text.method.BaseMovementMethod, android.text.method.MovementMethod
    public final boolean onTouchEvent(TextView textView, Spannable spannable, MotionEvent motionEvent) {
        Object foregroundColorSpan;
        int spanStart;
        ClickableSpan clickableSpan;
        int action = motionEvent.getAction();
        if (action == 1) {
            ClickableSpan[] clickableSpanArrA = a(textView, spannable, motionEvent);
            if (clickableSpanArrA.length != 0) {
                clickableSpanArrA[0].onClick(textView);
                int i10 = this.f23911b;
                if (i10 != 0) {
                    foregroundColorSpan = new ForegroundColorSpan(i10);
                    spanStart = spannable.getSpanStart(clickableSpanArrA[0]);
                    clickableSpan = clickableSpanArrA[0];
                    spannable.setSpan(foregroundColorSpan, spanStart, spannable.getSpanEnd(clickableSpan), 33);
                    return true;
                }
                return true;
            }
            Selection.removeSelection(spannable);
            Touch.onTouchEvent(textView, spannable, motionEvent);
            return false;
        }
        if (action != 0) {
            return Touch.onTouchEvent(textView, spannable, motionEvent);
        }
        ClickableSpan[] clickableSpanArrA2 = a(textView, spannable, motionEvent);
        if (clickableSpanArrA2.length != 0) {
            int i11 = this.f23910a;
            if (i11 != 0) {
                foregroundColorSpan = new ForegroundColorSpan(i11);
                spanStart = spannable.getSpanStart(clickableSpanArrA2[0]);
                clickableSpan = clickableSpanArrA2[0];
                spannable.setSpan(foregroundColorSpan, spanStart, spannable.getSpanEnd(clickableSpan), 33);
                return true;
            }
            return true;
        }
        Selection.removeSelection(spannable);
        Touch.onTouchEvent(textView, spannable, motionEvent);
        return false;
    }
}
