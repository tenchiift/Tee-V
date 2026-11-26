package com.ctc.wstx.shaded.msv_core.util;

import androidx.appcompat.widget.y;
import com.huawei.openalliance.ad.ppskit.constant.et;
import java.io.File;
import java.net.MalformedURLException;
import java.net.URL;
import org.xml.sax.InputSource;

/* JADX INFO: loaded from: classes.dex */
public class Util {
    public static InputSource getInputSource(String str) {
        try {
            new URL(str);
            return new InputSource(str);
        } catch (MalformedURLException unused) {
            String absolutePath = new File(str).getAbsolutePath();
            char c10 = File.separatorChar;
            if (c10 != '/') {
                absolutePath = absolutePath.replace(c10, '/');
            }
            if (!absolutePath.startsWith("/")) {
                absolutePath = "/".concat(absolutePath);
            }
            return new InputSource(y.e(et.f14873c, absolutePath));
        }
    }

    public static boolean isAbsoluteURI(String str) {
        int length = str.length();
        if (length == 0) {
            return true;
        }
        if (length < 2) {
            return false;
        }
        char cCharAt = str.charAt(0);
        if (('a' <= cCharAt && cCharAt <= 'z') || ('A' <= cCharAt && cCharAt <= 'Z')) {
            for (int i10 = 1; i10 < length; i10++) {
                char cCharAt2 = str.charAt(i10);
                if (cCharAt2 == ':') {
                    return true;
                }
                if (('a' > cCharAt2 || cCharAt2 > 'z') && !(('A' <= cCharAt2 && cCharAt2 <= 'Z') || cCharAt2 == '-' || cCharAt2 == '+' || cCharAt2 == '.')) {
                    return false;
                }
            }
        }
        return false;
    }

    public static String which(Class<?> cls) {
        return which(cls.getName(), cls.getClassLoader());
    }

    public static String which(String str, ClassLoader classLoader) {
        String str2 = str.replace('.', '/') + ".class";
        if (classLoader == null) {
            classLoader = ClassLoader.getSystemClassLoader();
        }
        URL resource = classLoader.getResource(str2);
        if (resource != null) {
            return resource.toString();
        }
        return null;
    }
}
