package androidx.appcompat.widget;

/* JADX INFO: loaded from: classes.dex */
public final class o extends d0 {
    public final /* synthetic */ AppCompatSpinner.e j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ AppCompatSpinner f2106k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o(AppCompatSpinner appCompatSpinner, AppCompatSpinner appCompatSpinner2, AppCompatSpinner.e eVar) {
        super(appCompatSpinner2);
        this.f2106k = appCompatSpinner;
        this.j = eVar;
    }

    @Override // androidx.appcompat.widget.d0
    public final androidx.appcompat.view.menu.p b() {
        return this.j;
    }

    @Override // androidx.appcompat.widget.d0
    public final boolean c() {
        AppCompatSpinner appCompatSpinner = this.f2106k;
        if (appCompatSpinner.getInternalPopup().a()) {
            return true;
        }
        appCompatSpinner.f1824f.j(appCompatSpinner.getTextDirection(), appCompatSpinner.getTextAlignment());
        return true;
    }
}
