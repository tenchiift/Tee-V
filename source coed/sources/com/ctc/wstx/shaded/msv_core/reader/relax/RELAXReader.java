package com.ctc.wstx.shaded.msv_core.reader.relax;

import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.ExpressionPool;
import com.ctc.wstx.shaded.msv_core.reader.ChoiceState;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReader;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReaderController;
import com.ctc.wstx.shaded.msv_core.reader.SequenceState;
import com.ctc.wstx.shaded.msv_core.reader.State;
import com.ctc.wstx.shaded.msv_core.reader.TerminalState;
import com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.FacetState;
import com.ctc.wstx.shaded.msv_core.reader.relax.core.InlineElementState;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.constant.fv;
import java.text.MessageFormat;
import java.util.ResourceBundle;
import javax.xml.parsers.SAXParserFactory;

/* JADX INFO: loaded from: classes.dex */
public abstract class RELAXReader extends GrammarReader {
    public static final String ERR_ILLEGAL_OCCURS = "RELAXReader.IllegalOccurs";
    public static final String ERR_MISPLACED_OCCURS = "RELAXReader.MisplacedOccurs";
    public static final String RELAXCoreNamespace = "http://www.xml.gr.jp/xmlns/relaxCore";
    public final StateFactory sfactory;

    public static class StateFactory {
        public State choice(State state, StartTagInfo startTagInfo) {
            return new ChoiceState();
        }

        public State empty(State state, StartTagInfo startTagInfo) {
            return new TerminalState(Expression.epsilon);
        }

        public FacetState facets(State state, StartTagInfo startTagInfo) {
            return new FacetState();
        }

        public State hedgeRef(State state, StartTagInfo startTagInfo) {
            return new HedgeRefState();
        }

        public State none(State state, StartTagInfo startTagInfo) {
            return new TerminalState(Expression.nullSet);
        }

        public State refLabel(State state, StartTagInfo startTagInfo) {
            return new ElementRefState();
        }

        public State sequence(State state, StartTagInfo startTagInfo) {
            return new SequenceState();
        }
    }

    public RELAXReader(GrammarReaderController grammarReaderController, SAXParserFactory sAXParserFactory, StateFactory stateFactory, ExpressionPool expressionPool, State state) {
        super(grammarReaderController, sAXParserFactory, expressionPool, state);
        this.sfactory = stateFactory;
    }

    public boolean canHaveOccurs(State state) {
        return (state instanceof SequenceState) || (state instanceof ElementRefState) || (state instanceof HedgeRefState) || (state instanceof ChoiceState) || (state instanceof InlineElementState);
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.GrammarReader
    public State createExpressionChildState(State state, StartTagInfo startTagInfo) {
        if (startTagInfo.localName.equals("ref")) {
            return this.sfactory.refLabel(state, startTagInfo);
        }
        if (startTagInfo.localName.equals("hedgeRef")) {
            return this.sfactory.hedgeRef(state, startTagInfo);
        }
        if (startTagInfo.localName.equals("choice")) {
            return this.sfactory.choice(state, startTagInfo);
        }
        if (startTagInfo.localName.equals("none")) {
            return this.sfactory.none(state, startTagInfo);
        }
        if (startTagInfo.localName.equals("empty")) {
            return this.sfactory.empty(state, startTagInfo);
        }
        if (startTagInfo.localName.equals(fv.f15033b)) {
            return this.sfactory.sequence(state, startTagInfo);
        }
        return null;
    }

    public FacetState createFacetState(State state, StartTagInfo startTagInfo) {
        if (RELAXCoreNamespace.equals(startTagInfo.namespaceURI) && FacetState.facetNames.contains(startTagInfo.localName)) {
            return this.sfactory.facets(state, startTagInfo);
        }
        return null;
    }

    public ExpressionPool getPool() {
        return this.pool;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.GrammarReader
    public Expression interceptExpression(State state, Expression expression) {
        String attribute = state.getStartTag().getAttribute("occurs");
        if (canHaveOccurs(state)) {
            if (attribute != null) {
                if (attribute.equals(aw.f3do)) {
                    return this.pool.createOptional(expression);
                }
                if (attribute.equals("+")) {
                    return this.pool.createOneOrMore(expression);
                }
                if (attribute.equals("*")) {
                    return this.pool.createZeroOrMore(expression);
                }
                reportError(ERR_ILLEGAL_OCCURS, attribute);
                return expression;
            }
        } else if (attribute != null) {
            reportError(ERR_MISPLACED_OCCURS, state.getStartTag().localName);
        }
        return expression;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.GrammarReader
    public String localizeMessage(String str, Object[] objArr) {
        String string;
        try {
            string = ResourceBundle.getBundle("com.ctc.wstx.shaded.msv_core.reader.relax.Messages").getString(str);
        } catch (Exception unused) {
            string = ResourceBundle.getBundle("com.ctc.wstx.shaded.msv_core.reader.Messages").getString(str);
        }
        return MessageFormat.format(string, objArr);
    }

    public abstract Expression resolveElementRef(String str, String str2);

    public abstract Expression resolveHedgeRef(String str, String str2);
}
