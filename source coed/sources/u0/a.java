package u0;

import android.os.Bundle;
import android.text.style.ClickableSpan;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class a extends ClickableSpan {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f34535a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final b f34536b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f34537c;

    public a(int i10, b bVar, int i11) {
        this.f34535a = i10;
        this.f34536b = bVar;
        this.f34537c = i11;
    }

    @Override // android.text.style.ClickableSpan
    public final void onClick(View view) {
        Bundle bundle = new Bundle();
        bundle.putInt("ACCESSIBILITY_CLICKABLE_SPAN_ID", this.f34535a);
        this.f34536b.f34539a.performAction(this.f34537c, bundle);
    }
}
