###### Class e7.l (e7.l)
.class public final synthetic Le7/l;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Le7/p;

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:J


# direct methods
.method public synthetic constructor <init>(Le7/p;Ljava/lang/Object;J)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le7/l;->a:Le7/p;

    iput-object p2, p0, Le7/l;->b:Ljava/lang/Object;

    iput-wide p3, p0, Le7/l;->c:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    iget-object v0, p0, Le7/l;->a:Le7/p;

    iget-object v0, v0, Le7/p;->b:Lc5/n1$b;

    sget v1, Ld7/j0;->a:I

    iget-object v0, v0, Lc5/n1$b;->a:Lc5/n1;

    iget-object v1, v0, Lc5/n1;->l:Ld5/a;

    invoke-virtual {v1}, Ld5/a;->e0()Ld5/b$a;

    move-result-object v2

    new-instance v3, Lah/o2;

    iget-object v4, p0, Le7/l;->b:Ljava/lang/Object;

    iget-wide v5, p0, Le7/l;->c:J

    invoke-direct {v3, v2, v4, v5, v6}, Lah/o2;-><init>(Ld5/b$a;Ljava/lang/Object;J)V

    const/16 v5, 0x403

    invoke-virtual {v1, v2, v5, v3}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    iget-object v1, v0, Lc5/n1;->v:Ljava/lang/Object;

    if-ne v1, v4, :cond_36

    iget-object v0, v0, Lc5/n1;->g:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_26
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Le7/j;

    invoke-interface {v1}, Le7/j;->c()V

    goto :goto_26

    :cond_36
    return-void
.end method
