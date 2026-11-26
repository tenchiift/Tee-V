package t0;

import android.view.View;
import android.view.ViewGroup;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class l0 implements wc.h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ ViewGroup f33935a;

    public l0(ViewGroup viewGroup) {
        this.f33935a = viewGroup;
    }

    @Override // wc.h
    public final Iterator<View> iterator() {
        return new m0(this.f33935a);
    }
}
