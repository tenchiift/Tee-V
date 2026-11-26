package org.codehaus.stax2.validation;

import a0.a;
import androidx.mediarouter.media.x;
import com.ctc.wstx.io.CharsetNames;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.Reader;
import java.net.URL;
import java.util.Enumeration;
import java.util.HashMap;
import java.util.Properties;
import javax.xml.stream.FactoryConfigurationError;
import javax.xml.stream.XMLStreamException;

/* JADX INFO: loaded from: classes.dex */
public abstract class XMLValidationSchemaFactory {
    public static final String INTERNAL_ID_SCHEMA_DTD = "dtd";
    public static final String INTERNAL_ID_SCHEMA_RELAXNG = "relaxng";
    public static final String INTERNAL_ID_SCHEMA_TREX = "trex";
    public static final String INTERNAL_ID_SCHEMA_W3C = "w3c";
    static final String JAXP_PROP_FILENAME = "jaxp.properties";
    public static final String P_ENABLE_CACHING = "org.codehaus2.stax2.validation.enableCaching";
    public static final String P_IS_NAMESPACE_AWARE = "org.codehaus2.stax2.validation.isNamespaceAware";
    public static final String SERVICE_DEFINITION_PATH = "META-INF/services/org.codehaus.stax2.validation.XMLValidationSchemaFactory.";
    public static final String SYSTEM_PROPERTY_FOR_IMPL = "org.codehaus.stax2.validation.XMLValidationSchemaFactory.";
    static final HashMap<String, String> sSchemaIds;
    protected final String mSchemaType;

    static {
        HashMap<String, String> map = new HashMap<>();
        sSchemaIds = map;
        map.put(XMLValidationSchema.SCHEMA_ID_DTD, INTERNAL_ID_SCHEMA_DTD);
        map.put(XMLValidationSchema.SCHEMA_ID_RELAXNG, INTERNAL_ID_SCHEMA_RELAXNG);
        map.put("http://www.w3.org/2001/XMLSchema", INTERNAL_ID_SCHEMA_W3C);
        map.put("http://www.thaiopensource.com/trex", INTERNAL_ID_SCHEMA_TREX);
    }

    public XMLValidationSchemaFactory(String str) {
        this.mSchemaType = str;
    }

    private static XMLValidationSchemaFactory createNewInstance(ClassLoader classLoader, String str) throws FactoryConfigurationError {
        try {
            return (XMLValidationSchemaFactory) (classLoader == null ? Class.forName(str) : classLoader.loadClass(str)).newInstance();
        } catch (ClassNotFoundException e10) {
            throw new FactoryConfigurationError(a.b("XMLValidationSchemaFactory implementation '", str, "' not found (missing jar in classpath?)"), e10);
        } catch (Exception e11) {
            throw new FactoryConfigurationError("XMLValidationSchemaFactory implementation '" + str + "' could not be instantiated: " + e11, e11);
        }
    }

    public static XMLValidationSchemaFactory newInstance(String str) throws FactoryConfigurationError {
        return newInstance(str, Thread.currentThread().getContextClassLoader());
    }

    public static XMLValidationSchemaFactory newInstance(String str, ClassLoader classLoader) throws FactoryConfigurationError {
        String strTrim;
        String str2 = sSchemaIds.get(str);
        if (str2 == null) {
            throw new FactoryConfigurationError(a.b("Unrecognized schema type (id '", str, "')"));
        }
        String strConcat = SYSTEM_PROPERTY_FOR_IMPL.concat(str2);
        try {
            String property = System.getProperty(strConcat);
            if (property != null && property.length() > 0) {
                return createNewInstance(classLoader, property);
            }
            e = null;
        } catch (SecurityException e10) {
            e = e10;
        }
        try {
            File file = new File(new File(new File(System.getProperty("java.home")), "lib"), JAXP_PROP_FILENAME);
            if (file.exists()) {
                Properties properties = new Properties();
                try {
                    FileInputStream fileInputStream = new FileInputStream(file);
                    try {
                        properties.load(fileInputStream);
                        try {
                            fileInputStream.close();
                        } catch (IOException unused) {
                        }
                        String property2 = properties.getProperty(strConcat);
                        if (property2 != null && property2.length() > 0) {
                            return createNewInstance(classLoader, property2);
                        }
                    } catch (Throwable th2) {
                        try {
                            fileInputStream.close();
                        } catch (IOException unused2) {
                        }
                        throw th2;
                    }
                } catch (IOException unused3) {
                }
            }
        } catch (SecurityException e11) {
            e = e11;
        }
        String strConcat2 = SERVICE_DEFINITION_PATH.concat(str2);
        try {
            Enumeration<URL> systemResources = classLoader == null ? ClassLoader.getSystemResources(strConcat2) : classLoader.getResources(strConcat2);
            if (systemResources != null) {
                while (systemResources.hasMoreElements()) {
                    BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(systemResources.nextElement().openStream(), CharsetNames.CS_ISO_LATIN1));
                    while (true) {
                        try {
                            String line = bufferedReader.readLine();
                            if (line == null) {
                                strTrim = null;
                                break;
                            }
                            strTrim = line.trim();
                            if (strTrim.length() > 0 && strTrim.charAt(0) != '#') {
                                break;
                            }
                        } catch (Throwable th3) {
                            bufferedReader.close();
                            throw th3;
                        }
                    }
                    bufferedReader.close();
                    if (strTrim != null && strTrim.length() > 0) {
                        return createNewInstance(classLoader, strTrim);
                    }
                }
            }
        } catch (IOException unused4) {
        } catch (SecurityException e12) {
            e = e12;
        }
        String strD = x.d("No XMLValidationSchemaFactory implementation class specified or accessible (via system property '", strConcat, "', or service definition under '", strConcat2, "')");
        if (e == null) {
            throw new FactoryConfigurationError(strD);
        }
        throw new FactoryConfigurationError(strD + " (possibly caused by: " + e + ")", e);
    }

    public abstract XMLValidationSchema createSchema(File file) throws XMLStreamException;

    public XMLValidationSchema createSchema(InputStream inputStream) throws XMLStreamException {
        return createSchema(inputStream, null);
    }

    public XMLValidationSchema createSchema(InputStream inputStream, String str) throws XMLStreamException {
        return createSchema(inputStream, str, null, null);
    }

    public abstract XMLValidationSchema createSchema(InputStream inputStream, String str, String str2, String str3) throws XMLStreamException;

    public XMLValidationSchema createSchema(Reader reader) throws XMLStreamException {
        return createSchema(reader, null, null);
    }

    public abstract XMLValidationSchema createSchema(Reader reader, String str, String str2) throws XMLStreamException;

    public abstract XMLValidationSchema createSchema(URL url) throws XMLStreamException;

    public abstract Object getProperty(String str);

    public final String getSchemaType() {
        return this.mSchemaType;
    }

    public abstract boolean isPropertySupported(String str);

    public abstract boolean setProperty(String str, Object obj);
}
