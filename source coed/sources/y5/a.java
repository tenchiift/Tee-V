package y5;

import androidx.appcompat.widget.y;
import com.google.android.exoplayer2.Format;

/* JADX INFO: loaded from: classes.dex */
public interface a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final C0394a f37079a = new C0394a();

    /* JADX INFO: renamed from: y5.a$a, reason: collision with other inner class name */
    public class C0394a implements a {
        public final k7.c a(Format format) {
            String str = format.f9425l;
            if (str != null) {
                switch (str) {
                    case "application/vnd.dvb.ait":
                        return new z5.a();
                    case "application/x-icy":
                        return new b6.a();
                    case "application/id3":
                        return new c6.a(null);
                    case "application/x-emsg":
                        return new a6.a();
                    case "application/x-scte35":
                        return new d6.a();
                }
            }
            throw new IllegalArgumentException(y.e("Attempted to create decoder for unsupported MIME type: ", str));
        }

        public final boolean b(Format format) {
            String str = format.f9425l;
            return "application/id3".equals(str) || "application/x-emsg".equals(str) || "application/x-scte35".equals(str) || "application/x-icy".equals(str) || "application/vnd.dvb.ait".equals(str);
        }
    }
}
