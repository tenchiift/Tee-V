package com.ctc.wstx.shaded.msv_core.reader.trex.ng;

import com.ctc.wstx.shaded.msv_core.grammar.AnyNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.AttributeExp;
import com.ctc.wstx.shaded.msv_core.grammar.ChoiceExp;
import com.ctc.wstx.shaded.msv_core.grammar.ChoiceNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.DataExp;
import com.ctc.wstx.shaded.msv_core.grammar.DifferenceNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.ElementExp;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.InterleaveExp;
import com.ctc.wstx.shaded.msv_core.grammar.ListExp;
import com.ctc.wstx.shaded.msv_core.grammar.NameClass;
import com.ctc.wstx.shaded.msv_core.grammar.NameClassAndExpression;
import com.ctc.wstx.shaded.msv_core.grammar.NameClassVisitor;
import com.ctc.wstx.shaded.msv_core.grammar.NamespaceNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.NotNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.OneOrMoreExp;
import com.ctc.wstx.shaded.msv_core.grammar.SequenceExp;
import com.ctc.wstx.shaded.msv_core.grammar.SimpleNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.ValueExp;
import com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker;
import com.ctc.wstx.shaded.msv_core.grammar.util.NameClassCollisionChecker;
import java.util.HashSet;
import java.util.Set;
import org.xml.sax.Locator;

/* JADX INFO: loaded from: classes.dex */
public class RestrictionChecker {
    private static final String ERR_ANYNAME_IN_ANYNAME = "RELAXNGReader.AnyNameInAnyName";
    private static final String ERR_ANYNAME_IN_NSNAME = "RELAXNGReader.AnyNameInNsName";
    private static final String ERR_ATTRIBUTE_IN_ATTRIBUTE = "RELAXNGReader.AttributeInAttribute";
    private static final String ERR_ATTRIBUTE_IN_EXCEPT = "RELAXNGReader.AttributeInExcept";
    private static final String ERR_ATTRIBUTE_IN_LIST = "RELAXNGReader.AttributeInList";
    private static final String ERR_ATTRIBUTE_IN_START = "RELAXNGReader.AttributeInStart";
    private static final String ERR_DATA_IN_INTERLEAVE_IN_LIST = "RELAXNGReader.DataInInterleaveInList";
    private static final String ERR_DATA_IN_START = "RELAXNGReader.DataInStart";
    private static final String ERR_DUPLICATE_ATTRIBUTES = "RELAXNGReader.DuplicateAttributes";
    private static final String ERR_DUPLICATE_ELEMENTS = "RELAXNGReader.DuplicateElements";
    private static final String ERR_ELEMENT_IN_ATTRIBUTE = "RELAXNGReader.ElementInAttribute";
    private static final String ERR_ELEMENT_IN_EXCEPT = "RELAXNGReader.ElementInExcept";
    private static final String ERR_ELEMENT_IN_LIST = "RELAXNGReader.ElementInList";
    private static final String ERR_EMPTY_IN_EXCEPT = "RELAXNGReader.EmptyInExcept";
    private static final String ERR_EMPTY_IN_START = "RELAXNGReader.EmptyInStart";
    private static final String ERR_INTERLEAVE_IN_EXCEPT = "RELAXNGReader.InterleaveInExcept";
    private static final String ERR_INTERLEAVE_IN_START = "RELAXNGReader.InterleaveInStart";
    private static final String ERR_LIST_IN_EXCEPT = "RELAXNGReader.ListInExcept";
    private static final String ERR_LIST_IN_LIST = "RELAXNGReader.ListInList";
    private static final String ERR_LIST_IN_START = "RELAXNGReader.ListInStart";
    private static final String ERR_NSNAME_IN_NSNAME = "RELAXNGReader.NsNameInNsName";
    private static final String ERR_ONEORMORE_IN_EXCEPT = "RELAXNGReader.OneOrMoreInExcept";
    private static final String ERR_ONEORMORE_IN_START = "RELAXNGReader.OneOrMoreInStart";
    private static final String ERR_REPEATED_GROUPED_ATTRIBUTE = "RELAXNGReader.RepeatedGroupedAttribute";
    private static final String ERR_SEQUENCE_IN_EXCEPT = "RELAXNGReader.SequenceInExcept";
    private static final String ERR_SEQUENCE_IN_START = "RELAXNGReader.SequenceInStart";
    private static final String ERR_TEXT_IN_EXCEPT = "RELAXNGReader.TextInExcept";
    private static final String ERR_TEXT_IN_LIST = "RELAXNGReader.TextInList";
    private static final String ERR_TEXT_IN_START = "RELAXNGReader.TextInStart";
    private static final String ERR_VALUE_IN_INTERLEAVE_IN_LIST = "RELAXNGReader.ValueInInterleaveInList";
    private DuplicateAttributesChecker attDupChecker;
    private DuplicateElementsChecker elemDupChecker;
    private Expression errorContext;
    private final RELAXNGReader reader;
    private final Set<Expression> visitedExps = new HashSet();
    private final ExpressionWalker inExcept = new DefaultChecker() { // from class: com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.1
        @Override // com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.DefaultChecker, com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onAnyString() {
            RestrictionChecker.this.reportError(null, RestrictionChecker.ERR_TEXT_IN_EXCEPT);
        }

