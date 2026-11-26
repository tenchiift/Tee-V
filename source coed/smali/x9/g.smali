###### Class x9.g (x9.g)
.class public final Lx9/g;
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

    const-string v0, "com.huawei.appmarket.tv"

    return-object v0
.end method

.method public final b()Ljava/util/ArrayList;
    .registers 3

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "CE1EF7188F820973C191227D95D54311ED3A65EC83E37009E898A1C058BBC775"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v0
.end method
