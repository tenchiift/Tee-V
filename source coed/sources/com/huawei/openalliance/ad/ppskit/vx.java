package com.huawei.openalliance.ad.ppskit;

import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.vast.Creative;
import com.huawei.openalliance.ad.ppskit.beans.vast.StaticResource;
import com.huawei.openalliance.ad.ppskit.beans.vast.VastContent;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.io.IOException;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: loaded from: classes3.dex */
public class vx {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f20009a = "ParseUtil";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final List<String> f20010b = Arrays.asList(com.huawei.openalliance.ad.ppskit.constant.fw.f15060e, com.huawei.openalliance.ad.ppskit.constant.fw.f15061f, com.huawei.openalliance.ad.ppskit.constant.fw.f15062g, com.huawei.openalliance.ad.ppskit.constant.fw.f15063h, com.huawei.openalliance.ad.ppskit.constant.fw.f15064i, com.huawei.openalliance.ad.ppskit.constant.fw.j);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final List<String> f20011c = Arrays.asList(com.huawei.openalliance.ad.ppskit.constant.fw.f15060e, com.huawei.openalliance.ad.ppskit.constant.fw.f15061f, com.huawei.openalliance.ad.ppskit.constant.fw.f15062g, com.huawei.openalliance.ad.ppskit.constant.fw.f15063h, com.huawei.openalliance.ad.ppskit.constant.fw.f15064i, com.huawei.openalliance.ad.ppskit.constant.fw.j);

    public interface a {
        void a();
    }

    public static String a(String str) {
        if (str == null) {
            lw.d(f20009a, "Parse time failed, source is empty");
            return null;
        }
        try {
            return String.valueOf(a(true).parse(str).getTime());
        } catch (ParseException unused) {
            try {
                return String.valueOf(a(false).parse(str).getTime());
            } catch (ParseException e10) {
                lw.d(f20009a, "Parse time failed , time format is invalid", e10);
                return null;
            }
        }
    }

    public static String a(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
        if (xmlPullParser == null) {
            return null;
        }
        if (xmlPullParser.next() != 4) {
            return "";
        }
        String strTrim = xmlPullParser.getText().trim();
        xmlPullParser.nextTag();
        return strTrim;
    }

    public static String a(XmlPullParser xmlPullParser, String str) {
        if (xmlPullParser == null || TextUtils.isEmpty(str)) {
            return null;
        }
        String attributeValue = xmlPullParser.getAttributeValue(com.huawei.openalliance.ad.ppskit.constant.fw.H, str);
        if (!de.a(attributeValue)) {
            return attributeValue;
        }
        lw.c(f20009a, "missing required attribute: %s ", str);
        return null;
    }

    private static SimpleDateFormat a(boolean z10) {
        SimpleDateFormat simpleDateFormat = z10 ? new SimpleDateFormat(com.huawei.openalliance.ad.ppskit.constant.aw.jH, Locale.ENGLISH) : new SimpleDateFormat(com.huawei.openalliance.ad.ppskit.constant.aw.jI, Locale.ENGLISH);
        simpleDateFormat.setTimeZone(com.huawei.openalliance.ad.ppskit.constant.aw.jJ);
        simpleDateFormat.setLenient(false);
        return simpleDateFormat;
    }

    private static void a(Map<String, a> map, VastContent vastContent, XmlPullParser xmlPullParser) {
        if (map == null || vastContent == null || xmlPullParser == null) {
            return;
        }
        for (String str : f20010b) {
            map.put(str, new wc(str, vastContent, xmlPullParser));
        }
    }

    public static void a(XmlPullParser xmlPullParser, VastContent vastContent) throws XmlPullParserException, IOException {
        a(xmlPullParser, vastContent, com.huawei.openalliance.ad.ppskit.constant.fw.f15059d, f20011c);
    }

    private static void a(XmlPullParser xmlPullParser, VastContent vastContent, String str, List<String> list) throws XmlPullParserException, IOException {
        if (xmlPullParser == null || vastContent == null) {
            return;
        }
        xmlPullParser.require(2, com.huawei.openalliance.ad.ppskit.constant.fw.H, str);
        HashMap map = new HashMap();
        a(map, vastContent, xmlPullParser);
        a(xmlPullParser, map, list);
    }

    public static void a(XmlPullParser xmlPullParser, Map<String, a> map, List<String> list) throws XmlPullParserException, IOException {
        if (xmlPullParser == null || map == null || list == null) {
            return;
        }
        ArrayList arrayList = new ArrayList(list);
        while (xmlPullParser.next() != 3 && xmlPullParser.getEventType() != 1) {
            if (xmlPullParser.getEventType() == 2) {
                String name = xmlPullParser.getName();
                int size = arrayList.size();
                int i10 = 0;
                while (i10 < size) {
                    Object obj = arrayList.get(i10);
                    i10++;
                    if (((String) obj).equalsIgnoreCase(name)) {
                        break;
                    }
                }
                if (map.containsKey(name)) {
                    a aVar = map.get(name);
                    if (aVar != null) {
                        aVar.a();
                    }
                } else {
                    c(xmlPullParser);
                }
            }
        }
    }

    public static StaticResource b(XmlPullParser xmlPullParser) {
        if (xmlPullParser == null) {
            return null;
        }
        lw.a(f20009a, "start read static resource");
        StaticResource staticResource = new StaticResource();
        staticResource.a(a(xmlPullParser, "creativeType"));
        staticResource.b(a(xmlPullParser));
        lw.a(f20009a, "read static resource finish");
        return staticResource;
    }

    public static void b(XmlPullParser xmlPullParser, VastContent vastContent) throws XmlPullParserException, IOException {
        a(xmlPullParser, vastContent, com.huawei.openalliance.ad.ppskit.constant.fw.f15058c, f20010b);
    }

    public static List<Creative> c(XmlPullParser xmlPullParser, VastContent vastContent) throws XmlPullParserException, IOException {
        lw.b(f20009a, "read creatives");
        xmlPullParser.require(2, com.huawei.openalliance.ad.ppskit.constant.fw.H, com.huawei.openalliance.ad.ppskit.constant.fw.j);
        ArrayList arrayList = new ArrayList();
        HashMap map = new HashMap();
        map.put(com.huawei.openalliance.ad.ppskit.constant.fw.f15065k, new wb(vastContent, xmlPullParser, arrayList));
        a(xmlPullParser, map, (List<String>) Collections.singletonList(com.huawei.openalliance.ad.ppskit.constant.fw.f15065k));
        return arrayList;
    }

    private static void c(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
        if (xmlPullParser == null || xmlPullParser.getEventType() != 2) {
            throw new IllegalStateException();
        }
        int i10 = 1;
        while (i10 != 0) {
            int next = xmlPullParser.next();
            if (next == 2) {
                i10++;
            } else if (next == 3) {
                i10--;
            }
        }
    }
}
