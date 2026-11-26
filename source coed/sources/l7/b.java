package l7;

import android.content.Context;
import android.net.Uri;
import android.os.AsyncTask;
import com.google.android.gms.cast.framework.media.ImageHints;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f27500a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ImageHints f27501b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Uri f27502c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public d f27503d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public a f27504e;

    public b(Context context) {
        this(context, new ImageHints(-1, 0, 0));
    }

    public b(Context context, ImageHints imageHints) {
        this.f27500a = context;
        this.f27501b = imageHints;
        b();
    }

    public final void a(Uri uri) {
        int i10;
        if (uri == null) {
            b();
            return;
        }
        if (uri.equals(this.f27502c)) {
            return;
        }
        b();
        this.f27502c = uri;
        ImageHints imageHints = this.f27501b;
        int i11 = imageHints.f10547b;
        Context context = this.f27500a;
        if (i11 == 0 || (i10 = imageHints.f10548c) == 0) {
            this.f27503d = new d(context, 0, 0, this);
        } else {
            this.f27503d = new d(context, i11, i10, this);
        }
        d dVar = this.f27503d;
        t7.g.f(dVar);
        Uri uri2 = this.f27502c;
        t7.g.f(uri2);
        dVar.executeOnExecutor(AsyncTask.THREAD_POOL_EXECUTOR, uri2);
    }

    public final void b() {
        d dVar = this.f27503d;
        if (dVar != null) {
            dVar.cancel(true);
            this.f27503d = null;
        }
        this.f27502c = null;
    }
}
