package com.ctc.wstx.shaded.msv_core.datatype.xsd;

import a0.a;
import a0.g;
import androidx.appcompat.widget.y;
import androidx.mediarouter.media.x;
import androidx.transition.j;
import com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext;
import com.ctc.wstx.shaded.msv_core.datatype.SerializationContext;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.regex.RegExp;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.regex.RegExpFactory;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.constant.ct;
import java.text.ParseException;

/* JADX INFO: loaded from: classes.dex */
public class AnyURIType extends BuiltinAtomicType implements Discrete {
    private static final long serialVersionUID = 1;
    public static final AnyURIType theInstance = new AnyURIType();
    private static final boolean[] isUric = createUricMap();
    static final RegExp regexp = createRegExp();

    private AnyURIType() {
        super("anyURI");
    }

    private static void appendByte(StringBuffer stringBuffer, int i10) {
        stringBuffer.append('%');
        appendHex(stringBuffer, i10 / 16);
        appendHex(stringBuffer, i10 % 16);
    }

    private static void appendEscaped(StringBuffer stringBuffer, char c10) {
        if (c10 < 127) {
            appendByte(stringBuffer, c10);
            return;
        }
        if (c10 < 2047) {
            appendByte(stringBuffer, (c10 >> 6) + 192);
            appendByte(stringBuffer, (c10 % '@') + 128);
        } else if (c10 < 65535) {
            appendByte(stringBuffer, (c10 >> '\f') + 224);
            appendByte(stringBuffer, ((c10 >> 6) % 64) + 128);
            appendByte(stringBuffer, (c10 % '@') + 128);
        }
    }

    private static void appendEscaped(StringBuffer stringBuffer, char c10, char c11) {
        int i10 = ((c10 & 1023) << 10) + (c11 & 1023);
        appendByte(stringBuffer, (i10 >> 18) + ct.f14579i);
        appendByte(stringBuffer, ((i10 >> 12) % 64) + 128);
        appendByte(stringBuffer, ((i10 >> 6) % 64) + 128);
        appendByte(stringBuffer, (i10 % 64) + 128);
    }

    private static void appendHex(StringBuffer stringBuffer, int i10) {
        if (i10 < 10) {
            stringBuffer.append((char) (i10 + 48));
        } else {
            stringBuffer.append((char) (i10 + 55));
        }
    }

    public static RegExp createRegExp() {
        String strD = x.d("(", "(([0-9a-zA-Z]|[\\-_\\.!~\\*'\\(\\)])|%[0-9a-fA-F]{2}|[:@&=\\+$,])*", "(;", "(([0-9a-zA-Z]|[\\-_\\.!~\\*'\\(\\)])|%[0-9a-fA-F]{2}|[:@&=\\+$,])*", ")*)");
        String strD2 = x.d("(", strD, "(/", strD, ")*)");
        String strB = a.b("((", a.b("(((([0-9a-zA-Z]|[\\-_\\.!~\\*'\\(\\)])|%[0-9a-fA-F]{2}|[;:&=\\+$,])*@)?", a9.a.d(a.b("((([0-9a-zA-Z]([0-9A-Za-z\\-]*[0-9a-zA-Z])?\\.)*[a-zA-Z]([0-9A-Za-z\\-]*[0-9a-zA-Z])?(\\.)?)|([0-9]{1,3}\\.[0-9]{1,3}\\.[0-9]{1,3}\\.[0-9]{1,3})|(", a.b("\\[", a.b("((", "(([0-9a-fA-F]{1,4}(:[0-9a-fA-F]{1,4})*(::([0-9a-fA-F]{1,4}(:[0-9a-fA-F]{1,4})*)?)?)|(::([0-9a-fA-F]{1,4}(:[0-9a-fA-F]{1,4})*)?))", "(:[0-9]{1,3}\\.[0-9]{1,3}\\.[0-9]{1,3}\\.[0-9]{1,3})?)|(::[0-9]{1,3}\\.[0-9]{1,3}\\.[0-9]{1,3}\\.[0-9]{1,3}))"), "\\]"), "))"), "(:[0-9]*)?"), ")?"), ")|((([0-9a-zA-Z]|[\\-_\\.!~\\*'\\(\\)])|%[0-9a-fA-F]{2}|[$,;:@&=\\+])+))");
        String strE = y.e("/", strD2);
        String strB2 = a.b("(([0-9a-zA-Z]|[\\-_\\.!~\\*'\\(\\)])|%[0-9a-fA-F]{2}|[;@&=\\+$,])+(", strE, ")?");
        String strD3 = x.d("//", strB, "(", strE, ")?");
        String strC = a.c(g.f("((", strD3, ")|(", strE, "))(\\?"), "([;/\\?:@&=\\+$,\\[\\]]|([0-9a-zA-Z]|[\\-_\\.!~\\*'\\(\\)])|%[0-9a-fA-F]{2})*", ")?");
        try {
            return RegExpFactory.createFactory().compile(a.c(g.f("(", x.d("[a-zA-Z][A-Za-z0-9\\+\\-\\.]*:((", strC, ")|(", "(([0-9a-zA-Z]|[\\-_\\.!~\\*'\\(\\)])|%[0-9a-fA-F]{2}|[;\\?:@&=\\+$,])(([;/\\?:@&=\\+$,\\[\\]]|([0-9a-zA-Z]|[\\-_\\.!~\\*'\\(\\)])|%[0-9a-fA-F]{2}))*", "))"), aw.aI, j.g(g.f("((", strD3, ")|(", strE, ")|("), strB2, "))(\\?", "([;/\\?:@&=\\+$,\\[\\]]|([0-9a-zA-Z]|[\\-_\\.!~\\*'\\(\\)])|%[0-9a-fA-F]{2})*", ")?"), ")?(#"), "([;/\\?:@&=\\+$,\\[\\]]|([0-9a-zA-Z]|[\\-_\\.!~\\*'\\(\\)])|%[0-9a-fA-F]{2})*", ")?"));
        } catch (ParseException unused) {
            throw new Error();
        }
    }

