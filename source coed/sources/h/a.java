package h;

import android.content.Context;
import android.content.Intent;

/* JADX INFO: loaded from: classes.dex */
public abstract class a<I, O> {

    /* JADX INFO: renamed from: h.a$a, reason: collision with other inner class name */
    public static final class C0234a<T> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final T f23587a;

        public C0234a(T t10) {
            this.f23587a = t10;
        }
    }

    public abstract Intent a(Object obj);

    public C0234a<O> b(Context context, I i10) {
        return null;
    }

    public abstract O c(int i10, Intent intent);
}
