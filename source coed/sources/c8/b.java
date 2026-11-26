package c8;

import android.content.SharedPreferences;
import java.util.concurrent.Callable;

/* JADX INFO: loaded from: classes.dex */
public final class b implements Callable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ SharedPreferences f5537a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ String f5538b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Integer f5539c;

    public b(SharedPreferences sharedPreferences, String str, Integer num) {
        this.f5537a = sharedPreferences;
        this.f5538b = str;
        this.f5539c = num;
    }

    @Override // java.util.concurrent.Callable
    public final /* synthetic */ Object call() throws Exception {
        return Integer.valueOf(this.f5537a.getInt(this.f5538b, this.f5539c.intValue()));
    }
}
