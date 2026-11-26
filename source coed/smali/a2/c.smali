###### Class a2.c (a2.c)
.class public final La2/c;
.super Ljava/lang/Object;

# interfaces
.implements Lz1/b$c;


# virtual methods
.method public final a(Lz1/b$b;)Lz1/b;
    .registers 6

    new-instance v0, La2/b;

    iget-object v1, p1, Lz1/b$b;->a:Landroid/content/Context;

    iget-object v2, p1, Lz1/b$b;->b:Ljava/lang/String;

    iget-object v3, p1, Lz1/b$b;->c:Lz1/b$a;

    iget-boolean p1, p1, Lz1/b$b;->d:Z

    invoke-direct {v0, v1, v2, v3, p1}, La2/b;-><init>(Landroid/content/Context;Ljava/lang/String;Lz1/b$a;Z)V

    return-object v0
.end method
