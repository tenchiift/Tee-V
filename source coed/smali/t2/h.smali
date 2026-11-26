###### Class t2.h (t2.h)
.class public final Lt2/h;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroidx/work/impl/WorkDatabase_Impl;

.field public final b:Lt2/f;

.field public final c:Lt2/g;


# direct methods
.method public constructor <init>(Landroidx/work/impl/WorkDatabase_Impl;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt2/h;->a:Landroidx/work/impl/WorkDatabase_Impl;

    new-instance v0, Lt2/f;

    invoke-direct {v0, p1}, Lv1/k;-><init>(Lv1/g;)V

    iput-object v0, p0, Lt2/h;->b:Lt2/f;

    new-instance v0, Lt2/g;

    invoke-direct {v0, p1}, Lv1/k;-><init>(Lv1/g;)V

    iput-object v0, p0, Lt2/h;->c:Lt2/g;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)Lt2/e;
    .registers 6

    const/4 v0, 0x1

    const-string v1, "SELECT `SystemIdInfo`.`work_spec_id` AS `work_spec_id`, `SystemIdInfo`.`system_id` AS `system_id` FROM SystemIdInfo WHERE work_spec_id=?"

    invoke-static {v0, v1}, Lv1/i;->d(ILjava/lang/String;)Lv1/i;

    move-result-object v1

    if-nez p1, :cond_d

    invoke-virtual {v1, v0}, Lv1/i;->i(I)V

    goto :goto_10

    :cond_d
    invoke-virtual {v1, v0, p1}, Lv1/i;->k(ILjava/lang/String;)V

    :goto_10
    iget-object p1, p0, Lt2/h;->a:Landroidx/work/impl/WorkDatabase_Impl;

    invoke-virtual {p1}, Lv1/g;->b()V

    invoke-virtual {p1, v1}, Lv1/g;->g(Lz1/c;)Landroid/database/Cursor;

    move-result-object p1

    :try_start_19
    const-string v0, "work_spec_id"

    invoke-static {p1, v0}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0

    const-string v2, "system_id"

    invoke-static {p1, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_3b

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    new-instance v3, Lt2/e;

    invoke-direct {v3, v0, v2}, Lt2/e;-><init>(Ljava/lang/String;I)V
    :try_end_38
    .catchall {:try_start_19 .. :try_end_38} :catchall_39

    goto :goto_3c

    :catchall_39
    move-exception v0

    goto :goto_43

    :cond_3b
    const/4 v3, 0x0

    :goto_3c
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    invoke-virtual {v1}, Lv1/i;->l()V

    return-object v3

    :goto_43
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    invoke-virtual {v1}, Lv1/i;->l()V

    throw v0
.end method

.method public final b(Lt2/e;)V
    .registers 4

    iget-object v0, p0, Lt2/h;->a:Landroidx/work/impl/WorkDatabase_Impl;

    invoke-virtual {v0}, Lv1/g;->b()V

    invoke-virtual {v0}, Lv1/g;->c()V

    :try_start_8
    iget-object v1, p0, Lt2/h;->b:Lt2/f;

    invoke-virtual {v1, p1}, Lv1/b;->e(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lv1/g;->h()V
    :try_end_10
    .catchall {:try_start_8 .. :try_end_10} :catchall_14

    invoke-virtual {v0}, Lv1/g;->f()V

    return-void

    :catchall_14
    move-exception p1

    invoke-virtual {v0}, Lv1/g;->f()V

    throw p1
.end method

.method public final c(Ljava/lang/String;)V
    .registers 6

    iget-object v0, p0, Lt2/h;->a:Landroidx/work/impl/WorkDatabase_Impl;

    invoke-virtual {v0}, Lv1/g;->b()V

    iget-object v1, p0, Lt2/h;->c:Lt2/g;

    invoke-virtual {v1}, Lv1/k;->a()La2/e;

    move-result-object v2

    const/4 v3, 0x1

    if-nez p1, :cond_12

    invoke-virtual {v2, v3}, La2/d;->d(I)V

    goto :goto_15

    :cond_12
    invoke-virtual {v2, v3, p1}, La2/d;->h(ILjava/lang/String;)V

    :goto_15
    invoke-virtual {v0}, Lv1/g;->c()V

    :try_start_18
    invoke-virtual {v2}, La2/e;->i()V

    invoke-virtual {v0}, Lv1/g;->h()V
    :try_end_1e
    .catchall {:try_start_18 .. :try_end_1e} :catchall_25

    invoke-virtual {v0}, Lv1/g;->f()V

    invoke-virtual {v1, v2}, Lv1/k;->c(La2/e;)V

    return-void

    :catchall_25
    move-exception p1

    invoke-virtual {v0}, Lv1/g;->f()V

    invoke-virtual {v1, v2}, Lv1/k;->c(La2/e;)V

    throw p1
.end method
