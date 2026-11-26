###### Class com.ctc.wstx.dtd.LargePrefixedNameSet (com.ctc.wstx.dtd.LargePrefixedNameSet)
.class public final Lcom/ctc/wstx/dtd/LargePrefixedNameSet;
.super Lcom/ctc/wstx/dtd/PrefixedNameSet;


# static fields
.field static final MIN_HASH_AREA:I = 0x8


# instance fields
.field final mBuckets:[Lcom/ctc/wstx/dtd/LargePrefixedNameSet$Bucket;

.field final mNames:[Lcom/ctc/wstx/util/PrefixedName;

.field final mNsAware:Z


# direct methods
.method public constructor <init>(Z[Lcom/ctc/wstx/util/PrefixedName;)V
    .registers 12

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/PrefixedNameSet;-><init>()V

    iput-boolean p1, p0, Lcom/ctc/wstx/dtd/LargePrefixedNameSet;->mNsAware:Z

    array-length p1, p2

    add-int/lit8 v0, p1, 0x7

    shr-int/lit8 v0, v0, 0x3

    add-int/2addr v0, p1

    const/16 v1, 0x8

    :goto_d
    if-ge v1, v0, :cond_11

    add-int/2addr v1, v1

    goto :goto_d

    :cond_11
    new-array v0, v1, [Lcom/ctc/wstx/util/PrefixedName;

    iput-object v0, p0, Lcom/ctc/wstx/dtd/LargePrefixedNameSet;->mNames:[Lcom/ctc/wstx/util/PrefixedName;

    add-int/lit8 v0, v1, -0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v4, v2

    :goto_1a
    if-ge v3, p1, :cond_42

    aget-object v5, p2, v3

    invoke-virtual {v5}, Lcom/ctc/wstx/util/PrefixedName;->hashCode()I

    move-result v6

    and-int/2addr v6, v0

    iget-object v7, p0, Lcom/ctc/wstx/dtd/LargePrefixedNameSet;->mNames:[Lcom/ctc/wstx/util/PrefixedName;

    aget-object v8, v7, v6

    if-nez v8, :cond_2c

    aput-object v5, v7, v6

    goto :goto_3f

    :cond_2c
    shr-int/lit8 v6, v6, 0x2

    if-nez v4, :cond_36

    shr-int/lit8 v4, v1, 0x2

    new-array v4, v4, [Lcom/ctc/wstx/dtd/LargePrefixedNameSet$Bucket;

    move-object v7, v2

    goto :goto_38

    :cond_36
    aget-object v7, v4, v6

    :goto_38
    new-instance v8, Lcom/ctc/wstx/dtd/LargePrefixedNameSet$Bucket;

    invoke-direct {v8, v5, v7}, Lcom/ctc/wstx/dtd/LargePrefixedNameSet$Bucket;-><init>(Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/dtd/LargePrefixedNameSet$Bucket;)V

    aput-object v8, v4, v6

    :goto_3f
    add-int/lit8 v3, v3, 0x1

    goto :goto_1a

    :cond_42
    iput-object v4, p0, Lcom/ctc/wstx/dtd/LargePrefixedNameSet;->mBuckets:[Lcom/ctc/wstx/dtd/LargePrefixedNameSet$Bucket;

    return-void
.end method


# virtual methods
.method public appendNames(Ljava/lang/StringBuilder;Ljava/lang/String;)V
    .registers 8

    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_7
    iget-object v3, p0, Lcom/ctc/wstx/dtd/LargePrefixedNameSet;->mNames:[Lcom/ctc/wstx/util/PrefixedName;

    array-length v4, v3

    if-ge v2, v4, :cond_16

    aget-object v3, v3, v2

    if-eqz v3, :cond_13

    invoke-virtual {v0, v3}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    :cond_13
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_16
    iget-object v2, p0, Lcom/ctc/wstx/dtd/LargePrefixedNameSet;->mBuckets:[Lcom/ctc/wstx/dtd/LargePrefixedNameSet$Bucket;

    if-eqz v2, :cond_37

    const/4 v2, 0x0

    :goto_1b
    iget-object v3, p0, Lcom/ctc/wstx/dtd/LargePrefixedNameSet;->mNames:[Lcom/ctc/wstx/util/PrefixedName;

    array-length v3, v3

    shr-int/lit8 v3, v3, 0x2

    if-ge v2, v3, :cond_37

    iget-object v3, p0, Lcom/ctc/wstx/dtd/LargePrefixedNameSet;->mBuckets:[Lcom/ctc/wstx/dtd/LargePrefixedNameSet$Bucket;

    aget-object v3, v3, v2

    :goto_26
    if-eqz v3, :cond_34

    invoke-virtual {v3}, Lcom/ctc/wstx/dtd/LargePrefixedNameSet$Bucket;->getName()Lcom/ctc/wstx/util/PrefixedName;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    invoke-virtual {v3}, Lcom/ctc/wstx/dtd/LargePrefixedNameSet$Bucket;->getNext()Lcom/ctc/wstx/dtd/LargePrefixedNameSet$Bucket;

    move-result-object v3

    goto :goto_26

    :cond_34
    add-int/lit8 v2, v2, 0x1

    goto :goto_1b

    :cond_37
    invoke-virtual {v0}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v2, 0x1

    :goto_3c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_57

    if-eqz v2, :cond_46

    const/4 v2, 0x0

    goto :goto_49

    :cond_46
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_49
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/ctc/wstx/util/PrefixedName;

    invoke-virtual {v3}, Lcom/ctc/wstx/util/PrefixedName;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3c

    :cond_57
    return-void
.end method

.method public contains(Lcom/ctc/wstx/util/PrefixedName;)Z
    .registers 6

    iget-object v0, p0, Lcom/ctc/wstx/dtd/LargePrefixedNameSet;->mNames:[Lcom/ctc/wstx/util/PrefixedName;

    invoke-virtual {p1}, Lcom/ctc/wstx/util/PrefixedName;->hashCode()I

    move-result v1

    array-length v2, v0

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    and-int/2addr v1, v2

    aget-object v0, v0, v1

    if-eqz v0, :cond_15

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/util/PrefixedName;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    return v3

    :cond_15
    iget-object v0, p0, Lcom/ctc/wstx/dtd/LargePrefixedNameSet;->mBuckets:[Lcom/ctc/wstx/dtd/LargePrefixedNameSet$Bucket;

    if-eqz v0, :cond_2f

    shr-int/lit8 v1, v1, 0x2

    aget-object v0, v0, v1

    :goto_1d
    if-eqz v0, :cond_2f

    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/LargePrefixedNameSet$Bucket;->getName()Lcom/ctc/wstx/util/PrefixedName;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/util/PrefixedName;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2a

    return v3

    :cond_2a
    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/LargePrefixedNameSet$Bucket;->getNext()Lcom/ctc/wstx/dtd/LargePrefixedNameSet$Bucket;

    move-result-object v0

    goto :goto_1d

    :cond_2f
    const/4 p1, 0x0

    return p1
.end method

.method public hasMultiple()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

###### Class com.ctc.wstx.dtd.LargePrefixedNameSet.Bucket (com.ctc.wstx.dtd.LargePrefixedNameSet$Bucket)
.class final Lcom/ctc/wstx/dtd/LargePrefixedNameSet$Bucket;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Bucket"
.end annotation


# instance fields
.field final mName:Lcom/ctc/wstx/util/PrefixedName;

.field final mNext:Lcom/ctc/wstx/dtd/LargePrefixedNameSet$Bucket;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/dtd/LargePrefixedNameSet$Bucket;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/dtd/LargePrefixedNameSet$Bucket;->mName:Lcom/ctc/wstx/util/PrefixedName;

    iput-object p2, p0, Lcom/ctc/wstx/dtd/LargePrefixedNameSet$Bucket;->mNext:Lcom/ctc/wstx/dtd/LargePrefixedNameSet$Bucket;

    return-void
.end method


# virtual methods
.method public getName()Lcom/ctc/wstx/util/PrefixedName;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/dtd/LargePrefixedNameSet$Bucket;->mName:Lcom/ctc/wstx/util/PrefixedName;

    return-object v0
.end method

.method public getNext()Lcom/ctc/wstx/dtd/LargePrefixedNameSet$Bucket;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/dtd/LargePrefixedNameSet$Bucket;->mNext:Lcom/ctc/wstx/dtd/LargePrefixedNameSet$Bucket;

    return-object v0
.end method
