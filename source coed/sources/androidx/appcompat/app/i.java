package androidx.appcompat.app;

import androidx.activity.ComponentActivity;

/* JADX INFO: loaded from: classes.dex */
public final class i implements f.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ AppCompatActivity f1422a;

    public i(AppCompatActivity appCompatActivity) {
        this.f1422a = appCompatActivity;
    }

    @Override // f.b
    public final void a(ComponentActivity componentActivity) {
        AppCompatActivity appCompatActivity = this.f1422a;
        k kVarI = appCompatActivity.i();
        kVarI.f();
        appCompatActivity.getSavedStateRegistry().a("androidx:appcompat");
        kVarI.i();
    }
}
