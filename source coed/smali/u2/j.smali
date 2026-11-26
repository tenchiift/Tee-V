###### Class u2.j (u2.j)
.class public final Lu2/j;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public a:Ll2/j;

.field public b:Ljava/lang/String;

.field public c:Landroidx/work/WorkerParameters$a;


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lu2/j;->a:Ll2/j;

    iget-object v0, v0, Ll2/j;->f:Ll2/c;

    iget-object v1, p0, Lu2/j;->b:Ljava/lang/String;

    iget-object v2, p0, Lu2/j;->c:Landroidx/work/WorkerParameters$a;

    invoke-virtual {v0, v1, v2}, Ll2/c;->h(Ljava/lang/String;Landroidx/work/WorkerParameters$a;)Z

    return-void
.end method
