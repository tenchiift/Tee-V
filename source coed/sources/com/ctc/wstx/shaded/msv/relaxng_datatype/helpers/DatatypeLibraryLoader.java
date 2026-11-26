package com.ctc.wstx.shaded.msv.relaxng_datatype.helpers;

import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeLibrary;
import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeLibraryFactory;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.UnsupportedEncodingException;
import java.net.URL;
import java.util.Enumeration;
import java.util.NoSuchElementException;
import java.util.Vector;

/* JADX INFO: loaded from: classes.dex */
public class DatatypeLibraryLoader implements DatatypeLibraryFactory {
    static /* synthetic */ Class class$org$relaxng$datatype$DatatypeLibraryFactory;
    private final Service service;

    /* JADX INFO: renamed from: com.ctc.wstx.shaded.msv.relaxng_datatype.helpers.DatatypeLibraryLoader$1, reason: invalid class name */
    class AnonymousClass1 {
    }

    public static class Service {
        private static final int IN_COMMENT = 2;
        private static final int IN_NAME = 1;
        private static final int START = 0;
        private final Enumeration configFiles;
        private Loader loader;
        private final Class serviceClass;
        private Enumeration classNames = null;
        private final Vector providers = new Vector();

        public static class Loader {
            static /* synthetic */ Class class$org$relaxng$datatype$helpers$DatatypeLibraryLoader$Service$Loader;

            private Loader() {
            }

            public /* synthetic */ Loader(AnonymousClass1 anonymousClass1) {
                this();
            }

            public static /* synthetic */ Class class$(String str) {
                try {
                    return Class.forName(str);
                } catch (ClassNotFoundException e10) {
                    throw new NoClassDefFoundError(e10.getMessage());
                }
            }

            public Enumeration getResources(String str) {
                Class clsClass$ = class$org$relaxng$datatype$helpers$DatatypeLibraryLoader$Service$Loader;
                if (clsClass$ == null) {
                    clsClass$ = class$("com.ctc.wstx.shaded.msv.relaxng_datatype.helpers.DatatypeLibraryLoader$Service$Loader");
                    class$org$relaxng$datatype$helpers$DatatypeLibraryLoader$Service$Loader = clsClass$;
                }
                ClassLoader classLoader = clsClass$.getClassLoader();
                return new Singleton(classLoader == null ? ClassLoader.getSystemResource(str) : classLoader.getResource(str), null);
            }

            public Class loadClass(String str) throws ClassNotFoundException {
                return Class.forName(str);
            }
        }

        public static class Loader2 extends Loader {
            static /* synthetic */ Class class$org$relaxng$datatype$helpers$DatatypeLibraryLoader$Service$Loader2;
            private ClassLoader cl;

            public Loader2() {
                super(null);
                Class clsClass$ = class$org$relaxng$datatype$helpers$DatatypeLibraryLoader$Service$Loader2;
                if (clsClass$ == null) {
                    clsClass$ = class$("com.ctc.wstx.shaded.msv.relaxng_datatype.helpers.DatatypeLibraryLoader$Service$Loader2");
                    class$org$relaxng$datatype$helpers$DatatypeLibraryLoader$Service$Loader2 = clsClass$;
                }
                this.cl = clsClass$.getClassLoader();
                ClassLoader contextClassLoader = Thread.currentThread().getContextClassLoader();
                for (ClassLoader parent = contextClassLoader; parent != null; parent = parent.getParent()) {
                    if (parent == this.cl) {
                        this.cl = contextClassLoader;
                        return;
                    }
                }
            }

            public static /* synthetic */ Class class$(String str) {
                try {
                    return Class.forName(str);
                } catch (ClassNotFoundException e10) {
                    throw new NoClassDefFoundError(e10.getMessage());
                }
            }

            @Override // com.ctc.wstx.shaded.msv.relaxng_datatype.helpers.DatatypeLibraryLoader.Service.Loader
            public Enumeration getResources(String str) {
                try {
                    return this.cl.getResources(str);
                } catch (IOException unused) {
                    AnonymousClass1 anonymousClass1 = null;
                    return new Singleton(anonymousClass1, anonymousClass1);
                }
            }

            @Override // com.ctc.wstx.shaded.msv.relaxng_datatype.helpers.DatatypeLibraryLoader.Service.Loader
            public Class loadClass(String str) throws ClassNotFoundException {
                return Class.forName(str, true, this.cl);
            }
        }

        public class ProviderEnumeration implements Enumeration {
            private int nextIndex;

            private ProviderEnumeration() {
                this.nextIndex = 0;
            }

            public /* synthetic */ ProviderEnumeration(Service service, AnonymousClass1 anonymousClass1) {
                this();
            }

            @Override // java.util.Enumeration
            public boolean hasMoreElements() {
                return this.nextIndex < Service.this.providers.size() || Service.this.moreProviders();
            }

