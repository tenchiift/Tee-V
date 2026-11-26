package com.ctc.wstx.dtd;

import com.ctc.wstx.cfg.ErrorConsts;
import com.ctc.wstx.ent.EntityDecl;
import com.ctc.wstx.exc.WstxParsingException;
import com.ctc.wstx.sr.InputProblemReporter;
import com.ctc.wstx.util.DataUtil;
import com.ctc.wstx.util.PrefixedName;
import j$.util.DesugarCollections;
import java.text.MessageFormat;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import javax.xml.stream.Location;
import javax.xml.stream.XMLStreamException;
import javax.xml.stream.events.NotationDeclaration;
import org.codehaus.stax2.validation.ValidationContext;
import org.codehaus.stax2.validation.XMLValidator;

/* JADX INFO: loaded from: classes.dex */
public final class DTDSubsetImpl extends DTDSubset {
    final HashMap<String, EntityDecl> mDefinedPEs;
    final HashMap<PrefixedName, DTDElement> mElements;
    final boolean mFullyValidating;
    final HashMap<String, EntityDecl> mGeneralEntities;
    final boolean mHasNsDefaults;
    final boolean mIsCachable;
    final HashMap<String, NotationDeclaration> mNotations;
    final Set<String> mRefdGEs;
    final Set<String> mRefdPEs;
    volatile transient List<EntityDecl> mGeneralEntityList = null;
    transient List<NotationDeclaration> mNotationList = null;

    private DTDSubsetImpl(boolean z10, HashMap<String, EntityDecl> map, Set<String> set, HashMap<String, EntityDecl> map2, Set<String> set2, HashMap<String, NotationDeclaration> map3, HashMap<PrefixedName, DTDElement> map4, boolean z11) {
        boolean z12;
        this.mIsCachable = z10;
        this.mGeneralEntities = map;
        this.mRefdGEs = set;
        this.mDefinedPEs = map2;
        this.mRefdPEs = set2;
        this.mNotations = map3;
        this.mElements = map4;
        this.mFullyValidating = z11;
        if (map4 != null) {
            Iterator<DTDElement> it = map4.values().iterator();
            while (true) {
                if (!it.hasNext()) {
                    break;
                } else if (it.next().hasNsDefaults()) {
                    z12 = true;
                }
            }
            z12 = false;
        } else {
            z12 = false;
        }
        this.mHasNsDefaults = z12;
    }

    private static void checkNotations(HashMap<String, NotationDeclaration> map, HashMap<String, NotationDeclaration> map2) throws XMLStreamException {
        for (Map.Entry<String, NotationDeclaration> entry : map2.entrySet()) {
            if (map.containsKey(entry.getKey())) {
                throwNotationException(map.get(entry.getKey()), entry.getValue());
            }
        }
    }

    private void combineElements(InputProblemReporter inputProblemReporter, HashMap<PrefixedName, DTDElement> map, HashMap<PrefixedName, DTDElement> map2) throws XMLStreamException {
        InputProblemReporter inputProblemReporter2;
        for (Map.Entry<PrefixedName, DTDElement> entry : map2.entrySet()) {
            PrefixedName key = entry.getKey();
            DTDElement value = entry.getValue();
            DTDElement dTDElement = map.get(key);
            if (dTDElement == null) {
                map.put(key, value);
            } else {
                if (value.isDefined()) {
                    if (dTDElement.isDefined()) {
                        throwElementException(dTDElement, value.getLocation());
                    } else {
                        dTDElement.defineFrom(inputProblemReporter, value, this.mFullyValidating);
                    }
                    inputProblemReporter2 = inputProblemReporter;
                } else if (dTDElement.isDefined()) {
                    inputProblemReporter2 = inputProblemReporter;
                    dTDElement.mergeMissingAttributesFrom(inputProblemReporter2, value, this.mFullyValidating);
                } else {
                    inputProblemReporter2 = inputProblemReporter;
                    inputProblemReporter2.reportProblem(dTDElement.getLocation(), ErrorConsts.WT_ENT_DECL, ErrorConsts.W_UNDEFINED_ELEM, value.getDisplayName(), null);
                }
                inputProblemReporter = inputProblemReporter2;
            }
        }
    }

