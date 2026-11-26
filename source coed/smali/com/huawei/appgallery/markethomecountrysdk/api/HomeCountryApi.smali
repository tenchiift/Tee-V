###### Class com.huawei.appgallery.markethomecountrysdk.api.HomeCountryApi (com.huawei.appgallery.markethomecountrysdk.api.HomeCountryApi)
.class public Lcom/huawei/appgallery/markethomecountrysdk/api/HomeCountryApi;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getHomeCountry(Landroid/content/Context;Ljava/lang/String;Z)Lcom/huawei/hmf/tasks/Task;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Z)",
            "Lcom/huawei/hmf/tasks/Task<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Lea/d;

    invoke-direct {v0}, Lea/d;-><init>()V

    iget-object v1, v0, Lea/d;->a:Ljava/lang/Object;

    check-cast v1, Lfa/f;

    if-nez p0, :cond_16

    new-instance p0, Ljava/lang/Exception;

    const-string p1, "context is null"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Lea/d;->a(Ljava/lang/Exception;)V

    return-object v1

    :cond_16
    new-instance v2, Lw9/a;

    invoke-direct {v2, v0, p0, p1, p2}, Lw9/a;-><init>(Lea/d;Landroid/content/Context;Ljava/lang/String;Z)V

    sget-object p0, Lea/e;->c:Lea/e;

    iget-object p0, p0, Lea/e;->a:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance p1, Lea/d;

    invoke-direct {p1}, Lea/d;-><init>()V

    :try_start_24
    new-instance p2, Lfa/g;

    invoke-direct {p2, p1, v2}, Lfa/g;-><init>(Lea/d;Lw9/a;)V

    invoke-virtual {p0, p2}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_2c} :catch_2d

    return-object v1

    :catch_2d
    move-exception p0

    invoke-virtual {p1, p0}, Lea/d;->a(Ljava/lang/Exception;)V

    return-object v1
.end method
