###### Class ka.b (ka.b)
.class public final Lka/b;
.super Landroid/os/AsyncTask;


# virtual methods
.method public final doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    check-cast p1, [Landroid/content/Context;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    const/4 v0, 0x0

    :try_start_6
    aget-object p1, p1, v0

    invoke-static {p1}, Lka/a;->i(Landroid/content/Context;)Ljava/io/FileInputStream;

    move-result-object p1
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_c} :catch_d

    goto :goto_26

    :catch_d
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "doInBackground: exception : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "b"

    invoke-static {v0, p1}, Lcc/f;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    :goto_26
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    if-eqz p1, :cond_31

    invoke-static {p1}, Lk7/c;->g(Ljava/io/Closeable;)V

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_33

    :cond_31
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :goto_33
    return-object p1
.end method

.method public final onPostExecute(Ljava/lang/Object;)V
    .registers 3

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const-string v0, "b"

    if-eqz p1, :cond_10

    const-string p1, "onPostExecute: upate done"

    invoke-static {v0, p1}, Lcc/f;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_10
    const-string p1, "onPostExecute: upate failed"

    invoke-static {v0, p1}, Lcc/f;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final onPreExecute()V
    .registers 1

    return-void
.end method

.method public final onProgressUpdate([Ljava/lang/Object;)V
    .registers 3

    check-cast p1, [Ljava/lang/Integer;

    const-string p1, "b"

    const-string v0, "onProgressUpdate"

    invoke-static {p1, v0}, Lcc/f;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