    private static <K, V> void combineMaps(Map<K, V> map, Map<K, V> map2) {
        for (Map.Entry<K, V> entry : map2.entrySet()) {
            K key = entry.getKey();
            V vPut = map.put(key, entry.getValue());
            if (vPut != null) {
                map.put(key, vPut);
            }
        }
    }

    public static DTDSubsetImpl constructInstance(boolean z10, HashMap<String, EntityDecl> map, Set<String> set, HashMap<String, EntityDecl> map2, Set<String> set2, HashMap<String, NotationDeclaration> map3, HashMap<PrefixedName, DTDElement> map4, boolean z11) {
        return new DTDSubsetImpl(z10, map, set, map2, set2, map3, map4, z11);
    }

    public static void throwElementException(DTDElement dTDElement, Location location) throws XMLStreamException {
        throw new WstxParsingException(MessageFormat.format(ErrorConsts.ERR_DTD_ELEM_REDEFD, dTDElement.getDisplayName(), dTDElement.getLocation().toString()), location);
    }

    public static void throwNotationException(NotationDeclaration notationDeclaration, NotationDeclaration notationDeclaration2) throws XMLStreamException {
        throw new WstxParsingException(MessageFormat.format(ErrorConsts.ERR_DTD_NOTATION_REDEFD, notationDeclaration2.getName(), notationDeclaration.getLocation().toString()), notationDeclaration2.getLocation());
    }

    @Override // com.ctc.wstx.dtd.DTDSubset
    public DTDSubset combineWithExternalSubset(InputProblemReporter inputProblemReporter, DTDSubset dTDSubset) throws XMLStreamException {
        HashMap<String, EntityDecl> map;
        HashMap<String, NotationDeclaration> map2;
        HashMap<PrefixedName, DTDElement> map3;
        HashMap<String, EntityDecl> generalEntityMap = getGeneralEntityMap();
        HashMap<String, EntityDecl> generalEntityMap2 = dTDSubset.getGeneralEntityMap();
        if (generalEntityMap == null || generalEntityMap.isEmpty()) {
            map = generalEntityMap2;
        } else {
            if (generalEntityMap2 != null && !generalEntityMap2.isEmpty()) {
                combineMaps(generalEntityMap, generalEntityMap2);
            }
            map = generalEntityMap;
        }
        HashMap<String, NotationDeclaration> notationMap = getNotationMap();
        HashMap<String, NotationDeclaration> notationMap2 = dTDSubset.getNotationMap();
        if (notationMap == null || notationMap.isEmpty()) {
            map2 = notationMap2;
        } else {
            if (notationMap2 != null && !notationMap2.isEmpty()) {
                checkNotations(notationMap, notationMap2);
                combineMaps(notationMap, notationMap2);
            }
            map2 = notationMap;
        }
        HashMap<PrefixedName, DTDElement> elementMap = getElementMap();
        HashMap<PrefixedName, DTDElement> elementMap2 = dTDSubset.getElementMap();
        if (elementMap == null || elementMap.isEmpty()) {
            map3 = elementMap2;
        } else {
            if (elementMap2 != null && !elementMap2.isEmpty()) {
                combineElements(inputProblemReporter, elementMap, elementMap2);
            }
            map3 = elementMap;
        }
        return constructInstance(false, map, null, null, null, map2, map3, this.mFullyValidating);
    }

    @Override // com.ctc.wstx.dtd.DTDSubset, org.codehaus.stax2.validation.XMLValidationSchema
    public XMLValidator createValidator(ValidationContext validationContext) throws XMLStreamException {
        return this.mFullyValidating ? new DTDValidator(this, validationContext, this.mHasNsDefaults, getElementMap(), getGeneralEntityMap()) : new DTDTypingNonValidator(this, validationContext, this.mHasNsDefaults, getElementMap(), getGeneralEntityMap());
    }

