package z4;

import android.text.Layout;
import android.text.SpannableStringBuilder;
import android.text.style.StyleSpan;
import android.text.style.UnderlineSpan;
import android.util.Log;
import b5.m;
import java.util.Stack;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Pattern f37358b = Pattern.compile("^(\\S+)\\s+-->\\s+(\\S+)(.*)?$");

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Pattern f37359c = Pattern.compile("^NOTE(( |\t).*)?$");

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final Pattern f37360d = Pattern.compile("(\\S+?):(\\S+)");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final StringBuilder f37361a = new StringBuilder();

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f37362a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f37363b;

        public a(String str, int i10) {
            this.f37363b = i10;
            this.f37362a = str;
        }
    }

    public static void a(a aVar, SpannableStringBuilder spannableStringBuilder) {
        String str = aVar.f37362a;
        int i10 = aVar.f37363b;
        str.getClass();
        switch (str) {
            case "b":
                spannableStringBuilder.setSpan(new StyleSpan(1), i10, spannableStringBuilder.length(), 33);
                break;
            case "i":
                spannableStringBuilder.setSpan(new StyleSpan(2), i10, spannableStringBuilder.length(), 33);
                break;
            case "u":
                spannableStringBuilder.setSpan(new UnderlineSpan(), i10, spannableStringBuilder.length(), 33);
                break;
        }
    }

    public static Matcher b(m mVar) {
        String strF;
        while (true) {
            String strF2 = mVar.f();
            if (strF2 == null) {
                return null;
            }
            if (f37359c.matcher(strF2).matches()) {
                do {
                    strF = mVar.f();
                    if (strF == null) {
                        break;
                    }
                } while (!strF.isEmpty());
            } else {
                Matcher matcher = f37358b.matcher(strF2);
                if (matcher.matches()) {
                    return matcher;
                }
            }
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:47:0x00b8  */
    public static void c(String str, b.C0404b c0404b) {
        int i10;
        Layout.Alignment alignment;
        Matcher matcher = f37360d.matcher(str);
        while (matcher.find()) {
            int i11 = 1;
            String strGroup = matcher.group(1);
            String strGroup2 = matcher.group(2);
            try {
                if ("line".equals(strGroup)) {
                    int iIndexOf = strGroup2.indexOf(44);
                    if (iIndexOf != -1) {
                        String strSubstring = strGroup2.substring(iIndexOf + 1);
                        strSubstring.getClass();
                        switch (strSubstring) {
                            case "center":
                            case "middle":
                                i10 = 1;
                                break;
                            case "end":
                                i10 = 2;
                                break;
                            case "start":
                                i10 = 0;
                                break;
                            default:
                                Log.w("WebvttCueParser", "Invalid anchor value: ".concat(strSubstring));
                                i10 = Integer.MIN_VALUE;
                                break;
                        }
                        c0404b.f37355g = i10;
                        strGroup2 = strGroup2.substring(0, iIndexOf);
                    } else {
                        c0404b.f37355g = Integer.MIN_VALUE;
                    }
                    if (strGroup2.endsWith("%")) {
                        c0404b.f37353e = e.a(strGroup2);
                        c0404b.f37354f = 0;
                    } else {
                        c0404b.f37353e = Integer.parseInt(strGroup2);
                        c0404b.f37354f = 1;
                    }
                } else if ("align".equals(strGroup)) {
                    strGroup2.getClass();
                    switch (strGroup2.hashCode()) {
                        case -1364013995:
                            if (!strGroup2.equals("center")) {
                                i11 = -1;
                            } else {
                                i11 = 0;
                            }
                            break;
                        case -1074341483:
                            if (!strGroup2.equals("middle")) {
                                i11 = -1;
                            }
                            break;
                        case 100571:
                            if (!strGroup2.equals("end")) {
                                i11 = -1;
                            } else {
                                i11 = 2;
                            }
                            break;
                        case 3317767:
                            if (!strGroup2.equals("left")) {
                                i11 = -1;
                            } else {
                                i11 = 3;
                            }
                            break;
                        case 108511772:
                            if (!strGroup2.equals("right")) {
                                i11 = -1;
                            } else {
                                i11 = 4;
                            }
                            break;
                        case 109757538:
                            if (!strGroup2.equals("start")) {
                                i11 = -1;
                            } else {
                                i11 = 5;
                            }
                            break;
                        default:
                            i11 = -1;
                            break;
                    }
                    switch (i11) {
                        case 0:
                        case 1:
                            alignment = Layout.Alignment.ALIGN_CENTER;
                            break;
                        case 2:
                        case 4:
                            alignment = Layout.Alignment.ALIGN_OPPOSITE;
                            break;
                        case 3:
                        case 5:
                            alignment = Layout.Alignment.ALIGN_NORMAL;
                            break;
                        default:
                            Log.w("WebvttCueParser", "Invalid alignment value: ".concat(strGroup2));
                            alignment = null;
                            break;
                    }
                    c0404b.f37352d = alignment;
                } else if ("position".equals(strGroup)) {
                    int iIndexOf2 = strGroup2.indexOf(44);
                    if (iIndexOf2 != -1) {
                        String strSubstring2 = strGroup2.substring(iIndexOf2 + 1);
                        strSubstring2.getClass();
                        switch (strSubstring2.hashCode()) {
                            case -1364013995:
                                if (strSubstring2.equals("center")) {
                                }
                                break;
                            case -1074341483:
                                if (strSubstring2.equals("middle")) {
                                }
                                break;
                            case 100571:
                                if (strSubstring2.equals("end")) {
                                }
                                break;
                            case 109757538:
                                if (strSubstring2.equals("start")) {
                                }
                                break;
                        }
                        /*  JADX ERROR: Method code generation error
                            java.lang.NullPointerException: Switch insn not found in header
                            	at java.base/java.util.Objects.requireNonNull(Objects.java:259)
                            	at jadx.core.codegen.RegionGen.makeSwitch(RegionGen.java:246)
                            	at jadx.core.dex.regions.SwitchRegion.generate(SwitchRegion.java:90)
                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                            	at jadx.core.dex.regions.Region.generate(Region.java:35)
                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                            	at jadx.core.codegen.RegionGen.makeRegionIndent(RegionGen.java:83)
                            	at jadx.core.codegen.RegionGen.makeIf(RegionGen.java:126)
                            	at jadx.core.dex.regions.conditions.IfRegion.generate(IfRegion.java:90)
                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                            	at jadx.core.dex.regions.Region.generate(Region.java:35)
                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                            	at jadx.core.codegen.RegionGen.makeRegionIndent(RegionGen.java:83)
                            	at jadx.core.codegen.RegionGen.makeIf(RegionGen.java:126)
                            	at jadx.core.codegen.RegionGen.connectElseIf(RegionGen.java:157)
                            	at jadx.core.codegen.RegionGen.makeIf(RegionGen.java:136)
                            	at jadx.core.codegen.RegionGen.connectElseIf(RegionGen.java:157)
                            	at jadx.core.codegen.RegionGen.makeIf(RegionGen.java:136)
                            	at jadx.core.dex.regions.conditions.IfRegion.generate(IfRegion.java:90)
                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                            	at jadx.core.dex.regions.Region.generate(Region.java:35)
                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                            	at jadx.core.codegen.RegionGen.makeRegionIndent(RegionGen.java:83)
                            	at jadx.core.codegen.RegionGen.makeTryCatch(RegionGen.java:320)
                            	at jadx.core.dex.regions.TryCatchRegion.generate(TryCatchRegion.java:85)
                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                            	at jadx.core.dex.regions.Region.generate(Region.java:35)
                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                            	at jadx.core.codegen.RegionGen.makeRegionIndent(RegionGen.java:83)
                            	at jadx.core.codegen.RegionGen.makeLoop(RegionGen.java:226)
                            	at jadx.core.dex.regions.loops.LoopRegion.generate(LoopRegion.java:173)
                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                            	at jadx.core.dex.regions.Region.generate(Region.java:35)
                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                            	at jadx.core.codegen.MethodGen.addRegionInsns(MethodGen.java:295)
                            	at jadx.core.codegen.MethodGen.addInstructions(MethodGen.java:274)
                            	at jadx.core.codegen.ClassGen.addMethodCode(ClassGen.java:420)
                            	at jadx.core.codegen.ClassGen.addMethod(ClassGen.java:345)
                            	at jadx.core.codegen.ClassGen.lambda$addInnerClsAndMethods$3(ClassGen.java:299)
                            	at java.base/java.util.stream.ForEachOps$ForEachOp$OfRef.accept(ForEachOps.java:184)
                            	at java.base/java.util.ArrayList.forEach(ArrayList.java:1596)
                            	at java.base/java.util.stream.SortedOps$RefSortingSink.end(SortedOps.java:395)
                            	at java.base/java.util.stream.Sink$ChainedReference.end(Sink.java:261)
                            */
                        /*
                            Method dump skipped, instruction units count: 538
                            To view this dump change 'Code comments level' option to 'DEBUG'
                        */
                        throw new UnsupportedOperationException("Method not decompiled: z4.c.c(java.lang.String, z4.b$b):void");
                    }

                    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
                    /* JADX WARN: Code duplicated, block: B:41:0x00a0  */
                    /* JADX WARN: Code duplicated, block: B:86:0x0142  */
                    /* JADX WARN: Failed to find 'out' block for switch in B:65:0x00e1. Please report as an issue. */
                    public static void d(String str, b.C0404b c0404b) {
                        String[] strArrSplit;
                        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder();
                        Stack stack = new Stack();
                        int i10 = 0;
                        int i11 = 0;
                        while (i11 < str.length()) {
                            char cCharAt = str.charAt(i11);
                            if (cCharAt == '&') {
                                i11++;
                                int iIndexOf = str.indexOf(59, i11);
                                int iIndexOf2 = str.indexOf(32, i11);
                                if (iIndexOf == -1) {
                                    iIndexOf = iIndexOf2;
                                } else if (iIndexOf2 != -1) {
                                    iIndexOf = Math.min(iIndexOf, iIndexOf2);
                                }
                                if (iIndexOf != -1) {
                                    String strSubstring = str.substring(i11, iIndexOf);
                                    strSubstring.getClass();
                                    switch (strSubstring) {
                                        case "gt":
                                            spannableStringBuilder.append('>');
                                            break;
                                        case "lt":
                                            spannableStringBuilder.append('<');
                                            break;
                                        case "amp":
                                            spannableStringBuilder.append('&');
                                            break;
                                        case "nbsp":
                                            spannableStringBuilder.append(' ');
                                            break;
                                        default:
                                            Log.w("WebvttCueParser", "ignoring unsupported entity: '&" + strSubstring + ";'");
                                            break;
                                    }
                                    if (iIndexOf == iIndexOf2) {
                                        spannableStringBuilder.append((CharSequence) " ");
                                    }
                                    i11 = iIndexOf + 1;
                                } else {
                                    spannableStringBuilder.append(cCharAt);
                                }
                            } else if (cCharAt != '<') {
                                spannableStringBuilder.append(cCharAt);
                                i11++;
                            } else {
                                int length = i11 + 1;
                                if (length < str.length()) {
                                    boolean z10 = str.charAt(length) == '/';
                                    int iIndexOf3 = str.indexOf(62, length);
                                    length = iIndexOf3 == -1 ? str.length() : iIndexOf3 + 1;
                                    int i12 = length - 2;
                                    boolean z11 = str.charAt(i12) == '/';
                                    int i13 = i11 + (z10 ? 2 : 1);
                                    if (!z11) {
                                        i12 = length - 1;
                                    }
                                    String strTrim = str.substring(i13, i12).replace("\\s+", " ").trim();
                                    if (strTrim.length() == 0) {
                                        strArrSplit = null;
                                    } else {
                                        if (strTrim.contains(" ")) {
                                            strTrim = strTrim.substring(i10, strTrim.indexOf(" "));
                                        }
                                        strArrSplit = strTrim.split("\\.");
                                    }
                                    if (strArrSplit != null) {
                                        String str2 = strArrSplit[i10];
                                        str2.getClass();
                                        switch (str2.hashCode()) {
                                            case 98:
                                                if (!str2.equals("b")) {
                                                }
                                                break;
                                            case 99:
                                                if (!str2.equals("c")) {
                                                }
                                                break;
                                            case 105:
                                                if (!str2.equals("i")) {
                                                }
                                                break;
                                            case 117:
                                                if (!str2.equals("u")) {
                                                }
                                                break;
                                            case 118:
                                                if (!str2.equals("v")) {
                                                }
                                                break;
                                            case 3314158:
                                                if (!str2.equals("lang")) {
                                                }
                                                break;
                                            default:
                                                break;
                                        }
                                        /*  JADX ERROR: Method code generation error
                                            java.lang.NullPointerException: Switch insn not found in header
                                            	at java.base/java.util.Objects.requireNonNull(Objects.java:259)
                                            	at jadx.core.codegen.RegionGen.makeSwitch(RegionGen.java:246)
                                            	at jadx.core.dex.regions.SwitchRegion.generate(SwitchRegion.java:90)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.codegen.RegionGen.makeRegionIndent(RegionGen.java:83)
                                            	at jadx.core.codegen.RegionGen.makeIf(RegionGen.java:126)
                                            	at jadx.core.dex.regions.conditions.IfRegion.generate(IfRegion.java:90)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.codegen.RegionGen.makeRegionIndent(RegionGen.java:83)
                                            	at jadx.core.codegen.RegionGen.makeIf(RegionGen.java:126)
                                            	at jadx.core.dex.regions.conditions.IfRegion.generate(IfRegion.java:90)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.codegen.RegionGen.makeRegionIndent(RegionGen.java:83)
                                            	at jadx.core.codegen.RegionGen.makeIf(RegionGen.java:140)
                                            	at jadx.core.codegen.RegionGen.connectElseIf(RegionGen.java:157)
                                            	at jadx.core.codegen.RegionGen.makeIf(RegionGen.java:136)
                                            	at jadx.core.dex.regions.conditions.IfRegion.generate(IfRegion.java:90)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.codegen.RegionGen.makeRegionIndent(RegionGen.java:83)
                                            	at jadx.core.codegen.RegionGen.makeLoop(RegionGen.java:226)
                                            	at jadx.core.dex.regions.loops.LoopRegion.generate(LoopRegion.java:173)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.codegen.MethodGen.addRegionInsns(MethodGen.java:295)
                                            	at jadx.core.codegen.MethodGen.addInstructions(MethodGen.java:274)
                                            	at jadx.core.codegen.ClassGen.addMethodCode(ClassGen.java:420)
                                            	at jadx.core.codegen.ClassGen.addMethod(ClassGen.java:345)
                                            	at jadx.core.codegen.ClassGen.lambda$addInnerClsAndMethods$3(ClassGen.java:299)
                                            	at java.base/java.util.stream.ForEachOps$ForEachOp$OfRef.accept(ForEachOps.java:184)
                                            	at java.base/java.util.ArrayList.forEach(ArrayList.java:1596)
                                            	at java.base/java.util.stream.SortedOps$RefSortingSink.end(SortedOps.java:395)
                                            	at java.base/java.util.stream.Sink$ChainedReference.end(Sink.java:261)
                                            */
                                        /*
                                            Method dump skipped, instruction units count: 516
                                            To view this dump change 'Code comments level' option to 'DEBUG'
                                        */
                                        throw new UnsupportedOperationException("Method not decompiled: z4.c.d(java.lang.String, z4.b$b):void");
                                    }
                                }
