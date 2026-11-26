package xc;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes3.dex */
public final class g implements Serializable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Pattern f36837a;

    public g(String str) {
        this(Pattern.compile(str));
    }

    public g(String str, int i10) {
        this(Pattern.compile(str, 66));
    }

    public g(Pattern pattern) {
        this.f36837a = pattern;
    }

    public static f a(g gVar, CharSequence charSequence) {
        Matcher matcher = gVar.f36837a.matcher(charSequence);
        if (matcher.find(0)) {
            return new f(matcher, charSequence);
        }
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:15:0x005a  */
    public final String b(String str, pc.l lVar) {
        f fVarA = a(this, str);
        if (fVarA == null) {
            return str.toString();
        }
        int length = str.length();
        StringBuilder sb2 = new StringBuilder(length);
        int i10 = 0;
        do {
            sb2.append((CharSequence) str, i10, fVarA.b().f34756a);
            sb2.append((CharSequence) lVar.invoke(fVarA));
            i10 = fVarA.b().f34757b + 1;
            CharSequence charSequence = fVarA.f36833b;
            Matcher matcher = fVarA.f36832a;
            int iEnd = matcher.end() + (matcher.end() != matcher.start() ? 0 : 1);
            if (iEnd <= charSequence.length()) {
                Matcher matcher2 = matcher.pattern().matcher(charSequence);
                if (matcher2.find(iEnd)) {
                    fVarA = new f(matcher2, charSequence);
                } else {
                    fVarA = null;
                }
            } else {
                fVarA = null;
            }
            if (i10 >= length) {
                break;
            }
        } while (fVarA != null);
        if (i10 < length) {
            sb2.append((CharSequence) str, i10, length);
        }
        return sb2.toString();
    }

    public final List c(int i10, String str) {
        n.U(i10);
        Matcher matcher = this.f36837a.matcher(str);
        if (i10 == 1 || !matcher.find()) {
            return Collections.singletonList(str.toString());
        }
        int i11 = 10;
        if (i10 > 0 && i10 <= 10) {
            i11 = i10;
        }
        ArrayList arrayList = new ArrayList(i11);
        int i12 = i10 - 1;
        int iEnd = 0;
        do {
            arrayList.add(str.subSequence(iEnd, matcher.start()).toString());
            iEnd = matcher.end();
            if (i12 >= 0 && arrayList.size() == i12) {
                break;
            }
        } while (matcher.find());
        arrayList.add(str.subSequence(iEnd, str.length()).toString());
        return arrayList;
    }

    public final String toString() {
        return this.f36837a.toString();
    }
}
