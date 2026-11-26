###### Class com.ctc.wstx.dtd.ConcatModel (com.ctc.wstx.dtd.ConcatModel)
.class public Lcom/ctc/wstx/dtd/ConcatModel;
.super Lcom/ctc/wstx/dtd/ModelNode;


# instance fields
.field mFirstPos:Ljava/util/BitSet;

.field mLastPos:Ljava/util/BitSet;

.field mLeftModel:Lcom/ctc/wstx/dtd/ModelNode;

.field final mNullable:Z

.field mRightModel:Lcom/ctc/wstx/dtd/ModelNode;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/dtd/ModelNode;Lcom/ctc/wstx/dtd/ModelNode;)V
    .registers 3

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/ModelNode;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/dtd/ConcatModel;->mLeftModel:Lcom/ctc/wstx/dtd/ModelNode;

    iput-object p2, p0, Lcom/ctc/wstx/dtd/ConcatModel;->mRightModel:Lcom/ctc/wstx/dtd/ModelNode;

    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/ModelNode;->isNullable()Z

    move-result p1

    if-eqz p1, :cond_17

    iget-object p1, p0, Lcom/ctc/wstx/dtd/ConcatModel;->mRightModel:Lcom/ctc/wstx/dtd/ModelNode;

    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/ModelNode;->isNullable()Z

    move-result p1

    if-eqz p1, :cond_17

    const/4 p1, 0x1

    goto :goto_18

    :cond_17
    const/4 p1, 0x0

    :goto_18
    iput-boolean p1, p0, Lcom/ctc/wstx/dtd/ConcatModel;->mNullable:Z

    return-void
.end method


