package com.ctc.wstx.shaded.msv_core.reader.relax.core;

import a0.a;
import androidx.appcompat.app.q;
import com.ctc.wstx.shaded.msv.org_isorelax.verifier.Schema;
import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeException;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.DatatypeFactory;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.ExpressionPool;
import com.ctc.wstx.shaded.msv_core.grammar.Grammar;
import com.ctc.wstx.shaded.msv_core.grammar.ReferenceContainer;
import com.ctc.wstx.shaded.msv_core.grammar.ReferenceExp;
import com.ctc.wstx.shaded.msv_core.grammar.relax.AttPoolClause;
import com.ctc.wstx.shaded.msv_core.grammar.relax.ElementRules;
import com.ctc.wstx.shaded.msv_core.grammar.relax.EmptyStringType;
import com.ctc.wstx.shaded.msv_core.grammar.relax.Exportable;
import com.ctc.wstx.shaded.msv_core.grammar.relax.HedgeRules;
import com.ctc.wstx.shaded.msv_core.grammar.relax.NoneType;
import com.ctc.wstx.shaded.msv_core.grammar.relax.RELAXExpressionVisitorBoolean;
import com.ctc.wstx.shaded.msv_core.grammar.relax.RELAXModule;
import com.ctc.wstx.shaded.msv_core.grammar.relax.TagClause;
import com.ctc.wstx.shaded.msv_core.reader.ExpressionState;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReader;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReaderController;
import com.ctc.wstx.shaded.msv_core.reader.RunAwayExpressionChecker;
import com.ctc.wstx.shaded.msv_core.reader.State;
import com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSDVocabulary;
import com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSDatatypeExp;
import com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSDatatypeResolver;
import com.ctc.wstx.shaded.msv_core.reader.relax.RELAXReader;
import com.ctc.wstx.shaded.msv_core.reader.relax.core.checker.DblAttrConstraintChecker;
import com.ctc.wstx.shaded.msv_core.reader.relax.core.checker.ExportedHedgeRuleChecker;
import com.ctc.wstx.shaded.msv_core.reader.relax.core.checker.IdAbuseChecker;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;
import com.ctc.wstx.shaded.msv_core.verifier.jarv.RELAXCoreFactoryImpl;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import javax.xml.parsers.SAXParserFactory;
import org.xml.sax.InputSource;
import org.xml.sax.Locator;

/* JADX INFO: loaded from: classes.dex */
public class RELAXCoreReader extends RELAXReader implements XSDatatypeResolver {
    public static final String ERR_EXPROTED_HEDGERULE_CONSTRAINT = "RELAXReader.ExportedHedgeRuleConstraint";
    public static final String ERR_ID_ABUSE = "RELAXReader.IdAbuse";
    public static final String ERR_ID_ABUSE_1 = "RELAXReader.IdAbuse.1";
    public static final String ERR_INCONSISTENT_TARGET_NAMESPACE = "RELAXReader.InconsistentTargetNamespace";
    public static final String ERR_LABEL_COLLISION = "RELAXReader.LabelCollision";
    public static final String ERR_MISSING_TARGET_NAMESPACE = "RELAXReader.MissingTargetNamespace";
    public static final String ERR_MORE_THAN_ONE_INLINE_TAG = "RELAXReader.MoreThanOneInlineTag";
    public static final String ERR_MULTIPLE_ATTPOOL_DECLARATIONS = "RELAXReader.MultipleAttPoolDeclarations";
    public static final String ERR_MULTIPLE_ATTRIBUTE_CONSTRAINT = "RELAXReader.MultipleAttributeConstraint";
    public static final String ERR_MULTIPLE_TAG_DECLARATIONS = "RELAXReader.MultipleTagDeclarations";
    public static final String ERR_NAMESPACE_NOT_SUPPROTED = "RELAXReader.NamespaceNotSupported";
    public static final String ERR_ROLE_COLLISION = "RELAXReader.RoleCollision";
    public static final String ERR_UNDEFINED_ATTPOOL = "RELAXReader.UndefinedAttPool";
    public static final String ERR_UNDEFINED_ELEMENTRULE = "RELAXReader.UndefinedElementRule";
    public static final String ERR_UNDEFINED_HEDGERULE = "RELAXReader.UndefinedHedgeRule";
    public static final String ERR_UNDEFINED_TAG = "RELAXReader.UndefinedTag";
    public static final String WRN_ILLEGAL_RELAXCORE_VERSION = "RELAXReader.Warning.IllegalRelaxCoreVersion";
    public static final String WRN_NO_EXPROTED_LABEL = "RELAXReader.NoExportedLabel";
    protected static Schema relaxCoreSchema4Schema;
    protected final ReferenceContainer combinedAttPools;
    protected RELAXModule module;
    private final Map<String, XSDatatypeExp> userDefinedTypes;

