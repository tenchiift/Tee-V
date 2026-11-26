###### Class x9.a (x9.a)
.class public final Lx9/a;
.super Lx9/e;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lx9/e;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .registers 2

    const-string v0, "com.huawei.appmarket.car"

    return-object v0
.end method

.method public final b()Ljava/util/ArrayList;
    .registers 3

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "38FD5031B1C4C081E382AC2EA7ABE8C107931CB30E15DEE9A8396E104572FFA4"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v0
.end method
