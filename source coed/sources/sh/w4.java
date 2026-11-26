package sh;

import android.app.Activity;
import android.app.Dialog;
import android.content.DialogInterface;
import java.util.concurrent.ConcurrentSkipListSet;
import studio.scillarium.ottnavigator.ui.BaseTopLevelActivity;

/* JADX INFO: loaded from: classes4.dex */
public final class w4 extends Dialog {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Activity f33341a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f33342b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ch.f f33343c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f33344d;

    public w4(Activity activity, int i10, ch.f fVar) {
        super(activity);
        this.f33341a = activity;
        this.f33342b = i10;
        this.f33343c = fVar;
    }

    public final void a() {
        ConcurrentSkipListSet<Integer> concurrentSkipListSet;
        Activity activity = this.f33341a;
        BaseTopLevelActivity baseTopLevelActivity = activity instanceof BaseTopLevelActivity ? (BaseTopLevelActivity) activity : null;
        int i10 = this.f33342b;
        if (baseTopLevelActivity != null && (concurrentSkipListSet = baseTopLevelActivity.f33630g) != null) {
            concurrentSkipListSet.remove(Integer.valueOf(i10));
        }
        if (baseTopLevelActivity != null) {
            baseTopLevelActivity.o("wd_" + i10);
        }
        if (this.f33344d && baseTopLevelActivity != null) {
            baseTopLevelActivity.o(String.valueOf(i10));
        }
        ch.f fVar = this.f33343c;
        if (fVar != null) {
            fVar.invoke();
        }
    }

    @Override // android.app.Dialog
    public final void show() {
        ConcurrentSkipListSet<Integer> concurrentSkipListSet;
        ConcurrentSkipListSet<Integer> concurrentSkipListSet2;
        Activity activity = this.f33341a;
        BaseTopLevelActivity baseTopLevelActivity = activity instanceof BaseTopLevelActivity ? (BaseTopLevelActivity) activity : null;
        int i10 = this.f33342b;
        if (baseTopLevelActivity == null || (concurrentSkipListSet2 = baseTopLevelActivity.f33630g) == null || !concurrentSkipListSet2.contains(Integer.valueOf(i10))) {
            if ((baseTopLevelActivity == null || !baseTopLevelActivity.isFinishing()) && !isShowing()) {
                if (baseTopLevelActivity != null && (concurrentSkipListSet = baseTopLevelActivity.f33630g) != null) {
                    concurrentSkipListSet.add(Integer.valueOf(i10));
                }
                setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: sh.u4
                    @Override // android.content.DialogInterface.OnDismissListener
                    public final void onDismiss(DialogInterface dialogInterface) {
                        this.f33306a.a();
                    }
                });
                setOnCancelListener(new DialogInterface.OnCancelListener() { // from class: sh.v4
                    @Override // android.content.DialogInterface.OnCancelListener
                    public final void onCancel(DialogInterface dialogInterface) {
                        this.f33330a.a();
                    }
                });
                super.show();
                if (baseTopLevelActivity != null) {
                    baseTopLevelActivity.n(androidx.appcompat.view.menu.r.f(i10, "wd_"), new ah.c0(this, 7));
                }
            }
        }
    }
}
