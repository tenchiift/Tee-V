package com.ctc.wstx.shaded.msv_core.grammar;

/* JADX INFO: loaded from: classes.dex */
public interface ExpressionVisitor {
    Object onAnyString();

    Object onAttribute(AttributeExp attributeExp);

    Object onChoice(ChoiceExp choiceExp);

    Object onConcur(ConcurExp concurExp);

    Object onData(DataExp dataExp);

    Object onElement(ElementExp elementExp);

    Object onEpsilon();

    Object onInterleave(InterleaveExp interleaveExp);

    Object onList(ListExp listExp);

    Object onMixed(MixedExp mixedExp);

    Object onNullSet();

    Object onOneOrMore(OneOrMoreExp oneOrMoreExp);

    Object onOther(OtherExp otherExp);

    Object onRef(ReferenceExp referenceExp);

    Object onSequence(SequenceExp sequenceExp);

    Object onValue(ValueExp valueExp);
}
