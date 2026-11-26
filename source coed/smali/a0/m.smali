###### Class a0.m (a0.m)
.class public final La0/m;
.super Ljava/lang/Object;


# static fields
.field public static final a:[Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x3

    new-array v0, v0, [Z

    sput-object v0, La0/m;->a:[Z

    return-void
.end method

.method public static a(La0/i;Ly/d;La0/h;)V
    .registers 16

    const/4 v0, -0x1

    iput v0, p2, La0/h;->o:I

    iget-object v1, p2, La0/h;->N:La0/e;

    iget-object v2, p2, La0/h;->U:[La0/h$a;

    iget-object v3, p2, La0/h;->M:La0/e;

    iget-object v4, p2, La0/h;->K:La0/e;

    iget-object v5, p2, La0/h;->L:La0/e;

    iget-object v6, p2, La0/h;->J:La0/e;

    iput v0, p2, La0/h;->p:I

    iget-object v0, p0, La0/h;->U:[La0/h$a;

    const/4 v7, 0x0

    aget-object v8, v0, v7

    const/4 v9, 0x2

    sget-object v10, La0/h$a;->d:La0/h$a;

    sget-object v11, La0/h$a;->b:La0/h$a;

    if-eq v8, v11, :cond_4d

    aget-object v7, v2, v7

    if-ne v7, v10, :cond_4d

    iget v7, v6, La0/e;->g:I

    invoke-virtual {p0}, La0/h;->q()I

    move-result v8

    iget v12, v5, La0/e;->g:I

    sub-int/2addr v8, v12

    invoke-virtual {p1, v6}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v12

    iput-object v12, v6, La0/e;->i:Ly/f;

    invoke-virtual {p1, v5}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v12

    iput-object v12, v5, La0/e;->i:Ly/f;

    iget-object v6, v6, La0/e;->i:Ly/f;

    invoke-virtual {p1, v6, v7}, Ly/d;->d(Ly/f;I)V

    iget-object v5, v5, La0/e;->i:Ly/f;

    invoke-virtual {p1, v5, v8}, Ly/d;->d(Ly/f;I)V

    iput v9, p2, La0/h;->o:I

    iput v7, p2, La0/h;->a0:I

    sub-int/2addr v8, v7

    iput v8, p2, La0/h;->W:I

    iget v5, p2, La0/h;->d0:I

    if-ge v8, v5, :cond_4d

    iput v5, p2, La0/h;->W:I

    :cond_4d
    const/4 v5, 0x1

    aget-object v0, v0, v5

    if-eq v0, v11, :cond_98

    aget-object v0, v2, v5

    if-ne v0, v10, :cond_98

    iget v0, v4, La0/e;->g:I

    invoke-virtual {p0}, La0/h;->k()I

    move-result p0

    iget v2, v3, La0/e;->g:I

    sub-int/2addr p0, v2

    invoke-virtual {p1, v4}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v2

    iput-object v2, v4, La0/e;->i:Ly/f;

    invoke-virtual {p1, v3}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v2

    iput-object v2, v3, La0/e;->i:Ly/f;

    iget-object v2, v4, La0/e;->i:Ly/f;

    invoke-virtual {p1, v2, v0}, Ly/d;->d(Ly/f;I)V

    iget-object v2, v3, La0/e;->i:Ly/f;

    invoke-virtual {p1, v2, p0}, Ly/d;->d(Ly/f;I)V

    iget v2, p2, La0/h;->c0:I

    if-gtz v2, :cond_7f

    iget v2, p2, La0/h;->i0:I

    const/16 v3, 0x8

    if-ne v2, v3, :cond_8b

    :cond_7f
    invoke-virtual {p1, v1}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v2

    iput-object v2, v1, La0/e;->i:Ly/f;

    iget v1, p2, La0/h;->c0:I

    add-int/2addr v1, v0

    invoke-virtual {p1, v2, v1}, Ly/d;->d(Ly/f;I)V

    :cond_8b
    iput v9, p2, La0/h;->p:I

    iput v0, p2, La0/h;->b0:I

    sub-int/2addr p0, v0

    iput p0, p2, La0/h;->X:I

    iget p1, p2, La0/h;->e0:I

    if-ge p0, p1, :cond_98

    iput p1, p2, La0/h;->X:I

    :cond_98
    return-void
.end method

.method public static final b(II)Z
    .registers 2

    and-int/2addr p0, p1

    if-ne p0, p1, :cond_5

    const/4 p0, 0x1

    return p0

    :cond_5
    const/4 p0, 0x0

    return p0
.end method
