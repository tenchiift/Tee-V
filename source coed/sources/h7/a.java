package h7;

import android.content.Context;
import android.content.SharedPreferences;
import java.util.concurrent.locks.ReentrantLock;
import javax.annotation.concurrent.GuardedBy;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final ReentrantLock f23851c = new ReentrantLock();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    @GuardedBy("sLk")
    public static a f23852d;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ReentrantLock f23853a = new ReentrantLock();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    @GuardedBy("mLk")
    public final SharedPreferences f23854b;

    public a(Context context) {
        this.f23854b = context.getSharedPreferences("com.google.android.gms.signin", 0);
    }

    public final String a(String str) {
        ReentrantLock reentrantLock = this.f23853a;
        reentrantLock.lock();
        try {
            return this.f23854b.getString(str, null);
        } finally {
            reentrantLock.unlock();
        }
    }
}
