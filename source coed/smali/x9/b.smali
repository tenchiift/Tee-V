###### Class x9.b (x9.b)
.class public final Lx9/b;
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

    const-string v0, "com.huawei.appmarket.vehicle"

    return-object v0
.end method

.method public final b()Ljava/util/ArrayList;
    .registers 3

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "AF31957DA537B4791BD8F0B92B5ADCA38DBEC1743449CE90046CB05632BC02F3"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v0
.end method
