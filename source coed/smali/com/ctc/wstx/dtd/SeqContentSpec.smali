###### Class com.ctc.wstx.dtd.SeqContentSpec (com.ctc.wstx.dtd.SeqContentSpec)
.class public Lcom/ctc/wstx/dtd/SeqContentSpec;
.super Lcom/ctc/wstx/dtd/ContentSpec;


# instance fields
.field final mContentSpecs:[Lcom/ctc/wstx/dtd/ContentSpec;

.field final mNsAware:Z


# direct methods
.method public constructor <init>(ZC[Lcom/ctc/wstx/dtd/ContentSpec;)V
    .registers 4

    invoke-direct {p0, p2}, Lcom/ctc/wstx/dtd/ContentSpec;-><init>(C)V

    iput-boolean p1, p0, Lcom/ctc/wstx/dtd/SeqContentSpec;->mNsAware:Z

    iput-object p3, p0, Lcom/ctc/wstx/dtd/SeqContentSpec;->mContentSpecs:[Lcom/ctc/wstx/dtd/ContentSpec;

    return-void
.end method

.method public static construct(ZCLjava/util/Collection;)Lcom/ctc/wstx/dtd/SeqContentSpec;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZC",
            "Ljava/util/Collection<",
            "Lcom/ctc/wstx/dtd/ContentSpec;",
            ">;)",
            "Lcom/ctc/wstx/dtd/SeqContentSpec;"
        }
    .end annotation

    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v0

    new-array v0, v0, [Lcom/ctc/wstx/dtd/ContentSpec;

    invoke-interface {p2, v0}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    new-instance p2, Lcom/ctc/wstx/dtd/SeqContentSpec;

    invoke-direct {p2, p0, p1, v0}, Lcom/ctc/wstx/dtd/SeqContentSpec;-><init>(ZC[Lcom/ctc/wstx/dtd/ContentSpec;)V

    return-object p2
.end method

.method private rewrite([Lcom/ctc/wstx/dtd/ContentSpec;II)Lcom/ctc/wstx/dtd/ModelNode;
    .registers 8

    sub-int v0, p3, p2

    const/4 v1, 0x3

    if-le v0, v1, :cond_19

    add-int v0, p3, p2

    add-int/lit8 v0, v0, 0x1

    shr-int/lit8 v0, v0, 0x1

    new-instance v1, Lcom/ctc/wstx/dtd/ConcatModel;

    invoke-direct {p0, p1, p2, v0}, Lcom/ctc/wstx/dtd/SeqContentSpec;->rewrite([Lcom/ctc/wstx/dtd/ContentSpec;II)Lcom/ctc/wstx/dtd/ModelNode;

    move-result-object p2

    invoke-direct {p0, p1, v0, p3}, Lcom/ctc/wstx/dtd/SeqContentSpec;->rewrite([Lcom/ctc/wstx/dtd/ContentSpec;II)Lcom/ctc/wstx/dtd/ModelNode;

    move-result-object p1

    invoke-direct {v1, p2, p1}, Lcom/ctc/wstx/dtd/ConcatModel;-><init>(Lcom/ctc/wstx/dtd/ModelNode;Lcom/ctc/wstx/dtd/ModelNode;)V

    return-object v1

    :cond_19
    new-instance p3, Lcom/ctc/wstx/dtd/ConcatModel;

    aget-object v2, p1, p2

    invoke-virtual {v2}, Lcom/ctc/wstx/dtd/ContentSpec;->rewrite()Lcom/ctc/wstx/dtd/ModelNode;

    move-result-object v2

    add-int/lit8 v3, p2, 0x1

    aget-object v3, p1, v3

    invoke-virtual {v3}, Lcom/ctc/wstx/dtd/ContentSpec;->rewrite()Lcom/ctc/wstx/dtd/ModelNode;

    move-result-object v3

    invoke-direct {p3, v2, v3}, Lcom/ctc/wstx/dtd/ConcatModel;-><init>(Lcom/ctc/wstx/dtd/ModelNode;Lcom/ctc/wstx/dtd/ModelNode;)V

    if-ne v0, v1, :cond_3c

    new-instance v0, Lcom/ctc/wstx/dtd/ConcatModel;

    add-int/lit8 p2, p2, 0x2

    aget-object p1, p1, p2

    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/ContentSpec;->rewrite()Lcom/ctc/wstx/dtd/ModelNode;

    move-result-object p1

    invoke-direct {v0, p3, p1}, Lcom/ctc/wstx/dtd/ConcatModel;-><init>(Lcom/ctc/wstx/dtd/ModelNode;Lcom/ctc/wstx/dtd/ModelNode;)V

    return-object v0

    :cond_3c
    return-object p3
.end method


# virtual methods
.method public getSimpleValidator()Lcom/ctc/wstx/dtd/StructValidator;
    .registers 6

    iget-object v0, p0, Lcom/ctc/wstx/dtd/SeqContentSpec;->mContentSpecs:[Lcom/ctc/wstx/dtd/ContentSpec;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_5
    if-ge v3, v1, :cond_13

    aget-object v4, v0, v3

    invoke-virtual {v4}, Lcom/ctc/wstx/dtd/ContentSpec;->isLeaf()Z

    move-result v4

    if-nez v4, :cond_10

    goto :goto_13

    :cond_10
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_13
    :goto_13
    if-ne v3, v1, :cond_2e

    new-array v3, v1, [Lcom/ctc/wstx/util/PrefixedName;

    :goto_17
    if-ge v2, v1, :cond_26

    aget-object v4, v0, v2

    check-cast v4, Lcom/ctc/wstx/dtd/TokenContentSpec;

    invoke-virtual {v4}, Lcom/ctc/wstx/dtd/TokenContentSpec;->getName()Lcom/ctc/wstx/util/PrefixedName;

    move-result-object v4

    aput-object v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_17

    :cond_26
    new-instance v0, Lcom/ctc/wstx/dtd/SeqContentSpec$Validator;

    iget-char v1, p0, Lcom/ctc/wstx/dtd/ContentSpec;->mArity:C

    invoke-direct {v0, v1, v3}, Lcom/ctc/wstx/dtd/SeqContentSpec$Validator;-><init>(C[Lcom/ctc/wstx/util/PrefixedName;)V

    return-object v0

    :cond_2e
    const/4 v0, 0x0

    return-object v0
.end method

.method public rewrite()Lcom/ctc/wstx/dtd/ModelNode;
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/dtd/SeqContentSpec;->mContentSpecs:[Lcom/ctc/wstx/dtd/ContentSpec;

    const/4 v1, 0x0

    array-length v2, v0

    invoke-direct {p0, v0, v1, v2}, Lcom/ctc/wstx/dtd/SeqContentSpec;->rewrite([Lcom/ctc/wstx/dtd/ContentSpec;II)Lcom/ctc/wstx/dtd/ModelNode;

    move-result-object v0

    iget-char v1, p0, Lcom/ctc/wstx/dtd/ContentSpec;->mArity:C

    const/16 v2, 0x2a

    if-ne v1, v2, :cond_14

    new-instance v1, Lcom/ctc/wstx/dtd/StarModel;

    invoke-direct {v1, v0}, Lcom/ctc/wstx/dtd/StarModel;-><init>(Lcom/ctc/wstx/dtd/ModelNode;)V

    return-object v1

    :cond_14
    const/16 v2, 0x3f

    if-ne v1, v2, :cond_1e

    new-instance v1, Lcom/ctc/wstx/dtd/OptionalModel;

    invoke-direct {v1, v0}, Lcom/ctc/wstx/dtd/OptionalModel;-><init>(Lcom/ctc/wstx/dtd/ModelNode;)V

    return-object v1

    :cond_1e
    const/16 v2, 0x2b

    if-ne v1, v2, :cond_31

    new-instance v1, Lcom/ctc/wstx/dtd/ConcatModel;

    new-instance v2, Lcom/ctc/wstx/dtd/StarModel;

    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/ModelNode;->cloneModel()Lcom/ctc/wstx/dtd/ModelNode;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/ctc/wstx/dtd/StarModel;-><init>(Lcom/ctc/wstx/dtd/ModelNode;)V

    invoke-direct {v1, v0, v2}, Lcom/ctc/wstx/dtd/ConcatModel;-><init>(Lcom/ctc/wstx/dtd/ModelNode;Lcom/ctc/wstx/dtd/ModelNode;)V

    return-object v1

    :cond_31
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    :goto_8
    iget-object v2, p0, Lcom/ctc/wstx/dtd/SeqContentSpec;->mContentSpecs:[Lcom/ctc/wstx/dtd/ContentSpec;

    array-length v2, v2

    if-ge v1, v2, :cond_22

    if-lez v1, :cond_14

    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_14
    iget-object v2, p0, Lcom/ctc/wstx/dtd/SeqContentSpec;->mContentSpecs:[Lcom/ctc/wstx/dtd/ContentSpec;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_22
    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-char v1, p0, Lcom/ctc/wstx/dtd/ContentSpec;->mArity:C

    const/16 v2, 0x20

    if-eq v1, v2, :cond_30

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_30
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.ctc.wstx.dtd.SeqContentSpec.Validator (com.ctc.wstx.dtd.SeqContentSpec$Validator)
.class final Lcom/ctc/wstx/dtd/SeqContentSpec$Validator;
.super Lcom/ctc/wstx/dtd/StructValidator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Validator"
.end annotation


# instance fields
.field final mArity:C

.field final mNames:[Lcom/ctc/wstx/util/PrefixedName;

.field mRounds:I

.field mStep:I


# direct methods
.method public constructor <init>(C[Lcom/ctc/wstx/util/PrefixedName;)V
    .registers 4

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/StructValidator;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/ctc/wstx/dtd/SeqContentSpec$Validator;->mRounds:I

    iput v0, p0, Lcom/ctc/wstx/dtd/SeqContentSpec$Validator;->mStep:I

    iput-char p1, p0, Lcom/ctc/wstx/dtd/SeqContentSpec$Validator;->mArity:C

    iput-object p2, p0, Lcom/ctc/wstx/dtd/SeqContentSpec$Validator;->mNames:[Lcom/ctc/wstx/util/PrefixedName;

    return-void
.end method

.method public static final concatNames([Lcom/ctc/wstx/util/PrefixedName;)Ljava/lang/String;
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    array-length v1, p0

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_1c

    if-lez v2, :cond_10

    const-string v3, ", "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_10
    aget-object v3, p0, v2

    invoke-virtual {v3}, Lcom/ctc/wstx/util/PrefixedName;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_1c
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private expElem(I)Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "expected element <"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ctc/wstx/dtd/SeqContentSpec$Validator;->mNames:[Lcom/ctc/wstx/util/PrefixedName;

    aget-object p1, v1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "> in sequence ("

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/ctc/wstx/dtd/SeqContentSpec$Validator;->mNames:[Lcom/ctc/wstx/util/PrefixedName;

    invoke-static {p1}, Lcom/ctc/wstx/dtd/SeqContentSpec$Validator;->concatNames([Lcom/ctc/wstx/util/PrefixedName;)Ljava/lang/String;

    move-result-object p1

    const-string v1, ")"

    invoke-static {v0, p1, v1}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public fullyValid()Ljava/lang/String;
    .registers 4

    iget v0, p0, Lcom/ctc/wstx/dtd/SeqContentSpec$Validator;->mStep:I

    if-eqz v0, :cond_16

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/ctc/wstx/dtd/SeqContentSpec$Validator;->mStep:I

    invoke-direct {p0, v1}, Lcom/ctc/wstx/dtd/SeqContentSpec$Validator;->expElem(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "; got end element"

    invoke-static {v0, v1, v2}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_16
    iget-char v0, p0, Lcom/ctc/wstx/dtd/SeqContentSpec$Validator;->mArity:C

    const/16 v1, 0x20

    const/4 v2, 0x0

    if-eq v0, v1, :cond_33

    const/16 v1, 0x3f

    if-eq v0, v1, :cond_32

    const/16 v1, 0x2a

    if-eq v0, v1, :cond_32

    const/16 v1, 0x2b

    if-ne v0, v1, :cond_2a

    goto :goto_33

    :cond_2a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Internal error"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_32
    return-object v2

    :cond_33
    :goto_33
    iget v0, p0, Lcom/ctc/wstx/dtd/SeqContentSpec$Validator;->mRounds:I

    if-lez v0, :cond_38

    return-object v2

    :cond_38
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Expected sequence ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ctc/wstx/dtd/SeqContentSpec$Validator;->mNames:[Lcom/ctc/wstx/util/PrefixedName;

    invoke-static {v1}, Lcom/ctc/wstx/dtd/SeqContentSpec$Validator;->concatNames([Lcom/ctc/wstx/util/PrefixedName;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "); got end element"

    invoke-static {v0, v1, v2}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public newInstance()Lcom/ctc/wstx/dtd/StructValidator;
    .registers 4

    new-instance v0, Lcom/ctc/wstx/dtd/SeqContentSpec$Validator;

    iget-char v1, p0, Lcom/ctc/wstx/dtd/SeqContentSpec$Validator;->mArity:C

    iget-object v2, p0, Lcom/ctc/wstx/dtd/SeqContentSpec$Validator;->mNames:[Lcom/ctc/wstx/util/PrefixedName;

    invoke-direct {v0, v1, v2}, Lcom/ctc/wstx/dtd/SeqContentSpec$Validator;-><init>(C[Lcom/ctc/wstx/util/PrefixedName;)V

    return-object v0
.end method

.method public tryToValidate(Lcom/ctc/wstx/util/PrefixedName;)Ljava/lang/String;
    .registers 6

    iget v0, p0, Lcom/ctc/wstx/dtd/SeqContentSpec$Validator;->mStep:I

    const/4 v1, 0x1

    if-nez v0, :cond_27

    iget v2, p0, Lcom/ctc/wstx/dtd/SeqContentSpec$Validator;->mRounds:I

    if-ne v2, v1, :cond_27

    iget-char v2, p0, Lcom/ctc/wstx/dtd/SeqContentSpec$Validator;->mArity:C

    const/16 v3, 0x3f

    if-eq v2, v3, :cond_13

    const/16 v3, 0x20

    if-ne v2, v3, :cond_27

    :cond_13
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "was not expecting any more elements in the sequence ("

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/dtd/SeqContentSpec$Validator;->mNames:[Lcom/ctc/wstx/util/PrefixedName;

    invoke-static {v0}, Lcom/ctc/wstx/dtd/SeqContentSpec$Validator;->concatNames([Lcom/ctc/wstx/util/PrefixedName;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ")"

    invoke-static {p1, v0, v1}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_27
    iget-object v2, p0, Lcom/ctc/wstx/dtd/SeqContentSpec$Validator;->mNames:[Lcom/ctc/wstx/util/PrefixedName;

    aget-object v0, v2, v0

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/util/PrefixedName;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_38

    iget p1, p0, Lcom/ctc/wstx/dtd/SeqContentSpec$Validator;->mStep:I

    invoke-direct {p0, p1}, Lcom/ctc/wstx/dtd/SeqContentSpec$Validator;->expElem(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_38
    iget p1, p0, Lcom/ctc/wstx/dtd/SeqContentSpec$Validator;->mStep:I

    add-int/2addr p1, v1

    iput p1, p0, Lcom/ctc/wstx/dtd/SeqContentSpec$Validator;->mStep:I

    iget-object v0, p0, Lcom/ctc/wstx/dtd/SeqContentSpec$Validator;->mNames:[Lcom/ctc/wstx/util/PrefixedName;

    array-length v0, v0

    if-ne p1, v0, :cond_4a

    iget p1, p0, Lcom/ctc/wstx/dtd/SeqContentSpec$Validator;->mRounds:I

    add-int/2addr p1, v1

    iput p1, p0, Lcom/ctc/wstx/dtd/SeqContentSpec$Validator;->mRounds:I

    const/4 p1, 0x0

    iput p1, p0, Lcom/ctc/wstx/dtd/SeqContentSpec$Validator;->mStep:I

    :cond_4a
    const/4 p1, 0x0

    return-object p1
.end method
