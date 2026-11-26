###### Class db.a (db.a)
.class public final Ldb/a;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ldb/b;


# direct methods
.method public constructor <init>(Ldb/b;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldb/a;->a:Ldb/b;

    return-void
.end method


# virtual methods
.method public final a(Ldb/d;)V
    .registers 5

    invoke-virtual {p1}, Ldb/d;->b()Z

    move-result v0

    iget-object v1, p0, Ldb/a;->a:Ldb/b;

    const/4 v2, 0x0

    if-eqz v0, :cond_1a

    iget-boolean v0, v1, Ldb/b;->f:Z

    if-eqz v0, :cond_14

    iget-object v0, v1, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/t;->l()I

    move-result v0

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    iput v2, p1, Ldb/d;->h:I

    iput v0, p1, Ldb/d;->i:I

    return-void

    :cond_1a
    iget-boolean v0, v1, Ldb/b;->f:Z

    if-eqz v0, :cond_25

    iget-object v0, v1, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/t;->l()I

    move-result v0

    goto :goto_26

    :cond_25
    const/4 v0, 0x0

    :goto_26
    iput v0, p1, Ldb/d;->h:I

    iput v2, p1, Ldb/d;->i:I

    return-void
.end method
