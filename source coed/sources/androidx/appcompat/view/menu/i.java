package androidx.appcompat.view.menu;

import android.content.DialogInterface;
import android.view.KeyEvent;
import android.view.View;
import android.view.Window;
import androidx.appcompat.view.menu.f.a;

/* JADX INFO: loaded from: classes.dex */
public final class i implements DialogInterface.OnKeyListener, DialogInterface.OnClickListener, DialogInterface.OnDismissListener, m.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public s f1620a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public androidx.appcompat.app.g f1621b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public f f1622c;

    @Override // androidx.appcompat.view.menu.m.a
    public final void b(h hVar, boolean z10) {
        androidx.appcompat.app.g gVar;
        if ((z10 || hVar == this.f1620a) && (gVar = this.f1621b) != null) {
            gVar.dismiss();
        }
    }

    @Override // androidx.appcompat.view.menu.m.a
    public final boolean c(h hVar) {
        return false;
    }

    @Override // android.content.DialogInterface.OnClickListener
    public final void onClick(DialogInterface dialogInterface, int i10) {
        s sVar = this.f1620a;
        f fVar = this.f1622c;
        if (fVar.f1588f == null) {
            fVar.f1588f = fVar.new a();
        }
        sVar.q(fVar.f1588f.getItem(i10), null, 0);
    }

    @Override // android.content.DialogInterface.OnDismissListener
    public final void onDismiss(DialogInterface dialogInterface) {
        this.f1622c.b(this.f1620a, true);
    }

    @Override // android.content.DialogInterface.OnKeyListener
    public final boolean onKey(DialogInterface dialogInterface, int i10, KeyEvent keyEvent) {
        Window window;
        View decorView;
        KeyEvent.DispatcherState keyDispatcherState;
        View decorView2;
        KeyEvent.DispatcherState keyDispatcherState2;
        s sVar = this.f1620a;
        if (i10 == 82 || i10 == 4) {
            if (keyEvent.getAction() == 0 && keyEvent.getRepeatCount() == 0) {
                Window window2 = this.f1621b.getWindow();
                if (window2 != null && (decorView2 = window2.getDecorView()) != null && (keyDispatcherState2 = decorView2.getKeyDispatcherState()) != null) {
                    keyDispatcherState2.startTracking(keyEvent, this);
                    return true;
                }
            } else if (keyEvent.getAction() == 1 && !keyEvent.isCanceled() && (window = this.f1621b.getWindow()) != null && (decorView = window.getDecorView()) != null && (keyDispatcherState = decorView.getKeyDispatcherState()) != null && keyDispatcherState.isTracking(keyEvent)) {
                sVar.c(true);
                dialogInterface.dismiss();
                return true;
            }
        }
        return sVar.performShortcut(i10, keyEvent, 0);
    }
}
