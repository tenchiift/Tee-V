package androidx.profileinstaller;

import android.content.res.AssetManager;
import android.os.Build;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.Serializable;
import java.util.concurrent.Executor;
import t1.h;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Executor f3653a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final c.InterfaceC0036c f3654b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final byte[] f3655c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final File f3656d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f3657e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f3658f = false;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public t1.b[] f3659g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public byte[] f3660h;

    public b(AssetManager assetManager, Executor executor, c.InterfaceC0036c interfaceC0036c, String str, File file) {
        this.f3653a = executor;
        this.f3654b = interfaceC0036c;
        this.f3657e = str;
        this.f3656d = file;
        int i10 = Build.VERSION.SDK_INT;
        byte[] bArr = null;
        if (i10 >= 24) {
            if (i10 < 31) {
                switch (i10) {
                    case 24:
                    case 25:
                        bArr = h.f34041e;
                        break;
                    case 26:
                        bArr = h.f34040d;
                        break;
                    case 27:
                        bArr = h.f34039c;
                        break;
                    case 28:
                    case 29:
                    case 30:
                        bArr = h.f34038b;
                        break;
                }
            } else {
                bArr = h.f34037a;
            }
        }
        this.f3655c = bArr;
    }

    public final FileInputStream a(AssetManager assetManager, String str) throws IOException {
        try {
            return assetManager.openFd(str).createInputStream();
        } catch (FileNotFoundException e10) {
            String message = e10.getMessage();
            if (message == null) {
                return null;
            }
            message.contains("compressed");
            return null;
        }
    }

    public final void b(final int i10, final Serializable serializable) {
        this.f3653a.execute(new Runnable() { // from class: t1.a
            @Override // java.lang.Runnable
            public final void run() {
                this.f34022a.f3654b.a(i10, serializable);
            }
        });
    }
}
