###### Class ch.n (ch.n)
.class public final synthetic Lch/n;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 5

    iput p4, p0, Lch/n;->a:I

    iput-object p1, p0, Lch/n;->b:Ljava/lang/Object;

    iput-object p2, p0, Lch/n;->c:Ljava/lang/Object;

    iput-object p3, p0, Lch/n;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    iget v0, p0, Lch/n;->a:I

    const/4 v1, 0x1

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    iget-object v3, p0, Lch/n;->d:Ljava/lang/Object;

    iget-object v4, p0, Lch/n;->c:Ljava/lang/Object;

    iget-object v5, p0, Lch/n;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_160

    check-cast v5, Log/v;

    check-cast v4, Landroid/app/Activity;

    check-cast v3, Loh/h3;

    check-cast p1, Log/a0$a;

    const-wide v6, 0x773f00000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Lsh/a;

    new-instance v2, Loh/z2;

    invoke-direct {v2, v3, v1}, Loh/z2;-><init>(Loh/h3;I)V

    const/4 v1, 0x2

    invoke-direct {v0, p1, v5, v2, v1}, Lsh/a;-><init>(Log/a0$a;Log/v;Lpc/a;I)V

    invoke-virtual {v0, v4}, Lsh/a;->m(Landroid/app/Activity;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_2f
    check-cast v5, Ljh/a0;

    check-cast v4, Landroid/util/JsonReader;

    check-cast v3, Ljh/a0$c;

    check-cast p1, Ljava/lang/String;

    invoke-static {p1, v4}, Ljh/a0;->a(Ljava/lang/String;Landroid/util/JsonReader;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_41

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto/16 :goto_ae

    :cond_41
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/16 v1, 0xc45

    if-eq v0, v1, :cond_8c

    const v1, 0x313c79

    if-eq v0, v1, :cond_70

    const v1, 0x337a8b

    if-eq v0, v1, :cond_54

    goto :goto_94

    :cond_54
    const-string v0, "name"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5d

    goto :goto_94

    :cond_5d
    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v5, Ljh/a0;->k:Ljava/util/Set;

    invoke-static {v4, p1, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v3, Ljh/a0$c;->b:Ljava/lang/String;

    goto :goto_ac

    :cond_70
    const-string v0, "icon"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_79

    goto :goto_94

    :cond_79
    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v5, Ljh/a0;->k:Ljava/util/Set;

    invoke-static {v4, p1, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v3, Ljh/a0$c;->c:Ljava/lang/String;

    goto :goto_ac

    :cond_8c
    const-string v0, "bg"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9a

    :goto_94
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v4}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_ac

    :cond_9a
    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v5, Ljh/a0;->k:Ljava/util/Set;

    invoke-static {v4, p1, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v3, Ljh/a0$c;->d:Ljava/lang/String;

    :goto_ac
    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_ae
    return-object p1

    :pswitch_af
    check-cast v5, Ljava/lang/String;

    check-cast v4, Ldh/b;

    check-cast v3, Ldh/a;

    check-cast p1, Lch/o$a;

    const-wide v6, 0x840b00000000L    # 7.1729823721999E-310

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v6, 0x841000000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    const-wide v6, 0x841400000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0x5e

    const/16 v8, 0x24

    invoke-virtual {v6, v7, v8}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v6

    const-string v7, "as"

    const-string v8, "2k"

    invoke-static {v7, v6, v8, v5}, La9/a;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {v5, v6}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v5

    const-wide v6, 0x841b00000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v0

    const-wide v5, 0x842900000000L

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lcg/f;

    invoke-direct {v6, v1}, Lcg/f;-><init>(I)V

    invoke-static {v0, v5, v6}, Ldc/k;->z([BLjava/lang/String;Lpc/l;)Ljava/lang/String;

    move-result-object v0

    iget-object p1, p1, Lch/o$a;->b:Ljava/lang/String;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_117

    invoke-virtual {v4}, Ldh/b;->invoke()Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_15f

    :cond_117
    const-wide v0, 0x842a00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_15a

    const-wide v5, 0x842d00000000L

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0xa

    invoke-static {v0, p1}, Lxc/o;->r0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_144

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    :cond_144
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v5, v7

    const/16 p1, 0x3e8

    int-to-long v7, p1

    div-long/2addr v5, v7

    long-to-int p1, v5

    if-le v1, p1, :cond_15a

    invoke-virtual {v4}, Ldh/b;->invoke()Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_15f

    :cond_15a
    invoke-virtual {v3}, Ldh/a;->invoke()Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_15f
    return-object p1

    :pswitch_data_160
    .packed-switch 0x0
        :pswitch_af
        :pswitch_2f
    .end packed-switch
.end method
