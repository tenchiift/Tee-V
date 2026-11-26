###### Class we.a (we.a)
.class public abstract Lwe/a;
.super Ljava/lang/Object;


# instance fields
.field public final a:I

.field public final b:[I

.field public final c:Lwe/g;

.field public final d:[[S

.field public final e:[S

.field public final f:[S

.field public final g:[S

.field public final h:[S

.field public final i:[[S

.field public final j:[[S

.field public final k:[[S

.field public final l:[S


# direct methods
.method public constructor <init>(I)V
    .registers 20

    move-object/from16 v0, p0

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x4

    new-array v2, v1, [I

    iput-object v2, v0, Lwe/a;->b:[I

    new-instance v2, Lwe/g;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, v0, Lwe/a;->c:Lwe/g;

    const/4 v2, 0x2

    new-array v3, v2, [I

    const/4 v4, 0x1

    const/16 v5, 0x10

    aput v5, v3, v4

    const/4 v6, 0x0

    const/16 v7, 0xc

    aput v7, v3, v6

    sget-object v8, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    invoke-static {v8, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[S

    iput-object v3, v0, Lwe/a;->d:[[S

    new-array v3, v7, [S

    iput-object v3, v0, Lwe/a;->e:[S

    new-array v3, v7, [S

    iput-object v3, v0, Lwe/a;->f:[S

    new-array v3, v7, [S

    iput-object v3, v0, Lwe/a;->g:[S

    new-array v3, v7, [S

    iput-object v3, v0, Lwe/a;->h:[S

    new-array v3, v2, [I

    aput v5, v3, v4

    aput v7, v3, v6

    invoke-static {v8, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[S

    iput-object v3, v0, Lwe/a;->i:[[S

    new-array v3, v2, [I

    const/16 v7, 0x40

    aput v7, v3, v4

    aput v1, v3, v6

    invoke-static {v8, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[S

    iput-object v3, v0, Lwe/a;->j:[[S

    new-array v3, v2, [S

    new-array v7, v2, [S

    new-array v8, v1, [S

    new-array v9, v1, [S

    const/16 v10, 0x8

    new-array v11, v10, [S

    new-array v12, v10, [S

    new-array v13, v5, [S

    new-array v14, v5, [S

    const/16 v15, 0x20

    const/16 v16, 0x4

    new-array v1, v15, [S

    new-array v15, v15, [S

    const/16 v17, 0x2

    const/16 v2, 0xa

    new-array v2, v2, [[S

    aput-object v3, v2, v6

    aput-object v7, v2, v4

    aput-object v8, v2, v17

    const/4 v3, 0x3

    aput-object v9, v2, v3

    aput-object v11, v2, v16

    const/4 v3, 0x5

    aput-object v12, v2, v3

    const/4 v3, 0x6

    aput-object v13, v2, v3

    const/4 v3, 0x7

    aput-object v14, v2, v3

    aput-object v1, v2, v10

    const/16 v1, 0x9

    aput-object v15, v2, v1

    iput-object v2, v0, Lwe/a;->k:[[S

    new-array v1, v5, [S

    iput-object v1, v0, Lwe/a;->l:[S

    shl-int v1, v4, p1

    sub-int/2addr v1, v4

    iput v1, v0, Lwe/a;->a:I

    return-void
.end method


# virtual methods
.method public a()V
    .registers 5

    iget-object v0, p0, Lwe/a;->b:[I

    const/4 v1, 0x0

    aput v1, v0, v1

    const/4 v2, 0x1

    aput v1, v0, v2

    const/4 v2, 0x2

    aput v1, v0, v2

    const/4 v2, 0x3

    aput v1, v0, v2

    iget-object v0, p0, Lwe/a;->c:Lwe/g;

    iput v1, v0, Lwe/g;->a:I

    const/4 v0, 0x0

    :goto_13
    iget-object v2, p0, Lwe/a;->d:[[S

    array-length v3, v2

    if-ge v0, v3, :cond_20

    aget-object v2, v2, v0

    invoke-static {v2}, Lk7/c;->m([S)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_13

    :cond_20
    iget-object v0, p0, Lwe/a;->e:[S

    invoke-static {v0}, Lk7/c;->m([S)V

    iget-object v0, p0, Lwe/a;->f:[S

    invoke-static {v0}, Lk7/c;->m([S)V

    iget-object v0, p0, Lwe/a;->g:[S

    invoke-static {v0}, Lk7/c;->m([S)V

    iget-object v0, p0, Lwe/a;->h:[S

    invoke-static {v0}, Lk7/c;->m([S)V

    const/4 v0, 0x0

    :goto_35
    iget-object v2, p0, Lwe/a;->i:[[S

    array-length v3, v2

    if-ge v0, v3, :cond_42

    aget-object v2, v2, v0

    invoke-static {v2}, Lk7/c;->m([S)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_35

    :cond_42
    const/4 v0, 0x0

    :goto_43
    iget-object v2, p0, Lwe/a;->j:[[S

    array-length v3, v2

    if-ge v0, v3, :cond_50

    aget-object v2, v2, v0

    invoke-static {v2}, Lk7/c;->m([S)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_43

    :cond_50
    :goto_50
    iget-object v0, p0, Lwe/a;->k:[[S

    array-length v2, v0

    if-ge v1, v2, :cond_5d

    aget-object v0, v0, v1

    invoke-static {v0}, Lk7/c;->m([S)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_50

    :cond_5d
    iget-object v0, p0, Lwe/a;->l:[S

    invoke-static {v0}, Lk7/c;->m([S)V

    return-void
.end method

###### Class we.a.AbstractC0382a (we.a$a)
.class public abstract Lwe/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401
    name = "a"
.end annotation


# instance fields
.field public final a:[S

.field public final b:[[S

.field public final c:[[S

.field public final d:[S


# direct methods
.method public constructor <init>()V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    new-array v1, v0, [S

    iput-object v1, p0, Lwe/a$a;->a:[S

    new-array v1, v0, [I

    const/4 v2, 0x1

    const/16 v3, 0x8

    aput v3, v1, v2

    const/4 v4, 0x0

    const/16 v5, 0x10

    aput v5, v1, v4

    sget-object v6, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    invoke-static {v6, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[S

    iput-object v1, p0, Lwe/a$a;->b:[[S

    new-array v0, v0, [I

    aput v3, v0, v2

    aput v5, v0, v4

    invoke-static {v6, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[S

    iput-object v0, p0, Lwe/a$a;->c:[[S

    const/16 v0, 0x100

    new-array v0, v0, [S

    iput-object v0, p0, Lwe/a$a;->d:[S

    return-void
.end method


# virtual methods
.method public a()V
    .registers 5

    iget-object v0, p0, Lwe/a$a;->a:[S

    invoke-static {v0}, Lk7/c;->m([S)V

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_7
    iget-object v2, p0, Lwe/a$a;->b:[[S

    array-length v3, v2

    if-ge v1, v3, :cond_14

    aget-object v2, v2, v1

    invoke-static {v2}, Lk7/c;->m([S)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_14
    :goto_14
    array-length v1, v2

    if-ge v0, v1, :cond_21

    iget-object v1, p0, Lwe/a$a;->c:[[S

    aget-object v1, v1, v0

    invoke-static {v1}, Lk7/c;->m([S)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_14

    :cond_21
    iget-object v0, p0, Lwe/a$a;->d:[S

    invoke-static {v0}, Lk7/c;->m([S)V

    return-void
.end method

###### Class we.a.b (we.a$b)
.class public abstract Lwe/a$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lwe/a$b$a;
    }
.end annotation


# instance fields
.field public final a:I

.field public final b:I


# direct methods
.method public constructor <init>(II)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lwe/a$b;->a:I

    const/4 p1, 0x1

    shl-int p2, p1, p2

    sub-int/2addr p2, p1

    iput p2, p0, Lwe/a$b;->b:I

    return-void
.end method


# virtual methods
.method public final a(II)I
    .registers 5

    iget v0, p0, Lwe/a$b;->a:I

    rsub-int/lit8 v1, v0, 0x8

    shr-int/2addr p1, v1

    iget v1, p0, Lwe/a$b;->b:I

    and-int/2addr p2, v1

    shl-int/2addr p2, v0

    add-int/2addr p1, p2

    return p1
.end method

###### Class we.a.b.AbstractC0383a (we.a$b$a)
.class public abstract Lwe/a$b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401
    name = "a"
.end annotation


# instance fields
.field public final a:[S


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x300

    new-array v0, v0, [S

    iput-object v0, p0, Lwe/a$b$a;->a:[S

    return-void
.end method
