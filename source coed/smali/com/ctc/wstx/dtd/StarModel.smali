###### Class com.ctc.wstx.dtd.StarModel (com.ctc.wstx.dtd.StarModel)
.class public Lcom/ctc/wstx/dtd/StarModel;
.super Lcom/ctc/wstx/dtd/ModelNode;


# instance fields
.field mModel:Lcom/ctc/wstx/dtd/ModelNode;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/dtd/ModelNode;)V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/ModelNode;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/dtd/StarModel;->mModel:Lcom/ctc/wstx/dtd/ModelNode;

    return-void
.end method


# virtual methods
.method public addFirstPos(Ljava/util/BitSet;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/dtd/StarModel;->mModel:Lcom/ctc/wstx/dtd/ModelNode;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/dtd/ModelNode;->addFirstPos(Ljava/util/BitSet;)V

    return-void
.end method

.method public addLastPos(Ljava/util/BitSet;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/dtd/StarModel;->mModel:Lcom/ctc/wstx/dtd/ModelNode;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/dtd/ModelNode;->addLastPos(Ljava/util/BitSet;)V

    return-void
.end method

.method public calcFollowPos([Ljava/util/BitSet;)V
    .registers 6

    iget-object v0, p0, Lcom/ctc/wstx/dtd/StarModel;->mModel:Lcom/ctc/wstx/dtd/ModelNode;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/dtd/ModelNode;->calcFollowPos([Ljava/util/BitSet;)V

    new-instance v0, Ljava/util/BitSet;

    invoke-direct {v0}, Ljava/util/BitSet;-><init>()V

    iget-object v1, p0, Lcom/ctc/wstx/dtd/StarModel;->mModel:Lcom/ctc/wstx/dtd/ModelNode;

    invoke-virtual {v1, v0}, Lcom/ctc/wstx/dtd/ModelNode;->addFirstPos(Ljava/util/BitSet;)V

    new-instance v1, Ljava/util/BitSet;

    invoke-direct {v1}, Ljava/util/BitSet;-><init>()V

    iget-object v2, p0, Lcom/ctc/wstx/dtd/StarModel;->mModel:Lcom/ctc/wstx/dtd/ModelNode;

    invoke-virtual {v2, v1}, Lcom/ctc/wstx/dtd/ModelNode;->addLastPos(Ljava/util/BitSet;)V

    const/4 v2, 0x0

    :goto_1a
    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v2

    if-ltz v2, :cond_28

    aget-object v3, p1, v2

    invoke-virtual {v3, v0}, Ljava/util/BitSet;->or(Ljava/util/BitSet;)V

    goto :goto_1a

    :cond_28
    return-void
.end method

.method public cloneModel()Lcom/ctc/wstx/dtd/ModelNode;
    .registers 3

    new-instance v0, Lcom/ctc/wstx/dtd/StarModel;

    iget-object v1, p0, Lcom/ctc/wstx/dtd/StarModel;->mModel:Lcom/ctc/wstx/dtd/ModelNode;

    invoke-virtual {v1}, Lcom/ctc/wstx/dtd/ModelNode;->cloneModel()Lcom/ctc/wstx/dtd/ModelNode;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/ctc/wstx/dtd/StarModel;-><init>(Lcom/ctc/wstx/dtd/ModelNode;)V

    return-object v0
.end method

.method public indexTokens(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/ctc/wstx/dtd/TokenModel;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/dtd/StarModel;->mModel:Lcom/ctc/wstx/dtd/ModelNode;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/dtd/ModelNode;->indexTokens(Ljava/util/List;)V

    return-void
.end method

.method public isNullable()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/ctc/wstx/dtd/StarModel;->mModel:Lcom/ctc/wstx/dtd/ModelNode;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "*"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
