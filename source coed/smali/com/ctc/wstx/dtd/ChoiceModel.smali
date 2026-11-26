###### Class com.ctc.wstx.dtd.ChoiceModel (com.ctc.wstx.dtd.ChoiceModel)
.class public Lcom/ctc/wstx/dtd/ChoiceModel;
.super Lcom/ctc/wstx/dtd/ModelNode;


# instance fields
.field mFirstPos:Ljava/util/BitSet;

.field mLastPos:Ljava/util/BitSet;

.field mNullable:Z

.field final mSubModels:[Lcom/ctc/wstx/dtd/ModelNode;


# direct methods
.method public constructor <init>([Lcom/ctc/wstx/dtd/ModelNode;)V
    .registers 6

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/ModelNode;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/dtd/ChoiceModel;->mNullable:Z

    iput-object p1, p0, Lcom/ctc/wstx/dtd/ChoiceModel;->mSubModels:[Lcom/ctc/wstx/dtd/ModelNode;

    array-length v1, p1

    const/4 v2, 0x0

    :goto_a
    if-ge v2, v1, :cond_19

    aget-object v3, p1, v2

    invoke-virtual {v3}, Lcom/ctc/wstx/dtd/ModelNode;->isNullable()Z

    move-result v3

    if-eqz v3, :cond_16

    const/4 v0, 0x1

    goto :goto_19

    :cond_16
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_19
    :goto_19
    iput-boolean v0, p0, Lcom/ctc/wstx/dtd/ChoiceModel;->mNullable:Z

    return-void
.end method


# virtual methods
.method public addFirstPos(Ljava/util/BitSet;)V
    .registers 6

    iget-object v0, p0, Lcom/ctc/wstx/dtd/ChoiceModel;->mFirstPos:Ljava/util/BitSet;

    if-nez v0, :cond_1d

    new-instance v0, Ljava/util/BitSet;

    invoke-direct {v0}, Ljava/util/BitSet;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/dtd/ChoiceModel;->mFirstPos:Ljava/util/BitSet;

    iget-object v0, p0, Lcom/ctc/wstx/dtd/ChoiceModel;->mSubModels:[Lcom/ctc/wstx/dtd/ModelNode;

    array-length v0, v0

    const/4 v1, 0x0

    :goto_f
    if-ge v1, v0, :cond_1d

    iget-object v2, p0, Lcom/ctc/wstx/dtd/ChoiceModel;->mSubModels:[Lcom/ctc/wstx/dtd/ModelNode;

    aget-object v2, v2, v1

    iget-object v3, p0, Lcom/ctc/wstx/dtd/ChoiceModel;->mFirstPos:Ljava/util/BitSet;

    invoke-virtual {v2, v3}, Lcom/ctc/wstx/dtd/ModelNode;->addFirstPos(Ljava/util/BitSet;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    :cond_1d
    iget-object v0, p0, Lcom/ctc/wstx/dtd/ChoiceModel;->mFirstPos:Ljava/util/BitSet;

    invoke-virtual {p1, v0}, Ljava/util/BitSet;->or(Ljava/util/BitSet;)V

    return-void
.end method

.method public addLastPos(Ljava/util/BitSet;)V
    .registers 6

    iget-object v0, p0, Lcom/ctc/wstx/dtd/ChoiceModel;->mLastPos:Ljava/util/BitSet;

    if-nez v0, :cond_1d

    new-instance v0, Ljava/util/BitSet;

    invoke-direct {v0}, Ljava/util/BitSet;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/dtd/ChoiceModel;->mLastPos:Ljava/util/BitSet;

    iget-object v0, p0, Lcom/ctc/wstx/dtd/ChoiceModel;->mSubModels:[Lcom/ctc/wstx/dtd/ModelNode;

    array-length v0, v0

    const/4 v1, 0x0

    :goto_f
    if-ge v1, v0, :cond_1d

    iget-object v2, p0, Lcom/ctc/wstx/dtd/ChoiceModel;->mSubModels:[Lcom/ctc/wstx/dtd/ModelNode;

    aget-object v2, v2, v1

    iget-object v3, p0, Lcom/ctc/wstx/dtd/ChoiceModel;->mLastPos:Ljava/util/BitSet;

    invoke-virtual {v2, v3}, Lcom/ctc/wstx/dtd/ModelNode;->addLastPos(Ljava/util/BitSet;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    :cond_1d
    iget-object v0, p0, Lcom/ctc/wstx/dtd/ChoiceModel;->mLastPos:Ljava/util/BitSet;

    invoke-virtual {p1, v0}, Ljava/util/BitSet;->or(Ljava/util/BitSet;)V

    return-void
.end method

.method public calcFollowPos([Ljava/util/BitSet;)V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/dtd/ChoiceModel;->mSubModels:[Lcom/ctc/wstx/dtd/ModelNode;

    array-length v0, v0

    const/4 v1, 0x0

    :goto_4
    if-ge v1, v0, :cond_10

    iget-object v2, p0, Lcom/ctc/wstx/dtd/ChoiceModel;->mSubModels:[Lcom/ctc/wstx/dtd/ModelNode;

    aget-object v2, v2, v1

    invoke-virtual {v2, p1}, Lcom/ctc/wstx/dtd/ModelNode;->calcFollowPos([Ljava/util/BitSet;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_10
    return-void
.end method

.method public cloneModel()Lcom/ctc/wstx/dtd/ModelNode;
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/dtd/ChoiceModel;->mSubModels:[Lcom/ctc/wstx/dtd/ModelNode;

    array-length v0, v0

    new-array v1, v0, [Lcom/ctc/wstx/dtd/ModelNode;

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v0, :cond_15

    iget-object v3, p0, Lcom/ctc/wstx/dtd/ChoiceModel;->mSubModels:[Lcom/ctc/wstx/dtd/ModelNode;

    aget-object v3, v3, v2

    invoke-virtual {v3}, Lcom/ctc/wstx/dtd/ModelNode;->cloneModel()Lcom/ctc/wstx/dtd/ModelNode;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_15
    new-instance v0, Lcom/ctc/wstx/dtd/ChoiceModel;

    invoke-direct {v0, v1}, Lcom/ctc/wstx/dtd/ChoiceModel;-><init>([Lcom/ctc/wstx/dtd/ModelNode;)V

    return-object v0
.end method

.method public indexTokens(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/ctc/wstx/dtd/TokenModel;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/dtd/ChoiceModel;->mSubModels:[Lcom/ctc/wstx/dtd/ModelNode;

    array-length v0, v0

    const/4 v1, 0x0

    :goto_4
    if-ge v1, v0, :cond_10

    iget-object v2, p0, Lcom/ctc/wstx/dtd/ChoiceModel;->mSubModels:[Lcom/ctc/wstx/dtd/ModelNode;

    aget-object v2, v2, v1

    invoke-virtual {v2, p1}, Lcom/ctc/wstx/dtd/ModelNode;->indexTokens(Ljava/util/List;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_10
    return-void
.end method

.method public isNullable()Z
    .registers 2

    iget-boolean v0, p0, Lcom/ctc/wstx/dtd/ChoiceModel;->mNullable:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    :goto_6
    iget-object v2, p0, Lcom/ctc/wstx/dtd/ChoiceModel;->mSubModels:[Lcom/ctc/wstx/dtd/ModelNode;

    array-length v2, v2

    if-ge v1, v2, :cond_20

    if-lez v1, :cond_12

    const-string v2, " | "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_12
    iget-object v2, p0, Lcom/ctc/wstx/dtd/ChoiceModel;->mSubModels:[Lcom/ctc/wstx/dtd/ModelNode;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_20
    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
