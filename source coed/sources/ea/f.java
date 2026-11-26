package ea;

import android.os.Looper;
import com.huawei.hmf.tasks.Task;
import fa.h;
import java.util.concurrent.ExecutionException;

/* JADX INFO: loaded from: classes.dex */
public final class f {
    public static <TResult> TResult a(Task<TResult> task) throws ExecutionException, InterruptedException {
        if (Looper.myLooper() == Looper.getMainLooper()) {
            throw new IllegalStateException("await must not be called on the UI thread");
        }
        if (task.c()) {
            if (task.d()) {
                return (TResult) task.b();
            }
            throw new ExecutionException(task.a());
        }
        h.a aVar = new h.a();
        fa.f fVar = (fa.f) task;
        e eVar = e.f22455c;
        fVar.e(new fa.e(eVar.f22457b, aVar));
        fVar.e(new fa.c(eVar.f22457b, aVar));
        aVar.f22805a.await();
        if (task.d()) {
            return (TResult) task.b();
        }
        throw new ExecutionException(task.a());
    }
}
