package androidx.transition;

import android.graphics.Canvas;
import android.os.Build;
import android.view.ViewGroup;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes.dex */
class GhostViewPort extends ViewGroup {
    @Override // android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        throw null;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        throw null;
    }

    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        int i10 = Build.VERSION.SDK_INT;
        if (i10 >= 29) {
            b.a.b(canvas);
        } else {
            if (i10 == 28) {
                throw new IllegalStateException("This method doesn't work on Pie!");
            }
            if (!b.f4101b) {
                try {
                    Method declaredMethod = Canvas.class.getDeclaredMethod("insertReorderBarrier", null);
                    b.f4100a = declaredMethod;
                    declaredMethod.setAccessible(true);
                    Canvas.class.getDeclaredMethod("insertInorderBarrier", null).setAccessible(true);
                } catch (NoSuchMethodException unused) {
                }
                b.f4101b = true;
            }
            try {
                Method method = b.f4100a;
                if (method != null) {
                    method.invoke(canvas, null);
                }
            } catch (IllegalAccessException unused2) {
            } catch (InvocationTargetException e10) {
                throw new RuntimeException(e10.getCause());
            }
        }
        canvas.setMatrix(null);
        r.b(null, 0);
        throw null;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z10, int i10, int i11, int i12, int i13) {
    }

    @Override // android.view.View
    public final void setVisibility(int i10) {
        super.setVisibility(i10);
        throw null;
    }
}
