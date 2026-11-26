package androidx.appcompat.widget;

import android.content.Context;
import android.content.ContextWrapper;

/* JADX INFO: loaded from: classes.dex */
public final class n0 extends ContextWrapper {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Object f2105a = null;

    public static void a(Context context) {
        if ((context instanceof n0) || (context.getResources() instanceof p0)) {
            return;
        }
        context.getResources();
        int i10 = b1.f1992a;
    }
}
