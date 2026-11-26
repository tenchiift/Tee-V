###### Class com.ctc.wstx.dtd.TokenModel (com.ctc.wstx.dtd.TokenModel)
.class public final Lcom/ctc/wstx/dtd/TokenModel;
.super Lcom/ctc/wstx/dtd/ModelNode;


# static fields
.field static final NULL_TOKEN:Lcom/ctc/wstx/dtd/TokenModel;


# instance fields
.field final mElemName:Lcom/ctc/wstx/util/PrefixedName;

.field mTokenIndex:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/ctc/wstx/dtd/TokenModel;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ctc/wstx/dtd/TokenModel;-><init>(Lcom/ctc/wstx/util/PrefixedName;)V

    sput-object v0, Lcom/ctc/wstx/dtd/TokenModel;->NULL_TOKEN:Lcom/ctc/wstx/dtd/TokenModel;

    const/4 v1, 0x0

    iput v1, v0, Lcom/ctc/wstx/dtd/TokenModel;->mTokenIndex:I

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/util/PrefixedName;)V
    .registers 3

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/ModelNode;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/ctc/wstx/dtd/TokenModel;->mTokenIndex:I

    iput-object p1, p0, Lcom/ctc/wstx/dtd/TokenModel;->mElemName:Lcom/ctc/wstx/util/PrefixedName;

    return-void
.end method

.method public static getNullToken()Lcom/ctc/wstx/dtd/TokenModel;
    .registers 1

    sget-object v0, Lcom/ctc/wstx/dtd/TokenModel;->NULL_TOKEN:Lcom/ctc/wstx/dtd/TokenModel;

    return-object v0
.end method


# virtual methods
.method public addFirstPos(Ljava/util/BitSet;)V
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/dtd/TokenModel;->mTokenIndex:I

    invoke-virtual {p1, v0}, Ljava/util/BitSet;->set(I)V

    return-void
.end method

.method public addLastPos(Ljava/util/BitSet;)V
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/dtd/TokenModel;->mTokenIndex:I

    invoke-virtual {p1, v0}, Ljava/util/BitSet;->set(I)V

    return-void
.end method

.method public calcFollowPos([Ljava/util/BitSet;)V
    .registers 2

    return-void
.end method

.method public cloneModel()Lcom/ctc/wstx/dtd/ModelNode;
    .registers 3

    new-instance v0, Lcom/ctc/wstx/dtd/TokenModel;

    iget-object v1, p0, Lcom/ctc/wstx/dtd/TokenModel;->mElemName:Lcom/ctc/wstx/util/PrefixedName;

    invoke-direct {v0, v1}, Lcom/ctc/wstx/dtd/TokenModel;-><init>(Lcom/ctc/wstx/util/PrefixedName;)V

    return-object v0
.end method

.method public getName()Lcom/ctc/wstx/util/PrefixedName;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/dtd/TokenModel;->mElemName:Lcom/ctc/wstx/util/PrefixedName;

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

    sget-object v0, Lcom/ctc/wstx/dtd/TokenModel;->NULL_TOKEN:Lcom/ctc/wstx/dtd/TokenModel;

    if-eq p0, v0, :cond_d

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    iput v0, p0, Lcom/ctc/wstx/dtd/TokenModel;->mTokenIndex:I

    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_d
    return-void
.end method

.method public isNullable()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/dtd/TokenModel;->mElemName:Lcom/ctc/wstx/util/PrefixedName;

    if-nez v0, :cond_7

    const-string v0, "[null]"

    return-object v0

    :cond_7
    invoke-virtual {v0}, Lcom/ctc/wstx/util/PrefixedName;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
