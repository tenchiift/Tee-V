###### Class va.c (va.c)
.class public final Lva/c;
.super Lva/b;


# virtual methods
.method public final doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget-object p1, p0, Lva/b;->b:Lva/b$a;

    check-cast p1, Lua/c;

    const/4 v0, 0x0

    iput-object v0, p1, Lua/c;->a:Lorg/json/JSONObject;

    return-object v0
.end method
