package com.ctc.wstx.shaded.msv.org_isorelax.verifier;

import androidx.appcompat.widget.y;
import com.ctc.wstx.shaded.msv_core.relaxns.reader.RELAXNSReader;
import java.io.BufferedReader;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.net.URL;
import java.util.Enumeration;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Vector;
import org.xml.sax.EntityResolver;
import org.xml.sax.InputSource;
import org.xml.sax.SAXException;
import org.xml.sax.SAXNotRecognizedException;
import org.xml.sax.SAXNotSupportedException;

/* JADX INFO: loaded from: classes.dex */
public abstract class VerifierFactory {
    private static HashMap providerMap = new HashMap();
    private EntityResolver resolver = null;

    public static VerifierFactory newInstance() throws VerifierConfigurationException {
        return newInstance(RELAXNSReader.RELAXNamespaceNamespace);
    }

    public static VerifierFactory newInstance(String str) throws VerifierConfigurationException {
        Iterator itProviders = providers(VerifierFactoryLoader.class);
        while (itProviders.hasNext()) {
            try {
                VerifierFactory verifierFactoryCreateFactory = ((VerifierFactoryLoader) itProviders.next()).createFactory(str);
                if (verifierFactoryCreateFactory != null) {
                    return verifierFactoryCreateFactory;
                }
            } catch (Throwable unused) {
            }
        }
        throw new VerifierConfigurationException(y.e("no validation engine available for: ", str));
    }

    private static synchronized Iterator providers(Class cls) {
        try {
            ClassLoader classLoader = cls.getClassLoader();
            String strConcat = "META-INF/services/".concat(cls.getName());
            Vector vector = (Vector) providerMap.get(strConcat);
            if (vector != null) {
                return vector.iterator();
            }
            Vector vector2 = new Vector();
            providerMap.put(strConcat, vector2);
            try {
                Enumeration<URL> resources = classLoader.getResources(strConcat);
                while (resources.hasMoreElements()) {
                    try {
                        BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(resources.nextElement().openStream(), "UTF-8"));
                        String line = bufferedReader.readLine();
                        while (line != null) {
                            try {
                                int iIndexOf = line.indexOf(35);
                                if (iIndexOf != -1) {
                                    line = line.substring(0, iIndexOf);
                                }
                                String strTrim = line.trim();
                                if (strTrim.length() == 0) {
                                    line = bufferedReader.readLine();
                                } else {
                                    vector2.add(classLoader.loadClass(strTrim).newInstance());
                                    line = bufferedReader.readLine();
                                }
                            } catch (Exception unused) {
                            }
                        }
                    } catch (Exception unused2) {
                    }
                }
                return vector2.iterator();
            } catch (IOException unused3) {
                return vector2.iterator();
            }
        } catch (Throwable th2) {
            throw th2;
        }
    }

    public Schema compileSchema(File file) throws VerifierConfigurationException, SAXException, IOException {
        String strReplace = "file:" + file.getAbsolutePath();
        if (File.separatorChar == '\\') {
            strReplace = strReplace.replace('\\', '/');
        }
        return compileSchema(new InputSource(strReplace));
    }

    public Schema compileSchema(InputStream inputStream) throws VerifierConfigurationException, SAXException, IOException {
        return compileSchema(inputStream, null);
    }

    public Schema compileSchema(InputStream inputStream, String str) throws VerifierConfigurationException, SAXException, IOException {
        InputSource inputSource = new InputSource(inputStream);
        inputSource.setSystemId(str);
        return compileSchema(inputSource);
    }

    public Schema compileSchema(String str) throws VerifierConfigurationException, SAXException, IOException {
        return compileSchema(new InputSource(str));
    }

    public abstract Schema compileSchema(InputSource inputSource) throws VerifierConfigurationException, SAXException, IOException;

    public EntityResolver getEntityResolver() {
        return this.resolver;
    }

    public Object getProperty(String str) throws SAXNotRecognizedException, SAXNotSupportedException {
        throw new SAXNotRecognizedException(str);
    }

    public boolean isFeature(String str) throws SAXNotRecognizedException, SAXNotSupportedException {
        if (Verifier.FEATURE_HANDLER.equals(str) || Verifier.FEATURE_FILTER.equals(str)) {
            return true;
        }
        throw new SAXNotRecognizedException(str);
    }

    public Verifier newVerifier(File file) throws VerifierConfigurationException, SAXException, IOException {
        return compileSchema(file).newVerifier();
    }

    public Verifier newVerifier(InputStream inputStream) throws VerifierConfigurationException, SAXException, IOException {
        return compileSchema(inputStream, null).newVerifier();
    }

    public Verifier newVerifier(InputStream inputStream, String str) throws VerifierConfigurationException, SAXException, IOException {
        return compileSchema(inputStream, str).newVerifier();
    }

    public Verifier newVerifier(String str) throws VerifierConfigurationException, SAXException, IOException {
        return compileSchema(str).newVerifier();
    }

    public Verifier newVerifier(InputSource inputSource) throws VerifierConfigurationException, SAXException, IOException {
        return compileSchema(inputSource).newVerifier();
    }

    public void setEntityResolver(EntityResolver entityResolver) {
        this.resolver = entityResolver;
    }

    public void setFeature(String str, boolean z10) throws SAXNotRecognizedException, SAXNotSupportedException {
        throw new SAXNotRecognizedException(str);
    }

    public void setProperty(String str, Object obj) throws SAXNotRecognizedException, SAXNotSupportedException {
        throw new SAXNotRecognizedException(str);
    }
}
