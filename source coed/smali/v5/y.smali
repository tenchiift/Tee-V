###### Class v5.y (v5.y)
.class public final Lv5/y;
.super Ljava/lang/Object;

# interfaces
.implements Lv5/d0;


# instance fields
.field public final a:Lv5/x;

.field public final b:Ld7/x;

.field public c:I

.field public d:I

.field public e:Z

.field public f:Z


# direct methods
.method public constructor <init>(Lv5/x;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv5/y;->a:Lv5/x;

    new-instance p1, Ld7/x;

    const/16 v0, 0x20

    invoke-direct {p1, v0}, Ld7/x;-><init>(I)V

    iput-object p1, p0, Lv5/y;->b:Ld7/x;

    return-void
.end method


# virtual methods
.method public final a(Ld7/g0;Ll5/j;Lv5/d0$c;)V
    .registers 5

    iget-object v0, p0, Lv5/y;->a:Lv5/x;

    invoke-interface {v0, p1, p2, p3}, Lv5/x;->a(Ld7/g0;Ll5/j;Lv5/d0$c;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lv5/y;->f:Z

    return-void
.end method

.method public final b()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lv5/y;->f:Z

    return-void
.end method

.method public final c(ILd7/x;)V
    .registers 14

    const/4 v0, 0x1

    and-int/2addr p1, v0

    const/4 v1, 0x0

    if-eqz p1, :cond_7

    const/4 p1, 0x1

    goto :goto_8

    :cond_7
    const/4 p1, 0x0

    :goto_8
    const/4 v2, -0x1

    if-eqz p1, :cond_13

    invoke-virtual {p2}, Ld7/x;->q()I

    move-result v3

    iget v4, p2, Ld7/x;->b:I

    add-int/2addr v4, v3

    goto :goto_14

    :cond_13
    const/4 v4, -0x1

    :goto_14
    iget-boolean v3, p0, Lv5/y;->f:Z

    if-eqz v3, :cond_23

    if-nez p1, :cond_1c

    goto/16 :goto_eb

    :cond_1c
    iput-boolean v1, p0, Lv5/y;->f:Z

    invoke-virtual {p2, v4}, Ld7/x;->A(I)V

    iput v1, p0, Lv5/y;->d:I

    :cond_23
    :goto_23
    invoke-virtual {p2}, Ld7/x;->a()I

    move-result p1

    if-lez p1, :cond_eb

    iget p1, p0, Lv5/y;->d:I

    const/16 v3, 0xff

    const/4 v4, 0x3

    iget-object v5, p0, Lv5/y;->b:Ld7/x;

    if-ge p1, v4, :cond_95

    if-nez p1, :cond_43

    invoke-virtual {p2}, Ld7/x;->q()I

    move-result p1

    iget v6, p2, Ld7/x;->b:I

    sub-int/2addr v6, v0

    invoke-virtual {p2, v6}, Ld7/x;->A(I)V

    if-ne p1, v3, :cond_43

    iput-boolean v0, p0, Lv5/y;->f:Z

    return-void

    :cond_43
    invoke-virtual {p2}, Ld7/x;->a()I

    move-result p1

    iget v3, p0, Lv5/y;->d:I

    rsub-int/lit8 v3, v3, 0x3

    invoke-static {p1, v3}, Ljava/lang/Math;->min(II)I

    move-result p1

    iget-object v3, v5, Ld7/x;->a:[B

    iget v6, p0, Lv5/y;->d:I

    invoke-virtual {p2, v6, v3, p1}, Ld7/x;->c(I[BI)V

    iget v3, p0, Lv5/y;->d:I

    add-int/2addr v3, p1

    iput v3, p0, Lv5/y;->d:I

    if-ne v3, v4, :cond_23

    invoke-virtual {v5, v1}, Ld7/x;->A(I)V

    invoke-virtual {v5, v4}, Ld7/x;->z(I)V

    invoke-virtual {v5, v0}, Ld7/x;->B(I)V

    invoke-virtual {v5}, Ld7/x;->q()I

    move-result p1

    invoke-virtual {v5}, Ld7/x;->q()I

    move-result v3

    and-int/lit16 v6, p1, 0x80

    if-eqz v6, :cond_74

    const/4 v6, 0x1

    goto :goto_75

    :cond_74
    const/4 v6, 0x0

    :goto_75
    iput-boolean v6, p0, Lv5/y;->e:Z

    and-int/lit8 p1, p1, 0xf

    shl-int/lit8 p1, p1, 0x8

    or-int/2addr p1, v3

    add-int/2addr p1, v4

    iput p1, p0, Lv5/y;->c:I

    iget-object v3, v5, Ld7/x;->a:[B

    array-length v4, v3

    if-ge v4, p1, :cond_23

    array-length v3, v3

    mul-int/lit8 v3, v3, 0x2

    invoke-static {p1, v3}, Ljava/lang/Math;->max(II)I

    move-result p1

    const/16 v3, 0x1002

    invoke-static {v3, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-virtual {v5, p1}, Ld7/x;->b(I)V

    goto :goto_23

    :cond_95
    invoke-virtual {p2}, Ld7/x;->a()I

    move-result p1

    iget v4, p0, Lv5/y;->c:I

    iget v6, p0, Lv5/y;->d:I

    sub-int/2addr v4, v6

    invoke-static {p1, v4}, Ljava/lang/Math;->min(II)I

    move-result p1

    iget-object v4, v5, Ld7/x;->a:[B

    iget v6, p0, Lv5/y;->d:I

    invoke-virtual {p2, v6, v4, p1}, Ld7/x;->c(I[BI)V

    iget v4, p0, Lv5/y;->d:I

    add-int/2addr v4, p1

    iput v4, p0, Lv5/y;->d:I

    iget p1, p0, Lv5/y;->c:I

    if-ne v4, p1, :cond_23

    iget-boolean v4, p0, Lv5/y;->e:Z

    if-eqz v4, :cond_dc

    iget-object v4, v5, Ld7/x;->a:[B

    const/4 v6, 0x0

    const/4 v7, -0x1

    :goto_ba
    if-ge v6, p1, :cond_cd

    shl-int/lit8 v8, v7, 0x8

    sget-object v9, Ld7/j0;->m:[I

    ushr-int/lit8 v7, v7, 0x18

    aget-byte v10, v4, v6

    and-int/2addr v10, v3

    xor-int/2addr v7, v10

    and-int/2addr v7, v3

    aget v7, v9, v7

    xor-int/2addr v7, v8

    add-int/lit8 v6, v6, 0x1

    goto :goto_ba

    :cond_cd
    sget p1, Ld7/j0;->a:I

    if-eqz v7, :cond_d4

    iput-boolean v0, p0, Lv5/y;->f:Z

    return-void

    :cond_d4
    iget p1, p0, Lv5/y;->c:I

    add-int/lit8 p1, p1, -0x4

    invoke-virtual {v5, p1}, Ld7/x;->z(I)V

    goto :goto_df

    :cond_dc
    invoke-virtual {v5, p1}, Ld7/x;->z(I)V

    :goto_df
    invoke-virtual {v5, v1}, Ld7/x;->A(I)V

    iget-object p1, p0, Lv5/y;->a:Lv5/x;

    invoke-interface {p1, v5}, Lv5/x;->c(Ld7/x;)V

    iput v1, p0, Lv5/y;->d:I

    goto/16 :goto_23

    :cond_eb
    :goto_eb
    return-void
.end method
