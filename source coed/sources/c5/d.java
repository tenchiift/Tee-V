package c5;

import android.content.Context;
import android.media.AudioManager;
import android.os.Handler;
import com.unity3d.services.core.device.MimeTypes;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final AudioManager f4952a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final a f4953b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public n1.b f4954c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f4955d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public float f4956e = 1.0f;

    public class a implements AudioManager.OnAudioFocusChangeListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Handler f4957a;

        public a(Handler handler) {
            this.f4957a = handler;
        }

        @Override // android.media.AudioManager.OnAudioFocusChangeListener
        public final void onAudioFocusChange(final int i10) {
            this.f4957a.post(new Runnable() { // from class: c5.c
                @Override // java.lang.Runnable
                public final void run() {
                    d dVar = d.this;
                    int i11 = i10;
                    if (i11 == -3 || i11 == -2) {
                        if (i11 != -2) {
                            dVar.c(3);
                            return;
                        } else {
                            dVar.b(0);
                            dVar.c(2);
                            return;
                        }
                    }
                    if (i11 == -1) {
                        dVar.b(-1);
                        dVar.a();
                    } else if (i11 != 1) {
                        a9.b.e(i11, "Unknown focus change type: ", "AudioFocusManager");
                    } else {
                        dVar.c(1);
                        dVar.b(1);
                    }
                }
            });
        }
    }

    public d(Context context, Handler handler, n1.b bVar) {
        AudioManager audioManager = (AudioManager) context.getApplicationContext().getSystemService(MimeTypes.BASE_TYPE_AUDIO);
        audioManager.getClass();
        this.f4952a = audioManager;
        this.f4954c = bVar;
        this.f4953b = new a(handler);
        this.f4955d = 0;
    }

    public final void a() {
        if (this.f4955d == 0) {
            return;
        }
        if (d7.j0.f21513a < 26) {
            this.f4952a.abandonAudioFocus(this.f4953b);
        }
        c(0);
    }

    public final void b(int i10) {
        n1.b bVar = this.f4954c;
        if (bVar != null) {
            n1 n1Var = n1.this;
            boolean zB = n1Var.B();
            int i11 = 1;
            if (zB && i10 != 1) {
                i11 = 2;
            }
            n1Var.h0(i10, i11, zB);
        }
    }

    public final void c(int i10) {
        if (this.f4955d == i10) {
            return;
        }
        this.f4955d = i10;
        float f10 = i10 == 3 ? 0.2f : 1.0f;
        if (this.f4956e == f10) {
            return;
        }
        this.f4956e = f10;
        n1.b bVar = this.f4954c;
        if (bVar != null) {
            n1 n1Var = n1.this;
            n1Var.Z(1, 2, Float.valueOf(n1Var.D * n1Var.f5159n.f4956e));
        }
    }

    public final int d(int i10, boolean z10) {
        a();
        return z10 ? 1 : -1;
    }
}
