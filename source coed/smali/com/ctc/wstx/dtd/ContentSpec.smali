###### Class com.ctc.wstx.dtd.ContentSpec (com.ctc.wstx.dtd.ContentSpec)
.class public abstract Lcom/ctc/wstx/dtd/ContentSpec;
.super Ljava/lang/Object;


# instance fields
.field protected mArity:C


# direct methods
.method public constructor <init>(C)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-char p1, p0, Lcom/ctc/wstx/dtd/ContentSpec;->mArity:C

    return-void
.end method


# virtual methods
.method public final getArity()C
    .registers 2

    iget-char v0, p0, Lcom/ctc/wstx/dtd/ContentSpec;->mArity:C

    return v0
.end method

.method public abstract getSimpleValidator()Lcom/ctc/wstx/dtd/StructValidator;
.end method

.method public isLeaf()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public abstract rewrite()Lcom/ctc/wstx/dtd/ModelNode;
.end method

.method public final setArity(C)V
    .registers 2

    iput-char p1, p0, Lcom/ctc/wstx/dtd/ContentSpec;->mArity:C

    return-void
.end method
