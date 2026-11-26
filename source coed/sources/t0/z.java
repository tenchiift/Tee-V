package t0;

import android.os.Build;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class z {

    public static class a extends c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final View f34020a;

        public a(View view) {
            this.f34020a = view;
        }
    }

    public static class b extends a {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public View f34021b;
    }

    public static class c {
    }

    public z(View view) {
        if (Build.VERSION.SDK_INT >= 30) {
            new b(view).f34021b = view;
        } else {
            new a(view);
        }
    }
}
