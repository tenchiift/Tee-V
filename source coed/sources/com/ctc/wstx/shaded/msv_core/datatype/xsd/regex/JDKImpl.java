package com.ctc.wstx.shaded.msv_core.datatype.xsd.regex;

import java.lang.reflect.Constructor;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.text.ParseException;

/* JADX INFO: loaded from: classes.dex */
final class JDKImpl extends RegExpFactory {
    private final Constructor ctor;
    private final Method matches;
    private final Class regexp;

    public JDKImpl() throws Exception {
        Class<?> clsLoadClass = JDKImpl.class.getClassLoader().loadClass("com.sun.org.apache.xerces.internal.impl.xpath.regex.RegularExpression");
        this.regexp = clsLoadClass;
        this.ctor = clsLoadClass.getConstructor(String.class, String.class);
        this.matches = clsLoadClass.getMethod("matches", String.class);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.regex.RegExpFactory
    public RegExp compile(String str) throws ParseException {
        try {
            final Object objNewInstance = this.ctor.newInstance(str, "X");
            return new RegExp() { // from class: com.ctc.wstx.shaded.msv_core.datatype.xsd.regex.JDKImpl.1
                @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.regex.RegExp
                public boolean matches(String str2) {
                    try {
                        return ((Boolean) JDKImpl.this.matches.invoke(objNewInstance, str2)).booleanValue();
                    } catch (IllegalAccessException e10) {
                        throw new IllegalAccessError(e10.getMessage());
                    } catch (InvocationTargetException e11) {
                        throw new Error(e11);
                    }
                }
            };
        } catch (IllegalAccessException e10) {
            throw new IllegalAccessError(e10.getMessage());
        } catch (InstantiationException e11) {
            throw new InstantiationError(e11.getMessage());
        } catch (InvocationTargetException e12) {
            throw new ParseException(e12.getTargetException().getMessage(), -1);
        }
    }
}
