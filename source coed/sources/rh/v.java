package rh;

import android.content.Context;
import android.graphics.Bitmap;
import java.io.File;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.StackedIconView;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class v implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f32258a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Context f32259b;

    public /* synthetic */ v(Context context, int i10) {
        this.f32258a = i10;
        this.f32259b = context;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f32258a;
        Context context = this.f32259b;
        switch (i10) {
            case 0:
                int i11 = StackedIconView.f33841e;
                boolean z10 = m1.f35931a;
                return Integer.valueOf(m1.c(R.attr.fg_normal, context));
            default:
                Bitmap.Config[] configArr = m3.j.f28036a;
                File cacheDir = context.getCacheDir();
                if (cacheDir == null) {
                    throw new IllegalStateException("cacheDir == null");
                }
                cacheDir.mkdirs();
                return cacheDir;
        }
    }
}
