###### Class i7.a1 (i7.a1)
.class public final Li7/a1;
.super Lr7/a$a;


# virtual methods
.method public final b(Landroid/content/Context;Landroid/os/Looper;Lt7/b;Ljava/lang/Object;Lr7/d$a;Lr7/d$b;)Lr7/a$e;
    .registers 14

    check-cast p4, Lr7/a$c$c;

    new-instance v0, Lcom/google/android/gms/internal/cast/e0;

    const/16 v3, 0x53

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move-object v5, p5

    move-object v6, p6

    invoke-direct/range {v0 .. v6}, Lt7/c;-><init>(Landroid/content/Context;Landroid/os/Looper;ILt7/b;Lcom/google/android/gms/common/api/internal/d;Lcom/google/android/gms/common/api/internal/i;)V

    return-object v0
.end method
