package com.ctc.wstx.shaded.msv_core.relaxns.reader.relax;

import com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.IslandSchema;
import com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.IslandSchemaReader;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.ExpressionPool;
import com.ctc.wstx.shaded.msv_core.grammar.relax.RELAXModule;
import com.ctc.wstx.shaded.msv_core.reader.ExpressionState;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReaderController;
import com.ctc.wstx.shaded.msv_core.reader.State;
import com.ctc.wstx.shaded.msv_core.reader.relax.RELAXReader;
import com.ctc.wstx.shaded.msv_core.reader.relax.core.RELAXCoreReader;
import com.ctc.wstx.shaded.msv_core.relaxns.grammar.ExternalAttributeExp;
import com.ctc.wstx.shaded.msv_core.relaxns.grammar.ExternalElementExp;
import com.ctc.wstx.shaded.msv_core.relaxns.grammar.relax.RELAXIslandSchema;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;
import com.ctc.wstx.shaded.msv_core.util.StringPair;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;
import javax.xml.parsers.ParserConfigurationException;
import javax.xml.parsers.SAXParserFactory;
import org.xml.sax.SAXException;
import org.xml.sax.helpers.LocatorImpl;

/* JADX INFO: loaded from: classes.dex */
public class RELAXCoreIslandSchemaReader extends RELAXCoreReader implements IslandSchemaReader {
    private final Map<StringPair, Expression> externalElementExps;
    protected final Set<Expression> pendingAnyOtherElements;

    public static class StateFactory extends RELAXCoreReader.StateFactory {
        private StateFactory() {
        }

        @Override // com.ctc.wstx.shaded.msv_core.reader.relax.core.RELAXCoreReader.StateFactory
        public State interface_(State state, StartTagInfo startTagInfo) {
            return new InterfaceStateEx();
        }
    }

    public RELAXCoreIslandSchemaReader(GrammarReaderController grammarReaderController, SAXParserFactory sAXParserFactory, ExpressionPool expressionPool, String str) throws ParserConfigurationException, SAXException {
        super(grammarReaderController, sAXParserFactory, new StateFactory(), expressionPool, str);
        this.externalElementExps = new HashMap();
        this.pendingAnyOtherElements = new HashSet();
    }

    private ExternalElementExp getExtElementExp(String str, String str2) {
        StringPair stringPair = new StringPair(str, str2);
        ExternalElementExp externalElementExp = (ExternalElementExp) this.externalElementExps.get(stringPair);
        if (externalElementExp != null) {
            return externalElementExp;
        }
        ExternalElementExp externalElementExp2 = new ExternalElementExp(this.pool, str, str2, new LocatorImpl(getLocator()));
        this.externalElementExps.put(stringPair, externalElementExp2);
        return externalElementExp2;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.relax.core.RELAXCoreReader
    public boolean canHaveOccurs(ExpressionState expressionState) {
        return super.canHaveOccurs(expressionState) || (expressionState instanceof AnyOtherElementState);
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.relax.core.RELAXCoreReader, com.ctc.wstx.shaded.msv_core.reader.relax.RELAXReader, com.ctc.wstx.shaded.msv_core.reader.GrammarReader
    public State createExpressionChildState(State state, StartTagInfo startTagInfo) {
        if (RELAXReader.RELAXCoreNamespace.equals(startTagInfo.namespaceURI)) {
            return startTagInfo.localName.equals("anyOtherElement") ? new AnyOtherElementState() : super.createExpressionChildState(state, startTagInfo);
        }
        return null;
    }

    public RELAXModule getModule() {
        return this.module;
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.IslandSchemaReader
    public final IslandSchema getSchema() {
        RELAXModule result = getResult();
        if (result == null) {
            return null;
        }
        return new RELAXIslandSchema(result, this.pendingAnyOtherElements);
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.relax.core.RELAXCoreReader
    public Expression resolveAttPoolRef(String str, String str2) {
        return str != null ? new ExternalAttributeExp(this.pool, str, str2, new LocatorImpl(getLocator())) : super.resolveAttPoolRef(str, str2);
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.relax.core.RELAXCoreReader, com.ctc.wstx.shaded.msv_core.reader.relax.RELAXReader
    public Expression resolveElementRef(String str, String str2) {
        return str != null ? getExtElementExp(str, str2) : super.resolveElementRef(str, str2);
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.relax.core.RELAXCoreReader, com.ctc.wstx.shaded.msv_core.reader.relax.RELAXReader
    public Expression resolveHedgeRef(String str, String str2) {
        return str != null ? getExtElementExp(str, str2) : super.resolveHedgeRef(str, str2);
    }
}
