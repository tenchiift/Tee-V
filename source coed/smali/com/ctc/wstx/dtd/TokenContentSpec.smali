###### Class com.ctc.wstx.dtd.TokenContentSpec (com.ctc.wstx.dtd.TokenContentSpec)
.class public Lcom/ctc/wstx/dtd/TokenContentSpec;
.super Lcom/ctc/wstx/dtd/ContentSpec;


# static fields
.field static final sDummy:Lcom/ctc/wstx/dtd/TokenContentSpec;


# instance fields
.field final mElemName:Lcom/ctc/wstx/util/PrefixedName;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lcom/ctc/wstx/dtd/TokenContentSpec;

    new-instance v1, Lcom/ctc/wstx/util/PrefixedName;

    const-string v2, "*"

    invoke-direct {v1, v2, v2}, Lcom/ctc/wstx/util/PrefixedName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x20

    invoke-direct {v0, v2, v1}, Lcom/ctc/wstx/dtd/TokenContentSpec;-><init>(CLcom/ctc/wstx/util/PrefixedName;)V

    sput-object v0, Lcom/ctc/wstx/dtd/TokenContentSpec;->sDummy:Lcom/ctc/wstx/dtd/TokenContentSpec;

    return-void
.end method

.method public constructor <init>(CLcom/ctc/wstx/util/PrefixedName;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/ctc/wstx/dtd/ContentSpec;-><init>(C)V

    iput-object p2, p0, Lcom/ctc/wstx/dtd/TokenContentSpec;->mElemName:Lcom/ctc/wstx/util/PrefixedName;

    return-void
.end method

.method public static construct(CLcom/ctc/wstx/util/PrefixedName;)Lcom/ctc/wstx/dtd/TokenContentSpec;
    .registers 3

    new-instance v0, Lcom/ctc/wstx/dtd/TokenContentSpec;

    invoke-direct {v0, p0, p1}, Lcom/ctc/wstx/dtd/TokenContentSpec;-><init>(CLcom/ctc/wstx/util/PrefixedName;)V

    return-object v0
.end method

.method public static getDummySpec()Lcom/ctc/wstx/dtd/TokenContentSpec;
    .registers 1

    sget-object v0, Lcom/ctc/wstx/dtd/TokenContentSpec;->sDummy:Lcom/ctc/wstx/dtd/TokenContentSpec;

    return-object v0
.end method


# virtual methods
.method public getName()Lcom/ctc/wstx/util/PrefixedName;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/dtd/TokenContentSpec;->mElemName:Lcom/ctc/wstx/util/PrefixedName;

    return-object v0
.end method

.method public getSimpleValidator()Lcom/ctc/wstx/dtd/StructValidator;
    .registers 4

    new-instance v0, Lcom/ctc/wstx/dtd/TokenContentSpec$Validator;

    iget-char v1, p0, Lcom/ctc/wstx/dtd/ContentSpec;->mArity:C

    iget-object v2, p0, Lcom/ctc/wstx/dtd/TokenContentSpec;->mElemName:Lcom/ctc/wstx/util/PrefixedName;

    invoke-direct {v0, v1, v2}, Lcom/ctc/wstx/dtd/TokenContentSpec$Validator;-><init>(CLcom/ctc/wstx/util/PrefixedName;)V

    return-object v0
.end method

.method public isLeaf()Z
    .registers 3

    iget-char v0, p0, Lcom/ctc/wstx/dtd/ContentSpec;->mArity:C

    const/16 v1, 0x20

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public rewrite()Lcom/ctc/wstx/dtd/ModelNode;
    .registers 6

    new-instance v0, Lcom/ctc/wstx/dtd/TokenModel;

    iget-object v1, p0, Lcom/ctc/wstx/dtd/TokenContentSpec;->mElemName:Lcom/ctc/wstx/util/PrefixedName;

    invoke-direct {v0, v1}, Lcom/ctc/wstx/dtd/TokenModel;-><init>(Lcom/ctc/wstx/util/PrefixedName;)V

    iget-char v1, p0, Lcom/ctc/wstx/dtd/ContentSpec;->mArity:C

    const/16 v2, 0x2a

    if-ne v1, v2, :cond_13

    new-instance v1, Lcom/ctc/wstx/dtd/StarModel;

    invoke-direct {v1, v0}, Lcom/ctc/wstx/dtd/StarModel;-><init>(Lcom/ctc/wstx/dtd/ModelNode;)V

    return-object v1

    :cond_13
    const/16 v2, 0x3f

    if-ne v1, v2, :cond_1d

    new-instance v1, Lcom/ctc/wstx/dtd/OptionalModel;

    invoke-direct {v1, v0}, Lcom/ctc/wstx/dtd/OptionalModel;-><init>(Lcom/ctc/wstx/dtd/ModelNode;)V

    return-object v1

    :cond_1d
    const/16 v2, 0x2b

    if-ne v1, v2, :cond_33

    new-instance v1, Lcom/ctc/wstx/dtd/ConcatModel;

    new-instance v2, Lcom/ctc/wstx/dtd/StarModel;

    new-instance v3, Lcom/ctc/wstx/dtd/TokenModel;

    iget-object v4, p0, Lcom/ctc/wstx/dtd/TokenContentSpec;->mElemName:Lcom/ctc/wstx/util/PrefixedName;

    invoke-direct {v3, v4}, Lcom/ctc/wstx/dtd/TokenModel;-><init>(Lcom/ctc/wstx/util/PrefixedName;)V

    invoke-direct {v2, v3}, Lcom/ctc/wstx/dtd/StarModel;-><init>(Lcom/ctc/wstx/dtd/ModelNode;)V

    invoke-direct {v1, v0, v2}, Lcom/ctc/wstx/dtd/ConcatModel;-><init>(Lcom/ctc/wstx/dtd/ModelNode;Lcom/ctc/wstx/dtd/ModelNode;)V

    return-object v1

    :cond_33
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    iget-char v0, p0, Lcom/ctc/wstx/dtd/ContentSpec;->mArity:C

    const/16 v1, 0x20

    if-ne v0, v1, :cond_d

    iget-object v0, p0, Lcom/ctc/wstx/dtd/TokenContentSpec;->mElemName:Lcom/ctc/wstx/util/PrefixedName;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/PrefixedName;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/ctc/wstx/dtd/TokenContentSpec;->mElemName:Lcom/ctc/wstx/util/PrefixedName;

    invoke-virtual {v1}, Lcom/ctc/wstx/util/PrefixedName;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-char v1, p0, Lcom/ctc/wstx/dtd/ContentSpec;->mArity:C

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.ctc.wstx.dtd.TokenContentSpec.Validator (com.ctc.wstx.dtd.TokenContentSpec$Validator)
.class final Lcom/ctc/wstx/dtd/TokenContentSpec$Validator;
.super Lcom/ctc/wstx/dtd/StructValidator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Validator"
.end annotation


# instance fields
.field final mArity:C

.field mCount:I

.field final mElemName:Lcom/ctc/wstx/util/PrefixedName;


# direct methods
.method public constructor <init>(CLcom/ctc/wstx/util/PrefixedName;)V
    .registers 4

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/StructValidator;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/ctc/wstx/dtd/TokenContentSpec$Validator;->mCount:I

    iput-char p1, p0, Lcom/ctc/wstx/dtd/TokenContentSpec$Validator;->mArity:C

    iput-object p2, p0, Lcom/ctc/wstx/dtd/TokenContentSpec$Validator;->mElemName:Lcom/ctc/wstx/util/PrefixedName;

    return-void
.end method


# virtual methods
.method public fullyValid()Ljava/lang/String;
    .registers 5

    iget-char v0, p0, Lcom/ctc/wstx/dtd/TokenContentSpec$Validator;->mArity:C

    const/16 v1, 0x20

    const/4 v2, 0x0

    const/16 v3, 0x2b

    if-eq v0, v1, :cond_1d

    const/16 v1, 0x3f

    if-eq v0, v1, :cond_1c

    const/16 v1, 0x2a

    if-eq v0, v1, :cond_1c

    if-ne v0, v3, :cond_14

    goto :goto_1d

    :cond_14
    new-instance v0, Ljava/lang/IllegalStateException;

    sget-object v1, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_INTERNAL:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1c
    return-object v2

    :cond_1d
    :goto_1d
    iget v0, p0, Lcom/ctc/wstx/dtd/TokenContentSpec$Validator;->mCount:I

    if-lez v0, :cond_22

    return-object v2

    :cond_22
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Expected "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-char v1, p0, Lcom/ctc/wstx/dtd/TokenContentSpec$Validator;->mArity:C

    if-ne v1, v3, :cond_30

    const-string v1, "at least one"

    goto :goto_32

    :cond_30
    const-string v1, ""

    :goto_32
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " element <"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ctc/wstx/dtd/TokenContentSpec$Validator;->mElemName:Lcom/ctc/wstx/util/PrefixedName;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ">"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public newInstance()Lcom/ctc/wstx/dtd/StructValidator;
    .registers 4

    iget-char v0, p0, Lcom/ctc/wstx/dtd/TokenContentSpec$Validator;->mArity:C

    const/16 v1, 0x2a

    if-ne v0, v1, :cond_7

    return-object p0

    :cond_7
    new-instance v1, Lcom/ctc/wstx/dtd/TokenContentSpec$Validator;

    iget-object v2, p0, Lcom/ctc/wstx/dtd/TokenContentSpec$Validator;->mElemName:Lcom/ctc/wstx/util/PrefixedName;

    invoke-direct {v1, v0, v2}, Lcom/ctc/wstx/dtd/TokenContentSpec$Validator;-><init>(CLcom/ctc/wstx/util/PrefixedName;)V

    return-object v1
.end method

.method public tryToValidate(Lcom/ctc/wstx/util/PrefixedName;)Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/dtd/TokenContentSpec$Validator;->mElemName:Lcom/ctc/wstx/util/PrefixedName;

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/util/PrefixedName;->equals(Ljava/lang/Object;)Z

    move-result p1

    const-string v0, ">"

    if-nez p1, :cond_1e

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Expected element <"

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ctc/wstx/dtd/TokenContentSpec$Validator;->mElemName:Lcom/ctc/wstx/util/PrefixedName;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1e
    iget p1, p0, Lcom/ctc/wstx/dtd/TokenContentSpec$Validator;->mCount:I

    const/4 v1, 0x1

    add-int/2addr p1, v1

    iput p1, p0, Lcom/ctc/wstx/dtd/TokenContentSpec$Validator;->mCount:I

    if-le p1, v1, :cond_44

    iget-char p1, p0, Lcom/ctc/wstx/dtd/TokenContentSpec$Validator;->mArity:C

    const/16 v1, 0x3f

    if-eq p1, v1, :cond_30

    const/16 v1, 0x20

    if-ne p1, v1, :cond_44

    :cond_30
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "More than one instance of element <"

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ctc/wstx/dtd/TokenContentSpec$Validator;->mElemName:Lcom/ctc/wstx/util/PrefixedName;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_44
    const/4 p1, 0x0

    return-object p1
.end method
