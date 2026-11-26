###### Class v1.b (v1.b)
.class public abstract Lv1/b;
.super Lv1/k;


# virtual methods
.method public abstract d(La2/e;Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "La2/e;",
            "TT;)V"
        }
    .end annotation
.end method

.method public final e(Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    invoke-virtual {p0}, Lv1/k;->a()La2/e;

    move-result-object v0

    :try_start_4
    invoke-virtual {p0, v0, p1}, Lv1/b;->d(La2/e;Ljava/lang/Object;)V

    iget-object p1, v0, La2/e;->b:Landroid/database/sqlite/SQLiteStatement;

    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteStatement;->executeInsert()J
    :try_end_c
    .catchall {:try_start_4 .. :try_end_c} :catchall_10

    invoke-virtual {p0, v0}, Lv1/k;->c(La2/e;)V

    return-void

    :catchall_10
    move-exception p1

    invoke-virtual {p0, v0}, Lv1/k;->c(La2/e;)V

    throw p1
.end method
