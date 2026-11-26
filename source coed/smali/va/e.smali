###### Class va.e (va.e)
.class public final Lva/e;
.super Lva/a;


# virtual methods
.method public final a(Ljava/lang/String;)V
    .registers 9

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4f

    sget-object v0, Lqa/c;->c:Lqa/c;

    if-eqz v0, :cond_4f

    iget-object v0, v0, Lqa/c;->a:Ljava/util/ArrayList;

    invoke-static {v0}, Lj$/util/DesugarCollections;->unmodifiableCollection(Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_14
    :goto_14
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Loa/l;

    iget-object v2, p0, Lva/a;->c:Ljava/util/HashSet;

    iget-object v3, v1, Loa/l;->h:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    iget-object v1, v1, Loa/l;->e:Lsa/a;

    iget-wide v2, p0, Lva/a;->e:J

    iget-wide v4, v1, Lsa/a;->e:J

    cmp-long v6, v2, v4

    if-ltz v6, :cond_14

    sget-object v2, Lsa/a$a;->b:Lsa/a$a;

    iput-object v2, v1, Lsa/a;->d:Lsa/a$a;

    invoke-virtual {v1}, Lsa/a;->f()Landroid/webkit/WebView;

    move-result-object v2

    iget-object v1, v1, Lsa/a;->a:Ljava/lang/String;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    const/4 v4, 0x1

    aput-object v1, v3, v4

    const-string v1, "setNativeViewHierarchy"

    sget-object v4, Lqa/g;->a:Lqa/g;

    invoke-virtual {v4, v2, v1, v3}, Lqa/g;->a(Landroid/webkit/WebView;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_14

    :cond_4f
    invoke-super {p0, p1}, Lva/b;->a(Ljava/lang/String;)V

    return-void
.end method

.method public final doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iget-object p1, p0, Lva/b;->b:Lva/b$a;

    check-cast p1, Lua/c;

    iget-object v0, p1, Lua/c;->a:Lorg/json/JSONObject;

    iget-object v1, p0, Lva/a;->d:Lorg/json/JSONObject;

    invoke-static {v1, v0}, Lta/a;->e(Lorg/json/JSONObject;Lorg/json/JSONObject;)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 p1, 0x0

    return-object p1

    :cond_10
    iput-object v1, p1, Lua/c;->a:Lorg/json/JSONObject;

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lva/e;->a(Ljava/lang/String;)V

    return-void
.end method
