package z7;

import android.os.IBinder;
import java.lang.reflect.Field;
import t7.g;

/* JADX INFO: loaded from: classes.dex */
public final class b extends a.AbstractBinderC0405a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final T f37381a;

    public b(T t10) {
        super("com.google.android.gms.dynamic.IObjectWrapper");
        this.f37381a = t10;
    }

    public static <T> T t1(a aVar) {
        if (aVar instanceof b) {
            return ((b) aVar).f37381a;
        }
        IBinder iBinderAsBinder = aVar.asBinder();
        Field[] declaredFields = iBinderAsBinder.getClass().getDeclaredFields();
        Field field = null;
        int i10 = 0;
        for (Field field2 : declaredFields) {
            if (!field2.isSynthetic()) {
                i10++;
                field = field2;
            }
        }
        if (i10 != 1) {
            int length = declaredFields.length;
            StringBuilder sb2 = new StringBuilder(64);
            sb2.append("Unexpected number of IObjectWrapper declared fields: ");
            sb2.append(length);
            throw new IllegalArgumentException(sb2.toString());
        }
        g.f(field);
        if (field.isAccessible()) {
            throw new IllegalArgumentException("IObjectWrapper declared field not private!");
        }
        field.setAccessible(true);
        try {
            return (T) field.get(iBinderAsBinder);
        } catch (IllegalAccessException e10) {
            throw new IllegalArgumentException("Could not access the field in remoteBinder.", e10);
        } catch (NullPointerException e11) {
            throw new IllegalArgumentException("Binder object is null.", e11);
        }
    }
}
