package p9;

import com.ctc.wstx.io.CharsetNames;
import java.nio.charset.Charset;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Charset f30911a = Charset.forName(CharsetNames.CS_US_ASCII);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Charset f30912b = Charset.forName(CharsetNames.CS_ISO_LATIN1);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Charset f30913c = Charset.forName("UTF-8");

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final Charset f30914d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final Charset f30915e;

    static {
        Charset.forName(CharsetNames.CS_UTF16BE);
        f30914d = Charset.forName(CharsetNames.CS_UTF16LE);
        f30915e = Charset.forName(CharsetNames.CS_UTF16);
    }
}
