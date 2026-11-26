###### Class com.ctc.wstx.dtd.ModelNode (com.ctc.wstx.dtd.ModelNode)
.class public abstract Lcom/ctc/wstx/dtd/ModelNode;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract addFirstPos(Ljava/util/BitSet;)V
.end method

.method public abstract addLastPos(Ljava/util/BitSet;)V
.end method

.method public abstract calcFollowPos([Ljava/util/BitSet;)V
.end method

.method public abstract cloneModel()Lcom/ctc/wstx/dtd/ModelNode;
.end method

.method public abstract indexTokens(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/ctc/wstx/dtd/TokenModel;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract isNullable()Z
.end method
