###### Class com.ctc.wstx.dtd.OptionalModel (com.ctc.wstx.dtd.OptionalModel)
.class public Lcom/ctc/wstx/dtd/OptionalModel;
.super Lcom/ctc/wstx/dtd/ModelNode;


# instance fields
.field mModel:Lcom/ctc/wstx/dtd/ModelNode;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/dtd/ModelNode;)V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/ModelNode;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/dtd/OptionalModel;->mModel:Lcom/ctc/wstx/dtd/ModelNode;

    return-void
.end method


# virtual methods
.method public addFirstPos(Ljava/util/BitSet;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/dtd/OptionalModel;->mModel:Lcom/ctc/wstx/dtd/ModelNode;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/dtd/ModelNode;->addFirstPos(Ljava/util/BitSet;)V

    return-void
.end method

.method public addLastPos(Ljava/util/BitSet;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/dtd/OptionalModel;->mModel:Lcom/ctc/wstx/dtd/ModelNode;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/dtd/ModelNode;->addLastPos(Ljava/util/BitSet;)V

    return-void
.end method

.method public calcFollowPos([Ljava/util/BitSet;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/dtd/OptionalModel;->mModel:Lcom/ctc/wstx/dtd/ModelNode;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/dtd/ModelNode;->calcFollowPos([Ljava/util/BitSet;)V

    return-void
.end method

.method public cloneModel()Lcom/ctc/wstx/dtd/ModelNode;
    .registers 3

    new-instance v0, Lcom/ctc/wstx/dtd/OptionalModel;

    iget-object v1, p0, Lcom/ctc/wstx/dtd/OptionalModel;->mModel:Lcom/ctc/wstx/dtd/ModelNode;

    invoke-virtual {v1}, Lcom/ctc/wstx/dtd/ModelNode;->cloneModel()Lcom/ctc/wstx/dtd/ModelNode;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/ctc/wstx/dtd/OptionalModel;-><init>(Lcom/ctc/wstx/dtd/ModelNode;)V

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

    iget-object v0, p0, Lcom/ctc/wstx/dtd/OptionalModel;->mModel:Lcom/ctc/wstx/dtd/ModelNode;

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

    iget-object v1, p0, Lcom/ctc/wstx/dtd/OptionalModel;->mModel:Lcom/ctc/wstx/dtd/ModelNode;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "[?]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
