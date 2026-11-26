package c8;

import android.content.SharedPreferences;
import java.util.concurrent.Callable;

/* JADX INFO: loaded from: classes.dex */
public final class c implements Callable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ SharedPreferences f5540a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ String f5541b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Long f5542c;

    public c(SharedPreferences sharedPreferences, String str, Long l10) {
        this.f5540a = sharedPreferences;
        this.f5541b = str;
        this.f5542c = l10;
    }

    @Override // java.util.concurrent.Callable
    public final /* synthetic */ Object call() throws Exception {
        return Long.valueOf(this.f5540a.getLong(this.f5541b, this.f5542c.longValue()));
    }
}
