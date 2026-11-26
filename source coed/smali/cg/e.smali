###### Class cg.e (cg.e)
.class public final synthetic Lcg/e;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# virtual methods
.method public final run()V
    .registers 2

    sget-object v0, Lcg/k;->b:Lcg/k$a;

    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V

    sget-object v0, Lcg/k;->c:Lag/z;

    invoke-virtual {v0}, Lag/z;->a()V

    return-void
.end method
