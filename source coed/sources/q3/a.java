package q3;

import androidx.appcompat.widget.i;
import j$.util.DesugarCollections;
import java.nio.charset.Charset;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final String f31135c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final Set<p3.b> f31136d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final a f31137e;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f31138a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f31139b;

    static {
        String strO = i.o("hts/frbslgiggolai.o/0clgbthfra=snpoo", "tp:/ieaeogn.ogepscmvc/o/ac?omtjo_rt3");
        f31135c = strO;
        i.o("hts/frbslgigp.ogepscmv/ieo/eaybtho", "tp:/ieaeogn-agolai.o/1frlglgc/aclg");
        i.o("AzSCki82AwsLzKd5O8zo", "IayckHiZRO1EFl1aGoK");
        f31136d = DesugarCollections.unmodifiableSet(new HashSet(Arrays.asList(new p3.b("proto"), new p3.b("json"))));
        f31137e = new a(strO, null);
    }

    public a(String str, String str2) {
        this.f31138a = str;
        this.f31139b = str2;
    }

    public static a a(byte[] bArr) {
        String str = new String(bArr, Charset.forName("UTF-8"));
        if (!str.startsWith("1$")) {
            throw new IllegalArgumentException("Version marker missing from extras");
        }
        String[] strArrSplit = str.substring(2).split(Pattern.quote("\\"), 2);
        if (strArrSplit.length != 2) {
            throw new IllegalArgumentException("Extra is not a valid encoded LegacyFlgDestination");
        }
        String str2 = strArrSplit[0];
        if (str2.isEmpty()) {
            throw new IllegalArgumentException("Missing endpoint in CCTDestination extras");
        }
        String str3 = strArrSplit[1];
        if (str3.isEmpty()) {
            str3 = null;
        }
        return new a(str2, str3);
    }
}
