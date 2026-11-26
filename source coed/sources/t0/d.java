package t0;

import android.content.ClipData;
import android.net.Uri;
import android.os.Bundle;
import android.view.ContentInfo;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final e f33876a;

    public static final class a implements b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ContentInfo.Builder f33877a;

        public a(ClipData clipData, int i10) {
            this.f33877a = t0.c.a(clipData, i10);
        }

        @Override // t0.d.b
        public final void a(Uri uri) {
            this.f33877a.setLinkUri(uri);
        }

        @Override // t0.d.b
        public final void b(int i10) {
            this.f33877a.setFlags(i10);
        }

        @Override // t0.d.b
        public final d build() {
            return new d(new C0356d(this.f33877a.build()));
        }

        @Override // t0.d.b
        public final void setExtras(Bundle bundle) {
            this.f33877a.setExtras(bundle);
        }
    }

    public interface b {
        void a(Uri uri);

        void b(int i10);

        d build();

        void setExtras(Bundle bundle);
    }

    public static final class c implements b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public ClipData f33878a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f33879b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f33880c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public Uri f33881d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public Bundle f33882e;

        @Override // t0.d.b
        public final void a(Uri uri) {
            this.f33881d = uri;
        }

        @Override // t0.d.b
        public final void b(int i10) {
            this.f33880c = i10;
        }

        @Override // t0.d.b
        public final d build() {
            return new d(new f(this));
        }

        @Override // t0.d.b
        public final void setExtras(Bundle bundle) {
            this.f33882e = bundle;
        }
    }

    /* JADX INFO: renamed from: t0.d$d, reason: collision with other inner class name */
    public static final class C0356d implements e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ContentInfo f33883a;

        public C0356d(ContentInfo contentInfo) {
            contentInfo.getClass();
            this.f33883a = contentInfo;
        }

        @Override // t0.d.e
        public final ContentInfo a() {
            return this.f33883a;
        }

        @Override // t0.d.e
        public final int b() {
            return this.f33883a.getSource();
        }

        @Override // t0.d.e
        public final ClipData c() {
            return this.f33883a.getClip();
        }

        public final String toString() {
            return "ContentInfoCompat{" + this.f33883a + "}";
        }

        @Override // t0.d.e
        public final int v() {
            return this.f33883a.getFlags();
        }
    }

    public interface e {
        ContentInfo a();

        int b();

        ClipData c();

        int v();
    }

    public static final class f implements e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ClipData f33884a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f33885b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f33886c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final Uri f33887d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final Bundle f33888e;

        public f(c cVar) {
            ClipData clipData = cVar.f33878a;
            clipData.getClass();
            this.f33884a = clipData;
            int i10 = cVar.f33879b;
            if (i10 < 0) {
                Locale locale = Locale.US;
                throw new IllegalArgumentException("source is out of range of [0, 5] (too low)");
            }
            if (i10 > 5) {
                Locale locale2 = Locale.US;
                throw new IllegalArgumentException("source is out of range of [0, 5] (too high)");
            }
            this.f33885b = i10;
            int i11 = cVar.f33880c;
            if ((i11 & 1) == i11) {
                this.f33886c = i11;
                this.f33887d = cVar.f33881d;
                this.f33888e = cVar.f33882e;
            } else {
                throw new IllegalArgumentException("Requested flags 0x" + Integer.toHexString(i11) + ", but only 0x" + Integer.toHexString(1) + " are allowed");
            }
        }

        @Override // t0.d.e
        public final ContentInfo a() {
            return null;
        }

        @Override // t0.d.e
        public final int b() {
            return this.f33885b;
        }

        @Override // t0.d.e
        public final ClipData c() {
            return this.f33884a;
        }

        public final String toString() {
            String strValueOf;
            String str;
            StringBuilder sb2 = new StringBuilder("ContentInfoCompat{clip=");
            sb2.append(this.f33884a.getDescription());
            sb2.append(", source=");
            int i10 = this.f33885b;
            if (i10 == 0) {
                strValueOf = "SOURCE_APP";
            } else if (i10 == 1) {
                strValueOf = "SOURCE_CLIPBOARD";
            } else if (i10 == 2) {
                strValueOf = "SOURCE_INPUT_METHOD";
            } else if (i10 == 3) {
                strValueOf = "SOURCE_DRAG_AND_DROP";
            } else if (i10 != 4) {
                strValueOf = i10 != 5 ? String.valueOf(i10) : "SOURCE_PROCESS_TEXT";
            } else {
                strValueOf = "SOURCE_AUTOFILL";
            }
            sb2.append(strValueOf);
            sb2.append(", flags=");
            int i11 = this.f33886c;
            sb2.append((i11 & 1) != 0 ? "FLAG_CONVERT_TO_PLAIN_TEXT" : String.valueOf(i11));
            Uri uri = this.f33887d;
            if (uri == null) {
                str = "";
            } else {
                str = ", hasLinkUri(" + uri.toString().length() + ")";
            }
            sb2.append(str);
            return a0.a.c(sb2, this.f33888e != null ? ", hasExtras" : "", "}");
        }

        @Override // t0.d.e
        public final int v() {
            return this.f33886c;
        }
    }

    public d(e eVar) {
        this.f33876a = eVar;
    }

    public final String toString() {
        return this.f33876a.toString();
    }
}