    @Override // com.ctc.wstx.dtd.DTDSubset
    public HashMap<PrefixedName, DTDElement> getElementMap() {
        return this.mElements;
    }

    @Override // com.ctc.wstx.dtd.DTDSubset, org.codehaus.stax2.validation.DTDValidationSchema
    public int getEntityCount() {
        HashMap<String, EntityDecl> map = this.mGeneralEntities;
        if (map == null) {
            return 0;
        }
        return map.size();
    }

    @Override // com.ctc.wstx.dtd.DTDSubset
    public List<EntityDecl> getGeneralEntityList() {
        List<EntityDecl> listUnmodifiableList = this.mGeneralEntityList;
        if (listUnmodifiableList == null) {
            HashMap<String, EntityDecl> map = this.mGeneralEntities;
            listUnmodifiableList = (map == null || map.size() == 0) ? Collections.EMPTY_LIST : DesugarCollections.unmodifiableList(new ArrayList(this.mGeneralEntities.values()));
            this.mGeneralEntityList = listUnmodifiableList;
        }
        return listUnmodifiableList;
    }

    @Override // com.ctc.wstx.dtd.DTDSubset
    public HashMap<String, EntityDecl> getGeneralEntityMap() {
        return this.mGeneralEntities;
    }

    @Override // com.ctc.wstx.dtd.DTDSubset, org.codehaus.stax2.validation.DTDValidationSchema
    public int getNotationCount() {
        HashMap<String, NotationDeclaration> map = this.mNotations;
        if (map == null) {
            return 0;
        }
        return map.size();
    }

    @Override // com.ctc.wstx.dtd.DTDSubset
    public synchronized List<NotationDeclaration> getNotationList() {
        List<NotationDeclaration> listUnmodifiableList;
        try {
            listUnmodifiableList = this.mNotationList;
            if (listUnmodifiableList == null) {
                HashMap<String, NotationDeclaration> map = this.mNotations;
                listUnmodifiableList = (map == null || map.size() == 0) ? Collections.EMPTY_LIST : DesugarCollections.unmodifiableList(new ArrayList(this.mNotations.values()));
                this.mNotationList = listUnmodifiableList;
            }
        } catch (Throwable th2) {
            throw th2;
        }
        return listUnmodifiableList;
    }

    @Override // com.ctc.wstx.dtd.DTDSubset
    public HashMap<String, NotationDeclaration> getNotationMap() {
        return this.mNotations;
    }

    @Override // com.ctc.wstx.dtd.DTDSubset
    public HashMap<String, EntityDecl> getParameterEntityMap() {
        return this.mDefinedPEs;
    }

    @Override // com.ctc.wstx.dtd.DTDSubset
    public boolean isCachable() {
        return this.mIsCachable;
    }

    @Override // com.ctc.wstx.dtd.DTDSubset
    public boolean isReusableWith(DTDSubset dTDSubset) {
        HashMap<String, EntityDecl> generalEntityMap;
        HashMap<String, EntityDecl> parameterEntityMap;
        Set<String> set = this.mRefdPEs;
        if (set != null && set.size() > 0 && (parameterEntityMap = dTDSubset.getParameterEntityMap()) != null && parameterEntityMap.size() > 0 && DataUtil.anyValuesInCommon(set, parameterEntityMap.keySet())) {
            return false;
        }
        Set<String> set2 = this.mRefdGEs;
        return set2 == null || set2.size() <= 0 || (generalEntityMap = dTDSubset.getGeneralEntityMap()) == null || generalEntityMap.size() <= 0 || !DataUtil.anyValuesInCommon(set2, generalEntityMap.keySet());
    }

    public String toString() {
        return "[DTDSubset: " + getEntityCount() + " general entities]";
    }
}