    public static class StateFactory extends RELAXReader.StateFactory {
        protected XSDVocabulary vocabulary = new XSDVocabulary();

        public State attPool(State state, StartTagInfo startTagInfo) {
            return new AttPoolState();
        }

        public State attribute(State state, StartTagInfo startTagInfo) {
            return new AttributeState();
        }

        public State divInModule(State state, StartTagInfo startTagInfo) {
            return new DivInModuleState();
        }

        public State element(State state, StartTagInfo startTagInfo) {
            return new InlineElementState();
        }

        public State elementRule(State state, StartTagInfo startTagInfo) {
            return startTagInfo.containsAttribute("type") ? new ElementRuleWithTypeState() : new ElementRuleWithHedgeState();
        }

        public State hedgeRule(State state, StartTagInfo startTagInfo) {
            return new HedgeRuleState();
        }

        public State include(State state, StartTagInfo startTagInfo) {
            return new IncludeModuleState();
        }

        public State interface_(State state, StartTagInfo startTagInfo) {
            return new InterfaceState();
        }

        public State mixed(State state, StartTagInfo startTagInfo) {
            return new MixedState();
        }

        public State refRole(State state, StartTagInfo startTagInfo) {
            return new AttPoolRefState();
        }

        public State simpleType(State state, StartTagInfo startTagInfo) {
            return this.vocabulary.createTopLevelReaderState(startTagInfo);
        }

        public State tag(State state, StartTagInfo startTagInfo) {
            return new TagState();
        }

        public State tagInline(State state, StartTagInfo startTagInfo) {
            return new InlineTagState();
        }
    }

    public RELAXCoreReader(GrammarReaderController grammarReaderController, SAXParserFactory sAXParserFactory, ExpressionPool expressionPool) {
        this(grammarReaderController, sAXParserFactory, new StateFactory(), expressionPool, null);
    }

    public RELAXCoreReader(GrammarReaderController grammarReaderController, SAXParserFactory sAXParserFactory, StateFactory stateFactory, ExpressionPool expressionPool, String str) {
        super(grammarReaderController, sAXParserFactory, stateFactory, expressionPool, new RootModuleState(str));
        this.combinedAttPools = new ReferenceContainer() { // from class: com.ctc.wstx.shaded.msv_core.reader.relax.core.RELAXCoreReader.1
            @Override // com.ctc.wstx.shaded.msv_core.grammar.ReferenceContainer
            public ReferenceExp createReference(String str2) {
                return new ReferenceExp(str2);
            }
        };
        this.userDefinedTypes = new HashMap();
    }

    /* JADX WARN: Multi-variable type inference failed */
    private Expression choiceOfExported(ReferenceContainer referenceContainer) {
        Iterator<ReferenceExp> it = referenceContainer.iterator();
        Expression expressionCreateChoice = Expression.nullSet;
        while (it.hasNext()) {
            Exportable exportable = (Exportable) it.next();
            if (exportable.isExported()) {
                expressionCreateChoice = this.pool.createChoice(expressionCreateChoice, (Expression) exportable);
            }
        }
        return expressionCreateChoice;
    }

    private void detectCollision(ReferenceContainer referenceContainer, ReferenceContainer referenceContainer2, String str) {
        for (ReferenceExp referenceExp : referenceContainer) {
            ReferenceExp referenceExp_get = referenceContainer2._get(referenceExp.name);
            if (referenceExp_get != null && referenceExp.exp != null && referenceExp_get.exp != null) {
                reportError(new Locator[]{getDeclaredLocationOf(referenceExp), getDeclaredLocationOf(referenceExp_get)}, str, new Object[]{referenceExp.name});
            }
        }
    }

