package com.ctc.wstx.shaded.msv_core.reader.relax.core;

import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.NameClass;
import com.ctc.wstx.shaded.msv_core.grammar.relax.ElementRule;
import com.ctc.wstx.shaded.msv_core.grammar.relax.ElementRules;
import com.ctc.wstx.shaded.msv_core.grammar.relax.TagClause;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReader;
import com.ctc.wstx.shaded.msv_core.reader.SimpleState;
import com.ctc.wstx.shaded.msv_core.reader.State;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;
import com.huawei.openalliance.ad.ppskit.db.bean.TemplateStyleRecord;

/* JADX INFO: loaded from: classes.dex */
abstract class ElementRuleBaseState extends SimpleState {
    protected TagClause clause;

    @Override // com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public State createChildState(StartTagInfo startTagInfo) {
        if (startTagInfo.localName.equals(TemplateStyleRecord.TAG)) {
            return getReader().getStateFactory().tagInline(this, startTagInfo);
        }
        return null;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public void endSelf() {
        String attribute = this.startTag.getAttribute("role");
        String attribute2 = this.startTag.getAttribute("label");
        if (attribute == null && attribute2 == null) {
            this.reader.reportError(GrammarReader.ERR_MISSING_ATTRIBUTE_2, "elementRule", "role", "label");
            attribute2 = "<undefined>";
        }
        if (attribute2 == null) {
            attribute2 = attribute;
        }
        if (this.clause == null) {
            if (attribute == null) {
                this.reader.reportError(GrammarReader.ERR_MISSING_ATTRIBUTE, "elementRule", "role");
                TagClause tagClause = new TagClause();
                this.clause = tagClause;
                tagClause.nameClass = NameClass.ALL;
                tagClause.exp = Expression.nullSet;
            } else {
                this.clause = getReader().module.tags.getOrCreate(attribute);
            }
        }
        ElementRules orCreate = getReader().module.elementRules.getOrCreate(attribute2);
        getReader().setDeclaredLocationOf(orCreate);
        orCreate.addElementRule(this.reader.pool, new ElementRule(this.reader.pool, this.clause, getContentModel()));
        super.endSelf();
    }

    public abstract Expression getContentModel();

    public RELAXCoreReader getReader() {
        return (RELAXCoreReader) this.reader;
    }

    public void onEndInlineClause(TagClause tagClause) {
        if (this.clause != null) {
            this.reader.reportError(RELAXCoreReader.ERR_MORE_THAN_ONE_INLINE_TAG);
        }
        this.clause = tagClause;
    }
}
