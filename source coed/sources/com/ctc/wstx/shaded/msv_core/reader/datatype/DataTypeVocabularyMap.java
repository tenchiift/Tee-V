package com.ctc.wstx.shaded.msv_core.reader.datatype;

import com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSDVocabulary;
import java.io.Serializable;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class DataTypeVocabularyMap implements Serializable {
    private final Map<String, DataTypeVocabulary> impl = new HashMap();

    public DataTypeVocabulary get(String str) {
        DataTypeVocabulary dataTypeVocabulary = this.impl.get(str);
        if (dataTypeVocabulary != null || !str.equals(XSDVocabulary.XMLSchemaNamespace)) {
            return dataTypeVocabulary;
        }
        XSDVocabulary xSDVocabulary = new XSDVocabulary();
        this.impl.put(XSDVocabulary.XMLSchemaNamespace, xSDVocabulary);
        this.impl.put("http://www.w3.org/2001/XMLSchema", xSDVocabulary);
        return xSDVocabulary;
    }

    public void put(String str, DataTypeVocabulary dataTypeVocabulary) {
        this.impl.put(str, dataTypeVocabulary);
    }
}
