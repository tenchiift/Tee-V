package com.ctc.wstx.dtd;

import com.ctc.wstx.util.PrefixedName;
import com.ctc.wstx.util.StringUtil;
import java.util.TreeSet;

/* JADX INFO: loaded from: classes.dex */
public final class DFAValidator extends StructValidator {
    DFAState mState;

    public DFAValidator(DFAState dFAState) {
        this.mState = dFAState;
    }

    @Override // com.ctc.wstx.dtd.StructValidator
    public String fullyValid() {
        if (this.mState.isAcceptingState()) {
            return null;
        }
        return "Expected <" + StringUtil.concatEntries(this.mState.getNextNames(), ">, <", "> or <") + ">";
    }

    @Override // com.ctc.wstx.dtd.StructValidator
    public StructValidator newInstance() {
        return new DFAValidator(this.mState);
    }

    @Override // com.ctc.wstx.dtd.StructValidator
    public String tryToValidate(PrefixedName prefixedName) {
        DFAState dFAStateFindNext = this.mState.findNext(prefixedName);
        if (dFAStateFindNext != null) {
            this.mState = dFAStateFindNext;
            return null;
        }
        TreeSet<PrefixedName> nextNames = this.mState.getNextNames();
        if (nextNames.size() == 0) {
            return "Expected $END";
        }
        if (this.mState.isAcceptingState()) {
            return "Expected <" + StringUtil.concatEntries(nextNames, ">, <", null) + "> or $END";
        }
        return "Expected <" + StringUtil.concatEntries(nextNames, ">, <", "> or <") + ">";
    }
}
