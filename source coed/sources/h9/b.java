package h9;

import android.graphics.Canvas;

/* JADX INFO: loaded from: classes.dex */
public final class b extends e {
    @Override // h9.e
    public final boolean b(boolean z10) {
        super.b(z10);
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

    @Override // android.graphics.drawable.Drawable
    public final void jumpToCurrentState() {
        throw null;
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean onLevelChange(int i10) {
        throw null;
    }
}
