package com.ctc.wstx.shaded.msv_core.scanner.dtd;

import a9.a;
import androidx.appcompat.app.q;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import java.text.FieldPosition;
import java.text.MessageFormat;
import java.util.Date;
import java.util.HashMap;
import java.util.Locale;
import java.util.MissingResourceException;
import java.util.ResourceBundle;

/* JADX INFO: loaded from: classes.dex */
public abstract class MessageCatalog {
    private String bundleName;
    private HashMap<String, Boolean> cache;

    public MessageCatalog(Class<?> cls) {
        this(cls, "Messages");
    }

    private MessageCatalog(Class<?> cls, String str) {
        this.cache = new HashMap<>();
        String name = cls.getName();
        this.bundleName = name;
        int iLastIndexOf = name.lastIndexOf(46);
        if (iLastIndexOf == -1) {
            this.bundleName = "";
        } else {
            this.bundleName = this.bundleName.substring(0, iLastIndexOf) + ".";
        }
        this.bundleName = q.c(new StringBuilder(), this.bundleName, "resources.", str);
    }

    private String[] canonicalize(String[] strArr) {
        String str;
        if (strArr == null) {
            return strArr;
        }
        int i10 = 0;
        boolean z10 = false;
        for (int i11 = 0; i11 < strArr.length; i11++) {
            String str2 = strArr[i11];
            int length = str2.length();
            if (length != 2 && length != 5) {
                if (!z10) {
                    strArr = (String[]) strArr.clone();
                    z10 = true;
                }
                strArr[i11] = null;
                i10++;
            } else if (length == 2) {
                String lowerCase = str2.toLowerCase();
                if (lowerCase != strArr[i11]) {
                    if (!z10) {
                        strArr = (String[]) strArr.clone();
                        z10 = true;
                    }
                    strArr[i11] = lowerCase;
                }
            } else {
                char[] cArr = {Character.toLowerCase(str2.charAt(0)), Character.toLowerCase(str2.charAt(1)), '_', Character.toUpperCase(str2.charAt(3)), Character.toUpperCase(str2.charAt(4))};
                if (!z10) {
                    strArr = (String[]) strArr.clone();
                    z10 = true;
                }
                strArr[i11] = new String(cArr);
            }
        }
        if (i10 == 0) {
            return strArr;
        }
        int length2 = strArr.length - i10;
        String[] strArr2 = new String[length2];
        int i12 = 0;
        for (int i13 = 0; i13 < length2; i13++) {
            while (true) {
                str = strArr[i13 + i12];
                if (str == null) {
                    i12++;
                }
            }
            strArr2[i13] = str;
        }
        return strArr2;
    }

    private Locale getLocale(String str) {
        String strSubstring;
        int iIndexOf = str.indexOf(95);
        if (iIndexOf == -1) {
            if (str.equals("de")) {
                return Locale.GERMAN;
            }
            if (str.equals("en")) {
                return Locale.ENGLISH;
            }
            if (str.equals("fr")) {
                return Locale.FRENCH;
            }
            if (str.equals("it")) {
                return Locale.ITALIAN;
            }
            if (str.equals("ja")) {
                return Locale.JAPANESE;
            }
            if (str.equals("ko")) {
                return Locale.KOREAN;
            }
            if (str.equals(dh.f18614a)) {
                return Locale.CHINESE;
            }
            strSubstring = "";
        } else {
            if (str.equals("zh_CN")) {
                return Locale.SIMPLIFIED_CHINESE;
            }
            if (str.equals("zh_TW")) {
                return Locale.TRADITIONAL_CHINESE;
            }
            String strSubstring2 = str.substring(0, iIndexOf);
            strSubstring = str.substring(iIndexOf + 1);
            str = strSubstring2;
        }
        return new Locale(str, strSubstring);
    }

    public Locale chooseLocale(String[] strArr) {
        String[] strArrCanonicalize = canonicalize(strArr);
        if (strArrCanonicalize == null) {
            return null;
        }
        for (int i10 = 0; i10 < strArrCanonicalize.length; i10++) {
            if (isLocaleSupported(strArrCanonicalize[i10])) {
                return getLocale(strArrCanonicalize[i10]);
            }
        }
        return null;
    }

    public String getMessage(Locale locale, String str) {
        ResourceBundle bundle;
        if (locale == null) {
            locale = Locale.getDefault();
        }
        try {
            bundle = ResourceBundle.getBundle(this.bundleName, locale);
        } catch (MissingResourceException unused) {
            bundle = ResourceBundle.getBundle(this.bundleName, Locale.ENGLISH);
        }
        return bundle.getString(str);
    }

    public String getMessage(Locale locale, String str, Object[] objArr) {
        ResourceBundle bundle;
        if (objArr == null) {
            return getMessage(locale, str);
        }
        for (int i10 = 0; i10 < objArr.length; i10++) {
            Object obj = objArr[i10];
            if (!(obj instanceof String) && !(obj instanceof Number) && !(obj instanceof Date)) {
                if (obj == null) {
                    objArr[i10] = "(null)";
                } else {
                    objArr[i10] = obj.toString();
                }
            }
        }
        if (locale == null) {
            locale = Locale.getDefault();
        }
        try {
            bundle = ResourceBundle.getBundle(this.bundleName, locale);
        } catch (MissingResourceException unused) {
            bundle = ResourceBundle.getBundle(this.bundleName, Locale.ENGLISH);
        }
        MessageFormat messageFormat = new MessageFormat(bundle.getString(str));
        messageFormat.setLocale(locale);
        return messageFormat.format(objArr, new StringBuffer(), new FieldPosition(0)).toString();
    }

    public boolean isLocaleSupported(String str) {
        Boolean bool = this.cache.get(str);
        if (bool != null) {
            return bool.booleanValue();
        }
        ClassLoader classLoader = null;
        while (true) {
            String strC = q.c(new StringBuilder(), this.bundleName, "_", str);
            try {
                Class.forName(strC);
                this.cache.put(str, Boolean.TRUE);
                return true;
            } catch (Exception unused) {
                if (classLoader == null) {
                    classLoader = getClass().getClassLoader();
                }
                String strD = a.d(strC.replace('.', '/'), ".properties");
                if ((classLoader == null ? ClassLoader.getSystemResourceAsStream(strD) : classLoader.getResourceAsStream(strD)) != null) {
                    this.cache.put(str, Boolean.TRUE);
                    return true;
                }
                int iIndexOf = str.indexOf(95);
                if (iIndexOf <= 0) {
                    this.cache.put(str, Boolean.FALSE);
                    return false;
                }
                str = str.substring(0, iIndexOf);
            }
        }
    }
}
