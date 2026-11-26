###### Class com.ctc.wstx.shaded.msv_core.scanner.dtd.SimpleHashtable (com.ctc.wstx.shaded.msv_core.scanner.dtd.SimpleHashtable)
.class final Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Enumeration;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Enumeration<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# static fields
.field private static final loadFactor:F = 0.75f


# instance fields
.field private count:I

.field private current:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;

.field private currentBucket:I

.field private table:[Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;

.field private threshold:I


# direct methods
.method public constructor <init>()V
    .registers 2

    const/16 v0, 0xb

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->current:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;

    const/4 v0, 0x0

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->currentBucket:I

    if-ltz p1, :cond_1b

    if-nez p1, :cond_e

    const/4 p1, 0x1

    :cond_e
    new-array v0, p1, [Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->table:[Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;

    int-to-float p1, p1

    const/high16 v0, 0x3f400000    # 0.75f

    mul-float p1, p1, v0

    float-to-int p1, p1

    iput p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->threshold:I

    return-void

    :cond_1b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Illegal Capacity: "

    invoke-static {p1, v1}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private rehash()V
    .registers 9

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->table:[Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;

    array-length v1, v0

    mul-int/lit8 v2, v1, 0x2

    add-int/lit8 v2, v2, 0x1

    new-array v3, v2, [Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;

    int-to-float v4, v2

    const/high16 v5, 0x3f400000    # 0.75f

    mul-float v4, v4, v5

    float-to-int v4, v4

    iput v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->threshold:I

    iput-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->table:[Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;

    :goto_13
    add-int/lit8 v4, v1, -0x1

    if-lez v1, :cond_2e

    aget-object v1, v0, v4

    :goto_19
    if-eqz v1, :cond_2c

    iget-object v5, v1, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;->next:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;

    iget v6, v1, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;->hash:I

    const v7, 0x7fffffff

    and-int/2addr v6, v7

    rem-int/2addr v6, v2

    aget-object v7, v3, v6

    iput-object v7, v1, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;->next:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;

    aput-object v1, v3, v6

    move-object v1, v5

    goto :goto_19

    :cond_2c
    move v1, v4

    goto :goto_13

    :cond_2e
    return-void
.end method


# virtual methods
.method public clear()V
    .registers 5

    const/4 v0, 0x0

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->count:I

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->currentBucket:I

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->current:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;

    :goto_8
    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->table:[Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;

    array-length v3, v2

    if-ge v0, v3, :cond_12

    aput-object v1, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    :cond_12
    return-void
.end method

.method public get(Ljava/lang/String;)Ljava/lang/Object;
    .registers 6

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->table:[Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    const v2, 0x7fffffff

    and-int/2addr v2, v1

    array-length v3, v0

    rem-int/2addr v2, v3

    aget-object v0, v0, v2

    :goto_e
    if-eqz v0, :cond_1e

    iget v2, v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;->hash:I

    if-ne v2, v1, :cond_1b

    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;->key:Ljava/lang/Object;

    if-ne v2, p1, :cond_1b

    iget-object p1, v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;->value:Ljava/lang/Object;

    return-object p1

    :cond_1b
    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;->next:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;

    goto :goto_e

    :cond_1e
    const/4 p1, 0x0

    return-object p1
.end method

.method public getNonInterned(Ljava/lang/String;)Ljava/lang/Object;
    .registers 6

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->table:[Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    const v2, 0x7fffffff

    and-int/2addr v2, v1

    array-length v3, v0

    rem-int/2addr v2, v3

    aget-object v0, v0, v2

    :goto_e
    if-eqz v0, :cond_22

    iget v2, v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;->hash:I

    if-ne v2, v1, :cond_1f

    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;->key:Ljava/lang/Object;

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1f

    iget-object p1, v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;->value:Ljava/lang/Object;

    return-object p1

    :cond_1f
    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;->next:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;

    goto :goto_e

    :cond_22
    const/4 p1, 0x0

    return-object p1
.end method

.method public hasMoreElements()Z
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->current:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;

    const/4 v1, 0x1

    if-eqz v0, :cond_6

    return v1

    :cond_6
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->currentBucket:I

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->table:[Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;

    array-length v3, v2

    if-ge v0, v3, :cond_18

    add-int/lit8 v3, v0, 0x1

    iput v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->currentBucket:I

    aget-object v0, v2, v0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->current:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;

    if-eqz v0, :cond_6

    return v1

    :cond_18
    const/4 v0, 0x0

    return v0
.end method

.method public keys()Ljava/util/Enumeration;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Enumeration<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->currentBucket:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->current:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;

    return-object p0
.end method

.method public nextElement()Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->current:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;

    if-eqz v0, :cond_b

    iget-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;->key:Ljava/lang/Object;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;->next:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->current:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;

    return-object v1

    :cond_b
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->table:[Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    const v2, 0x7fffffff

    and-int/2addr v2, v1

    array-length v3, v0

    rem-int v3, v2, v3

    aget-object v4, v0, v3

    :goto_12
    if-eqz v4, :cond_24

    iget v5, v4, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;->hash:I

    if-ne v5, v1, :cond_21

    iget-object v5, v4, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;->key:Ljava/lang/Object;

    if-ne v5, p1, :cond_21

    iget-object p1, v4, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;->value:Ljava/lang/Object;

    iput-object p2, v4, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;->value:Ljava/lang/Object;

    return-object p1

    :cond_21
    iget-object v4, v4, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;->next:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;

    goto :goto_12

    :cond_24
    iget v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->count:I

    iget v5, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->threshold:I

    if-lt v4, v5, :cond_32

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->rehash()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->table:[Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;

    array-length v3, v0

    rem-int v3, v2, v3

    :cond_32
    new-instance v2, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;

    aget-object v4, v0, v3

    invoke-direct {v2, v1, p1, p2, v4}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;-><init>(ILjava/lang/Object;Ljava/lang/Object;Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;)V

    aput-object v2, v0, v3

    iget p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->count:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->count:I

    const/4 p1, 0x0

    return-object p1
.end method

.method public size()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable;->count:I

    return v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.scanner.dtd.SimpleHashtable.Entry (com.ctc.wstx.shaded.msv_core.scanner.dtd.SimpleHashtable$Entry)
.class Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Entry"
.end annotation


# instance fields
.field hash:I

.field key:Ljava/lang/Object;

.field next:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;

.field value:Ljava/lang/Object;


# direct methods
.method public constructor <init>(ILjava/lang/Object;Ljava/lang/Object;Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;->hash:I

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;->key:Ljava/lang/Object;

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;->value:Ljava/lang/Object;

    iput-object p4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;->next:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/SimpleHashtable$Entry;

    return-void
.end method
