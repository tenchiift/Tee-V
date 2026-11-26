###### Class wb.r (wb.r)
.class public final Lwb/r;
.super Ljava/lang/Object;

# interfaces
.implements Lxb/b;


# static fields
.field public static final a:Lwb/r;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lwb/r;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lwb/r;->a:Lwb/r;

    return-void
.end method


# virtual methods
.method public final a(I[BI)Ljava/util/LinkedHashSet;
    .registers 9

    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    if-lez p3, :cond_72

    new-instance v1, Lwb/l;

    invoke-direct {v1, p2, p1}, Lwb/l;-><init>([BI)V

    add-int/2addr p1, p3

    :goto_d
    iget p2, v1, Lwb/l;->c:I

    if-ge p2, p1, :cond_67

    iget-object p3, v1, Lwb/l;->b:[B

    add-int/lit8 v2, p2, 0x1

    iput v2, v1, Lwb/l;->c:I

    aget-byte v3, p3, p2

    shr-int/lit8 v4, v3, 0x7

    if-nez v4, :cond_1e

    goto :goto_5f

    :cond_1e
    and-int/lit8 v3, v3, 0x7f

    add-int/lit8 v4, p2, 0x2

    iput v4, v1, Lwb/l;->c:I

    aget-byte v2, p3, v2

    shl-int/lit8 v2, v2, 0x7

    or-int/2addr v3, v2

    shr-int/lit8 v2, v3, 0xe

    if-nez v2, :cond_2e

    goto :goto_5f

    :cond_2e
    and-int/lit16 v2, v3, 0x3fff

    add-int/lit8 v3, p2, 0x3

    iput v3, v1, Lwb/l;->c:I

    aget-byte v4, p3, v4

    shl-int/lit8 v4, v4, 0xe

    or-int/2addr v2, v4

    shr-int/lit8 v4, v2, 0x15

    if-nez v4, :cond_3f

    move v3, v2

    goto :goto_5f

    :cond_3f
    const v4, 0x1fffff

    and-int/2addr v2, v4

    add-int/lit8 v4, p2, 0x4

    iput v4, v1, Lwb/l;->c:I

    aget-byte v3, p3, v3

    shl-int/lit8 v3, v3, 0x15

    or-int/2addr v3, v2

    shr-int/lit8 v2, v3, 0x1c

    if-nez v2, :cond_51

    goto :goto_5f

    :cond_51
    const v2, 0xfffffff

    and-int/2addr v2, v3

    add-int/lit8 p2, p2, 0x5

    iput p2, v1, Lwb/l;->c:I

    aget-byte p2, p3, v4

    shl-int/lit8 p2, p2, 0x1c

    or-int v3, v2, p2

    :goto_5f
    invoke-virtual {v1, v3}, Lwb/l;->g(I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_67
    if-ne p2, p1, :cond_6a

    goto :goto_72

    :cond_6a
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Invalid String set"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_72
    :goto_72
    return-object v0
.end method

.method public final b(Ljava/lang/Object;)[B
    .registers 12

    check-cast p1, Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    new-array p1, v1, [B

    return-object p1

    :cond_c
    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v0

    new-array v2, v0, [I

    new-array v3, v0, [Ljava/lang/String;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_1a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_55

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-nez v6, :cond_2e

    add-int/lit8 v4, v4, 0x5

    const/4 v6, -0x1

    aput v6, v2, v5

    goto :goto_52

    :cond_2e
    invoke-static {v6}, Lwb/l;->i(Ljava/lang/String;)I

    move-result v7

    aput-object v6, v3, v5

    aput v7, v2, v5

    shr-int/lit8 v6, v7, 0x7

    if-nez v6, :cond_3c

    const/4 v6, 0x1

    goto :goto_4f

    :cond_3c
    shr-int/lit8 v6, v7, 0xe

    if-nez v6, :cond_42

    const/4 v6, 0x2

    goto :goto_4f

    :cond_42
    shr-int/lit8 v6, v7, 0x15

    if-nez v6, :cond_48

    const/4 v6, 0x3

    goto :goto_4f

    :cond_48
    shr-int/lit8 v6, v7, 0x1c

    if-nez v6, :cond_4e

    const/4 v6, 0x4

    goto :goto_4f

    :cond_4e
    const/4 v6, 0x5

    :goto_4f
    add-int/2addr v6, v7

    add-int/2addr v6, v4

    move v4, v6

    :goto_52
    add-int/lit8 v5, v5, 0x1

    goto :goto_1a

    :cond_55
    new-instance p1, Lwb/l;

    invoke-direct {p1, v4}, Lwb/l;-><init>(I)V

    :goto_5a
    if-ge v1, v0, :cond_87

    aget v4, v2, v1

    iget v5, p1, Lwb/l;->c:I

    move v6, v4

    :goto_61
    and-int/lit8 v7, v6, -0x80

    if-eqz v7, :cond_74

    iget-object v7, p1, Lwb/l;->b:[B

    add-int/lit8 v8, v5, 0x1

    and-int/lit8 v9, v6, 0x7f

    or-int/lit16 v9, v9, 0x80

    int-to-byte v9, v9

    aput-byte v9, v7, v5

    ushr-int/lit8 v6, v6, 0x7

    move v5, v8

    goto :goto_61

    :cond_74
    iget-object v7, p1, Lwb/l;->b:[B

    add-int/lit8 v8, v5, 0x1

    int-to-byte v6, v6

    aput-byte v6, v7, v5

    iput v8, p1, Lwb/l;->c:I

    if-ltz v4, :cond_84

    aget-object v4, v3, v1

    invoke-virtual {p1, v4}, Lwb/l;->o(Ljava/lang/String;)V

    :cond_84
    add-int/lit8 v1, v1, 0x1

    goto :goto_5a

    :cond_87
    iget-object p1, p1, Lwb/l;->b:[B

    return-object p1
.end method
