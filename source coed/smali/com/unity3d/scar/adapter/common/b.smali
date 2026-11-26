###### Class com.unity3d.scar.adapter.common.b (com.unity3d.scar.adapter.common.b)
.class public final Lcom/unity3d/scar/adapter/common/b;
.super Lcom/unity3d/scar/adapter/common/i;


# direct methods
.method public static a(Lkb/c;)Lcom/unity3d/scar/adapter/common/b;
    .registers 6

    iget-object v0, p0, Lkb/c;->a:Ljava/lang/String;

    const-string v1, "Cannot show ad that is not loaded for placement "

    invoke-static {v1, v0}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/unity3d/scar/adapter/common/b;

    iget-object v2, p0, Lkb/c;->a:Ljava/lang/String;

    iget-object p0, p0, Lkb/c;->b:Ljava/lang/String;

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    const/4 v2, 0x1

    aput-object p0, v3, v2

    const/4 p0, 0x2

    aput-object v0, v3, p0

    sget-object p0, Lcom/unity3d/scar/adapter/common/c;->s:Lcom/unity3d/scar/adapter/common/c;

    invoke-direct {v1, p0, v0, v3}, Lcom/unity3d/scar/adapter/common/i;-><init>(Ljava/lang/Enum;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v1
.end method


# virtual methods
.method public final getDomain()Ljava/lang/String;
    .registers 2

    const-string v0, "GMA"

    return-object v0
.end method
