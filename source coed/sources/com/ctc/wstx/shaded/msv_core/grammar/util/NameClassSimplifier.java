package com.ctc.wstx.shaded.msv_core.grammar.util;

import com.ctc.wstx.shaded.msv_core.grammar.ChoiceNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.DifferenceNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.NameClass;
import com.ctc.wstx.shaded.msv_core.grammar.NamespaceNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.NotNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.SimpleNameClass;
import com.ctc.wstx.shaded.msv_core.util.StringPair;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public class NameClassSimplifier {
    /* JADX WARN: Code duplicated, block: B:59:0x0045 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:65:0x000d A[SYNTHETIC] */
    public static NameClass simplify(NameClass nameClass) {
        String str;
        Set<StringPair> setCalc = PossibleNamesCollector.calc(nameClass);
        HashSet<String> hashSet = new HashSet();
        Iterator<StringPair> it = setCalc.iterator();
        while (it.hasNext()) {
            StringPair next = it.next();
            if (next.localName != PossibleNamesCollector.MAGIC) {
                if (nameClass.accepts(next) == nameClass.accepts(next.namespaceURI, PossibleNamesCollector.MAGIC)) {
                    it.remove();
                } else {
                    str = next.namespaceURI;
                    if (str != PossibleNamesCollector.MAGIC) {
                        hashSet.add(str);
                    }
                }
            } else if (next.namespaceURI == PossibleNamesCollector.MAGIC || nameClass.accepts(next) != nameClass.accepts(PossibleNamesCollector.MAGIC, PossibleNamesCollector.MAGIC)) {
                str = next.namespaceURI;
                if (str != PossibleNamesCollector.MAGIC) {
                    hashSet.add(str);
                }
            } else {
                it.remove();
            }
        }
        if (!nameClass.accepts(PossibleNamesCollector.MAGIC, PossibleNamesCollector.MAGIC)) {
            setCalc.remove(new StringPair(PossibleNamesCollector.MAGIC, PossibleNamesCollector.MAGIC));
        }
        NameClass notNameClass = null;
        for (String str2 : hashSet) {
            NameClass namespaceNameClass = null;
            for (StringPair stringPair : setCalc) {
                if (stringPair.namespaceURI.equals(str2) && stringPair.localName != PossibleNamesCollector.MAGIC) {
                    namespaceNameClass = namespaceNameClass == null ? new SimpleNameClass(stringPair) : new ChoiceNameClass(namespaceNameClass, new SimpleNameClass(stringPair));
                }
            }
            if (setCalc.contains(new StringPair(str2, PossibleNamesCollector.MAGIC))) {
                namespaceNameClass = namespaceNameClass == null ? new NamespaceNameClass(str2) : new DifferenceNameClass(new NamespaceNameClass(str2), namespaceNameClass);
            }
            if (namespaceNameClass != null) {
                notNameClass = notNameClass == null ? namespaceNameClass : new ChoiceNameClass(notNameClass, namespaceNameClass);
            }
        }
        if (nameClass.accepts(PossibleNamesCollector.MAGIC, PossibleNamesCollector.MAGIC)) {
            notNameClass = notNameClass == null ? NameClass.ALL : new NotNameClass(notNameClass);
        }
        return notNameClass == null ? NameClass.NONE : notNameClass;
    }
}
