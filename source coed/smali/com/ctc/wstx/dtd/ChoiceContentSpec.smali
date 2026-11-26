###### Class com.ctc.wstx.dtd.ChoiceContentSpec (com.ctc.wstx.dtd.ChoiceContentSpec)
.class public Lcom/ctc/wstx/dtd/ChoiceContentSpec;
.super Lcom/ctc/wstx/dtd/ContentSpec;


# instance fields
.field final mContentSpecs:[Lcom/ctc/wstx/dtd/ContentSpec;

.field final mHasMixed:Z

.field final mNsAware:Z


# direct methods
.method private constructor <init>(ZCZLjava/util/Collection;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZCZ",
            "Ljava/util/Collection<",
            "Lcom/ctc/wstx/dtd/ContentSpec;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0, p2}, Lcom/ctc/wstx/dtd/ContentSpec;-><init>(C)V

    iput-boolean p1, p0, Lcom/ctc/wstx/dtd/ChoiceContentSpec;->mNsAware:Z

    iput-boolean p3, p0, Lcom/ctc/wstx/dtd/ChoiceContentSpec;->mHasMixed:Z

    invoke-interface {p4}, Ljava/util/Collection;->size()I

    move-result p1

    new-array p1, p1, [Lcom/ctc/wstx/dtd/ContentSpec;

    iput-object p1, p0, Lcom/ctc/wstx/dtd/ChoiceContentSpec;->mContentSpecs:[Lcom/ctc/wstx/dtd/ContentSpec;

    invoke-interface {p4, p1}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>(ZCZ[Lcom/ctc/wstx/dtd/ContentSpec;)V
    .registers 5

    invoke-direct {p0, p2}, Lcom/ctc/wstx/dtd/ContentSpec;-><init>(C)V

    iput-boolean p1, p0, Lcom/ctc/wstx/dtd/ChoiceContentSpec;->mNsAware:Z

    iput-boolean p3, p0, Lcom/ctc/wstx/dtd/ChoiceContentSpec;->mHasMixed:Z

    iput-object p4, p0, Lcom/ctc/wstx/dtd/ChoiceContentSpec;->mContentSpecs:[Lcom/ctc/wstx/dtd/ContentSpec;

    return-void
.end method

.method public static constructChoice(ZCLjava/util/Collection;)Lcom/ctc/wstx/dtd/ChoiceContentSpec;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZC",
            "Ljava/util/Collection<",
            "Lcom/ctc/wstx/dtd/ContentSpec;",
            ">;)",
            "Lcom/ctc/wstx/dtd/ChoiceContentSpec;"
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/dtd/ChoiceContentSpec;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1, p2}, Lcom/ctc/wstx/dtd/ChoiceContentSpec;-><init>(ZCZLjava/util/Collection;)V

    return-object v0
.end method

.method public static constructMixed(ZLjava/util/Collection;)Lcom/ctc/wstx/dtd/ChoiceContentSpec;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/Collection<",
            "Lcom/ctc/wstx/dtd/ContentSpec;",
            ">;)",
            "Lcom/ctc/wstx/dtd/ChoiceContentSpec;"
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/dtd/ChoiceContentSpec;

    const/16 v1, 0x2a

    const/4 v2, 0x1

    invoke-direct {v0, p0, v1, v2, p1}, Lcom/ctc/wstx/dtd/ChoiceContentSpec;-><init>(ZCZLjava/util/Collection;)V

    return-object v0
.end method

.method public static namesetFromSpecs(Z[Lcom/ctc/wstx/dtd/ContentSpec;)Lcom/ctc/wstx/dtd/PrefixedNameSet;
    .registers 6

    array-length v0, p1

    new-array v1, v0, [Lcom/ctc/wstx/util/PrefixedName;

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v0, :cond_13

    aget-object v3, p1, v2

    check-cast v3, Lcom/ctc/wstx/dtd/TokenContentSpec;

    invoke-virtual {v3}, Lcom/ctc/wstx/dtd/TokenContentSpec;->getName()Lcom/ctc/wstx/util/PrefixedName;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_13
    const/4 p1, 0x5

    if-ge v0, p1, :cond_1c

    new-instance p1, Lcom/ctc/wstx/dtd/SmallPrefixedNameSet;

    invoke-direct {p1, p0, v1}, Lcom/ctc/wstx/dtd/SmallPrefixedNameSet;-><init>(Z[Lcom/ctc/wstx/util/PrefixedName;)V

    return-object p1

    :cond_1c
    new-instance p1, Lcom/ctc/wstx/dtd/LargePrefixedNameSet;

    invoke-direct {p1, p0, v1}, Lcom/ctc/wstx/dtd/LargePrefixedNameSet;-><init>(Z[Lcom/ctc/wstx/util/PrefixedName;)V

    return-object p1
.end method


# virtual methods
.method public getSimpleValidator()Lcom/ctc/wstx/dtd/StructValidator;
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/dtd/ChoiceContentSpec;->mContentSpecs:[Lcom/ctc/wstx/dtd/ContentSpec;

    array-length v1, v0

    iget-boolean v2, p0, Lcom/ctc/wstx/dtd/ChoiceContentSpec;->mHasMixed:Z

    if-eqz v2, :cond_9

    move v2, v1

    goto :goto_18

    :cond_9
    const/4 v2, 0x0

    :goto_a
    if-ge v2, v1, :cond_18

    aget-object v3, v0, v2

    invoke-virtual {v3}, Lcom/ctc/wstx/dtd/ContentSpec;->isLeaf()Z

    move-result v3

    if-nez v3, :cond_15

    goto :goto_18

    :cond_15
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_18
    :goto_18
    if-ne v2, v1, :cond_28

    iget-boolean v1, p0, Lcom/ctc/wstx/dtd/ChoiceContentSpec;->mNsAware:Z

    invoke-static {v1, v0}, Lcom/ctc/wstx/dtd/ChoiceContentSpec;->namesetFromSpecs(Z[Lcom/ctc/wstx/dtd/ContentSpec;)Lcom/ctc/wstx/dtd/PrefixedNameSet;

    move-result-object v0

    new-instance v1, Lcom/ctc/wstx/dtd/ChoiceContentSpec$Validator;

    iget-char v2, p0, Lcom/ctc/wstx/dtd/ContentSpec;->mArity:C

    invoke-direct {v1, v2, v0}, Lcom/ctc/wstx/dtd/ChoiceContentSpec$Validator;-><init>(CLcom/ctc/wstx/dtd/PrefixedNameSet;)V

    return-object v1

    :cond_28
    const/4 v0, 0x0

    return-object v0
.end method

.method public rewrite()Lcom/ctc/wstx/dtd/ModelNode;
    .registers 6

    iget-object v0, p0, Lcom/ctc/wstx/dtd/ChoiceContentSpec;->mContentSpecs:[Lcom/ctc/wstx/dtd/ContentSpec;

    array-length v1, v0

    new-array v2, v1, [Lcom/ctc/wstx/dtd/ModelNode;

    const/4 v3, 0x0

    :goto_6
    if-ge v3, v1, :cond_13

    aget-object v4, v0, v3

    invoke-virtual {v4}, Lcom/ctc/wstx/dtd/ContentSpec;->rewrite()Lcom/ctc/wstx/dtd/ModelNode;

    move-result-object v4

    aput-object v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    :cond_13
    new-instance v0, Lcom/ctc/wstx/dtd/ChoiceModel;

    invoke-direct {v0, v2}, Lcom/ctc/wstx/dtd/ChoiceModel;-><init>([Lcom/ctc/wstx/dtd/ModelNode;)V

    iget-char v1, p0, Lcom/ctc/wstx/dtd/ContentSpec;->mArity:C

    const/16 v2, 0x2a

    if-ne v1, v2, :cond_24

    new-instance v1, Lcom/ctc/wstx/dtd/StarModel;

    invoke-direct {v1, v0}, Lcom/ctc/wstx/dtd/StarModel;-><init>(Lcom/ctc/wstx/dtd/ModelNode;)V

    return-object v1

    :cond_24
    const/16 v2, 0x3f

    if-ne v1, v2, :cond_2e

    new-instance v1, Lcom/ctc/wstx/dtd/OptionalModel;

    invoke-direct {v1, v0}, Lcom/ctc/wstx/dtd/OptionalModel;-><init>(Lcom/ctc/wstx/dtd/ModelNode;)V

    return-object v1

    :cond_2e
    const/16 v2, 0x2b

    if-ne v1, v2, :cond_41

    new-instance v1, Lcom/ctc/wstx/dtd/ConcatModel;

    new-instance v2, Lcom/ctc/wstx/dtd/StarModel;

    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/ChoiceModel;->cloneModel()Lcom/ctc/wstx/dtd/ModelNode;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/ctc/wstx/dtd/StarModel;-><init>(Lcom/ctc/wstx/dtd/ModelNode;)V

    invoke-direct {v1, v0, v2}, Lcom/ctc/wstx/dtd/ConcatModel;-><init>(Lcom/ctc/wstx/dtd/ModelNode;Lcom/ctc/wstx/dtd/ModelNode;)V

    return-object v1

    :cond_41
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v1, p0, Lcom/ctc/wstx/dtd/ChoiceContentSpec;->mHasMixed:Z

    if-eqz v1, :cond_f

    const-string v1, "(#PCDATA | "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_14

    :cond_f
    const/16 v1, 0x28

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_14
    const/4 v1, 0x0

    :goto_15
    iget-object v2, p0, Lcom/ctc/wstx/dtd/ChoiceContentSpec;->mContentSpecs:[Lcom/ctc/wstx/dtd/ContentSpec;

    array-length v2, v2

    if-ge v1, v2, :cond_2f

    if-lez v1, :cond_21

    const-string v2, " | "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_21
    iget-object v2, p0, Lcom/ctc/wstx/dtd/ChoiceContentSpec;->mContentSpecs:[Lcom/ctc/wstx/dtd/ContentSpec;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_15

    :cond_2f
    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-char v1, p0, Lcom/ctc/wstx/dtd/ContentSpec;->mArity:C

    const/16 v2, 0x20

    if-eq v1, v2, :cond_3d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_3d
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.ctc.wstx.dtd.ChoiceContentSpec.Validator (com.ctc.wstx.dtd.ChoiceContentSpec$Validator)
.class final Lcom/ctc/wstx/dtd/ChoiceContentSpec$Validator;
.super Lcom/ctc/wstx/dtd/StructValidator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Validator"
.end annotation


# instance fields
.field final mArity:C

.field mCount:I

.field final mNames:Lcom/ctc/wstx/dtd/PrefixedNameSet;


# direct methods
.method public constructor <init>(CLcom/ctc/wstx/dtd/PrefixedNameSet;)V
    .registers 4

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/StructValidator;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/ctc/wstx/dtd/ChoiceContentSpec$Validator;->mCount:I

    iput-char p1, p0, Lcom/ctc/wstx/dtd/ChoiceContentSpec$Validator;->mArity:C

    iput-object p2, p0, Lcom/ctc/wstx/dtd/ChoiceContentSpec$Validator;->mNames:Lcom/ctc/wstx/dtd/PrefixedNameSet;

    return-void
.end method


# virtual methods
.method public fullyValid()Ljava/lang/String;
    .registers 5

    iget-char v0, p0, Lcom/ctc/wstx/dtd/ChoiceContentSpec$Validator;->mArity:C

    const/16 v1, 0x20

    const/16 v2, 0x2b

    const/4 v3, 0x0

    if-eq v0, v1, :cond_17

    const/16 v1, 0x3f

    if-eq v0, v1, :cond_16

    const/16 v1, 0x2a

    if-eq v0, v1, :cond_16

    if-eq v0, v2, :cond_17

    invoke-static {}, Lcom/ctc/wstx/util/ExceptionUtil;->throwGenericInternal()V

    :cond_16
    return-object v3

    :cond_17
    iget v0, p0, Lcom/ctc/wstx/dtd/ChoiceContentSpec$Validator;->mCount:I

    if-lez v0, :cond_1c

    return-object v3

    :cond_1c
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Expected "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-char v1, p0, Lcom/ctc/wstx/dtd/ChoiceContentSpec$Validator;->mArity:C

    if-ne v1, v2, :cond_2a

    const-string v1, "at least"

    goto :goto_2c

    :cond_2a
    const-string v1, ""

    :goto_2c
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " one of elements ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ctc/wstx/dtd/ChoiceContentSpec$Validator;->mNames:Lcom/ctc/wstx/dtd/PrefixedNameSet;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public newInstance()Lcom/ctc/wstx/dtd/StructValidator;
    .registers 4

    iget-char v0, p0, Lcom/ctc/wstx/dtd/ChoiceContentSpec$Validator;->mArity:C

    const/16 v1, 0x2a

    if-ne v0, v1, :cond_7

    return-object p0

    :cond_7
    new-instance v1, Lcom/ctc/wstx/dtd/ChoiceContentSpec$Validator;

    iget-object v2, p0, Lcom/ctc/wstx/dtd/ChoiceContentSpec$Validator;->mNames:Lcom/ctc/wstx/dtd/PrefixedNameSet;

    invoke-direct {v1, v0, v2}, Lcom/ctc/wstx/dtd/ChoiceContentSpec$Validator;-><init>(CLcom/ctc/wstx/dtd/PrefixedNameSet;)V

    return-object v1
.end method

.method public tryToValidate(Lcom/ctc/wstx/util/PrefixedName;)Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/dtd/ChoiceContentSpec$Validator;->mNames:Lcom/ctc/wstx/dtd/PrefixedNameSet;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/dtd/PrefixedNameSet;->contains(Lcom/ctc/wstx/util/PrefixedName;)Z

    move-result p1

    const-string v0, ""

    const-string v1, " | "

    if-nez p1, :cond_48

    iget-object p1, p0, Lcom/ctc/wstx/dtd/ChoiceContentSpec$Validator;->mNames:Lcom/ctc/wstx/dtd/PrefixedNameSet;

    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/PrefixedNameSet;->hasMultiple()Z

    move-result p1

    if-eqz p1, :cond_2e

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Expected one of ("

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/dtd/ChoiceContentSpec$Validator;->mNames:Lcom/ctc/wstx/dtd/PrefixedNameSet;

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/dtd/PrefixedNameSet;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2e
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Expected <"

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ctc/wstx/dtd/ChoiceContentSpec$Validator;->mNames:Lcom/ctc/wstx/dtd/PrefixedNameSet;

    invoke-virtual {v1, v0}, Lcom/ctc/wstx/dtd/PrefixedNameSet;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ">"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_48
    iget p1, p0, Lcom/ctc/wstx/dtd/ChoiceContentSpec$Validator;->mCount:I

    const/4 v2, 0x1

    add-int/2addr p1, v2

    iput p1, p0, Lcom/ctc/wstx/dtd/ChoiceContentSpec$Validator;->mCount:I

    if-le p1, v2, :cond_96

    iget-char p1, p0, Lcom/ctc/wstx/dtd/ChoiceContentSpec$Validator;->mArity:C

    const/16 v2, 0x3f

    if-eq p1, v2, :cond_5a

    const/16 v2, 0x20

    if-ne p1, v2, :cond_96

    :cond_5a
    iget-object p1, p0, Lcom/ctc/wstx/dtd/ChoiceContentSpec$Validator;->mNames:Lcom/ctc/wstx/dtd/PrefixedNameSet;

    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/PrefixedNameSet;->hasMultiple()Z

    move-result p1

    if-eqz p1, :cond_7c

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Expected $END (already had one of ["

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/dtd/ChoiceContentSpec$Validator;->mNames:Lcom/ctc/wstx/dtd/PrefixedNameSet;

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/dtd/PrefixedNameSet;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "]"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_7c
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Expected $END (already had one <"

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ctc/wstx/dtd/ChoiceContentSpec$Validator;->mNames:Lcom/ctc/wstx/dtd/PrefixedNameSet;

    invoke-virtual {v1, v0}, Lcom/ctc/wstx/dtd/PrefixedNameSet;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ">]"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_96
    const/4 p1, 0x0

    return-object p1
.end method
