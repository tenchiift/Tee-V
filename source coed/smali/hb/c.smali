###### Class hb.c (hb.c)
.class public final Lhb/c;
.super Ljava/lang/Object;


# instance fields
.field public final a:I

.field public final b:Ldb/b;

.field public c:I


# direct methods
.method public constructor <init>(ILdb/b;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lhb/c;->a:I

    iput-object p2, p0, Lhb/c;->b:Ldb/b;

    return-void
.end method


# virtual methods
.method public final a()Z
    .registers 3

    iget v0, p0, Lhb/c;->c:I

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return v0

    :cond_6
    const/4 v1, 0x1

    if-lez v0, :cond_e

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lhb/c;->c:I

    goto :goto_11

    :cond_e
    add-int/2addr v0, v1

    iput v0, p0, Lhb/c;->c:I

    :goto_11
    return v1
.end method

.method public final b()Z
    .registers 2

    iget v0, p0, Lhb/c;->c:I

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public final c()Z
    .registers 3

    invoke-virtual {p0}, Lhb/c;->b()Z

    move-result v0

    if-eqz v0, :cond_3f

    iget-object v0, p0, Lhb/c;->b:Ldb/b;

    iget-boolean v1, v0, Ldb/b;->i:Z

    if-eqz v1, :cond_d

    goto :goto_3d

    :cond_d
    invoke-virtual {v0}, Ldb/b;->m()Z

    move-result v1

    if-nez v1, :cond_28

    invoke-virtual {v0}, Ldb/b;->i()Z

    move-result v1

    if-eqz v1, :cond_1d

    iget v1, p0, Lhb/c;->c:I

    if-ltz v1, :cond_3f

    :cond_1d
    invoke-virtual {v0}, Ldb/b;->j()Z

    move-result v0

    if-eqz v0, :cond_3d

    iget v0, p0, Lhb/c;->c:I

    if-lez v0, :cond_3d

    goto :goto_3f

    :cond_28
    invoke-virtual {v0}, Ldb/b;->j()Z

    move-result v1

    if-eqz v1, :cond_32

    iget v1, p0, Lhb/c;->c:I

    if-ltz v1, :cond_3f

    :cond_32
    invoke-virtual {v0}, Ldb/b;->i()Z

    move-result v0

    if-eqz v0, :cond_3d

    iget v0, p0, Lhb/c;->c:I

    if-lez v0, :cond_3d

    goto :goto_3f

    :cond_3d
    :goto_3d
    const/4 v0, 0x0

    return v0

    :cond_3f
    :goto_3f
    const/4 v0, 0x1

    return v0
.end method