    private static boolean[] createUricMap() {
        boolean[] zArr = new boolean[128];
        for (int i10 = 97; i10 <= 122; i10++) {
            zArr[i10] = true;
        }
        for (int i11 = 65; i11 <= 90; i11++) {
            zArr[i11] = true;
        }
        for (int i12 = 48; i12 <= 57; i12++) {
            zArr[i12] = true;
        }
        char[] cArr = {'-', '_', '.', '!', '~', '*', '\'', '(', ')', '#', '%', '[', ']'};
        for (int i13 = 0; i13 < 13; i13++) {
            zArr[cArr[i13]] = true;
        }
        char[] cArr2 = {';', '/', '?', ':', '@', '&', '=', '+', '$', ','};
        for (int i14 = 0; i14 < 10; i14++) {
            zArr[cArr2[i14]] = true;
        }
        return zArr;
    }

    public static String escape(String str) {
        StringBuffer stringBuffer = new StringBuffer(str.length());
        int i10 = 0;
        while (i10 < str.length()) {
            char cCharAt = str.charAt(i10);
            if (cCharAt < 128 && isUric[cCharAt]) {
                stringBuffer.append(cCharAt);
            } else if (55296 > cCharAt || cCharAt >= 56320) {
                appendEscaped(stringBuffer, cCharAt);
            } else {
                i10++;
                appendEscaped(stringBuffer, cCharAt, str.charAt(i10));
            }
            i10++;
        }
        return new String(stringBuffer);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl
    public Object _createValue(String str, ValidationContext validationContext) {
        if (regexp.matches(escape(str))) {
            return str;
        }
        return null;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl
    public boolean checkFormat(String str, ValidationContext validationContext) {
        return regexp.matches(escape(str));
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public String convertToLexicalValue(Object obj, SerializationContext serializationContext) {
        if (obj instanceof String) {
            return (String) obj;
        }
        throw new IllegalArgumentException();
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.Discrete
    public final int countLength(Object obj) {
        return UnicodeUtil.countLength((String) obj);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public XSDatatype getBaseType() {
        return SimpleURType.theInstance;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.DatabindableDatatype
    public Class getJavaObjectType() {
        return String.class;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public final int isFacetApplicable(String str) {
        return (str.equals(XSDatatype.FACET_LENGTH) || str.equals(XSDatatype.FACET_MINLENGTH) || str.equals(XSDatatype.FACET_MAXLENGTH) || str.equals(XSDatatype.FACET_PATTERN) || str.equals(XSDatatype.FACET_WHITESPACE) || str.equals(XSDatatype.FACET_ENUMERATION)) ? 0 : -2;
    }
}