            @Override // java.util.Enumeration
            public Object nextElement() {
                try {
                    Vector vector = Service.this.providers;
                    int i10 = this.nextIndex;
                    this.nextIndex = i10 + 1;
                    return vector.elementAt(i10);
                } catch (ArrayIndexOutOfBoundsException unused) {
                    throw new NoSuchElementException();
                }
            }
        }

        public static class Singleton implements Enumeration {
            private Object obj;

            private Singleton(Object obj) {
                this.obj = obj;
            }

            public /* synthetic */ Singleton(Object obj, AnonymousClass1 anonymousClass1) {
                this(obj);
            }

            @Override // java.util.Enumeration
            public boolean hasMoreElements() {
                return this.obj != null;
            }

            @Override // java.util.Enumeration
            public Object nextElement() {
                Object obj = this.obj;
                if (obj == null) {
                    throw new NoSuchElementException();
                }
                this.obj = null;
                return obj;
            }
        }

        public Service(Class cls) {
            AnonymousClass1 anonymousClass1 = null;
            try {
                this.loader = new Loader2();
            } catch (NoSuchMethodError unused) {
                this.loader = new Loader(anonymousClass1);
            }
            this.serviceClass = cls;
            this.configFiles = this.loader.getResources("META-INF/services/".concat(cls.getName()));
        }

        /* JADX INFO: Access modifiers changed from: private */
        public synchronized boolean moreProviders() {
            while (true) {
                try {
                    if (this.classNames != null) {
                        while (this.classNames.hasMoreElements()) {
                            try {
                                Object objNewInstance = this.loader.loadClass((String) this.classNames.nextElement()).newInstance();
                                if (this.serviceClass.isInstance(objNewInstance)) {
                                    this.providers.addElement(objNewInstance);
                                    return true;
                                }
                                continue;
                            } catch (ClassNotFoundException | IllegalAccessException | InstantiationException | LinkageError unused) {
                            }
                        }
                        this.classNames = null;
                    } else {
                        if (!this.configFiles.hasMoreElements()) {
                            return false;
                        }
                        this.classNames = parseConfigFile((URL) this.configFiles.nextElement());
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }

        private static Enumeration parseConfigFile(URL url) {
            InputStreamReader inputStreamReader;
            BufferedReader bufferedReader;
            Vector vector;
            StringBuffer stringBuffer;
            char c10;
            try {
                InputStream inputStreamOpenStream = url.openStream();
                try {
                    inputStreamReader = new InputStreamReader(inputStreamOpenStream, "UTF-8");
                    while (true) {
                        int i10 = bufferedReader.read();
                        if (i10 < 0) {
                            break;
                        }
                        char c11 = (char) i10;
                        if (c11 != '\t') {
                            if (c11 == '\n' || c11 == '\r') {
                                c10 = 0;
                            } else if (c11 != ' ') {
                                if (c11 == '#') {
                                    c10 = 2;
                                } else if (c10 != 2) {
                                    stringBuffer.append(c11);
                                    c10 = 1;
                                }
                            }
                        }
                        if (stringBuffer.length() != 0 && c10 != 1) {
                            vector.addElement(stringBuffer.toString());
                            stringBuffer.setLength(0);
                        }
                    }
                } catch (UnsupportedEncodingException unused) {
                    inputStreamReader = new InputStreamReader(inputStreamOpenStream, "UTF8");
                }
                bufferedReader = new BufferedReader(inputStreamReader);
                vector = new Vector();
                stringBuffer = new StringBuffer();
                c10 = 0;
                if (stringBuffer.length() != 0) {
                    vector.addElement(stringBuffer.toString());
                }
                return vector.elements();
            } catch (IOException unused2) {
                return null;
            }
        }

        public Enumeration getProviders() {
            return new ProviderEnumeration(this, null);
        }
    }

    public DatatypeLibraryLoader() {
        Class clsClass$ = class$org$relaxng$datatype$DatatypeLibraryFactory;
        if (clsClass$ == null) {
            clsClass$ = class$("com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeLibraryFactory");
            class$org$relaxng$datatype$DatatypeLibraryFactory = clsClass$;
        }
        this.service = new Service(clsClass$);
    }

    public static /* synthetic */ Class class$(String str) {
        try {
            return Class.forName(str);
        } catch (ClassNotFoundException e10) {
            throw new NoClassDefFoundError(e10.getMessage());
        }
    }

    @Override // com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeLibraryFactory
    public DatatypeLibrary createDatatypeLibrary(String str) {
        Enumeration providers = this.service.getProviders();
        while (providers.hasMoreElements()) {
            DatatypeLibrary datatypeLibraryCreateDatatypeLibrary = ((DatatypeLibraryFactory) providers.nextElement()).createDatatypeLibrary(str);
            if (datatypeLibraryCreateDatatypeLibrary != null) {
                return datatypeLibraryCreateDatatypeLibrary;
            }
        }
        return null;
    }
}
