###### Class h.c (h.c)
.class public final Lh/c;
.super Lh/a;


# virtual methods
.method public final a(Ljava/lang/Object;)Landroid/content/Intent;
    .registers 2

    check-cast p1, Landroid/content/Intent;

    return-object p1
.end method

.method public final c(ILandroid/content/Intent;)Ljava/lang/Object;
    .registers 4

    new-instance v0, Landroidx/activity/result/ActivityResult;

    invoke-direct {v0, p1, p2}, Landroidx/activity/result/ActivityResult;-><init>(ILandroid/content/Intent;)V

    return-object v0
.end method
