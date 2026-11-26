package javax.xml.stream;

import a0.a;
import androidx.appcompat.widget.y;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.util.Properties;

/* JADX INFO: loaded from: classes3.dex */
class FactoryFinder {
    private static boolean debug;

    public static abstract class ClassLoaderFinder {
        private ClassLoaderFinder() {
        }

        public abstract ClassLoader getContextClassLoader();
    }

    public static class ClassLoaderFinderConcrete extends ClassLoaderFinder {
        public ClassLoaderFinderConcrete() {
            super();
        }

        @Override // javax.xml.stream.FactoryFinder.ClassLoaderFinder
        public ClassLoader getContextClassLoader() {
            return Thread.currentThread().getContextClassLoader();
        }
    }

    static {
        try {
            debug = System.getProperty("xml.stream.debug") != null;
        } catch (Exception unused) {
        }
    }

    private static void debugPrintln(String str) {
        if (debug) {
            System.err.println("STREAM: " + str);
        }
    }

    public static Object find(String str) throws FactoryConfigurationError {
        return find(str, null);
    }

    public static Object find(String str, String str2) throws FactoryConfigurationError {
        return find(str, str2, findClassLoader());
    }

    public static Object find(String str, String str2, ClassLoader classLoader) throws FactoryConfigurationError {
        try {
            String property = System.getProperty(str);
            if (property != null) {
                debugPrintln("found system property".concat(property));
                return newInstance(property, classLoader);
            }
        } catch (SecurityException unused) {
        }
        try {
            String property2 = System.getProperty("java.home");
            StringBuilder sb2 = new StringBuilder();
            sb2.append(property2);
            String str3 = File.separator;
            sb2.append(str3);
            sb2.append("lib");
            sb2.append(str3);
            sb2.append("jaxp.properties");
            File file = new File(sb2.toString());
            if (file.exists()) {
                Properties properties = new Properties();
                properties.load(new FileInputStream(file));
                String property3 = properties.getProperty(str);
                debugPrintln("found java.home property " + property3);
                return newInstance(property3, classLoader);
            }
        } catch (Exception e10) {
            if (debug) {
                e10.printStackTrace();
            }
        }
        String strE = y.e("META-INF/services/", str);
        try {
            InputStream systemResourceAsStream = classLoader == null ? ClassLoader.getSystemResourceAsStream(strE) : classLoader.getResourceAsStream(strE);
            if (systemResourceAsStream != null) {
                debugPrintln("found " + strE);
                BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(systemResourceAsStream, "UTF-8"));
                String line = bufferedReader.readLine();
                bufferedReader.close();
                if (line != null && !"".equals(line)) {
                    debugPrintln("loaded from services: ".concat(line));
                    return newInstance(line, classLoader);
                }
            }
        } catch (Exception e11) {
            if (debug) {
                e11.printStackTrace();
            }
        }
        if (str2 == null) {
            throw new FactoryConfigurationError(a.b("Provider for ", str, " cannot be found"), (Exception) null);
        }
        debugPrintln("loaded from fallback value: ".concat(str2));
        return newInstance(str2, classLoader);
    }

    private static ClassLoader findClassLoader() throws FactoryConfigurationError {
        try {
            return ((ClassLoaderFinder) Class.forName(FactoryFinder.class.getName().concat("$ClassLoaderFinderConcrete")).newInstance()).getContextClassLoader();
        } catch (ClassNotFoundException unused) {
            return FactoryFinder.class.getClassLoader();
        } catch (Exception e10) {
            throw new FactoryConfigurationError(e10.toString(), e10);
        } catch (LinkageError unused2) {
            return FactoryFinder.class.getClassLoader();
        }
    }

    private static Object newInstance(String str, ClassLoader classLoader) throws FactoryConfigurationError {
        try {
            return (classLoader == null ? Class.forName(str) : classLoader.loadClass(str)).newInstance();
        } catch (ClassNotFoundException e10) {
            throw new FactoryConfigurationError(a.b("Provider ", str, " not found"), e10);
        } catch (Exception e11) {
            throw new FactoryConfigurationError("Provider " + str + " could not be instantiated: " + e11, e11);
        }
    }
}
