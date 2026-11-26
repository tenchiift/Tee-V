###### Class dh.d (dh.d)
.class public final Ldh/d;
.super Ldh/j$a;


# static fields
.field public static final b:Lcc/n;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcg/y;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcg/y;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Ldh/d;->b:Lcc/n;

    return-void
.end method


# virtual methods
.method public final a()Ldh/e;
    .registers 4

    new-instance v0, Ldh/e;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    new-instance v1, Lah/d0;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Lah/d0;-><init>(Ljava/lang/Object;I)V

    invoke-direct {v0, v1}, Ldh/e;-><init>(Lah/d0;)V

    return-object v0
.end method

.method public final c()V
    .registers 4

    iget-object v0, p0, Ldh/j$a;->a:Ldh/j;

    if-eqz v0, :cond_5

    goto :goto_10

    :cond_5
    const-wide v0, 0x17fd00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v0, 0x0

    :goto_10
    const/4 v1, 0x1

    invoke-static {v1, v0}, Ldh/d$a;->a(ZLdh/j;)V

    return-void
.end method

###### Class dh.d.a (dh.d$a)
.class public final Ldh/d$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a(ZLdh/j;)V
    .registers 14

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz p0, :cond_3e

    sget-object v4, Lah/e2;->a:Lah/e2;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lah/e2;->d:Lah/p2;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v5, v7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sget-wide v9, Lag/g0;->a:J

    add-long/2addr v7, v9

    const/16 v9, 0x16d

    invoke-static {v9, v7, v8}, Landroidx/appcompat/app/q;->b(IJ)J

    move-result-wide v7

    const-string v9, "110"

    invoke-static {v4, v9}, Lah/p2;->h(Lah/p2;Ljava/lang/String;)J

    move-result-wide v9

    cmp-long v4, v5, v9

    if-gtz v4, :cond_3b

    cmp-long v4, v9, v7

    if-gtz v4, :cond_3b

    const/4 v4, 0x1

    goto :goto_3c

    :cond_3b
    const/4 v4, 0x0

    :goto_3c
    iput-boolean v4, p1, Ldh/j;->d:Z

    :cond_3e
    sget-object v4, Ldh/d;->b:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lch/o;

    new-instance v5, Ldh/a;

    invoke-direct {v5, p0, p1}, Ldh/a;-><init>(ZLdh/j;)V

    new-instance v6, Ldh/b;

    invoke-direct {v6, v0, v1, p1, p0}, Ldh/b;-><init>(JLdh/j;Z)V

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide p0, 0x82a600000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {p0, p1, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide p0, 0x82ad00000000L

    invoke-static {p0, p1, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object p0, Lvh/b0;->a:Lcc/n;

    invoke-static {}, Lvh/k;->f()Ljava/lang/String;

    move-result-object p0

    const-wide v7, 0x82c000000000L

    invoke-static {v7, v8, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p0}, Lvh/b0;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-wide v7, 0x82ce00000000L

    invoke-static {v7, v8, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object p1

    const-string v1, "^"

    invoke-static {v1, p0}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v4, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    const-wide v7, 0x82d600000000L

    invoke-static {v7, v8, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p1

    const-wide v7, 0x82e400000000L

    invoke-static {v7, v8, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v7, 0x82f000000000L

    invoke-static {v7, v8, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v4, Lah/d4;

    const/4 v7, 0x2

    invoke-direct {v4, v7}, Lah/d4;-><init>(I)V

    invoke-static {p1, v1, v4}, Ldc/k;->z([BLjava/lang/String;Lpc/l;)Ljava/lang/String;

    move-result-object p1

    const-wide v8, 0x82f100000000L

    invoke-static {v8, v9, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v8, 0x82f700000000L

    invoke-static {v8, v9, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {}, Lvh/k;->c()I

    move-result v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Lcc/j;

    invoke-direct {v9, v4, v8}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v10, 0x82ff00000000L

    invoke-static {v10, v11, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v8, Lcc/j;

    invoke-direct {v8, v4, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v10, 0x830500000000L

    invoke-static {v10, v11, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/b;->j()Ljava/lang/String;

    move-result-object v0

    new-instance v4, Lcc/j;

    invoke-direct {v4, p1, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p1, 0x3

    new-array p1, p1, [Lcc/j;

    aput-object v9, p1, v3

    aput-object v8, p1, v2

    aput-object v4, p1, v7

    invoke-static {p1}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object p1

    new-instance v0, Lzf/a;

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1, p1, v3}, Lzf/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    new-instance p1, Lch/n;

    invoke-direct {p1, p0, v6, v5, v3}, Lch/n;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v0, p1, v7}, Lch/o;->b(Lzf/a;Lpc/l;I)V

    return-void
.end method
