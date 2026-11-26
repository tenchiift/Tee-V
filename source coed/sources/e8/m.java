package e8;

import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import com.google.android.gms.tasks.Continuation;
import com.google.android.gms.tasks.Task;
import com.google.android.gms.tasks.Tasks;
import java.lang.reflect.InvocationTargetException;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class m implements Continuation, r6.d, z3.b.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f22451a;

    public m() {
        Handler handler;
        Handler handlerA;
        Looper mainLooper = Looper.getMainLooper();
        if (Build.VERSION.SDK_INT >= 28) {
            handlerA = p0.e.a(mainLooper);
        } else {
            try {
                handler = (Handler) Handler.class.getDeclaredConstructor(Looper.class, Handler.Callback.class, Boolean.TYPE).newInstance(mainLooper, null, Boolean.TRUE);
            } catch (IllegalAccessException e10) {
                e = e10;
                Log.w("HandlerCompat", "Unable to invoke Handler(Looper, Callback, boolean) constructor", e);
                handler = new Handler(mainLooper);
            } catch (InstantiationException e11) {
                e = e11;
                Log.w("HandlerCompat", "Unable to invoke Handler(Looper, Callback, boolean) constructor", e);
                handler = new Handler(mainLooper);
            } catch (NoSuchMethodException e12) {
                e = e12;
                Log.w("HandlerCompat", "Unable to invoke Handler(Looper, Callback, boolean) constructor", e);
                handler = new Handler(mainLooper);
            } catch (InvocationTargetException e13) {
                Throwable cause = e13.getCause();
                if (cause instanceof RuntimeException) {
                    throw ((RuntimeException) cause);
                }
                if (!(cause instanceof Error)) {
                    throw new RuntimeException(cause);
                }
                throw ((Error) cause);
            }
            handlerA = handler;
        }
        this.f22451a = handlerA;
    }

    public /* synthetic */ m(Object obj) {
        this.f22451a = obj;
    }

    @Override // r6.d
    public int a(long j) {
        return j < 0 ? 0 : -1;
    }

    @Override // r6.d
    public List b(long j) {
        return j >= 0 ? (List) this.f22451a : Collections.EMPTY_LIST;
    }

    @Override // r6.d
    public long d(int i10) {
        d7.a.b(i10 == 0);
        return 0L;
    }

    @Override // r6.d
    public int e() {
        return 1;
    }

    @Override // z3.b.a
    public Object execute() {
        x3.l lVar = (x3.l) this.f22451a;
        Iterator<s3.i> it = lVar.f36663b.g().iterator();
        while (it.hasNext()) {
            lVar.f36664c.a(it.next(), 1);
        }
        return null;
    }

    @Override // com.google.android.gms.tasks.Continuation
    public Object then(Task task) {
        n nVar = (n) this.f22451a;
        if (task.isSuccessful() || task.isCanceled()) {
            return task;
        }
        Exception exception = task.getException();
        if (!(exception instanceof r7.b)) {
            return task;
        }
        int i10 = ((r7.b) exception).f32102a.f10663b;
        if (i10 == 43001 || i10 == 43002 || i10 == 43003 || i10 == 17) {
            return nVar.f22453b.getAppSetIdInfo();
        }
        if (i10 == 43000) {
            return Tasks.forException(new Exception("Failed to get app set ID due to an internal error. Please try again later."));
        }
        return i10 != 15 ? task : Tasks.forException(new Exception("The operation to get app set ID timed out. Please try again later."));
    }
}
