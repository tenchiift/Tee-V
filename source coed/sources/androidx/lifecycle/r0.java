package androidx.lifecycle;

import android.app.Application;
import java.lang.reflect.InvocationTargetException;

/* JADX INFO: loaded from: classes.dex */
public final class r0 extends u0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static r0 f2986c;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Application f2987b;

    public r0(Application application) {
        this.f2987b = application;
    }

    @Override // androidx.lifecycle.u0, androidx.lifecycle.s0
    public final p0 a(Class cls, m1.b bVar) {
        if (this.f2987b != null) {
            return b(cls);
        }
        Application application = (Application) bVar.f28014a.get(q0.f2985a);
        if (application != null) {
            return c(cls, application);
        }
        if (a.class.isAssignableFrom(cls)) {
            throw new IllegalArgumentException("CreationExtras must have an application by `APPLICATION_KEY`");
        }
        return super.b(cls);
    }

    @Override // androidx.lifecycle.u0, androidx.lifecycle.s0
    public final <T extends p0> T b(Class<T> cls) {
        Application application = this.f2987b;
        if (application != null) {
            return (T) c(cls, application);
        }
        throw new UnsupportedOperationException("AndroidViewModelFactory constructed with empty constructor works only with create(modelClass: Class<T>, extras: CreationExtras).");
    }

    public final <T extends p0> T c(Class<T> cls, Application application) {
        if (!a.class.isAssignableFrom(cls)) {
            return (T) super.b(cls);
        }
        try {
            return cls.getConstructor(Application.class).newInstance(application);
        } catch (IllegalAccessException e10) {
            throw new RuntimeException("Cannot create an instance of " + cls, e10);
        } catch (InstantiationException e11) {
            throw new RuntimeException("Cannot create an instance of " + cls, e11);
        } catch (NoSuchMethodException e12) {
            throw new RuntimeException("Cannot create an instance of " + cls, e12);
        } catch (InvocationTargetException e13) {
            throw new RuntimeException("Cannot create an instance of " + cls, e13);
        }
    }
}
