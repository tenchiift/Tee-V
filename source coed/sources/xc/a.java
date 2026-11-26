package xc;

import com.ctc.wstx.io.CharsetNames;
import java.nio.charset.Charset;

/* JADX INFO: loaded from: classes3.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final a f36810a = new a();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Charset f36811b = Charset.forName("UTF-8");

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Charset f36812c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final Charset f36813d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static volatile Charset f36814e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static volatile Charset f36815f;

    static {
        Charset.forName(CharsetNames.CS_UTF16);
        Charset.forName(CharsetNames.CS_UTF16BE);
        f36812c = Charset.forName(CharsetNames.CS_UTF16LE);
        Charset.forName(CharsetNames.CS_US_ASCII);
        f36813d = Charset.forName(CharsetNames.CS_ISO_LATIN1);
    }
}
