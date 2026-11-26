###### Class ch.a (ch.a)
.class public final synthetic Lch/a;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lch/a;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 16

    iget v0, p0, Lch/a;->a:I

    const-string v1, "sbs"

    const-string v2, "sbs_h"

    const-string v3, "sbs_l"

    const-string v4, "sbs_s"

    const/4 v5, 0x2

    const/16 v6, 0x18

    sget-object v7, Lxa/k;->a:[Ljava/lang/String;

    const/4 v8, 0x0

    const/4 v9, 0x1

    packed-switch v0, :pswitch_data_2e2

    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x11

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_1e
    check-cast p1, Lkg/k;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/16 v0, 0x8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x10

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/16 v6, 0x20

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/16 v7, 0x28

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/16 v10, 0x30

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const/16 v11, 0x38

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const/16 v12, 0x40

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const/16 v13, 0x9

    new-array v13, v13, [Ljava/lang/Integer;

    aput-object p1, v13, v8

    aput-object v1, v13, v9

    aput-object v3, v13, v5

    const/4 p1, 0x3

    aput-object v4, v13, p1

    const/4 p1, 0x4

    aput-object v6, v13, p1

    const/4 p1, 0x5

    aput-object v7, v13, p1

    const/4 p1, 0x6

    aput-object v10, v13, p1

    const/4 p1, 0x7

    aput-object v11, v13, p1

    aput-object v12, v13, v0

    invoke-static {v13}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    invoke-static {p1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v0

    invoke-static {v0}, Ldc/a0;->c(I)I

    move-result v0

    if-ge v0, v2, :cond_7e

    goto :goto_7f

    :cond_7e
    move v2, v0

    :goto_7f
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0, v2}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_88
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_a4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_88

    :cond_a4
    return-object v0

    :pswitch_a5
    check-cast p1, Lkg/k;

    const/16 p1, 0x44f

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_ae
    check-cast p1, Lkg/k;

    const/16 p1, 0x572

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_b7
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130491

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_c7
    check-cast p1, Lkg/k;

    sget-object p1, Lkg/f3;->G:Lcg/z;

    invoke-virtual {p1}, Lcg/z;->c()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_f6

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_320

    goto :goto_f6

    :sswitch_d9
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_f5

    goto :goto_f6

    :sswitch_e0
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_f5

    goto :goto_f6

    :sswitch_e7
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_f6

    goto :goto_f5

    :sswitch_ee
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_f5

    goto :goto_f6

    :cond_f5
    :goto_f5
    const/4 v8, 0x1

    :cond_f6
    :goto_f6
    xor-int/lit8 p1, v8, 0x1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_fd
    check-cast p1, Lkg/k;

    sget-object p1, Lah/r0;->a:Lah/r0$b;

    invoke-static {}, Lah/r0;->d()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_107
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1300c7

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_117
    check-cast p1, Lkg/k;

    const/16 p1, 0x8dd

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_120
    check-cast p1, Lkg/k;

    sget-object p1, Lkg/f3;->G:Lcg/z;

    invoke-virtual {p1}, Lcg/z;->c()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_14f

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_332

    goto :goto_14f

    :sswitch_132
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_14e

    goto :goto_14f

    :sswitch_139
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_14e

    goto :goto_14f

    :sswitch_140
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_14f

    goto :goto_14e

    :sswitch_147
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_14e

    goto :goto_14f

    :cond_14e
    :goto_14e
    const/4 v8, 0x1

    :cond_14f
    :goto_14f
    xor-int/lit8 p1, v8, 0x1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_156
    check-cast p1, Lkg/k;

    sget-boolean p1, Lkg/a;->n:Z

    if-eqz p1, :cond_161

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p1, v6, :cond_161

    const/4 v8, 0x1

    :cond_161
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_166
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x37

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_170
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1302e5

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_180
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x49

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_18a
    check-cast p1, Lkg/k;

    const-wide v0, 0x872a00000000L

    invoke-static {v0, v1, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-boolean p1, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-nez p1, :cond_19d

    sget-boolean p1, Lstudio/scillarium/ottnavigator/a;->g:Z

    if-nez p1, :cond_19d

    const/4 v8, 0x1

    :cond_19d
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_1a2
    check-cast p1, Lkg/k;

    const-wide v0, 0x872300000000L

    invoke-static {v0, v1, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object p1, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/b;->h()Ljava/lang/String;

    move-result-object v3

    sget-boolean v4, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-eqz v4, :cond_1cc

    const-wide v4, 0x872600000000L

    invoke-static {v4, v5, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_1d4

    :cond_1cc
    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->b()Ldh/j;

    move-result-object v4

    invoke-virtual {v4}, Ldh/j;->c()Ljava/lang/String;

    move-result-object v4

    :goto_1d4
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/"

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Ljg/a;->a:Ljg/a;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "\n"

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_208
    check-cast p1, Lkg/k;

    const-wide v0, 0x886000000000L

    invoke-static {v0, v1, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance p1, Lgg/a;

    const/16 v0, 0xf

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_21a
    check-cast p1, Lkg/k;

    const/16 p1, 0x452

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_223
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x44

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_22d
    check-cast p1, Lkg/k;

    sget-object p1, Lkg/f3;->K:Lcg/z;

    invoke-virtual {p1}, Lcg/z;->d()I

    move-result p1

    const/16 v0, 0x46

    if-gt p1, v0, :cond_23a

    const/4 v8, 0x1

    :cond_23a
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_23f
    check-cast p1, Lkg/k;

    iget-boolean p1, p1, Lkg/k;->d:Z

    xor-int/2addr p1, v9

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_249
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f13048b

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_259
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1304c5

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_269
    check-cast p1, Lkg/k;

    const-wide v0, 0xb76f00000000L

    invoke-static {v0, v1, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130062

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0xb77300000000L

    invoke-static {v0, v1, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object p1

    :pswitch_289
    check-cast p1, Lkg/k;

    const/16 p1, 0x2d9

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_292
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x2a

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_29c
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130509

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_2ac
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x55

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_2b6
    check-cast p1, Log/a0$a;

    iget p1, p1, Log/a0$a;->a:I

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_2bf
    check-cast p1, Ljava/lang/Byte;

    invoke-virtual {p1}, Ljava/lang/Byte;->byteValue()B

    move-result p1

    and-int/lit16 p1, p1, 0xff

    const/16 v0, 0x17

    invoke-static {v0}, La4/c;->e(I)V

    invoke-static {p1, v0}, Ljava/lang/Integer;->toString(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eq v0, v9, :cond_2db

    if-ne v0, v5, :cond_2d9

    goto :goto_2e1

    :cond_2d9
    const/4 p1, 0x0

    throw p1

    :cond_2db
    const-string v0, "0"

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_2e1
    return-object p1

    :pswitch_data_2e2
    .packed-switch 0x0
        :pswitch_2bf
        :pswitch_2b6
        :pswitch_2ac
        :pswitch_29c
        :pswitch_292
        :pswitch_289
        :pswitch_269
        :pswitch_259
        :pswitch_249
        :pswitch_23f
        :pswitch_22d
        :pswitch_223
        :pswitch_21a
        :pswitch_208
        :pswitch_1a2
        :pswitch_18a
        :pswitch_180
        :pswitch_170
        :pswitch_166
        :pswitch_156
        :pswitch_120
        :pswitch_117
        :pswitch_107
        :pswitch_fd
        :pswitch_c7
        :pswitch_b7
        :pswitch_ae
        :pswitch_a5
        :pswitch_1e
    .end packed-switch

    :sswitch_data_320
    .sparse-switch
        0x1bc04 -> :sswitch_ee
        0x682d6ed -> :sswitch_e7
        0x682d6f1 -> :sswitch_e0
        0x682d6f8 -> :sswitch_d9
    .end sparse-switch

    :sswitch_data_332
    .sparse-switch
        0x1bc04 -> :sswitch_147
        0x682d6ed -> :sswitch_140
        0x682d6f1 -> :sswitch_139
        0x682d6f8 -> :sswitch_132
    .end sparse-switch
.end method
