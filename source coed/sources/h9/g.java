package h9;

import android.graphics.Canvas;
import android.os.Build;

/* JADX INFO: loaded from: classes.dex */
public final class g extends e {
    @Override // h9.e
    public final boolean b(boolean z10) {
        boolean zB = super.b(z10);
        if (!isRunning()) {
            throw null;
        }
        if (!z10 || Build.VERSION.SDK_INT > 22) {
            return zB;
        }
        throw null;
    }

    @Override // android.graphics.drawable.Drawable
    public final void draw(Canvas canvas) {
        if (!getBounds().isEmpty() && isVisible() && canvas.getClipBounds(null)) {
            canvas.save();
            getBounds();
            throw null;
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final int getIntrinsicHeight() {
        throw null;
    }

    @Override // android.graphics.drawable.Drawable
    public final int getIntrinsicWidth() {
        throw null;
    }
}
