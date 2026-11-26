###### Class o7.k (o7.k)
.class public final Lo7/k;
.super Ljava/lang/Object;

# interfaces
.implements Lo7/o;


# instance fields
.field public final a:Ljava/lang/Object;

.field public final b:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroidx/work/impl/WorkDatabase_Impl;I)V
    .registers 4

    packed-switch p2, :pswitch_data_20

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo7/k;->a:Ljava/lang/Object;

    new-instance p2, Lt2/b;

    const/4 v0, 0x0

    invoke-direct {p2, p1, v0}, Lt2/b;-><init>(Lv1/g;I)V

    iput-object p2, p0, Lo7/k;->b:Ljava/lang/Object;

    return-void

    :pswitch_11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo7/k;->a:Ljava/lang/Object;

    new-instance p2, Lt2/b;

    const/4 v0, 0x1

    invoke-direct {p2, p1, v0}, Lt2/b;-><init>(Lv1/g;I)V

    iput-object p2, p0, Lo7/k;->b:Ljava/lang/Object;

    return-void

    nop

    :pswitch_data_20
    .packed-switch 0x2
        :pswitch_11
    .end packed-switch
.end method

.method public constructor <init>(Lo7/n;Lo7/o;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo7/k;->b:Ljava/lang/Object;

    iput-object p2, p0, Lo7/k;->a:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a(J)V
    .registers 4

    iget-object v0, p0, Lo7/k;->a:Ljava/lang/Object;

    check-cast v0, Lo7/o;

    if-eqz v0, :cond_9

    invoke-interface {v0, p1, p2}, Lo7/o;->a(J)V

    :cond_9
    return-void
.end method

.method public b(Ljava/lang/String;)Ljava/util/ArrayList;
    .registers 5

    iget-object v0, p0, Lo7/k;->a:Ljava/lang/Object;

    check-cast v0, Landroidx/work/impl/WorkDatabase_Impl;

    const/4 v1, 0x1

    const-string v2, "SELECT work_spec_id FROM dependency WHERE prerequisite_id=?"

    invoke-static {v1, v2}, Lv1/i;->d(ILjava/lang/String;)Lv1/i;

    move-result-object v2

    if-nez p1, :cond_11

    invoke-virtual {v2, v1}, Lv1/i;->i(I)V

    goto :goto_14

    :cond_11
    invoke-virtual {v2, v1, p1}, Lv1/i;->k(ILjava/lang/String;)V

    :goto_14
    invoke-virtual {v0}, Lv1/g;->b()V

    invoke-virtual {v0, v2}, Lv1/g;->g(Lz1/c;)Landroid/database/Cursor;

    move-result-object p1

    :try_start_1b
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Landroid/database/Cursor;->getCount()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    :goto_24
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-eqz v1, :cond_35

    const/4 v1, 0x0

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_32
    .catchall {:try_start_1b .. :try_end_32} :catchall_33

    goto :goto_24

    :catchall_33
    move-exception v0

    goto :goto_3c

    :cond_35
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    invoke-virtual {v2}, Lv1/i;->l()V

    return-object v0

    :goto_3c
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    invoke-virtual {v2}, Lv1/i;->l()V

    throw v0
.end method

.method public c(Ljava/lang/String;)Ljava/util/ArrayList;
    .registers 5

    iget-object v0, p0, Lo7/k;->a:Ljava/lang/Object;

    check-cast v0, Landroidx/work/impl/WorkDatabase_Impl;

    const/4 v1, 0x1

    const-string v2, "SELECT DISTINCT tag FROM worktag WHERE work_spec_id=?"

    invoke-static {v1, v2}, Lv1/i;->d(ILjava/lang/String;)Lv1/i;

    move-result-object v2

    if-nez p1, :cond_11

    invoke-virtual {v2, v1}, Lv1/i;->i(I)V

    goto :goto_14

    :cond_11
    invoke-virtual {v2, v1, p1}, Lv1/i;->k(ILjava/lang/String;)V

    :goto_14
    invoke-virtual {v0}, Lv1/g;->b()V

    invoke-virtual {v0, v2}, Lv1/g;->g(Lz1/c;)Landroid/database/Cursor;

    move-result-object p1

    :try_start_1b
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Landroid/database/Cursor;->getCount()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    :goto_24
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-eqz v1, :cond_35

    const/4 v1, 0x0

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_32
    .catchall {:try_start_1b .. :try_end_32} :catchall_33

    goto :goto_24

    :catchall_33
    move-exception v0

    goto :goto_3c

    :cond_35
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    invoke-virtual {v2}, Lv1/i;->l()V

    return-object v0

    :goto_3c
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    invoke-virtual {v2}, Lv1/i;->l()V

    throw v0
.end method

.method public e(Ljava/lang/Object;JI)V
    .registers 11

    iget-object v0, p0, Lo7/k;->b:Ljava/lang/Object;

    check-cast v0, Lo7/n;

    iget-object v1, p0, Lo7/k;->a:Ljava/lang/Object;

    check-cast v1, Lo7/o;

    if-eqz v1, :cond_46

    const/16 v2, 0x7d1

    if-ne p4, v2, :cond_43

    iget-object p4, v0, Lo7/s;->a:Lo7/b;

    iget v3, v0, Lo7/n;->i:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v3, v4, v5

    iget-object v3, p4, Lo7/b;->a:Ljava/lang/String;

    const-string v5, "Possibility of local queue out of sync with receiver queue. Refetching sequence number. Current Local Sequence Number = %d"

    invoke-virtual {p4, v5, v4}, Lo7/b;->d(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p4

    invoke-static {v3, p4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p4, v0, Lo7/n;->h:Lk7/f0;

    iget-object p4, p4, Lk7/f0;->a:Lk7/d;

    iget-object p4, p4, Lk7/d;->h:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p4}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :goto_31
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_41

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lk7/d$a;

    invoke-virtual {v0}, Lk7/d$a;->s()V

    goto :goto_31

    :cond_41
    const/16 p4, 0x7d1

    :cond_43
    invoke-interface {v1, p1, p2, p3, p4}, Lo7/o;->e(Ljava/lang/Object;JI)V

    :cond_46
    return-void
.end method
