###### Class l2.e (l2.e)
.class public final Ll2/e;
.super Ljava/lang/Object;


# static fields
.field public static final synthetic a:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "Schedulers"

    invoke-static {v0}, Lk2/k;->e(Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public static a(Landroidx/work/a;Landroidx/work/impl/WorkDatabase;Ljava/util/List;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/work/a;",
            "Landroidx/work/impl/WorkDatabase;",
            "Ljava/util/List<",
            "Ll2/d;",
            ">;)V"
        }
    .end annotation

    if-eqz p2, :cond_a8

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_a

    goto/16 :goto_a8

    :cond_a
    invoke-virtual {p1}, Landroidx/work/impl/WorkDatabase;->n()Lt2/q;

    move-result-object v0

    invoke-virtual {p1}, Lv1/g;->c()V

    :try_start_11
    iget p0, p0, Landroidx/work/a;->h:I

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-ne v1, v2, :cond_1b

    div-int/lit8 p0, p0, 0x2

    :cond_1b
    check-cast v0, Lt2/z;

    invoke-virtual {v0, p0}, Lt2/z;->c(I)Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {v0}, Lt2/z;->b()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_46

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    :goto_34
    if-ge v5, v4, :cond_46

    invoke-virtual {p0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Lt2/p;

    iget-object v6, v6, Lt2/p;->a:Ljava/lang/String;

    invoke-virtual {v0, v2, v3, v6}, Lt2/z;->k(JLjava/lang/String;)I

    goto :goto_34

    :catchall_44
    move-exception p0

    goto :goto_a4

    :cond_46
    invoke-virtual {p1}, Lv1/g;->h()V
    :try_end_49
    .catchall {:try_start_11 .. :try_end_49} :catchall_44

    invoke-virtual {p1}, Lv1/g;->f()V

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-lez p1, :cond_78

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p1

    new-array p1, p1, [Lt2/p;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lt2/p;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_62
    :goto_62
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_78

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ll2/d;

    invoke-interface {v0}, Ll2/d;->c()Z

    move-result v2

    if-eqz v2, :cond_62

    invoke-interface {v0, p0}, Ll2/d;->f([Lt2/p;)V

    goto :goto_62

    :cond_78
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p0

    if-lez p0, :cond_a8

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p0

    new-array p0, p0, [Lt2/p;

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lt2/p;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_8e
    :goto_8e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_a8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ll2/d;

    invoke-interface {p2}, Ll2/d;->c()Z

    move-result v0

    if-nez v0, :cond_8e

    invoke-interface {p2, p0}, Ll2/d;->f([Lt2/p;)V

    goto :goto_8e

    :goto_a4
    invoke-virtual {p1}, Lv1/g;->f()V

    throw p0

    :cond_a8
    :goto_a8
    return-void
.end method
