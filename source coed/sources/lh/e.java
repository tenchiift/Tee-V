package lh;

import ag.g0;
import android.app.Activity;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Stack;

/* JADX INFO: loaded from: classes4.dex */
public final class e extends Handler {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Stack<Message> f27925a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final WeakReference<Activity> f27926b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f27927c;

    public e(Activity activity) {
        super(Looper.getMainLooper());
        this.f27925a = new Stack<>();
        this.f27926b = new WeakReference<>(activity);
    }

    public final void a(Runnable runnable) {
        if (runnable == null) {
            return;
        }
        Stack<Message> stack = this.f27925a;
        if (!stack.isEmpty()) {
            ArrayList arrayList = new ArrayList();
            for (Object obj : stack) {
                if (kotlin.jvm.internal.l.a(((Message) obj).getCallback(), runnable)) {
                    arrayList.add(obj);
                }
            }
            stack.removeAll(arrayList);
        }
        removeCallbacks(runnable);
    }

    public final void b(boolean z10) {
        if (this.f27927c == z10) {
            return;
        }
        if (z10) {
            this.f27927c = true;
            return;
        }
        this.f27927c = false;
        while (true) {
            Stack<Message> stack = this.f27925a;
            if (stack.isEmpty()) {
                return;
            } else {
                sendMessageAtFrontOfQueue(stack.pop());
            }
        }
    }

    @Override // android.os.Handler
    public final void dispatchMessage(Message message) {
        if (this.f27927c) {
            cc.n nVar = g0.f588c;
            this.f27925a.push(Message.obtain(message));
            return;
        }
        try {
            WeakReference<Activity> weakReference = this.f27926b;
            if (weakReference != null && weakReference.get() != null) {
                Runnable callback = message.getCallback();
                if (callback != null) {
                    callback.run();
                } else {
                    super.dispatchMessage(message);
                }
            }
        } catch (Exception e10) {
            g0.b(e10, null);
        }
    }
}
