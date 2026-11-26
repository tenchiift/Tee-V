package androidx.appcompat.app;

import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class e implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ View f1413a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ View f1414b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ AlertController f1415c;

    public e(AlertController alertController, View view, View view2) {
        this.f1415c = alertController;
        this.f1413a = view;
        this.f1414b = view2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        AlertController.b(this.f1415c.f1262f, this.f1413a, this.f1414b);
    }
}