        @Override // com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.DefaultChecker, com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onAttribute(AttributeExp attributeExp) {
            RestrictionChecker.this.reportError(attributeExp, RestrictionChecker.ERR_ATTRIBUTE_IN_EXCEPT);
        }

        @Override // com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.DefaultChecker, com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onElement(ElementExp elementExp) {
            RestrictionChecker.this.reportError(elementExp, RestrictionChecker.ERR_ELEMENT_IN_EXCEPT);
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onEpsilon() {
            RestrictionChecker.this.reportError(null, RestrictionChecker.ERR_EMPTY_IN_EXCEPT);
        }

        @Override // com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.DefaultChecker, com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onInterleave(InterleaveExp interleaveExp) {
            RestrictionChecker.this.reportError(interleaveExp, RestrictionChecker.ERR_INTERLEAVE_IN_EXCEPT);
        }

        @Override // com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.DefaultChecker, com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onList(ListExp listExp) {
            RestrictionChecker.this.reportError(listExp, RestrictionChecker.ERR_LIST_IN_EXCEPT);
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onOneOrMore(OneOrMoreExp oneOrMoreExp) {
            RestrictionChecker.this.reportError(oneOrMoreExp, RestrictionChecker.ERR_ONEORMORE_IN_EXCEPT);
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onSequence(SequenceExp sequenceExp) {
            RestrictionChecker.this.reportError(sequenceExp, RestrictionChecker.ERR_SEQUENCE_IN_EXCEPT);
        }
    };
    private final ExpressionWalker inGroupInOneOrMoreInElement = new DefaultChecker() { // from class: com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.2
        @Override // com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.DefaultChecker, com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onAttribute(AttributeExp attributeExp) {
            RestrictionChecker.this.reportError(attributeExp, RestrictionChecker.ERR_REPEATED_GROUPED_ATTRIBUTE);
        }
    };
    private final ExpressionWalker inOneOrMoreInElement = new DefaultChecker() { // from class: com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.3
        @Override // com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.DefaultChecker
        public void checkAttributeInfiniteName(AttributeExp attributeExp) {
        }

        @Override // com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.DefaultChecker, com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onInterleave(InterleaveExp interleaveExp) {
            interleaveExp.visit(RestrictionChecker.this.inGroupInOneOrMoreInElement);
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onSequence(SequenceExp sequenceExp) {
            sequenceExp.visit(RestrictionChecker.this.inGroupInOneOrMoreInElement);
        }
    };
    private final ExpressionWalker inElement = new DefaultChecker() { // from class: com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.4
        @Override // com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onOneOrMore(OneOrMoreExp oneOrMoreExp) {
            oneOrMoreExp.exp.visit(RestrictionChecker.this.inOneOrMoreInElement);
        }
    };
    private final ExpressionWalker inAttribute = new DefaultChecker() { // from class: com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.5
        @Override // com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.DefaultChecker, com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onAttribute(AttributeExp attributeExp) {
            RestrictionChecker.this.reportError(attributeExp, RestrictionChecker.ERR_ATTRIBUTE_IN_ATTRIBUTE);
        }

        @Override // com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.DefaultChecker, com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onElement(ElementExp elementExp) {
            RestrictionChecker.this.reportError(elementExp, RestrictionChecker.ERR_ELEMENT_IN_ATTRIBUTE);
        }
    };
    private final ExpressionWalker inInterleaveInList = new ListChecker() { // from class: com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.6
        @Override // com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.DefaultChecker, com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onData(DataExp dataExp) {
            RestrictionChecker.this.reportError(dataExp, RestrictionChecker.ERR_DATA_IN_INTERLEAVE_IN_LIST);
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onValue(ValueExp valueExp) {
            RestrictionChecker.this.reportError(valueExp, RestrictionChecker.ERR_VALUE_IN_INTERLEAVE_IN_LIST);
        }
    };
    private final ExpressionWalker inList = new ListChecker() { // from class: com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.7
        @Override // com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.DefaultChecker, com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onInterleave(InterleaveExp interleaveExp) {
            RestrictionChecker.this.inInterleaveInList.onInterleave(interleaveExp);
        }
    };
    private final ExpressionWalker inStart = new DefaultChecker() { // from class: com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.8
        @Override // com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.DefaultChecker, com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onAnyString() {
            RestrictionChecker.this.reportError(null, RestrictionChecker.ERR_TEXT_IN_START);
        }

        @Override // com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.DefaultChecker, com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onAttribute(AttributeExp attributeExp) {
            RestrictionChecker.this.reportError(attributeExp, RestrictionChecker.ERR_ATTRIBUTE_IN_START);
        }

        @Override // com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.DefaultChecker, com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onData(DataExp dataExp) {
            RestrictionChecker.this.reportError(dataExp, RestrictionChecker.ERR_DATA_IN_START);
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onEpsilon() {
            RestrictionChecker.this.reportError(null, RestrictionChecker.ERR_EMPTY_IN_START);
        }

        @Override // com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.DefaultChecker, com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onInterleave(InterleaveExp interleaveExp) {
            RestrictionChecker.this.reportError(interleaveExp, RestrictionChecker.ERR_INTERLEAVE_IN_START);
        }

        @Override // com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.DefaultChecker, com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onList(ListExp listExp) {
            RestrictionChecker.this.reportError(listExp, RestrictionChecker.ERR_LIST_IN_START);
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onOneOrMore(OneOrMoreExp oneOrMoreExp) {
            RestrictionChecker.this.reportError(oneOrMoreExp, RestrictionChecker.ERR_ONEORMORE_IN_START);
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onSequence(SequenceExp sequenceExp) {
            RestrictionChecker.this.reportError(sequenceExp, RestrictionChecker.ERR_SEQUENCE_IN_START);
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onValue(ValueExp valueExp) {
            RestrictionChecker.this.reportError(valueExp, RestrictionChecker.ERR_DATA_IN_START);
        }
    };
    private final NameClassWalker inNameClass = new NameClassWalker();
    private final NameClassVisitor inAnyNameClass = new NameClassWalker() { // from class: com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.9
        @Override // com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.NameClassWalker, com.ctc.wstx.shaded.msv_core.grammar.NameClassVisitor
        public Object onAnyName(AnyNameClass anyNameClass) {
            RestrictionChecker.this.reportError(null, RestrictionChecker.ERR_ANYNAME_IN_ANYNAME);
            return null;
        }
    };
    private final NameClassVisitor inNsNameClass = new NameClassWalker() { // from class: com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.10
        @Override // com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.NameClassWalker, com.ctc.wstx.shaded.msv_core.grammar.NameClassVisitor
        public Object onAnyName(AnyNameClass anyNameClass) {
            RestrictionChecker.this.reportError(null, RestrictionChecker.ERR_ANYNAME_IN_NSNAME);
            return null;
        }

        @Override // com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.NameClassWalker, com.ctc.wstx.shaded.msv_core.grammar.NameClassVisitor
        public Object onNsName(NamespaceNameClass namespaceNameClass) {
            RestrictionChecker.this.reportError(null, RestrictionChecker.ERR_NSNAME_IN_NSNAME);
            return null;
        }
    };

    public class DefaultChecker extends ExpressionWalker {
        private DefaultChecker() {
        }

        public void checkAttributeInfiniteName(final AttributeExp attributeExp) {
            attributeExp.nameClass.visit(new NameClassVisitor() { // from class: com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.DefaultChecker.1
                private Object error() {
                    RestrictionChecker.this.reportError(attributeExp, RELAXNGReader.ERR_NAKED_INFINITE_ATTRIBUTE_NAMECLASS);
                    return null;
                }

                @Override // com.ctc.wstx.shaded.msv_core.grammar.NameClassVisitor
                public Object onAnyName(AnyNameClass anyNameClass) {
                    return error();
                }

                @Override // com.ctc.wstx.shaded.msv_core.grammar.NameClassVisitor
                public Object onChoice(ChoiceNameClass choiceNameClass) {
                    choiceNameClass.nc1.visit(this);
                    choiceNameClass.nc2.visit(this);
                    return null;
                }

                @Override // com.ctc.wstx.shaded.msv_core.grammar.NameClassVisitor
                public Object onDifference(DifferenceNameClass differenceNameClass) {
                    differenceNameClass.nc1.visit(this);
                    differenceNameClass.nc2.visit(this);
                    return null;
                }

                @Override // com.ctc.wstx.shaded.msv_core.grammar.NameClassVisitor
                public Object onNot(NotNameClass notNameClass) {
                    throw new Error();
                }

                @Override // com.ctc.wstx.shaded.msv_core.grammar.NameClassVisitor
                public Object onNsName(NamespaceNameClass namespaceNameClass) {
                    return error();
                }

                @Override // com.ctc.wstx.shaded.msv_core.grammar.NameClassVisitor
                public Object onSimple(SimpleNameClass simpleNameClass) {
                    return null;
                }
            });
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onAnyString() {
            super.onAnyString();
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onAttribute(AttributeExp attributeExp) {
            if (RestrictionChecker.this.visitedExps.add(attributeExp)) {
                RestrictionChecker.this.attDupChecker.add(attributeExp);
                checkAttributeInfiniteName(attributeExp);
                Expression expression = RestrictionChecker.this.errorContext;
                RestrictionChecker.this.errorContext = attributeExp;
                attributeExp.exp.getExpandedExp(RestrictionChecker.this.reader.pool).visit(RestrictionChecker.this.inAttribute);
                RestrictionChecker.this.errorContext = expression;
            }
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onChoice(ChoiceExp choiceExp) {
            if (RestrictionChecker.this.attDupChecker == null) {
                super.onChoice(choiceExp);
                return;
            }
            int iStart = RestrictionChecker.this.attDupChecker.start();
            choiceExp.exp1.visit(this);
            RestrictionChecker.this.attDupChecker.endLeftBranch(iStart);
            choiceExp.exp2.visit(this);
            RestrictionChecker.this.attDupChecker.endRightBranch();
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onData(DataExp dataExp) {
            dataExp.except.visit(RestrictionChecker.this.inExcept);
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onElement(ElementExp elementExp) {
            if (RestrictionChecker.this.visitedExps.add(elementExp)) {
                if (RestrictionChecker.this.elemDupChecker != null) {
                    RestrictionChecker.this.elemDupChecker.add(elementExp);
                }
                Expression expression = RestrictionChecker.this.errorContext;
                DuplicateAttributesChecker duplicateAttributesChecker = RestrictionChecker.this.attDupChecker;
                DuplicateElementsChecker duplicateElementsChecker = RestrictionChecker.this.elemDupChecker;
                RestrictionChecker.this.errorContext = elementExp;
                RestrictionChecker restrictionChecker = RestrictionChecker.this;
                restrictionChecker.attDupChecker = new DuplicateAttributesChecker();
                RestrictionChecker restrictionChecker2 = RestrictionChecker.this;
                restrictionChecker2.elemDupChecker = new DuplicateElementsChecker();
                elementExp.contentModel.getExpandedExp(RestrictionChecker.this.reader.pool).visit(RestrictionChecker.this.inElement);
                RestrictionChecker.this.errorContext = expression;
                RestrictionChecker.this.attDupChecker = duplicateAttributesChecker;
                RestrictionChecker.this.elemDupChecker = duplicateElementsChecker;
            }
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onInterleave(InterleaveExp interleaveExp) {
            if (RestrictionChecker.this.elemDupChecker == null) {
                super.onInterleave(interleaveExp);
                return;
            }
            int iStart = RestrictionChecker.this.elemDupChecker.start();
            interleaveExp.exp1.visit(this);
            RestrictionChecker.this.elemDupChecker.endLeftBranch(iStart);
            interleaveExp.exp2.visit(this);
            RestrictionChecker.this.elemDupChecker.endRightBranch();
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onList(ListExp listExp) {
            listExp.exp.visit(RestrictionChecker.this.inList);
        }
    }

    public class DuplicateAttributesChecker extends DuplicateNameChecker {
        private DuplicateAttributesChecker() {
            super();
        }

        @Override // com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.DuplicateNameChecker
        public void check(NameClassAndExpression nameClassAndExpression) {
            int[] iArr;
            int i10 = 0;
            for (int i11 = 0; i11 < this.areaLen; i11 += 2) {
                while (true) {
                    iArr = this.areas;
                    if (i10 < iArr[i11]) {
                        check(nameClassAndExpression, this.exps[i10]);
                        i10++;
                    }
                }
                i10 = iArr[i11 + 1];
            }
            while (i10 < this.expsLen) {
                check(nameClassAndExpression, this.exps[i10]);
                i10++;
            }
        }

        @Override // com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.DuplicateNameChecker
        public String getErrorMessage() {
            return RestrictionChecker.ERR_DUPLICATE_ATTRIBUTES;
        }
    }

    public class DuplicateElementsChecker extends DuplicateNameChecker {
        private DuplicateElementsChecker() {
            super();
        }

        @Override // com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.DuplicateNameChecker
        public void check(NameClassAndExpression nameClassAndExpression) {
            for (int i10 = 0; i10 < this.areaLen; i10 += 2) {
                for (int i11 = this.areas[i10]; i11 < this.areas[i10 + 1]; i11++) {
                    check(nameClassAndExpression, this.exps[i11]);
                }
            }
        }

        @Override // com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.DuplicateNameChecker
        public String getErrorMessage() {
            return RestrictionChecker.ERR_DUPLICATE_ELEMENTS;
        }
    }

    public abstract class DuplicateNameChecker {
        protected NameClassAndExpression[] exps = new NameClassAndExpression[16];
        protected int expsLen = 0;
        protected int[] areas = new int[8];
        protected int areaLen = 0;
        private final NameClassCollisionChecker checker = new NameClassCollisionChecker();

        public DuplicateNameChecker() {
        }

        public void add(NameClassAndExpression nameClassAndExpression) {
            check(nameClassAndExpression);
            NameClassAndExpression[] nameClassAndExpressionArr = this.exps;
            int length = nameClassAndExpressionArr.length;
            int i10 = this.expsLen;
            if (length == i10) {
                NameClassAndExpression[] nameClassAndExpressionArr2 = new NameClassAndExpression[i10 * 2];
                System.arraycopy(nameClassAndExpressionArr, 0, nameClassAndExpressionArr2, 0, i10);
                this.exps = nameClassAndExpressionArr2;
            }
            NameClassAndExpression[] nameClassAndExpressionArr3 = this.exps;
            int i11 = this.expsLen;
            this.expsLen = i11 + 1;
            nameClassAndExpressionArr3[i11] = nameClassAndExpression;
        }

        public abstract void check(NameClassAndExpression nameClassAndExpression);

        public void check(NameClassAndExpression nameClassAndExpression, NameClassAndExpression nameClassAndExpression2) {
            if (this.checker.check(nameClassAndExpression.getNameClass(), nameClassAndExpression2.getNameClass())) {
                RestrictionChecker.this.reader.reportError(new Locator[]{RestrictionChecker.this.reader.getDeclaredLocationOf(RestrictionChecker.this.errorContext), RestrictionChecker.this.reader.getDeclaredLocationOf(nameClassAndExpression), RestrictionChecker.this.reader.getDeclaredLocationOf(nameClassAndExpression2)}, getErrorMessage(), new Object[]{NameClass.intersection(nameClassAndExpression.getNameClass(), nameClassAndExpression2.getNameClass()).toString()});
            }
        }

        public void endLeftBranch(int i10) {
            int[] iArr = this.areas;
            int length = iArr.length;
            int i11 = this.areaLen;
            if (length == i11) {
                int[] iArr2 = new int[i11 * 2];
                System.arraycopy(iArr, 0, iArr2, 0, i11);
                this.areas = iArr2;
            }
            int[] iArr3 = this.areas;
            int i12 = this.areaLen;
            int i13 = i12 + 1;
            this.areaLen = i13;
            iArr3[i12] = i10;
            this.areaLen = i12 + 2;
            iArr3[i13] = this.expsLen;
        }

        public void endRightBranch() {
            this.areaLen -= 2;
        }

        public abstract String getErrorMessage();

        public int start() {
            return this.expsLen;
        }
    }

    public class ListChecker extends DefaultChecker {
        private ListChecker() {
            super();
        }

        @Override // com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.DefaultChecker, com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onAnyString() {
            RestrictionChecker.this.reportError(null, RestrictionChecker.ERR_TEXT_IN_LIST);
        }

        @Override // com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.DefaultChecker, com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onAttribute(AttributeExp attributeExp) {
            RestrictionChecker.this.reportError(attributeExp, RestrictionChecker.ERR_ATTRIBUTE_IN_LIST);
        }

        @Override // com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.DefaultChecker, com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onElement(ElementExp elementExp) {
            RestrictionChecker.this.reportError(elementExp, RestrictionChecker.ERR_ELEMENT_IN_LIST);
        }

        @Override // com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.DefaultChecker, com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onList(ListExp listExp) {
            RestrictionChecker.this.reportError(listExp, RestrictionChecker.ERR_LIST_IN_LIST);
        }
    }

    public class NameClassWalker implements NameClassVisitor {
        public NameClassWalker() {
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.NameClassVisitor
        public Object onAnyName(AnyNameClass anyNameClass) {
            return null;
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.NameClassVisitor
        public Object onChoice(ChoiceNameClass choiceNameClass) {
            choiceNameClass.nc1.visit(this);
            choiceNameClass.nc2.visit(this);
            return null;
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.NameClassVisitor
        public Object onDifference(DifferenceNameClass differenceNameClass) {
            differenceNameClass.nc1.visit(this);
            NameClass nameClass = differenceNameClass.nc1;
            if (nameClass instanceof AnyNameClass) {
                differenceNameClass.nc2.visit(RestrictionChecker.this.inAnyNameClass);
                return null;
            }
            if (!(nameClass instanceof NamespaceNameClass)) {
                throw new Error();
            }
            differenceNameClass.nc2.visit(RestrictionChecker.this.inNsNameClass);
            return null;
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.NameClassVisitor
        public Object onNot(NotNameClass notNameClass) {
            throw new Error();
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.NameClassVisitor
        public Object onNsName(NamespaceNameClass namespaceNameClass) {
            return null;
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.NameClassVisitor
        public Object onSimple(SimpleNameClass simpleNameClass) {
            return null;
        }
    }

    public RestrictionChecker(RELAXNGReader rELAXNGReader) {
        this.reader = rELAXNGReader;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void reportError(Expression expression, String str) {
        reportError(expression, str, null);
    }

    private void reportError(Expression expression, String str, Object[] objArr) {
        RELAXNGReader rELAXNGReader = this.reader;
        rELAXNGReader.reportError(new Locator[]{rELAXNGReader.getDeclaredLocationOf(expression), this.reader.getDeclaredLocationOf(this.errorContext)}, str, objArr);
    }

    public void check() {
        this.reader.getGrammar().visit(this.inStart);
    }

    public void checkNameClass(NameClass nameClass) {
        nameClass.visit(this.inNameClass);
    }
}
