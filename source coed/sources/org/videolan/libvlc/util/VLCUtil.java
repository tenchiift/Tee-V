package org.videolan.libvlc.util;

import android.annotation.TargetApi;
import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.net.Uri;
import android.os.Build;
import android.util.Log;
import com.unity3d.ads.core.data.datasource.AndroidDynamicDeviceInfoDataSource;
import java.io.BufferedReader;
import java.io.Closeable;
import java.io.File;
import java.io.FileReader;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public class VLCUtil {
    private static final String[] CPU_archs = {"*Pre-v4", "*v4", "*v4T", "v5T", "v5TE", "v5TEJ", "v6", "v6KZ", "v6T2", "v6K", "v7", "*v6-M", "*v6S-M", "*v7E-M", "*v8"};
    private static final int ELF_HEADER_SIZE = 52;
    private static final int EM_386 = 3;
    private static final int EM_AARCH64 = 183;
    private static final int EM_ARM = 40;
    private static final int EM_MIPS = 8;
    private static final int EM_X86_64 = 62;
    private static final int SECTION_HEADER_SIZE = 40;
    private static final int SHT_ARM_ATTRIBUTES = 1879048195;
    public static final String TAG = "VLC/LibVLC/Util";
    private static final String URI_AUTHORIZED_CHARS = "'()*";
    private static String errorMsg;
    private static boolean isCompatible;
    private static MachineSpecs machineSpecs;

    public static class ElfData {
        String att_arch;
        boolean att_fpu;
        int e_machine;
        int e_shnum;
        int e_shoff;
        boolean is64bits;
        ByteOrder order;
        int sh_offset;
        int sh_size;

        private ElfData() {
        }

        public /* synthetic */ ElfData(int i10) {
            this();
        }
    }

    public static class MachineSpecs {
        public float bogoMIPS;
        public float frequency;
        public boolean hasArmV6;
        public boolean hasArmV7;
        public boolean hasFpu;
        public boolean hasMips;
        public boolean hasNeon;
        public boolean hasX86;
        public boolean is64bits;
        public int processors;
    }

    /* JADX WARN: Code duplicated, block: B:16:0x003d  */
    public static Uri UriFromMrl(String str) {
        if (str == null) {
            return null;
        }
        char[] charArray = str.toCharArray();
        StringBuilder sb2 = new StringBuilder(charArray.length * 2);
        int i10 = 0;
        while (i10 < charArray.length) {
            char c10 = charArray[i10];
            if (c10 != '%' || charArray.length - i10 < 3) {
                sb2.append(c10);
            } else {
                try {
                    int i11 = Integer.parseInt(new String(charArray, i10 + 1, 2), 16);
                    if (URI_AUTHORIZED_CHARS.indexOf(i11) != -1) {
                        sb2.append((char) i11);
                        i10 += 2;
                    } else {
                        sb2.append(c10);
                    }
                } catch (NumberFormatException unused) {
                }
            }
            i10++;
        }
        return Uri.parse(sb2.toString());
    }

    private static void close(Closeable closeable) {
        if (closeable != null) {
            try {
                closeable.close();
            } catch (IOException unused) {
            }
        }
    }

    public static String encodeVLCString(String str) {
        char[] charArray = str.toCharArray();
        StringBuilder sb2 = new StringBuilder(charArray.length * 2);
        for (char c10 : charArray) {
            if (URI_AUTHORIZED_CHARS.indexOf(c10) != -1) {
                sb2.append("%");
                sb2.append(Integer.toHexString(c10));
            } else {
                sb2.append(c10);
            }
        }
        return sb2.toString();
    }

    public static String encodeVLCUri(Uri uri) {
        return encodeVLCString(uri.toString());
    }

    public static String[] getABIList() {
        return new String[]{Build.CPU_ABI, Build.CPU_ABI2};
    }

    @TargetApi(21)
    public static String[] getABIList21() {
        String[] strArr = Build.SUPPORTED_ABIS;
        return (strArr == null || strArr.length == 0) ? getABIList() : strArr;
    }

    public static String getErrorMsg() {
        return errorMsg;
    }

    public static MachineSpecs getMachineSpecs() {
        return machineSpecs;
    }

    private static String getString(ByteBuffer byteBuffer) {
        char c10;
        StringBuilder sb2 = new StringBuilder(byteBuffer.limit());
        while (byteBuffer.remaining() > 0 && (c10 = (char) byteBuffer.get()) != 0) {
            sb2.append(c10);
        }
        return sb2.toString();
    }

    private static int getUleb128(ByteBuffer byteBuffer) {
        byte b10;
        int i10 = 0;
        do {
            b10 = byteBuffer.get();
            i10 = (i10 << 7) | (b10 & 127);
        } while ((b10 & 128) > 0);
        return i10;
    }

    /* JADX WARN: Code duplicated, block: B:100:0x0175  */
    /* JADX WARN: Code duplicated, block: B:107:0x018e  */
    /* JADX WARN: Code duplicated, block: B:110:0x0198 A[Catch: all -> 0x0156, IOException -> 0x01c8, TryCatch #9 {IOException -> 0x01c8, blocks: (B:68:0x0107, B:96:0x0165, B:98:0x016d, B:101:0x0176, B:103:0x017e, B:105:0x0186, B:108:0x0190, B:110:0x0198, B:113:0x019f, B:115:0x01ad, B:116:0x01b3, B:71:0x0112, B:74:0x011b, B:77:0x0125, B:80:0x012f, B:83:0x0138, B:86:0x0143, B:88:0x014b, B:93:0x015b), top: B:210:0x0107 }] */
    /* JADX WARN: Code duplicated, block: B:113:0x019f A[Catch: all -> 0x0156, IOException -> 0x01c8, TryCatch #9 {IOException -> 0x01c8, blocks: (B:68:0x0107, B:96:0x0165, B:98:0x016d, B:101:0x0176, B:103:0x017e, B:105:0x0186, B:108:0x0190, B:110:0x0198, B:113:0x019f, B:115:0x01ad, B:116:0x01b3, B:71:0x0112, B:74:0x011b, B:77:0x0125, B:80:0x012f, B:83:0x0138, B:86:0x0143, B:88:0x014b, B:93:0x015b), top: B:210:0x0107 }] */
    /* JADX WARN: Code duplicated, block: B:115:0x01ad A[Catch: all -> 0x0156, IOException -> 0x01c8, TRY_LEAVE, TryCatch #9 {IOException -> 0x01c8, blocks: (B:68:0x0107, B:96:0x0165, B:98:0x016d, B:101:0x0176, B:103:0x017e, B:105:0x0186, B:108:0x0190, B:110:0x0198, B:113:0x019f, B:115:0x01ad, B:116:0x01b3, B:71:0x0112, B:74:0x011b, B:77:0x0125, B:80:0x012f, B:83:0x0138, B:86:0x0143, B:88:0x014b, B:93:0x015b), top: B:210:0x0107 }] */
    /* JADX WARN: Code duplicated, block: B:133:0x01f9  */
    /* JADX WARN: Code duplicated, block: B:134:0x01fb  */
    /* JADX WARN: Code duplicated, block: B:137:0x0201  */
    /* JADX WARN: Code duplicated, block: B:138:0x0203 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:143:0x0211 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:144:0x0213 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:147:0x021d A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:149:0x0226 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:150:0x0228 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:154:0x0236  */
    /* JADX WARN: Code duplicated, block: B:160:0x024e  */
    /* JADX WARN: Code duplicated, block: B:162:0x0258 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:164:0x0261  */
    /* JADX WARN: Code duplicated, block: B:166:0x0265 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:169:0x026f A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:176:0x028b A[Catch: all -> 0x0293, NumberFormatException -> 0x02ae, IOException -> 0x02ce, TRY_LEAVE, TryCatch #8 {all -> 0x0293, blocks: (B:174:0x0285, B:176:0x028b, B:190:0x02ae, B:192:0x02ce), top: B:209:0x0279 }] */
    /* JADX WARN: Code duplicated, block: B:180:0x0296  */
    /* JADX WARN: Code duplicated, block: B:229:0x01c6 A[EDGE_INSN: B:229:0x01c6->B:120:0x01c6 BREAK  A[LOOP:1: B:212:0x00ff->B:119:0x01c2], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:231:0x01c2 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:232:0x01c2 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:67:0x0105  */
    /* JADX WARN: Code duplicated, block: B:70:0x010f  */
    /* JADX WARN: Code duplicated, block: B:76:0x0123  */
    /* JADX WARN: Code duplicated, block: B:77:0x0125 A[Catch: all -> 0x0156, IOException -> 0x01c8, TryCatch #9 {IOException -> 0x01c8, blocks: (B:68:0x0107, B:96:0x0165, B:98:0x016d, B:101:0x0176, B:103:0x017e, B:105:0x0186, B:108:0x0190, B:110:0x0198, B:113:0x019f, B:115:0x01ad, B:116:0x01b3, B:71:0x0112, B:74:0x011b, B:77:0x0125, B:80:0x012f, B:83:0x0138, B:86:0x0143, B:88:0x014b, B:93:0x015b), top: B:210:0x0107 }] */
    /* JADX WARN: Code duplicated, block: B:79:0x012d  */
    /* JADX WARN: Code duplicated, block: B:85:0x0140  */
    /* JADX WARN: Code duplicated, block: B:86:0x0143 A[Catch: all -> 0x0156, IOException -> 0x01c8, TryCatch #9 {IOException -> 0x01c8, blocks: (B:68:0x0107, B:96:0x0165, B:98:0x016d, B:101:0x0176, B:103:0x017e, B:105:0x0186, B:108:0x0190, B:110:0x0198, B:113:0x019f, B:115:0x01ad, B:116:0x01b3, B:71:0x0112, B:74:0x011b, B:77:0x0125, B:80:0x012f, B:83:0x0138, B:86:0x0143, B:88:0x014b, B:93:0x015b), top: B:210:0x0107 }] */
    /* JADX WARN: Code duplicated, block: B:93:0x015b A[Catch: all -> 0x0156, IOException -> 0x01c8, TryCatch #9 {IOException -> 0x01c8, blocks: (B:68:0x0107, B:96:0x0165, B:98:0x016d, B:101:0x0176, B:103:0x017e, B:105:0x0186, B:108:0x0190, B:110:0x0198, B:113:0x019f, B:115:0x01ad, B:116:0x01b3, B:71:0x0112, B:74:0x011b, B:77:0x0125, B:80:0x012f, B:83:0x0138, B:86:0x0143, B:88:0x014b, B:93:0x015b), top: B:210:0x0107 }] */
    /* JADX WARN: Code duplicated, block: B:95:0x0163  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v0 */
    /* JADX WARN: Type inference failed for: r10v1 */
    /* JADX WARN: Type inference failed for: r10v17 */
    /* JADX WARN: Type inference failed for: r10v2 */
    /* JADX WARN: Type inference failed for: r10v26 */
    /* JADX WARN: Type inference failed for: r10v28, types: [boolean] */
    /* JADX WARN: Type inference failed for: r10v5, types: [java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r10v52, types: [int] */
    /* JADX WARN: Type inference failed for: r10v53 */
    /* JADX WARN: Type inference failed for: r10v55, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r10v62 */
    /* JADX WARN: Type inference failed for: r10v63 */
    /* JADX WARN: Type inference failed for: r10v64 */
    /* JADX WARN: Type inference failed for: r10v65 */
    /* JADX WARN: Type inference failed for: r10v66 */
    /* JADX WARN: Type inference failed for: r10v69 */
    /* JADX WARN: Type inference failed for: r10v70 */
    /* JADX WARN: Type inference failed for: r12v0 */
    /* JADX WARN: Type inference failed for: r12v1 */
    /* JADX WARN: Type inference failed for: r12v11 */
    /* JADX WARN: Type inference failed for: r12v12 */
    /* JADX WARN: Type inference failed for: r12v19 */
    /* JADX WARN: Type inference failed for: r12v2 */
    /* JADX WARN: Type inference failed for: r12v20 */
    /* JADX WARN: Type inference failed for: r12v21 */
    /* JADX WARN: Type inference failed for: r12v22 */
    /* JADX WARN: Type inference failed for: r12v23 */
    /* JADX WARN: Type inference failed for: r3v10, types: [java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r3v11 */
    /* JADX WARN: Type inference failed for: r3v8 */
    /* JADX WARN: Type inference failed for: r3v9 */
    public static boolean hasCompatibleCPU(Context context) throws Throwable {
        String str;
        ElfData lib;
        boolean z10;
        ?? r12;
        boolean z11;
        boolean z12;
        boolean z13;
        FileReader fileReader;
        boolean z14;
        FileReader fileReader2;
        BufferedReader bufferedReader;
        BufferedReader bufferedReader2;
        boolean z15;
        boolean z16;
        int i10;
        boolean z17;
        boolean z18;
        float f10;
        ?? Contains;
        int i11;
        ?? r10;
        ?? r11;
        FileReader fileReader3;
        BufferedReader bufferedReader3;
        FileReader fileReader4;
        float f11;
        String line;
        int i12;
        String str2;
        boolean zStartsWith;
        String line2;
        if (errorMsg != null || isCompatible) {
            return isCompatible;
        }
        String[] aBIList21 = getABIList21();
        int length = aBIList21.length;
        int i13 = 0;
        boolean z19 = false;
        boolean z20 = false;
        boolean z21 = false;
        boolean z22 = false;
        boolean z23 = false;
        while (true) {
            str = "x86";
            if (i13 >= length) {
                break;
            }
            String str3 = aBIList21[i13];
            if (str3.equals("x86")) {
                z22 = true;
            } else {
                if (str3.equals("x86_64")) {
                    z22 = true;
                } else if (str3.equals("armeabi-v7a")) {
                    z20 = true;
                    z21 = true;
                } else if (str3.equals("armeabi")) {
                    z20 = true;
                } else if (str3.equals("arm64-v8a")) {
                    z19 = true;
                    z20 = true;
                    z21 = true;
                }
                z23 = true;
            }
            i13++;
        }
        File fileSearchLibrary = searchLibrary(context.getApplicationInfo());
        try {
            try {
                try {
                    try {
                        try {
                            try {
                                if (fileSearchLibrary != null) {
                                    lib = readLib(fileSearchLibrary);
                                    if (lib != null) {
                                        int i14 = lib.e_machine;
                                        z11 = i14 == 3 || i14 == 62;
                                        z12 = i14 == 40 || i14 == EM_AARCH64;
                                        boolean z24 = i14 == 8;
                                        z13 = lib.is64bits;
                                        z10 = false;
                                        StringBuilder sb2 = new StringBuilder("ELF ABI = ");
                                        if (z12) {
                                            str = "arm";
                                        } else if (!z11) {
                                            str = "mips";
                                        }
                                        sb2.append(str);
                                        sb2.append(", ");
                                        sb2.append(z13 ? "64bits" : "32bits");
                                        Log.i(TAG, sb2.toString());
                                        Log.i(TAG, "ELF arch = " + lib.att_arch);
                                        Log.i(TAG, "ELF fpu = " + lib.att_fpu);
                                        r12 = z24;
                                    }
                                    fileReader2 = new FileReader("/proc/cpuinfo");
                                    bufferedReader2 = new BufferedReader(fileReader2);
                                    z15 = false;
                                    z16 = false;
                                    i10 = 0;
                                    z17 = false;
                                    z18 = false;
                                    f10 = -1.0f;
                                    while (true) {
                                        try {
                                            try {
                                                line2 = bufferedReader2.readLine();
                                                if (line2 != null) {
                                                    break;
                                                }
                                                z14 = true;
                                                try {
                                                    Contains = line2.contains("AArch64");
                                                    if (Contains == 0 || line2.contains("ARMv7")) {
                                                        z20 = true;
                                                        z21 = true;
                                                    } else if (line2.contains("ARMv6")) {
                                                        z20 = true;
                                                    } else if (!line2.contains("clflush size") || line2.contains("GenuineIntel")) {
                                                        z22 = true;
                                                    } else if (line2.contains("placeholder")) {
                                                        z15 = true;
                                                    } else if (!line2.contains("CPU implementer") && line2.contains("0x69")) {
                                                        z16 = true;
                                                    } else if (line2.contains("microsecond timers")) {
                                                        z17 = true;
                                                    }
                                                    if (line2.contains("neon") || line2.contains("asimd")) {
                                                        z19 = true;
                                                    }
                                                    if (line2.contains("vfp") || (line2.contains("Features") && line2.contains("fp"))) {
                                                        z18 = true;
                                                    }
                                                    if (line2.startsWith("processor")) {
                                                        i10++;
                                                    }
                                                    Contains = (f10 > 0.0f ? 1 : (f10 == 0.0f ? 0 : -1));
                                                    if (Contains < 0) {
                                                        Contains = line2.toLowerCase(Locale.ENGLISH);
                                                        if (Contains.contains("bogomips")) {
                                                            try {
                                                                f10 = Float.parseFloat(line2.split(":")[1].trim());
                                                            } catch (NumberFormatException unused) {
                                                                f10 = -1.0f;
                                                            }
                                                        }
                                                    }
                                                } catch (IOException unused2) {
                                                }
                                            } catch (IOException unused3) {
                                            }
                                            close(bufferedReader2);
                                            close(fileReader2);
                                            boolean z25 = z17;
                                            boolean z26 = z18;
                                            float f12 = f10;
                                            if (i10 == 0) {
                                                i11 = 1;
                                            } else {
                                                i11 = i10;
                                            }
                                            isCompatible = z14;
                                            if (lib != null) {
                                                if (z11 || z22) {
                                                    if (z12 && !z20) {
                                                        errorMsg = "ARM build on non ARM device";
                                                        isCompatible = z10;
                                                    }
                                                } else if (!z15 || !z16) {
                                                    errorMsg = "x86 build on non-x86 device";
                                                    isCompatible = z10;
                                                }
                                                if (r12 == 0 && !z25) {
                                                    errorMsg = "MIPS build on non-MIPS device";
                                                    isCompatible = z10;
                                                } else if (z12 && z25) {
                                                    errorMsg = "ARM build on MIPS device";
                                                    isCompatible = z10;
                                                }
                                                if (lib.e_machine == 40 && lib.att_arch.startsWith("v7") && !z21) {
                                                    errorMsg = "ARMv7 build on non-ARMv7 device";
                                                    isCompatible = z10;
                                                }
                                                i12 = lib.e_machine;
                                                r12 = 40;
                                                Contains = i12;
                                                if (i12 == 40) {
                                                    str2 = "v6";
                                                    zStartsWith = lib.att_arch.startsWith("v6");
                                                    if (zStartsWith || z20) {
                                                        Contains = zStartsWith;
                                                        Contains = zStartsWith;
                                                        r12 = str2;
                                                        r12 = str2;
                                                        if (lib.att_fpu && !z26) {
                                                            errorMsg = "FPU-enabled build on non-FPU device";
                                                            isCompatible = z10;
                                                        }
                                                    } else {
                                                        errorMsg = "ARMv6 build on non-ARMv6 device";
                                                        isCompatible = z10;
                                                    }
                                                }
                                                if (z13 && !z23) {
                                                    errorMsg = "64bits build on 32bits device";
                                                    isCompatible = z10;
                                                }
                                            }
                                            Contains = zStartsWith;
                                            r12 = str2;
                                            Contains = zStartsWith;
                                            r12 = str2;
                                            fileReader3 = new FileReader("/sys/devices/system/cpu/cpu0/cpufreq/cpuinfo_max_freq");
                                            bufferedReader3 = new BufferedReader(fileReader3);
                                            line = bufferedReader3.readLine();
                                            if (line != null) {
                                                f11 = Float.parseFloat(line) / 1000.0f;
                                            } else {
                                                f11 = -1.0f;
                                            }
                                            close(bufferedReader3);
                                            close(fileReader3);
                                            MachineSpecs machineSpecs2 = new MachineSpecs();
                                            machineSpecs = machineSpecs2;
                                            machineSpecs2.hasArmV6 = z20;
                                            machineSpecs2.hasArmV7 = z21;
                                            machineSpecs2.hasFpu = z26;
                                            machineSpecs2.hasMips = z25;
                                            machineSpecs2.hasNeon = z19;
                                            machineSpecs2.hasX86 = z22;
                                            machineSpecs2.is64bits = z23;
                                            machineSpecs2.bogoMIPS = f12;
                                            machineSpecs2.processors = i11;
                                            machineSpecs2.frequency = f11;
                                            return isCompatible;
                                        } catch (Throwable th2) {
                                            th = th2;
                                            fileReader = fileReader2;
                                            bufferedReader = bufferedReader2;
                                            close(bufferedReader);
                                            close(fileReader);
                                            throw th;
                                        }
                                    }
                                    z14 = true;
                                    close(bufferedReader2);
                                    close(fileReader2);
                                    boolean z27 = z17;
                                    boolean z28 = z18;
                                    float f13 = f10;
                                    if (i10 == 0) {
                                        i11 = 1;
                                    } else {
                                        i11 = i10;
                                    }
                                    isCompatible = z14;
                                    if (lib != null) {
                                        if (z11) {
                                            if (z12) {
                                                errorMsg = "ARM build on non ARM device";
                                                isCompatible = z10;
                                            }
                                        } else if (z12) {
                                            errorMsg = "ARM build on non ARM device";
                                            isCompatible = z10;
                                        }
                                        if (r12 == 0) {
                                            if (z12) {
                                                errorMsg = "ARM build on MIPS device";
                                                isCompatible = z10;
                                            }
                                        } else if (z12) {
                                            errorMsg = "ARM build on MIPS device";
                                            isCompatible = z10;
                                        }
                                        if (lib.e_machine == 40) {
                                            errorMsg = "ARMv7 build on non-ARMv7 device";
                                            isCompatible = z10;
                                        }
                                        i12 = lib.e_machine;
                                        r12 = 40;
                                        Contains = i12;
                                        if (i12 == 40) {
                                            str2 = "v6";
                                            zStartsWith = lib.att_arch.startsWith("v6");
                                            if (zStartsWith) {
                                                Contains = zStartsWith;
                                                Contains = zStartsWith;
                                                r12 = str2;
                                                r12 = str2;
                                                if (lib.att_fpu) {
                                                    errorMsg = "FPU-enabled build on non-FPU device";
                                                    isCompatible = z10;
                                                }
                                            } else {
                                                Contains = zStartsWith;
                                                Contains = zStartsWith;
                                                r12 = str2;
                                                r12 = str2;
                                                if (lib.att_fpu) {
                                                    errorMsg = "FPU-enabled build on non-FPU device";
                                                    isCompatible = z10;
                                                }
                                            }
                                        }
                                        if (z13) {
                                            errorMsg = "64bits build on 32bits device";
                                            isCompatible = z10;
                                        }
                                    }
                                    Contains = zStartsWith;
                                    r12 = str2;
                                    Contains = zStartsWith;
                                    r12 = str2;
                                    fileReader3 = new FileReader("/sys/devices/system/cpu/cpu0/cpufreq/cpuinfo_max_freq");
                                    bufferedReader3 = new BufferedReader(fileReader3);
                                    line = bufferedReader3.readLine();
                                    if (line != null) {
                                        f11 = Float.parseFloat(line) / 1000.0f;
                                    } else {
                                        f11 = -1.0f;
                                    }
                                    close(bufferedReader3);
                                    close(fileReader3);
                                    MachineSpecs machineSpecs3 = new MachineSpecs();
                                    machineSpecs = machineSpecs3;
                                    machineSpecs3.hasArmV6 = z20;
                                    machineSpecs3.hasArmV7 = z21;
                                    machineSpecs3.hasFpu = z28;
                                    machineSpecs3.hasMips = z27;
                                    machineSpecs3.hasNeon = z19;
                                    machineSpecs3.hasX86 = z22;
                                    machineSpecs3.is64bits = z23;
                                    machineSpecs3.bogoMIPS = f13;
                                    machineSpecs3.processors = i11;
                                    machineSpecs3.frequency = f11;
                                    return isCompatible;
                                }
                                lib = null;
                                while (true) {
                                    line2 = bufferedReader2.readLine();
                                    if (line2 != null) {
                                        break;
                                        break;
                                    }
                                    z14 = true;
                                    Contains = line2.contains("AArch64");
                                    if (Contains == 0) {
                                        z20 = true;
                                        z21 = true;
                                    } else if (line2.contains("ARMv6")) {
                                        z20 = true;
                                    } else if (!line2.contains("clflush size")) {
                                        z22 = true;
                                    } else if (line2.contains("placeholder")) {
                                        z15 = true;
                                    } else if (!line2.contains("CPU implementer")) {
                                        if (line2.contains("microsecond timers")) {
                                            z17 = true;
                                        }
                                    } else if (line2.contains("microsecond timers")) {
                                        z17 = true;
                                    }
                                    if (line2.contains("neon")) {
                                        z19 = true;
                                    } else {
                                        z19 = true;
                                    }
                                    if (line2.contains("vfp")) {
                                        z18 = true;
                                    } else {
                                        z18 = true;
                                    }
                                    if (line2.startsWith("processor")) {
                                        i10++;
                                    }
                                    Contains = (f10 > 0.0f ? 1 : (f10 == 0.0f ? 0 : -1));
                                    if (Contains < 0) {
                                        Contains = line2.toLowerCase(Locale.ENGLISH);
                                        if (Contains.contains("bogomips")) {
                                            f10 = Float.parseFloat(line2.split(":")[1].trim());
                                        }
                                    }
                                    close(bufferedReader2);
                                    close(fileReader2);
                                    boolean z29 = z17;
                                    boolean z210 = z18;
                                    float f14 = f10;
                                    if (i10 == 0) {
                                        i11 = 1;
                                    } else {
                                        i11 = i10;
                                    }
                                    isCompatible = z14;
                                    if (lib != null) {
                                        if (z11) {
                                            if (z12) {
                                                errorMsg = "ARM build on non ARM device";
                                                isCompatible = z10;
                                            }
                                        } else if (z12) {
                                            errorMsg = "ARM build on non ARM device";
                                            isCompatible = z10;
                                        }
                                        if (r12 == 0) {
                                            if (z12) {
                                                errorMsg = "ARM build on MIPS device";
                                                isCompatible = z10;
                                            }
                                        } else if (z12) {
                                            errorMsg = "ARM build on MIPS device";
                                            isCompatible = z10;
                                        }
                                        if (lib.e_machine == 40) {
                                            errorMsg = "ARMv7 build on non-ARMv7 device";
                                            isCompatible = z10;
                                        }
                                        i12 = lib.e_machine;
                                        r12 = 40;
                                        Contains = i12;
                                        if (i12 == 40) {
                                            str2 = "v6";
                                            zStartsWith = lib.att_arch.startsWith("v6");
                                            if (zStartsWith) {
                                                Contains = zStartsWith;
                                                Contains = zStartsWith;
                                                r12 = str2;
                                                r12 = str2;
                                                if (lib.att_fpu) {
                                                    errorMsg = "FPU-enabled build on non-FPU device";
                                                    isCompatible = z10;
                                                }
                                            } else {
                                                Contains = zStartsWith;
                                                Contains = zStartsWith;
                                                r12 = str2;
                                                r12 = str2;
                                                if (lib.att_fpu) {
                                                    errorMsg = "FPU-enabled build on non-FPU device";
                                                    isCompatible = z10;
                                                }
                                            }
                                        }
                                        if (z13) {
                                            errorMsg = "64bits build on 32bits device";
                                            isCompatible = z10;
                                        }
                                    }
                                    Contains = zStartsWith;
                                    r12 = str2;
                                    Contains = zStartsWith;
                                    r12 = str2;
                                    fileReader3 = new FileReader("/sys/devices/system/cpu/cpu0/cpufreq/cpuinfo_max_freq");
                                    bufferedReader3 = new BufferedReader(fileReader3);
                                    line = bufferedReader3.readLine();
                                    if (line != null) {
                                        f11 = Float.parseFloat(line) / 1000.0f;
                                    } else {
                                        f11 = -1.0f;
                                    }
                                    close(bufferedReader3);
                                    close(fileReader3);
                                    MachineSpecs machineSpecs4 = new MachineSpecs();
                                    machineSpecs = machineSpecs4;
                                    machineSpecs4.hasArmV6 = z20;
                                    machineSpecs4.hasArmV7 = z21;
                                    machineSpecs4.hasFpu = z210;
                                    machineSpecs4.hasMips = z29;
                                    machineSpecs4.hasNeon = z19;
                                    machineSpecs4.hasX86 = z22;
                                    machineSpecs4.is64bits = z23;
                                    machineSpecs4.bogoMIPS = f14;
                                    machineSpecs4.processors = i11;
                                    machineSpecs4.frequency = f11;
                                    return isCompatible;
                                }
                                line = bufferedReader3.readLine();
                                if (line != null) {
                                    f11 = Float.parseFloat(line) / 1000.0f;
                                } else {
                                    f11 = -1.0f;
                                }
                                close(bufferedReader3);
                                close(fileReader3);
                            } catch (IOException unused4) {
                                Log.w(TAG, "Could not find maximum CPU frequency!");
                                fileReader4 = fileReader3;
                                close(bufferedReader3);
                                close(fileReader4);
                                f11 = -1.0f;
                            } catch (NumberFormatException unused5) {
                                Log.w(TAG, "Could not parse maximum CPU frequency!");
                                Log.w(TAG, "Failed to parse: ");
                                fileReader4 = fileReader3;
                                close(bufferedReader3);
                                close(fileReader4);
                                f11 = -1.0f;
                            }
                            bufferedReader3 = new BufferedReader(fileReader3);
                        } catch (IOException unused6) {
                            bufferedReader3 = null;
                            Log.w(TAG, "Could not find maximum CPU frequency!");
                            fileReader4 = fileReader3;
                            close(bufferedReader3);
                            close(fileReader4);
                            f11 = -1.0f;
                            MachineSpecs machineSpecs5 = new MachineSpecs();
                            machineSpecs = machineSpecs5;
                            machineSpecs5.hasArmV6 = z20;
                            machineSpecs5.hasArmV7 = z21;
                            machineSpecs5.hasFpu = z210;
                            machineSpecs5.hasMips = z29;
                            machineSpecs5.hasNeon = z19;
                            machineSpecs5.hasX86 = z22;
                            machineSpecs5.is64bits = z23;
                            machineSpecs5.bogoMIPS = f14;
                            machineSpecs5.processors = i11;
                            machineSpecs5.frequency = f11;
                            return isCompatible;
                        } catch (NumberFormatException unused7) {
                            bufferedReader3 = null;
                            Log.w(TAG, "Could not parse maximum CPU frequency!");
                            Log.w(TAG, "Failed to parse: ");
                            fileReader4 = fileReader3;
                            close(bufferedReader3);
                            close(fileReader4);
                            f11 = -1.0f;
                            MachineSpecs machineSpecs6 = new MachineSpecs();
                            machineSpecs = machineSpecs6;
                            machineSpecs6.hasArmV6 = z20;
                            machineSpecs6.hasArmV7 = z21;
                            machineSpecs6.hasFpu = z210;
                            machineSpecs6.hasMips = z29;
                            machineSpecs6.hasNeon = z19;
                            machineSpecs6.hasX86 = z22;
                            machineSpecs6.is64bits = z23;
                            machineSpecs6.bogoMIPS = f14;
                            machineSpecs6.processors = i11;
                            machineSpecs6.frequency = f11;
                            return isCompatible;
                        } catch (Throwable th3) {
                            th = th3;
                            r10 = 0;
                            r11 = fileReader3;
                            close(r10);
                            close(r11);
                            throw th;
                        }
                        fileReader3 = new FileReader("/sys/devices/system/cpu/cpu0/cpufreq/cpuinfo_max_freq");
                    } catch (Throwable th4) {
                        th = th4;
                        r10 = r12;
                        r11 = Contains;
                    }
                } catch (IOException unused8) {
                    fileReader3 = null;
                } catch (NumberFormatException unused9) {
                    fileReader3 = null;
                } catch (Throwable th5) {
                    th = th5;
                    r10 = 0;
                    r11 = 0;
                }
                bufferedReader2 = new BufferedReader(fileReader2);
                z15 = false;
                z16 = false;
                i10 = 0;
                z17 = false;
                z18 = false;
                f10 = -1.0f;
                z14 = true;
            } catch (IOException unused10) {
                z14 = true;
                bufferedReader2 = null;
                z15 = false;
                z16 = false;
                i10 = 0;
                z17 = false;
                z18 = false;
                f10 = -1.0f;
            } catch (Throwable th6) {
                th = th6;
                fileReader = fileReader2;
                bufferedReader = null;
                close(bufferedReader);
                close(fileReader);
                throw th;
            }
            fileReader2 = new FileReader("/proc/cpuinfo");
        } catch (IOException unused11) {
            z14 = true;
            fileReader2 = null;
        } catch (Throwable th7) {
            th = th7;
            fileReader = null;
        }
        z10 = false;
        Log.w(TAG, "WARNING: Unable to read libvlcjni.so; cannot check device ABI!");
        r12 = 0;
        z11 = false;
        z12 = false;
        z13 = false;
        close(bufferedReader2);
        close(fileReader2);
        boolean z211 = z17;
        boolean z212 = z18;
        float f15 = f10;
        if (i10 == 0) {
            i11 = 1;
        } else {
            i11 = i10;
        }
        isCompatible = z14;
        if (lib != null) {
            if (z11) {
                if (z12) {
                    errorMsg = "ARM build on non ARM device";
                    isCompatible = z10;
                }
            } else if (z12) {
                errorMsg = "ARM build on non ARM device";
                isCompatible = z10;
            }
            if (r12 == 0) {
                if (z12) {
                    errorMsg = "ARM build on MIPS device";
                    isCompatible = z10;
                }
            } else if (z12) {
                errorMsg = "ARM build on MIPS device";
                isCompatible = z10;
            }
            if (lib.e_machine == 40) {
                errorMsg = "ARMv7 build on non-ARMv7 device";
                isCompatible = z10;
            }
            i12 = lib.e_machine;
            r12 = 40;
            Contains = i12;
            if (i12 == 40) {
                str2 = "v6";
                zStartsWith = lib.att_arch.startsWith("v6");
                if (zStartsWith) {
                    Contains = zStartsWith;
                    Contains = zStartsWith;
                    r12 = str2;
                    r12 = str2;
                    if (lib.att_fpu) {
                        errorMsg = "FPU-enabled build on non-FPU device";
                        isCompatible = z10;
                    }
                } else {
                    Contains = zStartsWith;
                    Contains = zStartsWith;
                    r12 = str2;
                    r12 = str2;
                    if (lib.att_fpu) {
                        errorMsg = "FPU-enabled build on non-FPU device";
                        isCompatible = z10;
                    }
                }
            }
            if (z13) {
                errorMsg = "64bits build on 32bits device";
                isCompatible = z10;
            }
        }
        Contains = zStartsWith;
        r12 = str2;
        Contains = zStartsWith;
        r12 = str2;
        MachineSpecs machineSpecs7 = new MachineSpecs();
        machineSpecs = machineSpecs7;
        machineSpecs7.hasArmV6 = z20;
        machineSpecs7.hasArmV7 = z21;
        machineSpecs7.hasFpu = z212;
        machineSpecs7.hasMips = z211;
        machineSpecs7.hasNeon = z19;
        machineSpecs7.hasX86 = z22;
        machineSpecs7.is64bits = z23;
        machineSpecs7.bogoMIPS = f15;
        machineSpecs7.processors = i11;
        machineSpecs7.frequency = f11;
        return isCompatible;
    }

    private static boolean readArmAttributes(RandomAccessFile randomAccessFile, ElfData elfData) throws IOException {
        byte[] bArr = new byte[elfData.sh_size];
        randomAccessFile.seek(elfData.sh_offset);
        randomAccessFile.readFully(bArr);
        ByteBuffer byteBufferWrap = ByteBuffer.wrap(bArr);
        byteBufferWrap.order(elfData.order);
        if (byteBufferWrap.get() != 65) {
            return false;
        }
        while (byteBufferWrap.remaining() > 0) {
            int iPosition = byteBufferWrap.position();
            int i10 = byteBufferWrap.getInt();
            if (getString(byteBufferWrap).equals("aeabi")) {
                while (byteBufferWrap.position() < iPosition + i10) {
                    int iPosition2 = byteBufferWrap.position();
                    byte b10 = byteBufferWrap.get();
                    int i11 = byteBufferWrap.getInt();
                    if (b10 != 1) {
                        byteBufferWrap.position(iPosition2 + i11);
                    } else {
                        while (byteBufferWrap.position() < iPosition2 + i11) {
                            int uleb128 = getUleb128(byteBufferWrap);
                            if (uleb128 == 6) {
                                elfData.att_arch = CPU_archs[getUleb128(byteBufferWrap)];
                            } else if (uleb128 == 27) {
                                getUleb128(byteBufferWrap);
                                elfData.att_fpu = true;
                            } else {
                                int i12 = uleb128 % 128;
                                if (i12 == 4 || i12 == 5 || i12 == 32 || (i12 > 32 && (i12 & 1) != 0)) {
                                    getString(byteBufferWrap);
                                } else {
                                    getUleb128(byteBufferWrap);
                                }
                            }
                        }
                    }
                }
                break;
            }
        }
        return true;
    }

    private static boolean readHeader(RandomAccessFile randomAccessFile, ElfData elfData) throws IOException {
        byte b10;
        byte[] bArr = new byte[52];
        randomAccessFile.readFully(bArr);
        if (bArr[0] != 127 || bArr[1] != 69 || bArr[2] != 76 || bArr[3] != 70 || ((b10 = bArr[4]) != 1 && b10 != 2)) {
            Log.e(TAG, "ELF header invalid");
            return false;
        }
        elfData.is64bits = b10 == 2;
        elfData.order = bArr[5] == 1 ? ByteOrder.LITTLE_ENDIAN : ByteOrder.BIG_ENDIAN;
        ByteBuffer byteBufferWrap = ByteBuffer.wrap(bArr);
        byteBufferWrap.order(elfData.order);
        elfData.e_machine = byteBufferWrap.getShort(18);
        elfData.e_shoff = byteBufferWrap.getInt(32);
        elfData.e_shnum = byteBufferWrap.getShort(48);
        return true;
    }

    /* JADX WARN: Not initialized variable reg: 2, insn: 0x005a: MOVE (r1 I:??[OBJECT, ARRAY]) = (r2 I:??[OBJECT, ARRAY]), block:B:34:0x005a */
    private static ElfData readLib(File file) throws Throwable {
        RandomAccessFile randomAccessFile;
        RandomAccessFile randomAccessFile2;
        RandomAccessFile randomAccessFile3 = null;
        try {
            try {
                randomAccessFile = new RandomAccessFile(file, AndroidDynamicDeviceInfoDataSource.DIRECTORY_MODE_READ);
                try {
                    ElfData elfData = new ElfData(0);
                    if (!readHeader(randomAccessFile, elfData)) {
                        close(randomAccessFile);
                        return null;
                    }
                    int i10 = elfData.e_machine;
                    if (i10 != 3 && i10 != 8) {
                        if (i10 == 40) {
                            randomAccessFile.close();
                            RandomAccessFile randomAccessFile4 = new RandomAccessFile(file, AndroidDynamicDeviceInfoDataSource.DIRECTORY_MODE_READ);
                            try {
                                if (!readSection(randomAccessFile4, elfData)) {
                                    close(randomAccessFile4);
                                    return null;
                                }
                                randomAccessFile4.close();
                                randomAccessFile = new RandomAccessFile(file, AndroidDynamicDeviceInfoDataSource.DIRECTORY_MODE_READ);
                                if (readArmAttributes(randomAccessFile, elfData)) {
                                    close(randomAccessFile);
                                    return elfData;
                                }
                                close(randomAccessFile);
                                return null;
                            } catch (IOException e10) {
                                e = e10;
                                randomAccessFile = randomAccessFile4;
                            } catch (Throwable th2) {
                                th = th2;
                                randomAccessFile3 = randomAccessFile4;
                                close(randomAccessFile3);
                                throw th;
                            }
                        } else if (i10 != 62 && i10 != EM_AARCH64) {
                            close(randomAccessFile);
                            return null;
                        }
                    }
                    close(randomAccessFile);
                    return elfData;
                } catch (IOException e11) {
                    e = e11;
                }
            } catch (Throwable th3) {
                th = th3;
                randomAccessFile3 = randomAccessFile2;
            }
        } catch (IOException e12) {
            e = e12;
            randomAccessFile = null;
        } catch (Throwable th4) {
            th = th4;
        }
        e.printStackTrace();
        close(randomAccessFile);
        return null;
    }

    private static boolean readSection(RandomAccessFile randomAccessFile, ElfData elfData) throws IOException {
        byte[] bArr = new byte[40];
        randomAccessFile.seek(elfData.e_shoff);
        for (int i10 = 0; i10 < elfData.e_shnum; i10++) {
            randomAccessFile.readFully(bArr);
            ByteBuffer byteBufferWrap = ByteBuffer.wrap(bArr);
            byteBufferWrap.order(elfData.order);
            if (byteBufferWrap.getInt(4) == SHT_ARM_ATTRIBUTES) {
                elfData.sh_offset = byteBufferWrap.getInt(16);
                elfData.sh_size = byteBufferWrap.getInt(20);
                return true;
            }
        }
        return false;
    }

    private static File searchLibrary(ApplicationInfo applicationInfo) {
        String[] strArrSplit = (applicationInfo.flags & 1) != 0 ? System.getProperty("java.library.path").split(":") : new String[]{applicationInfo.nativeLibraryDir};
        if (strArrSplit[0] == null) {
            Log.e(TAG, "can't find library path");
            return null;
        }
        for (String str : strArrSplit) {
            File file = new File(str, "libvlcjni.so");
            if (file.exists() && file.canRead()) {
                return file;
            }
        }
        Log.e(TAG, "WARNING: Can't find shared library");
        return null;
    }
}
