###### Class i7.z0 (i7.z0)
.class public final Li7/z0;
.super Lr7/a$a;


# virtual methods
.method public final b(Landroid/content/Context;Landroid/os/Looper;Lt7/b;Ljava/lang/Object;Lr7/d$a;Lr7/d$b;)Lr7/a$e;
    .registers 16

    check-cast p4, Li7/c$a;

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p4, "configuration"

    const/4 v1, 0x0

    invoke-virtual {v0, p4, v1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    new-instance v2, Lcom/google/android/gms/internal/cast/f0;

    const/16 v5, 0x53

    move-object v3, p1

    move-object v4, p2

    move-object v6, p3

    move-object v7, p5

    move-object v8, p6

    invoke-direct/range {v2 .. v8}, Lt7/c;-><init>(Landroid/content/Context;Landroid/os/Looper;ILt7/b;Lcom/google/android/gms/common/api/internal/d;Lcom/google/android/gms/common/api/internal/i;)V

    sget-object p1, Lcom/google/android/gms/internal/cast/f0;->A:Lo7/b;

    const-string p2, "instance created"

    new-array p3, v1, [Ljava/lang/Object;

    invoke-virtual {p1, p2, p3}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v2
.end method
