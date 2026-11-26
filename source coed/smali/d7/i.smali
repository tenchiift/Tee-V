###### Class d7.i (d7.i)
.class public final Ld7/i;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/util/SparseBooleanArray;


# direct methods
.method public constructor <init>(Landroid/util/SparseBooleanArray;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ld7/i;->a:Landroid/util/SparseBooleanArray;

    return-void
.end method


# virtual methods
.method public final a(I)I
    .registers 4

    iget-object v0, p0, Ld7/i;->a:Landroid/util/SparseBooleanArray;

    invoke-virtual {v0}, Landroid/util/SparseBooleanArray;->size()I

    move-result v1

    invoke-static {p1, v1}, Ld7/a;->c(II)V

    invoke-virtual {v0, p1}, Landroid/util/SparseBooleanArray;->keyAt(I)I

    move-result p1

    return p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 8

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Ld7/i;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Ld7/i;

    iget-object v1, p1, Ld7/i;->a:Landroid/util/SparseBooleanArray;

    sget v3, Ld7/j0;->a:I

    const/16 v4, 0x18

    iget-object v5, p0, Ld7/i;->a:Landroid/util/SparseBooleanArray;

    if-ge v3, v4, :cond_37

    invoke-virtual {v5}, Landroid/util/SparseBooleanArray;->size()I

    move-result v3

    invoke-virtual {v1}, Landroid/util/SparseBooleanArray;->size()I

    move-result v1

    if-eq v3, v1, :cond_21

    return v2

    :cond_21
    const/4 v1, 0x0

    :goto_22
    invoke-virtual {v5}, Landroid/util/SparseBooleanArray;->size()I

    move-result v3

    if-ge v1, v3, :cond_36

    invoke-virtual {p0, v1}, Ld7/i;->a(I)I

    move-result v3

    invoke-virtual {p1, v1}, Ld7/i;->a(I)I

    move-result v4

    if-eq v3, v4, :cond_33

    return v2

    :cond_33
    add-int/lit8 v1, v1, 0x1

    goto :goto_22

    :cond_36
    return v0

    :cond_37
    invoke-virtual {v5, v1}, Landroid/util/SparseBooleanArray;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final hashCode()I
    .registers 5

    sget v0, Ld7/j0;->a:I

    const/16 v1, 0x18

    iget-object v2, p0, Ld7/i;->a:Landroid/util/SparseBooleanArray;

    if-ge v0, v1, :cond_1e

    invoke-virtual {v2}, Landroid/util/SparseBooleanArray;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_d
    invoke-virtual {v2}, Landroid/util/SparseBooleanArray;->size()I

    move-result v3

    if-ge v1, v3, :cond_1d

    mul-int/lit8 v0, v0, 0x1f

    invoke-virtual {p0, v1}, Ld7/i;->a(I)I

    move-result v3

    add-int/2addr v0, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_1d
    return v0

    :cond_1e
    invoke-virtual {v2}, Landroid/util/SparseBooleanArray;->hashCode()I

    move-result v0

    return v0
.end method

###### Class d7.i.a (d7.i$a)
.class public final Ld7/i$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Landroid/util/SparseBooleanArray;

.field public b:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/util/SparseBooleanArray;

    invoke-direct {v0}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object v0, p0, Ld7/i$a;->a:Landroid/util/SparseBooleanArray;

    return-void
.end method


# virtual methods
.method public final a(I)V
    .registers 4

    iget-boolean v0, p0, Ld7/i$a;->b:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    invoke-static {v0}, Ld7/a;->d(Z)V

    iget-object v0, p0, Ld7/i$a;->a:Landroid/util/SparseBooleanArray;

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseBooleanArray;->append(IZ)V

    return-void
.end method

.method public final b()Ld7/i;
    .registers 3

    iget-boolean v0, p0, Ld7/i$a;->b:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    invoke-static {v0}, Ld7/a;->d(Z)V

    iput-boolean v1, p0, Ld7/i$a;->b:Z

    new-instance v0, Ld7/i;

    iget-object v1, p0, Ld7/i$a;->a:Landroid/util/SparseBooleanArray;

    invoke-direct {v0, v1}, Ld7/i;-><init>(Landroid/util/SparseBooleanArray;)V

    return-object v0
.end method
