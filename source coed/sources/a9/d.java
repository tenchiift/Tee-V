package a9;

import android.content.res.Resources;
import android.graphics.drawable.Drawable;

/* JADX INFO: loaded from: classes.dex */
public final class d extends k.c {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public a f471b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f472c;

    public static final class a extends Drawable.ConstantState {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public Drawable.ConstantState f473a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f474b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f475c;

        public a(Drawable.ConstantState constantState, int i10, int i11) {
            this.f473a = constantState;
            this.f474b = i10;
            this.f475c = i11;
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        public final int getChangingConfigurations() {
            Drawable.ConstantState constantState = this.f473a;
            if (constantState != null) {
                return constantState.getChangingConfigurations();
            }
            return 0;
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        public final Drawable newDrawable() {
            return new d(this.f473a.newDrawable(), this.f474b, this.f475c);
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        public final Drawable newDrawable(Resources resources) {
            return new d(this.f473a.newDrawable(resources), this.f474b, this.f475c);
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        public final Drawable newDrawable(Resources resources, Resources.Theme theme) {
            return new d(this.f473a.newDrawable(resources, theme), this.f474b, this.f475c);
        }
    }

    public d(Drawable drawable, int i10, int i11) {
        super(drawable);
        this.f471b = new a(drawable != null ? drawable.getConstantState() : null, i10, i11);
    }

    @Override // k.c
    public final void a(Drawable drawable) {
        super.a(drawable);
        a aVar = this.f471b;
        if (aVar != null) {
            aVar.f473a = drawable != null ? drawable.getConstantState() : null;
            this.f472c = false;
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final Drawable.ConstantState getConstantState() {
        a aVar = this.f471b;
        if (aVar.f473a != null) {
            return aVar;
        }
        return null;
    }

    @Override // k.c, android.graphics.drawable.Drawable
    public final int getIntrinsicHeight() {
        return this.f471b.f475c;
    }

    @Override // k.c, android.graphics.drawable.Drawable
    public final int getIntrinsicWidth() {
        return this.f471b.f474b;
    }

    @Override // android.graphics.drawable.Drawable
    public final Drawable mutate() {
        if (!this.f472c && super.mutate() == this) {
            Drawable drawable = this.f26088a;
            if (drawable != null) {
                drawable.mutate();
            }
            Drawable.ConstantState constantState = drawable != null ? drawable.getConstantState() : null;
            a aVar = this.f471b;
            this.f471b = new a(constantState, aVar.f474b, aVar.f475c);
            this.f472c = true;
        }
        return this;
    }
}