# virtual methods
.method public addFirstPos(Ljava/util/BitSet;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/dtd/ConcatModel;->mFirstPos:Ljava/util/BitSet;

    if-nez v0, :cond_1f

    new-instance v0, Ljava/util/BitSet;

    invoke-direct {v0}, Ljava/util/BitSet;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/dtd/ConcatModel;->mFirstPos:Ljava/util/BitSet;

    iget-object v1, p0, Lcom/ctc/wstx/dtd/ConcatModel;->mLeftModel:Lcom/ctc/wstx/dtd/ModelNode;

    invoke-virtual {v1, v0}, Lcom/ctc/wstx/dtd/ModelNode;->addFirstPos(Ljava/util/BitSet;)V

    iget-object v0, p0, Lcom/ctc/wstx/dtd/ConcatModel;->mLeftModel:Lcom/ctc/wstx/dtd/ModelNode;

    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/ModelNode;->isNullable()Z

    move-result v0

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/ctc/wstx/dtd/ConcatModel;->mRightModel:Lcom/ctc/wstx/dtd/ModelNode;

    iget-object v1, p0, Lcom/ctc/wstx/dtd/ConcatModel;->mFirstPos:Ljava/util/BitSet;

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/dtd/ModelNode;->addFirstPos(Ljava/util/BitSet;)V

    :cond_1f
    iget-object v0, p0, Lcom/ctc/wstx/dtd/ConcatModel;->mFirstPos:Ljava/util/BitSet;

    invoke-virtual {p1, v0}, Ljava/util/BitSet;->or(Ljava/util/BitSet;)V

    return-void
.end method

.method public addLastPos(Ljava/util/BitSet;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/dtd/ConcatModel;->mLastPos:Ljava/util/BitSet;

    if-nez v0, :cond_1f

    new-instance v0, Ljava/util/BitSet;

    invoke-direct {v0}, Ljava/util/BitSet;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/dtd/ConcatModel;->mLastPos:Ljava/util/BitSet;

    iget-object v1, p0, Lcom/ctc/wstx/dtd/ConcatModel;->mRightModel:Lcom/ctc/wstx/dtd/ModelNode;

    invoke-virtual {v1, v0}, Lcom/ctc/wstx/dtd/ModelNode;->addLastPos(Ljava/util/BitSet;)V

    iget-object v0, p0, Lcom/ctc/wstx/dtd/ConcatModel;->mRightModel:Lcom/ctc/wstx/dtd/ModelNode;

    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/ModelNode;->isNullable()Z

    move-result v0

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/ctc/wstx/dtd/ConcatModel;->mLeftModel:Lcom/ctc/wstx/dtd/ModelNode;

    iget-object v1, p0, Lcom/ctc/wstx/dtd/ConcatModel;->mLastPos:Ljava/util/BitSet;

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/dtd/ModelNode;->addLastPos(Ljava/util/BitSet;)V

    :cond_1f
    iget-object v0, p0, Lcom/ctc/wstx/dtd/ConcatModel;->mLastPos:Ljava/util/BitSet;

    invoke-virtual {p1, v0}, Ljava/util/BitSet;->or(Ljava/util/BitSet;)V

    return-void
.end method

.method public calcFollowPos([Ljava/util/BitSet;)V
    .registers 6

    iget-object v0, p0, Lcom/ctc/wstx/dtd/ConcatModel;->mLeftModel:Lcom/ctc/wstx/dtd/ModelNode;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/dtd/ModelNode;->calcFollowPos([Ljava/util/BitSet;)V

    iget-object v0, p0, Lcom/ctc/wstx/dtd/ConcatModel;->mRightModel:Lcom/ctc/wstx/dtd/ModelNode;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/dtd/ModelNode;->calcFollowPos([Ljava/util/BitSet;)V

    new-instance v0, Ljava/util/BitSet;

    invoke-direct {v0}, Ljava/util/BitSet;-><init>()V

    iget-object v1, p0, Lcom/ctc/wstx/dtd/ConcatModel;->mRightModel:Lcom/ctc/wstx/dtd/ModelNode;

    invoke-virtual {v1, v0}, Lcom/ctc/wstx/dtd/ModelNode;->addFirstPos(Ljava/util/BitSet;)V

    new-instance v1, Ljava/util/BitSet;

    invoke-direct {v1}, Ljava/util/BitSet;-><init>()V

    iget-object v2, p0, Lcom/ctc/wstx/dtd/ConcatModel;->mLeftModel:Lcom/ctc/wstx/dtd/ModelNode;

    invoke-virtual {v2, v1}, Lcom/ctc/wstx/dtd/ModelNode;->addLastPos(Ljava/util/BitSet;)V

    const/4 v2, 0x0

    :goto_1f
    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v2

    if-ltz v2, :cond_2d

    aget-object v3, p1, v2

    invoke-virtual {v3, v0}, Ljava/util/BitSet;->or(Ljava/util/BitSet;)V

    goto :goto_1f

    :cond_2d
    return-void
.end method

.method public cloneModel()Lcom/ctc/wstx/dtd/ModelNode;
    .registers 4

    new-instance v0, Lcom/ctc/wstx/dtd/ConcatModel;

    iget-object v1, p0, Lcom/ctc/wstx/dtd/ConcatModel;->mLeftModel:Lcom/ctc/wstx/dtd/ModelNode;

    invoke-virtual {v1}, Lcom/ctc/wstx/dtd/ModelNode;->cloneModel()Lcom/ctc/wstx/dtd/ModelNode;

    move-result-object v1

    iget-object v2, p0, Lcom/ctc/wstx/dtd/ConcatModel;->mRightModel:Lcom/ctc/wstx/dtd/ModelNode;

    invoke-virtual {v2}, Lcom/ctc/wstx/dtd/ModelNode;->cloneModel()Lcom/ctc/wstx/dtd/ModelNode;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/ctc/wstx/dtd/ConcatModel;-><init>(Lcom/ctc/wstx/dtd/ModelNode;Lcom/ctc/wstx/dtd/ModelNode;)V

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

    iget-object v0, p0, Lcom/ctc/wstx/dtd/ConcatModel;->mLeftModel:Lcom/ctc/wstx/dtd/ModelNode;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/dtd/ModelNode;->indexTokens(Ljava/util/List;)V

    iget-object v0, p0, Lcom/ctc/wstx/dtd/ConcatModel;->mRightModel:Lcom/ctc/wstx/dtd/ModelNode;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/dtd/ModelNode;->indexTokens(Ljava/util/List;)V

    return-void
.end method

.method public isNullable()Z
    .registers 2

    iget-boolean v0, p0, Lcom/ctc/wstx/dtd/ConcatModel;->mNullable:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ctc/wstx/dtd/ConcatModel;->mLeftModel:Lcom/ctc/wstx/dtd/ModelNode;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ctc/wstx/dtd/ConcatModel;->mRightModel:Lcom/ctc/wstx/dtd/ModelNode;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
