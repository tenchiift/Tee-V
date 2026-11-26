package e;

import android.view.View;
import android.view.inputmethod.InputMethodManager;
import androidx.activity.ComponentActivity;
import java.lang.reflect.Field;

/* JADX INFO: loaded from: classes.dex */
public final class m implements androidx.lifecycle.p {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final cc.n f21884b = new cc.n(b.f21886a);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ComponentActivity f21885a;

    public static abstract class a {
        public abstract boolean a(InputMethodManager inputMethodManager);

        public abstract Object b(InputMethodManager inputMethodManager);

        public abstract View c(InputMethodManager inputMethodManager);
    }

    public static final class b extends kotlin.jvm.internal.m implements pc.a<a> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final b f21886a = new b(0);

        @Override // pc.a
        public final Object invoke() {
            try {
                Field declaredField = InputMethodManager.class.getDeclaredField("mServedView");
                declaredField.setAccessible(true);
                Field declaredField2 = InputMethodManager.class.getDeclaredField("mNextServedView");
                declaredField2.setAccessible(true);
                Field declaredField3 = InputMethodManager.class.getDeclaredField("mH");
                declaredField3.setAccessible(true);
                return new d(declaredField3, declaredField, declaredField2);
            } catch (NoSuchFieldException unused) {
                return c.f21887a;
            }
        }
    }

    public static final class c extends a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final c f21887a = new c();

        @Override // e.m.a
        public final boolean a(InputMethodManager inputMethodManager) {
            return false;
        }

        @Override // e.m.a
        public final Object b(InputMethodManager inputMethodManager) {
            return null;
        }

        @Override // e.m.a
        public final View c(InputMethodManager inputMethodManager) {
            return null;
        }
    }

    public static final class d extends a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Field f21888a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Field f21889b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final Field f21890c;

        public d(Field field, Field field2, Field field3) {
            this.f21888a = field;
            this.f21889b = field2;
            this.f21890c = field3;
        }

        @Override // e.m.a
        public final boolean a(InputMethodManager inputMethodManager) {
            try {
                this.f21890c.set(inputMethodManager, null);
                return true;
            } catch (IllegalAccessException unused) {
                return false;
            }
        }

        @Override // e.m.a
        public final Object b(InputMethodManager inputMethodManager) {
            try {
                return this.f21888a.get(inputMethodManager);
            } catch (IllegalAccessException unused) {
                return null;
            }
        }

        @Override // e.m.a
        public final View c(InputMethodManager inputMethodManager) {
            try {
                return (View) this.f21889b.get(inputMethodManager);
            } catch (ClassCastException | IllegalAccessException unused) {
                return null;
            }
        }
    }

    public m(ComponentActivity componentActivity) {
        this.f21885a = componentActivity;
    }

    @Override // androidx.lifecycle.p
    public final void onStateChanged(androidx.lifecycle.r rVar, androidx.lifecycle.k.a aVar) {
        InputMethodManager inputMethodManager;
        a aVar2;
        Object objB;
        if (aVar == androidx.lifecycle.k.a.ON_DESTROY && (objB = (aVar2 = (a) f21884b.getValue()).b((inputMethodManager = (InputMethodManager) this.f21885a.getSystemService("input_method")))) != null) {
            synchronized (objB) {
                View viewC = aVar2.c(inputMethodManager);
                if (viewC == null) {
                    return;
                }
                if (viewC.isAttachedToWindow()) {
                    return;
                }
                boolean zA = aVar2.a(inputMethodManager);
                if (zA) {
                    inputMethodManager.isActive();
                }
            }
        }
    }
}
