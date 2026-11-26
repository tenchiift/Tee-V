package com.ctc.wstx.shaded.msv_core.grammar.xmlschema;

import com.ctc.wstx.shaded.msv_core.grammar.DifferenceNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.NameClass;
import com.ctc.wstx.shaded.msv_core.grammar.NameClassVisitor;
import com.ctc.wstx.shaded.msv_core.grammar.SimpleNameClass;
import com.ctc.wstx.shaded.msv_core.util.StringPair;
import java.util.HashSet;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public class LaxDefaultNameClass extends NameClass {
    private static final long serialVersionUID = 1;
    private NameClass base;
    protected NameClass equivalentNameClass;
    private final Set<StringPair> names;

    public LaxDefaultNameClass(NameClass nameClass) {
        HashSet hashSet = new HashSet();
        this.names = hashSet;
        this.base = nameClass;
        hashSet.add(new StringPair("*", "*"));
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.NameClass
    public boolean accepts(String str, String str2) {
        return this.base.accepts(str, str2) && !this.names.contains(new StringPair(str, str2));
    }

    public void addName(String str, String str2) {
        this.names.add(new StringPair(str, str2));
        this.names.add(new StringPair(str, "*"));
        this.names.add(new StringPair("*", str2));
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.NameClass
    public Object visit(NameClassVisitor nameClassVisitor) {
        if (this.equivalentNameClass == null) {
            NameClass differenceNameClass = this.base;
            for (StringPair stringPair : (StringPair[]) this.names.toArray(new StringPair[0])) {
                if (stringPair.namespaceURI != "*" && stringPair.localName != "*") {
                    differenceNameClass = new DifferenceNameClass(differenceNameClass, new SimpleNameClass(stringPair));
                }
            }
            this.equivalentNameClass = differenceNameClass;
        }
        return this.equivalentNameClass.visit(nameClassVisitor);
    }
}