    private void detectDoubleAttributeConstraints(RELAXModule rELAXModule) {
        DblAttrConstraintChecker dblAttrConstraintChecker = new DblAttrConstraintChecker();
        Iterator<ReferenceExp> it = rELAXModule.tags.iterator();
        while (it.hasNext()) {
            dblAttrConstraintChecker.check((TagClause) it.next(), this);
        }
    }

    public static Schema getRELAXCoreSchema4Schema() {
        if (relaxCoreSchema4Schema == null) {
            try {
                relaxCoreSchema4Schema = new RELAXCoreFactoryImpl().compileSchema(RELAXCoreReader.class.getResourceAsStream("relaxCore.rlx"));
            } catch (Exception e10) {
                e10.printStackTrace();
                throw new Error("unable to load schema-for-schema for RELAX Core");
            }
        }
        return relaxCoreSchema4Schema;
    }

    public static RELAXModule parse(String str, SAXParserFactory sAXParserFactory, GrammarReaderController grammarReaderController, ExpressionPool expressionPool) {
        RELAXCoreReader rELAXCoreReader = new RELAXCoreReader(grammarReaderController, sAXParserFactory, expressionPool);
        rELAXCoreReader.parse(str);
        return rELAXCoreReader.getResult();
    }

    public static RELAXModule parse(InputSource inputSource, SAXParserFactory sAXParserFactory, GrammarReaderController grammarReaderController, ExpressionPool expressionPool) {
        RELAXCoreReader rELAXCoreReader = new RELAXCoreReader(grammarReaderController, sAXParserFactory, expressionPool);
        rELAXCoreReader.parse(inputSource);
        return rELAXCoreReader.getResult();
    }

    public final void addUserDefinedType(XSDatatypeExp xSDatatypeExp) {
        this.userDefinedTypes.put(xSDatatypeExp.name, xSDatatypeExp);
    }

