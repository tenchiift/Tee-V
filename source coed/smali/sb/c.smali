###### Class sb.c (sb.c)
.class public final Lsb/c;
.super Lob/a;

# interfaces
.implements Lkb/a;


# virtual methods
.method public final b(Lcom/google/android/gms/ads/AdRequest;)V
    .registers 5

    iget-object v0, p0, Lob/a;->c:Lkb/c;

    iget-object v0, v0, Lkb/c;->c:Ljava/lang/String;

    iget-object v1, p0, Lob/a;->f:Ljava/lang/Object;

    check-cast v1, Lah/a;

    check-cast v1, Lsb/d;

    iget-object v1, v1, Lsb/d;->a:Lsb/d$a;

    iget-object v2, p0, Lob/a;->b:Landroid/content/Context;

    invoke-static {}, Lcom/TryRoom;->DianePie()V

    return-void
.end method

.method public final show()V
    .registers 3

    iget-object v0, p0, Lob/a;->c:Lkb/c;

    invoke-static {v0}, Lcom/unity3d/scar/adapter/common/b;->a(Lkb/c;)Lcom/unity3d/scar/adapter/common/b;

    move-result-object v0

    iget-object v1, p0, Lob/a;->d:Lcom/unity3d/scar/adapter/common/d;

    invoke-interface {v1, v0}, Lcom/unity3d/scar/adapter/common/d;->handleError(Lcom/unity3d/scar/adapter/common/f;)V

    return-void
.end method
