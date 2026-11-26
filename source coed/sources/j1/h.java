package j1;

import android.os.Handler;
import android.view.LayoutInflater;
import androidx.fragment.app.FragmentActivity;
import java.io.PrintWriter;

/* JADX INFO: loaded from: classes.dex */
public abstract class h extends k7.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final FragmentActivity f25460a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final FragmentActivity f25461b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Handler f25462c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final p f25463d;

    public h(FragmentActivity fragmentActivity) {
        Handler handler = new Handler();
        this.f25460a = fragmentActivity;
        this.f25461b = fragmentActivity;
        this.f25462c = handler;
        this.f25463d = new p();
    }

    public abstract void s(PrintWriter printWriter, String[] strArr);

    public abstract FragmentActivity t();

    public abstract LayoutInflater u();

    public abstract void v();
}
