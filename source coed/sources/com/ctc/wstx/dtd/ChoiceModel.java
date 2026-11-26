package com.ctc.wstx.dtd;

import java.util.BitSet;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class ChoiceModel extends ModelNode {
    BitSet mFirstPos;
    BitSet mLastPos;
    boolean mNullable;
    final ModelNode[] mSubModels;

    public ChoiceModel(ModelNode[] modelNodeArr) {
        boolean z10 = false;
        this.mNullable = false;
        this.mSubModels = modelNodeArr;
        for (ModelNode modelNode : modelNodeArr) {
            if (modelNode.isNullable()) {
                z10 = true;
                break;
            }
        }
        this.mNullable = z10;
    }

    @Override // com.ctc.wstx.dtd.ModelNode
    public void addFirstPos(BitSet bitSet) {
        if (this.mFirstPos == null) {
            this.mFirstPos = new BitSet();
            int length = this.mSubModels.length;
            for (int i10 = 0; i10 < length; i10++) {
                this.mSubModels[i10].addFirstPos(this.mFirstPos);
            }
        }
        bitSet.or(this.mFirstPos);
    }

    @Override // com.ctc.wstx.dtd.ModelNode
    public void addLastPos(BitSet bitSet) {
        if (this.mLastPos == null) {
            this.mLastPos = new BitSet();
            int length = this.mSubModels.length;
            for (int i10 = 0; i10 < length; i10++) {
                this.mSubModels[i10].addLastPos(this.mLastPos);
            }
        }
        bitSet.or(this.mLastPos);
    }

    @Override // com.ctc.wstx.dtd.ModelNode
    public void calcFollowPos(BitSet[] bitSetArr) {
        int length = this.mSubModels.length;
        for (int i10 = 0; i10 < length; i10++) {
            this.mSubModels[i10].calcFollowPos(bitSetArr);
        }
    }

    @Override // com.ctc.wstx.dtd.ModelNode
    public ModelNode cloneModel() {
        int length = this.mSubModels.length;
        ModelNode[] modelNodeArr = new ModelNode[length];
        for (int i10 = 0; i10 < length; i10++) {
            modelNodeArr[i10] = this.mSubModels[i10].cloneModel();
        }
        return new ChoiceModel(modelNodeArr);
    }

    @Override // com.ctc.wstx.dtd.ModelNode
    public void indexTokens(List<TokenModel> list) {
        int length = this.mSubModels.length;
        for (int i10 = 0; i10 < length; i10++) {
            this.mSubModels[i10].indexTokens(list);
        }
    }

    @Override // com.ctc.wstx.dtd.ModelNode
    public boolean isNullable() {
        return this.mNullable;
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder();
        for (int i10 = 0; i10 < this.mSubModels.length; i10++) {
            if (i10 > 0) {
                sb2.append(" | ");
            }
            sb2.append(this.mSubModels[i10].toString());
        }
        sb2.append(')');
        return sb2.toString();
    }
}
