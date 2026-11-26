###### Class kg.c3 (kg.c3)
.class public final Lkg/c3;
.super Ljava/lang/Object;


# instance fields
.field public a:Ljava/lang/String;

.field public b:Ljava/lang/String;


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lkg/c3;->a:Ljava/lang/String;

    iget-object v1, p0, Lkg/c3;->b:Ljava/lang/String;

    const-string v2, ","

    invoke-static {v0, v2, v1}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
