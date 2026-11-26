package c8;

import android.content.SharedPreferences;
import java.util.concurrent.Callable;

/* JADX INFO: loaded from: classes.dex */
public final class a implements Callable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ SharedPreferences f5534a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ String f5535b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Boolean f5536c;

    public a(SharedPreferences sharedPreferences, String str, Boolean bool) {
        this.f5534a = sharedPreferences;
        this.f5535b = str;
        this.f5536c = bool;
    }

    @Override // java.util.concurrent.Callable
    public final /* synthetic */ Object call() throws Exception {
        return Boolean.valueOf(this.f5534a.getBoolean(this.f5535b, this.f5536c.booleanValue()));
    }
}
