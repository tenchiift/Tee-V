package com.ctc.wstx.api;

import a0.a;
import androidx.appcompat.widget.q;
import androidx.appcompat.widget.x;
import androidx.appcompat.widget.y;
import com.ctc.wstx.util.ArgUtil;
import java.util.HashMap;
import org.codehaus.stax2.XMLStreamProperties;

/* JADX INFO: Access modifiers changed from: package-private */
/* JADX INFO: loaded from: classes.dex */
public abstract class CommonConfig implements XMLStreamProperties {
    static final int CPROP_IMPL_NAME = 1;
    static final int CPROP_IMPL_VERSION = 2;
    static final int CPROP_RETURN_NULL_FOR_DEFAULT_NAMESPACE = 5;
    static final int CPROP_SUPPORTS_XML11 = 3;
    static final int CPROP_SUPPORT_XMLID = 4;
    protected static final String IMPL_NAME = "woodstox";
    protected static final String IMPL_VERSION = "5.0";
    static final HashMap<String, Integer> sStdProperties;
    protected boolean mReturnNullForDefaultNamespace;

    static {
        HashMap<String, Integer> map = new HashMap<>(16);
        sStdProperties = map;
        y.i(map, "org.codehaus.stax2.implName", 1, 2, "org.codehaus.stax2.implVersion");
        x.f(3, map, XMLStreamProperties.XSP_SUPPORTS_XML11, 4, XMLStreamProperties.XSP_SUPPORT_XMLID);
        map.put(WstxInputProperties.P_RETURN_NULL_FOR_DEFAULT_NAMESPACE, 5);
        map.put("http://java.sun.com/xml/stream/properties/implementation-name", 1);
    }

    public CommonConfig(CommonConfig commonConfig) {
        this.mReturnNullForDefaultNamespace = commonConfig == null ? Boolean.getBoolean(WstxInputProperties.P_RETURN_NULL_FOR_DEFAULT_NAMESPACE) : commonConfig.mReturnNullForDefaultNamespace;
    }

    public static String getImplName() {
        return IMPL_NAME;
    }

    public static String getImplVersion() {
        return IMPL_VERSION;
    }

    public boolean doesSupportXml11() {
        return true;
    }

    public boolean doesSupportXmlId() {
        return true;
    }

    public abstract int findPropertyId(String str);

    public int findStdPropertyId(String str) {
        Integer num = sStdProperties.get(str);
        if (num == null) {
            return -1;
        }
        return num.intValue();
    }

    public abstract Object getProperty(int i10);

    public Object getProperty(String str) {
        int iFindPropertyId = findPropertyId(str);
        if (iFindPropertyId >= 0) {
            return getProperty(iFindPropertyId);
        }
        int iFindStdPropertyId = findStdPropertyId(str);
        if (iFindStdPropertyId >= 0) {
            return getStdProperty(iFindStdPropertyId);
        }
        reportUnknownProperty(str);
        return null;
    }

    public Object getStdProperty(int i10) {
        if (i10 == 1) {
            return IMPL_NAME;
        }
        if (i10 == 2) {
            return IMPL_VERSION;
        }
        if (i10 == 3) {
            return doesSupportXml11() ? Boolean.TRUE : Boolean.FALSE;
        }
        if (i10 == 4) {
            return doesSupportXmlId() ? Boolean.TRUE : Boolean.FALSE;
        }
        if (i10 == 5) {
            return returnNullForDefaultNamespace() ? Boolean.TRUE : Boolean.FALSE;
        }
        throw new IllegalStateException(q.d(i10, "Internal error: no handler for property with internal id ", "."));
    }

    public boolean isPropertySupported(String str) {
        return findPropertyId(str) >= 0 || findStdPropertyId(str) >= 0;
    }

    public void reportUnknownProperty(String str) {
        throw new IllegalArgumentException(a.b("Unrecognized property '", str, "'"));
    }

    public boolean returnNullForDefaultNamespace() {
        return this.mReturnNullForDefaultNamespace;
    }

    public Object safeGetProperty(String str) {
        int iFindPropertyId = findPropertyId(str);
        if (iFindPropertyId >= 0) {
            return getProperty(iFindPropertyId);
        }
        int iFindStdPropertyId = findStdPropertyId(str);
        if (iFindStdPropertyId < 0) {
            return null;
        }
        return getStdProperty(iFindStdPropertyId);
    }

    public abstract boolean setProperty(String str, int i10, Object obj);

    public boolean setProperty(String str, Object obj) {
        int iFindPropertyId = findPropertyId(str);
        if (iFindPropertyId >= 0) {
            return setProperty(str, iFindPropertyId, obj);
        }
        int iFindStdPropertyId = findStdPropertyId(str);
        if (iFindStdPropertyId >= 0) {
            return setStdProperty(str, iFindStdPropertyId, obj);
        }
        reportUnknownProperty(str);
        return false;
    }

    public boolean setStdProperty(String str, int i10, Object obj) {
        if (i10 != 5) {
            return false;
        }
        this.mReturnNullForDefaultNamespace = ArgUtil.convertToBoolean(str, obj);
        return true;
    }
}