    public boolean canHaveOccurs(ExpressionState expressionState) {
        return super.canHaveOccurs((State) expressionState) || (expressionState instanceof InlineElementState);
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.relax.RELAXReader, com.ctc.wstx.shaded.msv_core.reader.GrammarReader
    public State createExpressionChildState(State state, StartTagInfo startTagInfo) {
        if (!RELAXReader.RELAXCoreNamespace.equals(startTagInfo.namespaceURI)) {
            return null;
        }
        if (startTagInfo.localName.equals("mixed")) {
            return getStateFactory().mixed(state, startTagInfo);
        }
        return startTagInfo.localName.equals("element") ? getStateFactory().element(state, startTagInfo) : super.createExpressionChildState(state, startTagInfo);
    }

    public final RELAXModule getResult() {
        if (this.controller.hadError()) {
            return null;
        }
        return this.module;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.GrammarReader
    public final Grammar getResultAsGrammar() {
        return getResult();
    }

    public final StateFactory getStateFactory() {
        return (StateFactory) this.sfactory;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.GrammarReader
    public boolean isGrammarElement(StartTagInfo startTagInfo) {
        return RELAXReader.RELAXCoreNamespace.equals(startTagInfo.namespaceURI) && !startTagInfo.localName.equals("annotation");
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.relax.RELAXReader, com.ctc.wstx.shaded.msv_core.reader.GrammarReader
    public String localizeMessage(String str, Object[] objArr) {
        return super.localizeMessage(str, objArr);
    }

    public Expression resolveAttPoolRef(String str, String str2) {
        if (str != null) {
            reportError(ERR_NAMESPACE_NOT_SUPPROTED);
            return Expression.nullSet;
        }
        AttPoolClause orCreate = this.module.attPools.getOrCreate(str2);
        this.backwardReference.memorizeLink(orCreate);
        return orCreate;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.relax.RELAXReader
    public Expression resolveElementRef(String str, String str2) {
        if (str != null) {
            reportError(ERR_NAMESPACE_NOT_SUPPROTED);
            return Expression.nullSet;
        }
        ElementRules orCreate = this.module.elementRules.getOrCreate(str2);
        this.backwardReference.memorizeLink(orCreate);
        return orCreate;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.relax.RELAXReader
    public Expression resolveHedgeRef(String str, String str2) {
        if (str != null) {
            reportError(ERR_NAMESPACE_NOT_SUPPROTED);
            return Expression.nullSet;
        }
        HedgeRules orCreate = this.module.hedgeRules.getOrCreate(str2);
        this.backwardReference.memorizeLink(orCreate);
        return orCreate;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSDatatypeResolver
    public XSDatatypeExp resolveXSDatatype(String str) {
        try {
            XSDatatypeExp xSDatatypeExp = this.userDefinedTypes.get(str);
            return xSDatatypeExp != null ? xSDatatypeExp : new XSDatatypeExp(DatatypeFactory.getTypeByName(str), this.pool);
        } catch (DatatypeException unused) {
            XSDatatype backwardCompatibleType = getBackwardCompatibleType(str);
            if (str.equals("none")) {
                backwardCompatibleType = NoneType.theInstance;
            }
            if (str.equals("emptyString")) {
                backwardCompatibleType = EmptyStringType.theInstance;
            }
            if (backwardCompatibleType == null) {
                reportError(GrammarReader.ERR_UNDEFINED_DATATYPE, str);
                backwardCompatibleType = NoneType.theInstance;
            }
            return new XSDatatypeExp(backwardCompatibleType, this.pool);
        }
    }

    public void wrapUp() {
        Expression expression;
        runBackPatchJob();
        Iterator<Map.Entry<String, XSDatatypeExp>> it = this.userDefinedTypes.entrySet().iterator();
        while (it.hasNext()) {
            this.module.datatypes.add(it.next().getValue().getCreatedType());
        }
        ReferenceExp[] all = this.combinedAttPools.getAll();
        for (int i10 = 0; i10 < all.length; i10++) {
            AttPoolClause attPoolClause = this.module.attPools.get(all[i10].name);
            if (attPoolClause != null) {
                if (attPoolClause.exp == null) {
                    attPoolClause.exp = Expression.epsilon;
                }
                attPoolClause.exp = this.pool.createSequence(attPoolClause.exp, all[i10].exp);
            } else {
                TagClause tagClause = this.module.tags.get(all[i10].name);
                if (tagClause == null || (expression = tagClause.exp) == null) {
                    this.module.attPools.getOrCreate(all[i10].name).exp = all[i10].exp;
                } else {
                    tagClause.exp = this.pool.createSequence(expression, all[i10].exp);
                }
            }
        }
        RELAXModule rELAXModule = this.module;
        detectCollision(rELAXModule.tags, rELAXModule.attPools, ERR_ROLE_COLLISION);
        detectUndefinedOnes(this.module.elementRules, ERR_UNDEFINED_ELEMENTRULE);
        detectUndefinedOnes(this.module.hedgeRules, ERR_UNDEFINED_HEDGERULE);
        detectUndefinedOnes(this.module.tags, ERR_UNDEFINED_TAG);
        detectUndefinedOnes(this.module.attPools, ERR_UNDEFINED_ATTPOOL);
        RELAXModule rELAXModule2 = this.module;
        detectCollision(rELAXModule2.elementRules, rELAXModule2.hedgeRules, ERR_LABEL_COLLISION);
        detectDoubleAttributeConstraints(this.module);
        IdAbuseChecker.check(this, this.module);
        Expression expressionCreateChoice = this.pool.createChoice(choiceOfExported(this.module.elementRules), choiceOfExported(this.module.hedgeRules));
        if (expressionCreateChoice == Expression.nullSet) {
            reportWarning(WRN_NO_EXPROTED_LABEL);
        }
        this.module.topLevel = expressionCreateChoice;
        RunAwayExpressionChecker.check(this, expressionCreateChoice);
        for (HedgeRules hedgeRules : this.module.hedgeRules) {
            if (hedgeRules.exported) {
                ExportedHedgeRuleChecker exportedHedgeRuleChecker = new ExportedHedgeRuleChecker(this.module);
                if (!hedgeRules.visit((RELAXExpressionVisitorBoolean) exportedHedgeRuleChecker)) {
                    String strC = "";
                    for (int i11 = 0; i11 < exportedHedgeRuleChecker.errorSnapshot.length - 1; i11++) {
                        strC = a.c(q.d(strC), exportedHedgeRuleChecker.errorSnapshot[i11].name, " > ");
                    }
                    StringBuilder sbD = q.d(strC);
                    ReferenceExp[] referenceExpArr = exportedHedgeRuleChecker.errorSnapshot;
                    sbD.append(referenceExpArr[referenceExpArr.length - 1].name);
                    reportError(ERR_EXPROTED_HEDGERULE_CONSTRAINT, sbD.toString());
                }
            }
        }
    }
}
