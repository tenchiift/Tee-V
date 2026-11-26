package v0;

import android.content.ClipDescription;
import android.net.Uri;
import android.os.Build;
import android.view.inputmethod.InputContentInfo;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final c f34892a;

    public static final class a implements c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final InputContentInfo f34893a;

        public a(Uri uri, ClipDescription clipDescription, Uri uri2) {
            this.f34893a = new InputContentInfo(uri, clipDescription, uri2);
        }

        public a(Object obj) {
            this.f34893a = (InputContentInfo) obj;
        }

        @Override // v0.d.c
        public final Object a() {
            return this.f34893a;
        }

        @Override // v0.d.c
        public final Uri b() {
            return this.f34893a.getContentUri();
        }

        @Override // v0.d.c
        public final void c() {
            this.f34893a.requestPermission();
        }

        @Override // v0.d.c
        public final Uri d() {
            return this.f34893a.getLinkUri();
        }

        @Override // v0.d.c
        public final ClipDescription getDescription() {
            return this.f34893a.getDescription();
        }
    }

    public static final class b implements c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Uri f34894a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final ClipDescription f34895b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final Uri f34896c;

        public b(Uri uri, ClipDescription clipDescription, Uri uri2) {
            this.f34894a = uri;
            this.f34895b = clipDescription;
            this.f34896c = uri2;
        }

        @Override // v0.d.c
        public final Object a() {
            return null;
        }

        @Override // v0.d.c
        public final Uri b() {
            return this.f34894a;
        }

        @Override // v0.d.c
        public final void c() {
        }

        @Override // v0.d.c
        public final Uri d() {
            return this.f34896c;
        }

        @Override // v0.d.c
        public final ClipDescription getDescription() {
            return this.f34895b;
        }
    }

    public interface c {
        Object a();

        Uri b();

        void c();

        Uri d();

        ClipDescription getDescription();
    }

    public d(Uri uri, ClipDescription clipDescription, Uri uri2) {
        if (Build.VERSION.SDK_INT >= 25) {
            this.f34892a = new a(uri, clipDescription, uri2);
        } else {
            this.f34892a = new b(uri, clipDescription, uri2);
        }
    }

    public d(a aVar) {
        this.f34892a = aVar;
    }
}
