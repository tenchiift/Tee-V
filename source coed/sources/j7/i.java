package j7;

import android.content.Context;
import androidx.annotation.RecentlyNonNull;
import androidx.annotation.RecentlyNullable;

/* JADX INFO: loaded from: classes.dex */
public abstract class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f25604a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f25605b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final a0 f25606c = new a0(this);

    public i(@RecentlyNonNull Context context, @RecentlyNonNull String str) {
        t7.g.f(context);
        this.f25604a = context.getApplicationContext();
        t7.g.c(str);
        this.f25605b = str;
    }

    @RecentlyNullable
    public abstract c a(@RecentlyNonNull String str);

    public abstract boolean b();
}
