###### Class y.f (y.f)
.class public final Ly/f;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Ly/f;",
        ">;"
    }
.end annotation


# instance fields
.field public a:Z

.field public b:I

.field public c:I

.field public d:I

.field public e:F

.field public f:Z

.field public final g:[F

.field public final h:[F

.field public i:Ly/f$a;

.field public j:[Ly/b;

.field public k:I

.field public l:I


# direct methods
.method public constructor <init>(Ly/f$a;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Ly/f;->b:I

    iput v0, p0, Ly/f;->c:I

    const/4 v0, 0x0

    iput v0, p0, Ly/f;->d:I

    iput-boolean v0, p0, Ly/f;->f:Z

    const/16 v1, 0x9

    new-array v2, v1, [F

    iput-object v2, p0, Ly/f;->g:[F

    new-array v1, v1, [F

    iput-object v1, p0, Ly/f;->h:[F

    const/16 v1, 0x10

    new-array v1, v1, [Ly/b;

    iput-object v1, p0, Ly/f;->j:[Ly/b;

    iput v0, p0, Ly/f;->k:I

    iput v0, p0, Ly/f;->l:I

    iput-object p1, p0, Ly/f;->i:Ly/f$a;

    return-void
.end method


# virtual methods
.method public final a(Ly/b;)V
    .registers 5

    const/4 v0, 0x0

    :goto_1
    iget v1, p0, Ly/f;->k:I

    if-ge v0, v1, :cond_f

    iget-object v1, p0, Ly/f;->j:[Ly/b;

    aget-object v1, v1, v0

    if-ne v1, p1, :cond_c

    return-void

    :cond_c
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_f
    iget-object v0, p0, Ly/f;->j:[Ly/b;

    array-length v2, v0

    if-lt v1, v2, :cond_1f

    array-length v1, v0

    mul-int/lit8 v1, v1, 0x2

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ly/b;

    iput-object v0, p0, Ly/f;->j:[Ly/b;

    :cond_1f
    iget-object v0, p0, Ly/f;->j:[Ly/b;

    iget v1, p0, Ly/f;->k:I

    aput-object p1, v0, v1

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Ly/f;->k:I

    return-void
.end method

.method public final b(Ly/b;)V
    .registers 6

    iget v0, p0, Ly/f;->k:I

    const/4 v1, 0x0

    :goto_3
    if-ge v1, v0, :cond_23

    iget-object v2, p0, Ly/f;->j:[Ly/b;

    aget-object v2, v2, v1

    if-ne v2, p1, :cond_20

    :goto_b
    add-int/lit8 p1, v0, -0x1

    if-ge v1, p1, :cond_19

    iget-object p1, p0, Ly/f;->j:[Ly/b;

    add-int/lit8 v2, v1, 0x1

    aget-object v3, p1, v2

    aput-object v3, p1, v1

    move v1, v2

    goto :goto_b

    :cond_19
    iget p1, p0, Ly/f;->k:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Ly/f;->k:I

    return-void

    :cond_20
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_23
    return-void
.end method

.method public final c()V
    .registers 7

    sget-object v0, Ly/f$a;->d:Ly/f$a;

    iput-object v0, p0, Ly/f;->i:Ly/f$a;

    const/4 v0, 0x0

    iput v0, p0, Ly/f;->d:I

    const/4 v1, -0x1

    iput v1, p0, Ly/f;->b:I

    iput v1, p0, Ly/f;->c:I

    const/4 v1, 0x0

    iput v1, p0, Ly/f;->e:F

    iput-boolean v0, p0, Ly/f;->f:Z

    iget v2, p0, Ly/f;->k:I

    const/4 v3, 0x0

    :goto_14
    if-ge v3, v2, :cond_1e

    iget-object v4, p0, Ly/f;->j:[Ly/b;

    const/4 v5, 0x0

    aput-object v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_14

    :cond_1e
    iput v0, p0, Ly/f;->k:I

    iput v0, p0, Ly/f;->l:I

    iput-boolean v0, p0, Ly/f;->a:Z

    iget-object v0, p0, Ly/f;->h:[F

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    return-void
.end method

.method public final compareTo(Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Ly/f;

    iget v0, p0, Ly/f;->b:I

    iget p1, p1, Ly/f;->b:I

    sub-int/2addr v0, p1

    return v0
.end method

.method public final d(Ly/d;F)V
    .registers 6

    iput p2, p0, Ly/f;->e:F

    const/4 p2, 0x1

    iput-boolean p2, p0, Ly/f;->f:Z

    iget p2, p0, Ly/f;->k:I

    const/4 v0, -0x1

    iput v0, p0, Ly/f;->c:I

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_c
    if-ge v1, p2, :cond_18

    iget-object v2, p0, Ly/f;->j:[Ly/b;

    aget-object v2, v2, v1

    invoke-virtual {v2, p1, p0, v0}, Ly/b;->h(Ly/d;Ly/f;Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    :cond_18
    iput v0, p0, Ly/f;->k:I

    return-void
.end method

.method public final e(Ly/d;Ly/b;)V
    .registers 7

    iget v0, p0, Ly/f;->k:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v0, :cond_10

    iget-object v3, p0, Ly/f;->j:[Ly/b;

    aget-object v3, v3, v2

    invoke-virtual {v3, p1, p2, v1}, Ly/b;->i(Ly/d;Ly/b;Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_10
    iput v1, p0, Ly/f;->k:I

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Ly/f;->b:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class y.f.a (y.f$a)
.class public final enum Ly/f$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Ly/f$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Ly/f$a;

.field public static final enum b:Ly/f$a;

.field public static final enum c:Ly/f$a;

.field public static final enum d:Ly/f$a;

.field public static final synthetic e:[Ly/f$a;


# direct methods
.method static constructor <clinit>()V
    .registers 11

    new-instance v0, Ly/f$a;

    const-string v1, "UNRESTRICTED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ly/f$a;->a:Ly/f$a;

    new-instance v1, Ly/f$a;

    const-string v3, "CONSTANT"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v3, Ly/f$a;

    const-string v5, "SLACK"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Ly/f$a;->b:Ly/f$a;

    new-instance v5, Ly/f$a;

    const-string v7, "ERROR"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v5, Ly/f$a;->c:Ly/f$a;

    new-instance v7, Ly/f$a;

    const-string v9, "UNKNOWN"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v7, Ly/f$a;->d:Ly/f$a;

    const/4 v9, 0x5

    new-array v9, v9, [Ly/f$a;

    aput-object v0, v9, v2

    aput-object v1, v9, v4

    aput-object v3, v9, v6

    aput-object v5, v9, v8

    aput-object v7, v9, v10

    sput-object v9, Ly/f$a;->e:[Ly/f$a;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Ly/f$a;
    .registers 2

    const-class v0, Ly/f$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ly/f$a;

    return-object p0
.end method

.method public static values()[Ly/f$a;
    .registers 1

    sget-object v0, Ly/f$a;->e:[Ly/f$a;

    invoke-virtual {v0}, [Ly/f$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ly/f$a;

    return-object v0
.end method
