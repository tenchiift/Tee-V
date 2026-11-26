###### Class i7.v (i7.v)
.class public final Li7/v;
.super Lr7/a$a;


# virtual methods
.method public final bridge synthetic b(Landroid/content/Context;Landroid/os/Looper;Lt7/b;Ljava/lang/Object;Lr7/d$a;Lr7/d$b;)Lr7/a$e;
    .registers 20

    move-object/from16 v0, p4

    check-cast v0, Li7/a$b;

    const-string v1, "Setting the API options is required."

    invoke-static {v0, v1}, Lt7/g;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Lo7/h0;

    iget-object v6, v0, Li7/a$b;->b:Lcom/google/android/gms/cast/CastDevice;

    const/4 v1, 0x0

    int-to-long v7, v1

    iget-object v9, v0, Li7/a$b;->d:Landroid/os/Bundle;

    iget-object v10, v0, Li7/a$b;->e:Ljava/lang/String;

    move-object/from16 v11, p5

    check-cast v11, Lcom/google/android/gms/common/api/internal/a0;

    move-object/from16 v12, p6

    check-cast v12, Lcom/google/android/gms/common/api/internal/a0;

    move-object v3, p1

    move-object v4, p2

    move-object/from16 v5, p3

    invoke-direct/range {v2 .. v12}, Lo7/h0;-><init>(Landroid/content/Context;Landroid/os/Looper;Lt7/b;Lcom/google/android/gms/cast/CastDevice;JLandroid/os/Bundle;Ljava/lang/String;Lcom/google/android/gms/common/api/internal/a0;Lcom/google/android/gms/common/api/internal/a0;)V

    return-object v2
.end method
