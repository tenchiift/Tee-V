###### Class sh.q1 (sh.q1)
.class public final Lsh/q1;
.super Lsh/d;


# static fields
.field public static j:Lsh/q1$c;

.field public static final k:Lcc/n;


# instance fields
.field public final e:Lnh/u;

.field public final f:Lcc/n;

.field public final g:Lcc/n;

.field public h:Lmh/p;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lmh/p<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public i:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lgh/j;

    const/16 v1, 0xd

    invoke-direct {v0, v1}, Lgh/j;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lsh/q1;->k:Lcc/n;

    return-void
.end method

.method public constructor <init>(Lnh/u;)V
    .registers 3

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lsh/d;-><init>(I)V

    iput-object p1, p0, Lsh/q1;->e:Lnh/u;

    new-instance p1, Lah/d0;

    const/16 v0, 0xe

    invoke-direct {p1, p0, v0}, Lah/d0;-><init>(Ljava/lang/Object;I)V

    new-instance v0, Lcc/n;

    invoke-direct {v0, p1}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v0, p0, Lsh/q1;->f:Lcc/n;

    new-instance p1, Lah/s;

    const/16 v0, 0xf

    invoke-direct {p1, v0}, Lah/s;-><init>(I)V

    new-instance v0, Lcc/n;

    invoke-direct {v0, p1}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v0, p0, Lsh/q1;->g:Lcc/n;

    return-void
.end method

.method public static F(Ljava/lang/Integer;)Ljava/lang/String;
    .registers 8

    const v0, 0x7f13033c

    const v1, 0x7f13039b

    const/4 v2, -0x1

    const-string v3, " "

    if-nez p0, :cond_61

    sget-object p0, Lkg/g3;->i1:Lkg/g3;

    const/4 v4, 0x1

    invoke-virtual {p0, v4}, Lkg/g3;->t(Z)J

    move-result-wide v4

    long-to-int p0, v4

    const-string v4, ")"

    const-string v5, " ("

    const v6, 0x7f130074

    if-ne p0, v2, :cond_33

    sget-object p0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p0

    invoke-virtual {p0, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v5, v0, v4}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_33
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_61
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ne v4, v2, :cond_72

    sget-object p0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_72
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    div-int/lit8 v1, v1, 0x3c

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v4, 0x7f1302d0

    invoke-virtual {v2, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    rem-int/lit8 p0, p0, 0x3c

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-static {v4, v3, v0}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static o(Lsh/q1;)Lcc/r;
    .registers 6

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lsh/q1;->e:Lnh/u;

    iget-object v1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v1, :cond_a

    goto :goto_b

    :cond_a
    move-object v1, v0

    :goto_b
    iget v1, v1, Log/i0;->g:I

    iget-object v2, p0, Lsh/q1;->e:Lnh/u;

    iget-object v2, v2, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v2, v2, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v2, :cond_16

    goto :goto_17

    :cond_16
    move-object v2, v0

    :goto_17
    iget v2, v2, Log/i0;->h:I

    new-instance v3, Landroid/app/PictureInPictureParams$Builder;

    new-instance v3, Landroid/app/PictureInPictureParams$Builder;

    invoke-direct {v3}, Landroid/app/PictureInPictureParams$Builder;-><init>()V

    if-lez v1, :cond_2c

    if-lez v2, :cond_2c

    new-instance v4, Landroid/util/Rational;

    invoke-direct {v4, v1, v2}, Landroid/util/Rational;-><init>(II)V

    goto :goto_35

    :catch_2a
    move-exception v1

    goto :goto_52

    :cond_2c
    new-instance v4, Landroid/util/Rational;

    const/16 v1, 0x10

    const/16 v2, 0x9

    invoke-direct {v4, v1, v2}, Landroid/util/Rational;-><init>(II)V

    :goto_35
    invoke-virtual {v3, v4}, Landroid/app/PictureInPictureParams$Builder;->setAspectRatio(Landroid/util/Rational;)Landroid/app/PictureInPictureParams$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/PictureInPictureParams$Builder;->build()Landroid/app/PictureInPictureParams;

    move-result-object v1

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1f

    if-lt v2, v3, :cond_4a

    iget-object v2, p0, Lsh/q1;->e:Lnh/u;

    iget-object v2, v2, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v2, v1}, Landroid/app/Activity;->setPictureInPictureParams(Landroid/app/PictureInPictureParams;)V

    :cond_4a
    iget-object v2, p0, Lsh/q1;->e:Lnh/u;

    iget-object v2, v2, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v2, v1}, Landroid/app/Activity;->enterPictureInPictureMode(Landroid/app/PictureInPictureParams;)Z
    :try_end_51
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_51} :catch_2a

    goto :goto_63

    :goto_52
    sget-boolean v2, Lvh/m1;->a:Z

    iget-object p0, p0, Lsh/q1;->e:Lnh/u;

    iget-object p0, p0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_60

    const-string v1, "Error encountered"

    :cond_60
    invoke-static {p0, v1, v0}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    :goto_63
    sget-object p0, Lcc/r;->a:Lcc/r;

    return-object p0
.end method

.method public static s()Ljava/util/List;
    .registers 4

    sget-object v0, Lkg/f3;->z:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_15

    const-string v1, ","

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x6

    invoke-static {v0, v1, v2, v3}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_15
    sget-object v0, Ldc/u;->a:Ldc/u;

    return-object v0
.end method


# virtual methods
.method public final A()V
    .registers 30

    move-object/from16 v0, p0

    const-string v1, "player"

    const-string v2, "scale"

    invoke-static {v1, v2}, Log/b0;->k(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lsh/q1;->e:Lnh/u;

    iget-object v2, v1, Lnh/u;->b:Lng/e;

    invoke-virtual {v2}, Lng/e;->q()Lah/m1;

    move-result-object v2

    iget-object v2, v2, Lah/m1;->o:Ljava/lang/Integer;

    const/16 v3, 0x64

    if-eqz v2, :cond_1c

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_1e

    :cond_1c
    const/16 v2, 0x64

    :goto_1e
    new-instance v4, Lsh/h;

    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    const v6, 0x7f1304a3

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lsh/p0;

    const/4 v7, 0x1

    invoke-direct {v6, v0, v7}, Lsh/p0;-><init>(Lsh/q1;I)V

    const/4 v8, 0x4

    invoke-direct {v4, v5, v6, v8}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const/16 v5, 0x32

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/16 v6, 0x37

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/16 v9, 0x3c

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/16 v10, 0x41

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const/16 v11, 0x46

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const/16 v12, 0x4b

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const/16 v13, 0x50

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const/16 v14, 0x55

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    const/16 v15, 0x5a

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    const/16 v16, 0x5f

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v17, 0x69

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    const/16 v18, 0x6e

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    const/16 v19, 0x73

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    const/16 v20, 0x78

    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    const/16 v21, 0x7d

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    const/16 v22, 0x82

    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v22

    const/16 v23, 0x87

    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    const/16 v24, 0x8c

    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v24

    const/16 v25, 0x91

    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v25

    const/16 v26, 0x96

    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v26

    const/16 v27, 0x1

    const/16 v7, 0x15

    new-array v7, v7, [Ljava/lang/Integer;

    const/16 v28, 0x0

    aput-object v5, v7, v28

    aput-object v6, v7, v27

    const/4 v5, 0x2

    aput-object v9, v7, v5

    const/4 v5, 0x3

    aput-object v10, v7, v5

    aput-object v11, v7, v8

    const/4 v5, 0x5

    aput-object v12, v7, v5

    const/4 v5, 0x6

    aput-object v13, v7, v5

    const/4 v5, 0x7

    aput-object v14, v7, v5

    const/16 v5, 0x8

    aput-object v15, v7, v5

    const/16 v5, 0x9

    aput-object v16, v7, v5

    const/16 v5, 0xa

    aput-object v3, v7, v5

    const/16 v3, 0xb

    aput-object v17, v7, v3

    const/16 v3, 0xc

    aput-object v18, v7, v3

    const/16 v3, 0xd

    aput-object v19, v7, v3

    const/16 v3, 0xe

    aput-object v20, v7, v3

    const/16 v3, 0xf

    aput-object v21, v7, v3

    const/16 v3, 0x10

    aput-object v22, v7, v3

    const/16 v3, 0x11

    aput-object v23, v7, v3

    const/16 v3, 0x12

    aput-object v24, v7, v3

    const/16 v3, 0x13

    aput-object v25, v7, v3

    const/16 v3, 0x14

    aput-object v26, v7, v3

    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_10c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_150

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    const-string v6, "%"

    invoke-static {v5, v6}, Lcom/applovin/impl/v8;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-ne v5, v2, :cond_126

    const/4 v7, 0x1

    goto :goto_127

    :cond_126
    const/4 v7, 0x0

    :goto_127
    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v15

    if-ne v5, v2, :cond_130

    const/16 v16, 0x1

    goto :goto_132

    :cond_130
    const/16 v16, 0x0

    :goto_132
    new-instance v7, Lsh/j1;

    invoke-direct {v7, v0, v5}, Lsh/j1;-><init>(Lsh/q1;I)V

    const v21, 0xf3fe

    move-object v5, v6

    const/4 v6, 0x0

    move-object/from16 v20, v7

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    invoke-static/range {v4 .. v21}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_10c

    :cond_150
    iget-object v1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v4, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

.method public final B(Lnh/u;)V
    .registers 27

    move-object/from16 v0, p1

    new-instance v1, Lsh/h;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f1304d3

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lsh/q0;

    const/4 v4, 0x1

    move-object/from16 v5, p0

    invoke-direct {v3, v5, v4}, Lsh/q0;-><init>(Lsh/q1;I)V

    const/4 v6, 0x4

    invoke-direct {v1, v2, v3, v6}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const/16 v2, 0xa

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v7, 0xf

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/16 v9, 0x14

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/16 v10, 0x1e

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const/16 v11, 0x2d

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const/16 v12, 0x3c

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const/16 v13, 0x5a

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const/16 v14, 0x78

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    const/16 v15, 0x96

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    const/16 v16, 0xb4

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    const/16 v17, 0xd2

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    const/16 v18, 0xf0

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    const/16 v19, 0x10e

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    const/16 v20, 0x12c

    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    const/16 v21, -0x1

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    const/16 v22, 0xa

    const/16 v2, 0x10

    new-array v2, v2, [Ljava/lang/Integer;

    const/16 v23, 0x0

    const/16 v24, 0x0

    aput-object v23, v2, v24

    aput-object v3, v2, v4

    const/4 v3, 0x2

    aput-object v8, v2, v3

    const/4 v3, 0x3

    aput-object v9, v2, v3

    aput-object v10, v2, v6

    const/4 v3, 0x5

    aput-object v11, v2, v3

    const/4 v3, 0x6

    aput-object v12, v2, v3

    const/4 v3, 0x7

    aput-object v13, v2, v3

    const/16 v3, 0x8

    aput-object v14, v2, v3

    const/16 v3, 0x9

    aput-object v15, v2, v3

    aput-object v16, v2, v22

    const/16 v3, 0xb

    aput-object v17, v2, v3

    const/16 v3, 0xc

    aput-object v18, v2, v3

    const/16 v3, 0xd

    aput-object v19, v2, v3

    const/16 v3, 0xe

    aput-object v20, v2, v3

    aput-object v21, v2, v7

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v19

    :goto_ba
    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_100

    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-static {v2}, Lsh/q1;->F(Ljava/lang/Integer;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, v0, Lnh/u;->p:Ljava/lang/Integer;

    invoke-static {v4, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v12

    new-instance v4, Lah/w0;

    invoke-direct {v4, v6, v0, v2}, Lah/w0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v18, 0xfbfe

    move-object v2, v3

    const/4 v3, 0x0

    move-object/from16 v17, v4

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x4

    const/4 v6, 0x0

    const/4 v8, 0x4

    const/4 v7, 0x0

    const/4 v9, 0x4

    const/4 v8, 0x0

    const/4 v10, 0x4

    const/4 v9, 0x0

    const/4 v11, 0x4

    const/4 v10, 0x0

    const/4 v13, 0x4

    const/4 v11, 0x0

    const/4 v14, 0x4

    const/4 v13, 0x0

    const/4 v15, 0x4

    const/4 v14, 0x0

    const/16 v16, 0x4

    const/4 v15, 0x0

    const/16 v20, 0x4

    const/16 v16, 0x0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object/from16 v5, p0

    const/4 v6, 0x4

    goto :goto_ba

    :cond_100
    iget-object v0, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v1, v0}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

.method public final C(ILjava/lang/String;Z)V
    .registers 9

    const-string v0, "player"

    const-string v1, "track"

    invoke-static {v0, v1}, Log/b0;->k(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lsh/q1;->e:Lnh/u;

    iget-object v0, v0, Lnh/u;->b:Lng/e;

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne p1, v1, :cond_12

    const/4 v1, 0x1

    goto :goto_13

    :cond_12
    const/4 v1, 0x0

    :goto_13
    if-ne p1, v3, :cond_17

    const/4 v4, 0x1

    goto :goto_18

    :cond_17
    const/4 v4, 0x0

    :goto_18
    if-eqz v1, :cond_24

    const-string v1, "bl-vt"

    invoke-virtual {v0, v1}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2f

    :goto_22
    const/4 v2, 0x1

    goto :goto_2f

    :cond_24
    if-eqz v4, :cond_2f

    const-string v1, "bl-at"

    invoke-virtual {v0, v1}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2f

    goto :goto_22

    :cond_2f
    :goto_2f
    iget-object v0, p0, Lsh/q1;->e:Lnh/u;

    iget-object v0, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v0, :cond_38

    goto :goto_39

    :cond_38
    const/4 v0, 0x0

    :goto_39
    instance-of v1, v0, Lpg/m;

    if-eqz v1, :cond_67

    if-eqz v2, :cond_43

    invoke-virtual {p0, p1, p2, p3}, Lsh/q1;->v(ILjava/lang/String;Z)V

    return-void

    :cond_43
    check-cast v0, Lpg/m;

    iget-object p2, v0, Lpg/m;->s:Lpg/d;

    if-eqz p2, :cond_66

    new-instance v0, Lpg/e$d;

    invoke-direct {v0, p2, p1}, Lpg/e$d;-><init>(Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;I)V

    invoke-virtual {v0}, Lpg/e$d;->b()Z

    move-result p2

    if-eqz p2, :cond_61

    iget-object p2, p0, Lsh/q1;->e:Lnh/u;

    iget-object p2, p2, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    new-instance v1, Lsh/e1;

    invoke-direct {v1, p1, p0, p3}, Lsh/e1;-><init>(ILsh/q1;Z)V

    invoke-virtual {v0, p2, v1}, Lpg/e$d;->a(Landroid/app/Activity;Lpc/l;)V

    return-void

    :cond_61
    if-eqz p3, :cond_66

    invoke-virtual {p0}, Lsh/q1;->y()V

    :cond_66
    return-void

    :cond_67
    invoke-virtual {p0, p1, p2, p3}, Lsh/q1;->v(ILjava/lang/String;Z)V

    return-void
.end method

.method public final D(Lpc/a;)V
    .registers 38
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/a<",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Lsh/h;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v4, 0x7f130325

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x4

    invoke-direct {v2, v3, v1, v4}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    iget-object v3, v0, Lsh/q1;->e:Lnh/u;

    iget-object v3, v3, Lnh/u;->b:Lng/e;

    invoke-virtual {v3}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x2

    invoke-static {v2, v3, v4, v5}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    iget-object v3, v0, Lsh/q1;->e:Lnh/u;

    iget-object v6, v3, Lnh/u;->b:Lng/e;

    iget-object v3, v3, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v3, v3, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v3, :cond_2f

    goto :goto_30

    :cond_2f
    move-object v3, v4

    :goto_30
    invoke-virtual {v3, v5}, Log/i0;->l(I)Ljava/util/List;

    move-result-object v3

    const/4 v5, 0x1

    invoke-static {v3, v6, v5}, Lag/h0;->o(Ljava/util/List;Lng/e;Z)Ljava/util/List;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Ljava/lang/Iterable;

    new-instance v11, Lkg/u1;

    const/16 v13, 0x1d

    invoke-direct {v11, v13}, Lkg/u1;-><init>(I)V

    const/16 v12, 0x1e

    const-string v8, "\n"

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v7 .. v12}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const v8, 0x7f130328

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v9

    invoke-virtual {v9, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " ("

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const/16 v10, 0x918

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-instance v11, Lsh/f1;

    const/4 v12, 0x0

    invoke-direct {v11, v0, v12}, Lsh/f1;-><init>(Lsh/q1;I)V

    const v19, 0xffbc

    const/4 v14, 0x1

    const/4 v5, 0x0

    move-object v15, v6

    const/4 v6, 0x0

    move-object/from16 v16, v4

    move-object v4, v7

    const/4 v7, 0x0

    move-object/from16 v17, v8

    const/4 v8, 0x0

    move-object/from16 v18, v3

    move-object v3, v9

    move-object v9, v10

    const/4 v10, 0x0

    move-object/from16 v20, v18

    move-object/from16 v18, v11

    const/4 v11, 0x0

    const/16 v21, 0x0

    const/4 v12, 0x0

    const/16 v22, 0x1d

    const/4 v13, 0x0

    const/16 v23, 0x1

    const/4 v14, 0x0

    move-object/from16 v24, v15

    const/4 v15, 0x0

    move-object/from16 v25, v16

    const/16 v16, 0x0

    move-object/from16 v26, v17

    const/16 v17, 0x0

    move-object/from16 v28, v20

    move-object/from16 v27, v24

    move-object/from16 v29, v26

    const/4 v1, 0x1

    invoke-static/range {v2 .. v19}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    iget-object v3, v0, Lsh/q1;->e:Lnh/u;

    iget-object v3, v3, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v4, v3, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v4, :cond_c4

    goto :goto_c6

    :cond_c4
    move-object/from16 v4, v25

    :goto_c6
    invoke-virtual {v4, v1}, Log/i0;->l(I)Ljava/util/List;

    move-result-object v3

    move-object/from16 v15, v27

    const/4 v4, 0x0

    invoke-static {v3, v15, v4}, Lag/h0;->o(Ljava/util/List;Lng/e;Z)Ljava/util/List;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Ljava/lang/Iterable;

    new-instance v9, Lsh/g1;

    invoke-direct {v9, v4}, Lsh/g1;-><init>(I)V

    const/16 v10, 0x1e

    const-string v6, "\n"

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v5 .. v10}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const v6, 0x7f130326

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v6, v29

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v3, v28

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0x57d

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    new-instance v8, Lsh/y0;

    invoke-direct {v8, v0, v1}, Lsh/y0;-><init>(Lsh/q1;I)V

    const v19, 0xffbc

    move-object v4, v5

    const/16 v21, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v3, v7

    const/4 v7, 0x0

    move-object/from16 v18, v8

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object/from16 v30, v28

    move-object/from16 v31, v29

    invoke-static/range {v2 .. v19}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    sget-object v3, Lkg/g3;->P3:Lkg/g3;

    invoke-virtual {v3, v1}, Lkg/g3;->t(Z)J

    move-result-wide v4

    long-to-int v5, v4

    const v4, 0x7f130327

    if-ltz v5, :cond_1d4

    iget-object v5, v0, Lsh/q1;->e:Lnh/u;

    iget-object v5, v5, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v5, v5, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v5, :cond_14d

    goto :goto_14f

    :cond_14d
    move-object/from16 v5, v25

    :goto_14f
    const/4 v6, 0x3

    invoke-virtual {v5, v6}, Log/i0;->l(I)Ljava/util/List;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Ljava/lang/Iterable;

    new-instance v10, Lkg/i2;

    const/16 v7, 0x1d

    invoke-direct {v10, v7}, Lkg/i2;-><init>(I)V

    const/16 v11, 0x1e

    const-string v7, "\n"

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v6 .. v11}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v7, v31

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v5, v30

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/16 v9, 0x369

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    new-instance v10, Lsh/a1;

    invoke-direct {v10, v0, v1}, Lsh/a1;-><init>(Lsh/q1;I)V

    const v19, 0xffbc

    move-object/from16 v28, v5

    const/4 v5, 0x0

    move-object v4, v6

    const v11, 0x7f130327

    const/4 v6, 0x0

    move-object/from16 v29, v7

    const/4 v7, 0x0

    move-object v12, v3

    move-object v3, v8

    const/4 v8, 0x0

    move-object/from16 v18, v10

    const/4 v10, 0x0

    const v13, 0x7f130327

    const/4 v11, 0x0

    move-object v14, v12

    const/4 v12, 0x0

    const v15, 0x7f130327

    const/4 v13, 0x0

    move-object/from16 v16, v14

    const/4 v14, 0x0

    const v17, 0x7f130327

    const/4 v15, 0x0

    move-object/from16 v20, v16

    const/16 v16, 0x0

    const v21, 0x7f130327

    const/16 v17, 0x0

    move-object/from16 v32, v20

    move-object/from16 v33, v28

    move-object/from16 v34, v29

    invoke-static/range {v2 .. v19}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_1da

    :cond_1d4
    move-object/from16 v32, v3

    move-object/from16 v33, v30

    move-object/from16 v34, v31

    :goto_1da
    sget-object v3, Lkg/g3;->y0:Lkg/g3;

    invoke-virtual {v3, v1}, Lkg/g3;->t(Z)J

    move-result-wide v3

    long-to-int v4, v3

    if-ltz v4, :cond_2fe

    const v3, 0x7f1303f7

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const v4, 0x7f1303f8

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v5, v33

    move-object/from16 v6, v34

    invoke-static {v3, v6, v4, v5}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x410

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v4, Lah/z0;

    const/16 v7, 0x9

    move-object/from16 v9, p1

    invoke-direct {v4, v7, v0, v9}, Lah/z0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v18, 0xffbe

    move-object v1, v2

    move-object v2, v3

    const/4 v14, 0x1

    const/4 v3, 0x0

    move-object/from16 v17, v4

    const/4 v4, 0x0

    move-object/from16 v28, v5

    const/4 v5, 0x0

    move-object/from16 v29, v6

    const/4 v6, 0x0

    const/16 v9, 0x9

    const/4 v7, 0x0

    const/16 v10, 0x9

    const/4 v9, 0x0

    const/16 v11, 0x9

    const/4 v10, 0x0

    const/16 v12, 0x9

    const/4 v11, 0x0

    const/16 v13, 0x9

    const/4 v12, 0x0

    const/16 v15, 0x9

    const/4 v13, 0x0

    const/16 v23, 0x1

    const/4 v14, 0x0

    const/16 v16, 0x9

    const/4 v15, 0x0

    const/16 v19, 0x9

    const/16 v16, 0x0

    move-object/from16 v20, v28

    move-object/from16 v0, v29

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object v2, v1

    const v1, 0x7f1300af

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const v3, 0x7f130074

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v1, v20

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lsh/h;->i(Ljava/lang/String;)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v15, 0x7f130327

    invoke-virtual {v3, v15}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v14, v32

    const/4 v4, 0x1

    invoke-virtual {v14, v4}, Lkg/g3;->t(Z)J

    move-result-wide v5

    long-to-int v6, v5

    if-lez v6, :cond_28c

    const/4 v5, 0x1

    :goto_28a
    const/4 v14, 0x1

    goto :goto_28e

    :cond_28c
    const/4 v5, 0x0

    goto :goto_28a

    :goto_28e
    new-instance v4, Lsh/h1;

    const/4 v6, 0x0

    invoke-direct {v4, v6}, Lsh/h1;-><init>(I)V

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v12

    new-instance v5, Lah/x1;

    const/16 v6, 0xb

    invoke-direct {v5, v6}, Lah/x1;-><init>(I)V

    const v18, 0xfbfa

    move-object/from16 v28, v1

    move-object v1, v2

    move-object v2, v3

    const/4 v3, 0x0

    move-object/from16 v17, v5

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/16 v23, 0x1

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    move-object/from16 v35, v28

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object v2, v1

    const v1, 0x7f1304ec

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const v3, 0x7f130156

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v5, v35

    invoke-static {v1, v0, v3, v5}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lkg/g3;->o0:Lkg/g3;

    const/4 v14, 0x1

    invoke-virtual {v1, v14}, Lkg/g3;->l(Z)Z

    move-result v1

    new-instance v4, Log/p;

    const/16 v15, 0x9

    invoke-direct {v4, v15}, Log/p;-><init>(I)V

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v12

    new-instance v1, Lah/a3;

    const/16 v3, 0xf

    invoke-direct {v1, v3}, Lah/a3;-><init>(I)V

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object/from16 v17, v1

    move-object v1, v2

    move-object v2, v0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object v2, v1

    :cond_2fe
    move-object/from16 v0, p0

    iget-object v1, v0, Lsh/q1;->e:Lnh/u;

    iget-object v1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v2, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

.method public final E(Lpc/a;)V
    .registers 31
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/a<",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/16 v2, 0x1d3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const-string v2, "player"

    const-string v3, "zoom"

    invoke-static {v2, v3}, Log/b0;->k(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v3, Lsh/h;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v4, 0x7f130406

    invoke-virtual {v2, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x4

    invoke-direct {v3, v2, v1, v4}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const/4 v2, 0x1

    const/4 v4, 0x1

    :goto_26
    const/16 v5, 0x9

    const/4 v6, 0x0

    if-ge v4, v5, :cond_d1

    const v5, 0x7f130405

    packed-switch v4, :pswitch_data_16c

    sget-object v7, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    :goto_3b
    move-object v12, v5

    goto :goto_89

    :pswitch_3d
    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    const v7, 0x7f130131

    invoke-virtual {v5, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    goto :goto_3b

    :pswitch_4b
    const-string v5, "18:9"

    goto :goto_3b

    :pswitch_4e
    const-string v5, "21:9"

    goto :goto_3b

    :pswitch_51
    const-string v5, "16:9"

    goto :goto_3b

    :pswitch_54
    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    const v7, 0x7f130408

    invoke-virtual {v5, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    goto :goto_3b

    :pswitch_62
    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    const v7, 0x7f130407

    invoke-virtual {v5, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    goto :goto_3b

    :pswitch_70
    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    const v7, 0x7f130404

    invoke-virtual {v5, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    goto :goto_3b

    :pswitch_7e
    sget-object v7, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    goto :goto_3b

    :goto_89
    iget-object v5, v0, Lsh/q1;->e:Lnh/u;

    iget-object v5, v5, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v5, v5, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v5, :cond_92

    goto :goto_93

    :cond_92
    const/4 v5, 0x0

    :goto_93
    iget v5, v5, Log/i0;->n:I

    if-ne v5, v4, :cond_99

    const/4 v15, 0x1

    goto :goto_9a

    :cond_99
    const/4 v15, 0x0

    :goto_9a
    sget-boolean v5, Lvh/m1;->a:Z

    add-int/lit8 v5, v4, -0x1

    invoke-static {v5}, Lvh/m1;->s(I)I

    move-result v5

    new-instance v6, Lgg/a;

    invoke-direct {v6, v5}, Lgg/a;-><init>(I)V

    new-instance v5, Lrh/q;

    invoke-direct {v5, v0, v4, v1}, Lrh/q;-><init>(Lsh/q1;ILpc/a;)V

    const v28, 0xffd6

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    move-object v11, v3

    move-object/from16 v27, v5

    move-object/from16 v17, v6

    invoke-static/range {v11 .. v28}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_26

    :cond_d1
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v4, 0x7f1304a3

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v12

    iget-object v1, v0, Lsh/q1;->e:Lnh/u;

    iget-object v1, v1, Lnh/u;->b:Lng/e;

    invoke-virtual {v1}, Lng/e;->q()Lah/m1;

    move-result-object v1

    iget-object v1, v1, Lah/m1;->o:Ljava/lang/Integer;

    if-eqz v1, :cond_ef

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_f1

    :cond_ef
    const/16 v1, 0x64

    :goto_f1
    const-string v4, "%"

    invoke-static {v1, v4}, Lcom/applovin/impl/v8;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const/16 v1, 0x6eb

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    new-instance v1, Lsh/w0;

    invoke-direct {v1, v0, v2}, Lsh/w0;-><init>(Lsh/q1;I)V

    const v28, 0xffac

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x1

    const/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    move-object/from16 v27, v1

    move-object v11, v3

    invoke-static/range {v11 .. v28}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v4, 0x7f130483

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v5, Lsh/i1;

    invoke-direct {v5, v0, v6}, Lsh/i1;-><init>(Lsh/q1;I)V

    const v20, 0xffae

    move-object/from16 v19, v5

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v16, 0x0

    const/16 v18, 0x0

    move-object v4, v1

    const v1, 0x7f130483

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/16 v4, 0x58

    const/16 v5, 0x59

    invoke-virtual {v1, v4, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v4

    new-instance v1, Lsh/x0;

    invoke-direct {v1, v0, v2}, Lsh/x0;-><init>(Lsh/q1;I)V

    const/4 v5, 0x0

    move-object/from16 v19, v1

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    iget-object v1, v0, Lsh/q1;->e:Lnh/u;

    iget-object v1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v3, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void

    :pswitch_data_16c
    .packed-switch 0x1
        :pswitch_7e
        :pswitch_70
        :pswitch_62
        :pswitch_54
        :pswitch_51
        :pswitch_4e
        :pswitch_4b
        :pswitch_3d
    .end packed-switch
.end method

.method public final c()Z
    .registers 9

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-wide v0, p0, Lsh/q1;->i:J

    sget-object v2, Lkg/g3;->u3:Lkg/g3;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lkg/g3;->t(Z)J

    move-result-wide v4

    long-to-int v2, v4

    int-to-long v4, v2

    add-long/2addr v0, v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v4, v6

    cmp-long v2, v0, v4

    if-gez v2, :cond_1a

    return v3

    :cond_1a
    const/4 v0, 0x0

    return v0
.end method

.method public final f(Lkg/e3;)Z
    .registers 3

    sget-object v0, Lkg/e3;->M:Lkg/e3;

    if-ne p1, v0, :cond_6

    const/4 p1, 0x1

    return p1

    :cond_6
    const/4 p1, 0x0

    return p1
.end method

.method public final h()I
    .registers 2

    const v0, 0x7f0d018f

    return v0
.end method

.method public final m(Landroid/app/Activity;)V
    .registers 18

    move-object/from16 v1, p0

    invoke-super/range {p0 .. p1}, Lsh/d;->m(Landroid/app/Activity;)V

    iget-object v0, v1, Lsh/d;->b:Lsh/w4;

    const/4 v2, 0x0

    if-eqz v0, :cond_b

    goto :goto_c

    :cond_b
    move-object v0, v2

    :goto_c
    const v3, 0x7f0a04ec

    invoke-virtual {v0, v3}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v3, 0x2

    if-eqz v0, :cond_1e

    new-instance v4, Lcom/applovin/impl/mediation/debugger/ui/testmode/c;

    invoke-direct {v4, v1, v3}, Lcom/applovin/impl/mediation/debugger/ui/testmode/c;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1e
    iget-object v0, v1, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_23

    goto :goto_24

    :cond_23
    move-object v0, v2

    :goto_24
    invoke-static {}, Lsh/q1$a;->a()Lcc/o;

    move-result-object v4

    iget-object v4, v4, Lcc/o;->b:Ljava/lang/Object;

    check-cast v4, Lcc/j;

    iget-object v4, v4, Lcc/j;->a:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Landroidx/recyclerview/widget/RecyclerView;

    const/4 v0, 0x0

    invoke-virtual {v5, v0}, Landroid/view/View;->setVisibility(I)V

    new-instance v4, Lmh/p;

    new-instance v6, Lsh/q1$d;

    invoke-direct {v6, v1}, Lsh/q1$d;-><init>(Lsh/q1;)V

    new-instance v8, Loh/o3;

    const/4 v15, 0x1

    move-object/from16 v7, p1

    invoke-direct {v8, v15, v1, v7}, Loh/o3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance v11, Lsh/c1;

    invoke-direct {v11, v0}, Lsh/c1;-><init>(I)V

    const/4 v13, 0x0

    const/16 v14, 0x6f4

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    invoke-direct/range {v4 .. v14}, Lmh/p;-><init>(Landroidx/recyclerview/widget/RecyclerView;Lmh/b;Lmh/s;Landroid/view/View$OnKeyListener;Lpc/l;Lpc/p;Lpc/l;III)V

    iput-object v4, v1, Lsh/q1;->h:Lmh/p;

    invoke-virtual {v4, v3, v0}, Lmh/p;->j(IZ)V

    const-string v0, "player"

    const-string v3, "menu"

    invoke-static {v0, v3}, Log/b0;->k(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Lsh/q1;->r()V

    iget-object v0, v1, Lsh/q1;->h:Lmh/p;

    if-nez v0, :cond_71

    move-object v0, v2

    :cond_71
    invoke-virtual {v0}, Lmh/p;->e()V

    sget-boolean v0, Lvh/m1;->a:Z

    iget-object v0, v1, Lsh/q1;->h:Lmh/p;

    if-nez v0, :cond_7b

    move-object v0, v2

    :cond_7b
    iget-object v0, v0, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    invoke-static {v0}, Lvh/m1;->p(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_91

    iget-object v0, v1, Lsh/q1;->h:Lmh/p;

    if-nez v0, :cond_88

    move-object v0, v2

    :cond_88
    sget-object v3, Lsh/q1;->j:Lsh/q1$c;

    if-nez v3, :cond_8e

    sget-object v3, Lsh/q1$c;->m:Lsh/q1$c;

    :cond_8e
    invoke-virtual {v0, v3, v2}, Lmh/p;->f(Ljava/lang/Object;Loh/d4$h;)Ljava/lang/Object;

    :cond_91
    :try_start_91
    iget-object v0, v1, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_96

    goto :goto_97

    :cond_96
    move-object v0, v2

    :goto_97
    invoke-virtual {v0}, Lsh/w4;->show()V

    sget-object v0, Lkg/g3;->u3:Lkg/g3;

    invoke-virtual {v0, v15}, Lkg/g3;->t(Z)J

    move-result-wide v3

    long-to-int v0, v3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v0}, Lsh/d;->l(Ljava/lang/Integer;)V
    :try_end_a8
    .catch Landroid/view/WindowManager$BadTokenException; {:try_start_91 .. :try_end_a8} :catch_a9

    return-void

    :catch_a9
    move-exception v0

    invoke-static {v0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

.method public final p(Landroid/app/Activity;)V
    .registers 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Lsh/h;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v4, 0x7f1303f2

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    const/4 v6, 0x6

    invoke-direct {v2, v3, v5, v6}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    invoke-static {}, Lsh/q1;->s()Ljava/util/List;

    move-result-object v3

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    sget-object v7, Lsh/a2;->a:Ljava/util/List;

    check-cast v7, Ljava/lang/Iterable;

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_2c
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const/4 v9, 0x1

    if-eqz v8, :cond_49

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v10, v8

    check-cast v10, Lcc/o;

    iget-object v10, v10, Lcc/o;->a:Ljava/lang/Object;

    sget-object v11, Lkg/g3;->b1:Lkg/g3;

    invoke-virtual {v11, v9}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2c

    goto :goto_4a

    :cond_49
    move-object v8, v5

    :goto_4a
    check-cast v8, Lcc/o;

    if-eqz v8, :cond_5b

    iget-object v7, v8, Lcc/o;->c:Ljava/lang/Object;

    check-cast v7, Lpc/a;

    if-eqz v7, :cond_5b

    invoke-interface {v7}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    goto :goto_5c

    :cond_5b
    move-object v7, v5

    :goto_5c
    const/16 v8, 0x5c7

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v10, Log/h0;

    const/4 v11, 0x7

    invoke-direct {v10, v11, v1, v0}, Log/h0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v19, 0xffbc

    move-object v11, v5

    const/4 v5, 0x0

    const/4 v12, 0x6

    const/4 v6, 0x0

    move-object v13, v3

    move-object v3, v4

    move-object v4, v7

    const/4 v7, 0x0

    move-object v9, v8

    const/4 v14, 0x1

    const/4 v8, 0x0

    move-object/from16 v18, v10

    const/4 v10, 0x0

    move-object v15, v11

    const/4 v11, 0x0

    const/16 v16, 0x6

    const/4 v12, 0x0

    move-object/from16 v17, v13

    const/4 v13, 0x0

    const/16 v20, 0x1

    const/4 v14, 0x0

    move-object/from16 v21, v15

    const/4 v15, 0x0

    const/16 v22, 0x6

    const/16 v16, 0x0

    move-object/from16 v23, v17

    const/16 v17, 0x0

    move-object/from16 v0, v23

    const/4 v1, 0x1

    invoke-static/range {v2 .. v19}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    sget-boolean v3, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-nez v3, :cond_122

    sget-object v3, Lkg/g3;->y0:Lkg/g3;

    invoke-virtual {v3, v1}, Lkg/g3;->t(Z)J

    move-result-wide v3

    long-to-int v4, v3

    if-ltz v4, :cond_122

    sget-object v3, Lkg/g3;->f3:Lkg/g3;

    invoke-virtual {v3, v1}, Lkg/g3;->t(Z)J

    move-result-wide v3

    long-to-int v4, v3

    if-ltz v4, :cond_122

    sget-object v3, Lsh/q1$c;->o:Lsh/q1$c;

    iget-object v3, v3, Lsh/q1$c;->a:Ljava/lang/String;

    invoke-interface {v0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_122

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v4, 0x7f1300be

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const v4, 0x7f1302e8

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, " ("

    const-string v6, ")"

    invoke-static {v3, v5, v4, v6}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lkg/f3;->M:Lcg/z;

    invoke-virtual {v4}, Lcg/z;->d()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    if-eqz v4, :cond_e2

    goto :goto_e4

    :cond_e2
    move-object/from16 v5, v21

    :goto_e4
    if-nez v5, :cond_f1

    const v4, 0x7f130074

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    :cond_f1
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-instance v8, Lgg/a;

    const/16 v5, 0x42

    invoke-direct {v8, v5}, Lgg/a;-><init>(I)V

    new-instance v5, Lah/z0;

    const/16 v6, 0xa

    move-object/from16 v7, p0

    move-object/from16 v9, p1

    invoke-direct {v5, v6, v9, v7}, Lah/z0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v19, 0xffdc

    move-object/from16 v18, v5

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v20, 0x1

    move-object/from16 v1, p0

    invoke-static/range {v2 .. v19}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_126

    :cond_122
    const/16 v20, 0x1

    move-object/from16 v1, p0

    :goto_126
    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v4, 0x7f1303f1

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lsh/h;->i(Ljava/lang/String;)V

    sget-object v3, Lkg/f3;->z:Lcg/z;

    invoke-virtual {v3}, Lcg/z;->b()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_14b

    const-string v4, ","

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x6

    invoke-static {v3, v4, v5, v6}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object v3

    goto :goto_14e

    :cond_14b
    const/4 v6, 0x6

    sget-object v3, Ldc/u;->a:Ldc/u;

    :goto_14e
    sget-object v4, Lsh/q1$c;->q:Ljc/a;

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_159
    :goto_159
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_172

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Lsh/q1$c;

    iget-object v8, v8, Lsh/q1$c;->a:Ljava/lang/String;

    invoke-interface {v3, v8}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_159

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_159

    :cond_172
    new-instance v3, Lsh/q1$f;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    invoke-static {v5, v3}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v21

    :goto_17f
    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1c8

    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lsh/q1$c;

    iget-object v4, v3, Lsh/q1$c;->b:Lpc/a;

    invoke-interface {v4}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    iget-object v5, v3, Lsh/q1$c;->a:Ljava/lang/String;

    invoke-interface {v0, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    xor-int/lit8 v5, v5, 0x1

    move v7, v5

    new-instance v5, Loh/n2;

    const/4 v8, 0x2

    invoke-direct {v5, v8, v1, v3}, Loh/n2;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v13

    new-instance v7, Lah/b1;

    invoke-direct {v7, v6, v1, v3}, Lah/b1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v19, 0xfbea

    move-object v3, v4

    const/4 v4, 0x0

    const/16 v16, 0x6

    const/4 v6, 0x0

    move-object/from16 v18, v7

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v22, 0x6

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-static/range {v2 .. v19}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const/4 v6, 0x6

    goto :goto_17f

    :cond_1c8
    move-object/from16 v9, p1

    invoke-virtual {v2, v9}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

.method public final q()V
    .registers 28

    move-object/from16 v1, p0

    iget-object v6, v1, Lsh/q1;->e:Lnh/u;

    iget-object v4, v6, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v7, v6, Lnh/u;->b:Lng/e;

    iget-object v5, v6, Lnh/u;->d:Lng/h;

    new-instance v8, Lsh/h;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v2, 0x7f130476

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x6

    const/4 v9, 0x0

    invoke-direct {v8, v0, v9, v2}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    sget-object v0, Lah/r0;->a:Lah/r0$b;

    invoke-static {v7}, Lah/r0;->c(Lng/e;)Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_27

    return-void

    :cond_27
    invoke-static {v0, v9}, Lvh/c0;->f(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v26

    :goto_37
    invoke-interface/range {v26 .. v26}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_fa

    invoke-interface/range {v26 .. v26}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lng/e;

    iget-boolean v0, v2, Lng/e;->k:Z

    const/4 v3, 0x1

    if-nez v0, :cond_51

    invoke-virtual {v6}, Lnh/u;->e()Z

    move-result v0

    if-eqz v0, :cond_51

    const/4 v0, 0x1

    goto :goto_52

    :cond_51
    const/4 v0, 0x0

    :goto_52
    iget-object v10, v2, Lng/e;->c:Ljava/lang/String;

    invoke-static {v2}, Log/a0;->l(Lng/e;)Log/a0$a;

    move-result-object v11

    if-eqz v11, :cond_5d

    iget-object v11, v11, Log/a0$a;->d:Ljava/lang/String;

    goto :goto_5e

    :cond_5d
    move-object v11, v9

    :goto_5e
    const-string v12, "  ("

    const-string v13, ")"

    invoke-static {v10, v12, v11, v13}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iget-object v11, v2, Lng/e;->f:Lng/c;

    if-eqz v11, :cond_6d

    iget-object v11, v11, Lng/c;->b:Ljava/lang/String;

    goto :goto_6e

    :cond_6d
    move-object v11, v9

    :goto_6e
    iget-boolean v12, v2, Lng/e;->k:Z

    if-eqz v12, :cond_b6

    sget-object v12, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v12

    const v13, 0x7f13032a

    invoke-virtual {v12, v13}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v12

    sget-object v13, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    sget-wide v15, Lag/g0;->a:J

    add-long/2addr v13, v15

    invoke-virtual {v2}, Lng/e;->p()J

    move-result-wide v15

    sub-long/2addr v13, v15

    move-object/from16 v16, v10

    const-wide/32 v9, 0x36ee80

    long-to-double v9, v9

    move/from16 v17, v0

    int-to-double v0, v3

    mul-double v9, v9, v0

    double-to-long v0, v9

    div-long/2addr v13, v0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "h)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_bc

    :cond_b6
    move/from16 v17, v0

    move-object/from16 v16, v10

    const-string v0, ""

    :goto_bc
    invoke-static {v11, v0}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v7}, Lng/e;->equals(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v19

    new-instance v9, Llh/r;

    const/4 v0, 0x7

    invoke-direct {v9, v0, v2, v4}, Llh/r;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance v0, Lsh/b1;

    move-object/from16 v1, p0

    move/from16 v3, v17

    invoke-direct/range {v0 .. v5}, Lsh/b1;-><init>(Lsh/q1;Lng/e;ZLstudio/scillarium/ottnavigator/PlayerActivity;Lng/h;)V

    const v25, 0xebfc

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v1, 0x0

    const/4 v15, 0x0

    move-object/from16 v21, v9

    move-object/from16 v9, v16

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v24, v0

    invoke-static/range {v8 .. v25}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object v9, v1

    move-object/from16 v1, p0

    goto/16 :goto_37

    :cond_fa
    invoke-virtual {v8, v4}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

.method public final r()V
    .registers 12

    sget-object v0, Lkg/g3;->y0:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->t(Z)J

    move-result-wide v2

    long-to-int v0, v2

    const/4 v2, 0x0

    if-ltz v0, :cond_25

    sget-object v0, Lah/p0;->a:Ljava/lang/Boolean;

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_20

    :cond_14
    sget-object v0, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    sput-object v3, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_20
    if-eqz v0, :cond_23

    goto :goto_25

    :cond_23
    const/4 v0, 0x0

    goto :goto_26

    :cond_25
    :goto_25
    const/4 v0, 0x1

    :goto_26
    invoke-static {}, Lsh/q1;->s()Ljava/util/List;

    move-result-object v3

    sget-object v4, Lsh/q1$c;->q:Ljc/a;

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_35
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    iget-object v7, p0, Lsh/q1;->e:Lnh/u;

    if-eqz v6, :cond_6d

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v8, v6

    check-cast v8, Lsh/q1$c;

    iget-boolean v9, v8, Lsh/q1$c;->d:Z

    if-eqz v9, :cond_4a

    sget-boolean v9, Lkg/a;->a:Z

    :cond_4a
    iget-object v9, v8, Lsh/q1$c;->j:Lpc/l;

    invoke-interface {v9, v7}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-nez v7, :cond_59

    goto :goto_35

    :cond_59
    if-eqz v0, :cond_60

    iget-boolean v7, v8, Lsh/q1$c;->e:Z

    if-nez v7, :cond_60

    goto :goto_35

    :cond_60
    iget-object v7, v8, Lsh/q1$c;->a:Ljava/lang/String;

    invoke-interface {v3, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_69

    goto :goto_35

    :cond_69
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_35

    :cond_6d
    new-instance v0, Lfh/e0;

    const/4 v3, 0x2

    invoke-direct {v0, v3}, Lfh/e0;-><init>(I)V

    new-instance v4, Lsh/m1;

    invoke-direct {v4, v0}, Lsh/m1;-><init>(Lfh/e0;)V

    invoke-static {v5, v4}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v4

    const/4 v5, 0x3

    if-eqz v4, :cond_9b

    new-array v0, v5, [Lsh/q1$c;

    sget-object v4, Lsh/q1$c;->m:Lsh/q1$c;

    aput-object v4, v0, v2

    sget-object v4, Lsh/q1$c;->l:Lsh/q1$c;

    aput-object v4, v0, v1

    sget-object v4, Lsh/q1$c;->n:Lsh/q1$c;

    aput-object v4, v0, v3

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    :cond_9b
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    sget-object v0, Lsh/q1$c;->o:Lsh/q1$c;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    const/4 v4, -0x1

    if-eq v0, v4, :cond_151

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    sget-object v6, Lkg/f3;->M:Lcg/z;

    invoke-virtual {v6}, Lcg/z;->d()I

    move-result v6

    if-eqz v6, :cond_cb

    if-eq v6, v1, :cond_c9

    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v5

    if-eqz v5, :cond_c9

    move v5, v6

    goto :goto_d7

    :cond_c9
    const/4 v5, 0x1

    goto :goto_d7

    :cond_cb
    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v6

    if-eqz v6, :cond_c9

    :goto_d7
    sget-object v6, Lah/e2;->a:Lah/e2;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lah/e2;->e:Lah/i0;

    sget-object v8, Lng/b;->c:Lcc/n;

    invoke-virtual {v8}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lng/c;

    const/16 v9, 0x3e

    invoke-static {v6, v8, v2, v9}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_f7
    :goto_f7
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_110

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v9, v8

    check-cast v9, Lng/e;

    iget-object v10, v7, Lnh/u;->b:Lng/e;

    invoke-static {v9, v10}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_f7

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_f7

    :cond_110
    invoke-static {v6, v5}, Ldc/s;->s0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v2

    iget-object v6, v7, Lnh/u;->i:Lcc/j;

    if-eqz v6, :cond_14c

    iget-object v6, v6, Lcc/j;->a:Ljava/lang/Object;

    check-cast v6, Lng/e;

    iget-object v8, v7, Lnh/u;->b:Lng/e;

    invoke-virtual {v8}, Lng/e;->r()Z

    move-result v8

    if-eqz v8, :cond_14c

    invoke-virtual {v6}, Lng/e;->r()Z

    move-result v8

    if-eqz v8, :cond_14c

    invoke-static {v2}, Ldc/s;->c0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lng/e;

    if-eqz v8, :cond_139

    invoke-virtual {v8}, Lng/e;->r()Z

    move-result v8

    if-ne v8, v1, :cond_139

    goto :goto_14c

    :cond_139
    invoke-static {v6}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    check-cast v6, Ljava/util/Collection;

    check-cast v2, Ljava/lang/Iterable;

    sub-int/2addr v5, v1

    invoke-static {v2, v5}, Ldc/s;->s0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1, v6}, Ldc/s;->l0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v2

    :cond_14c
    :goto_14c
    check-cast v2, Ljava/util/Collection;

    invoke-virtual {v3, v0, v2}, Ljava/util/ArrayList;->addAll(ILjava/util/Collection;)Z

    :cond_151
    iget-object v0, p0, Lsh/q1;->h:Lmh/p;

    const/4 v1, 0x0

    if-nez v0, :cond_157

    move-object v0, v1

    :cond_157
    invoke-virtual {v0, v3}, Lmh/p;->i(Ljava/util/List;)V

    invoke-static {}, Lsh/q1$a;->a()Lcc/o;

    move-result-object v0

    iget-object v0, v0, Lcc/o;->a:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_228

    goto/16 :goto_212

    :sswitch_16b
    const-string v2, "edget"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1ed

    goto/16 :goto_212

    :sswitch_175
    const-string v2, "edgeb"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_213

    goto/16 :goto_212

    :sswitch_17f
    const-string v2, "grid"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_189

    goto/16 :goto_212

    :cond_189
    sget-boolean v0, Lvh/m1;->a:Z

    iget-object v0, v7, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-static {v0}, Lvh/m1;->v(Landroid/app/Activity;)Lcc/j;

    move-result-object v0

    iget-object v0, v0, Lcc/j;->a:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    iget-object v2, p0, Lsh/q1;->g:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    sub-int/2addr v0, v2

    iget-object v2, p0, Lsh/q1;->f:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    iget-object v3, p0, Lsh/q1;->h:Lmh/p;

    if-nez v3, :cond_1b8

    move-object v5, v1

    goto :goto_1b9

    :cond_1b8
    move-object v5, v3

    :goto_1b9
    iget v5, v5, Lmh/p;->d:I

    add-int/2addr v2, v5

    if-nez v3, :cond_1bf

    move-object v3, v1

    :cond_1bf
    iget-object v3, v3, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    iget-object v5, p0, Lsh/q1;->h:Lmh/p;

    if-nez v5, :cond_1ca

    move-object v5, v1

    :cond_1ca
    iget-object v5, v5, Lmh/p;->h:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    div-int/2addr v0, v2

    if-ge v5, v0, :cond_1e1

    iget-object v0, p0, Lsh/q1;->h:Lmh/p;

    if-nez v0, :cond_1d8

    goto :goto_1d9

    :cond_1d8
    move-object v1, v0

    :goto_1d9
    iget-object v0, v1, Lmh/p;->h:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    mul-int v4, v0, v2

    :cond_1e1
    iput v4, v3, Landroid/view/ViewGroup$LayoutParams;->width:I

    return-void

    :sswitch_1e4
    const-string v2, "edget2"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1ed

    goto :goto_212

    :cond_1ed
    iget-object v0, p0, Lsh/q1;->h:Lmh/p;

    if-nez v0, :cond_1f2

    goto :goto_1f3

    :cond_1f2
    move-object v1, v0

    :goto_1f3
    iget-object v0, v1, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    const v1, 0x800033

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    return-void

    :sswitch_201
    const-string v2, "edgeb3"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_213

    goto :goto_212

    :sswitch_20a
    const-string v2, "edgeb2"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_213

    :goto_212
    return-void

    :cond_213
    iget-object v0, p0, Lsh/q1;->h:Lmh/p;

    if-nez v0, :cond_218

    goto :goto_219

    :cond_218
    move-object v1, v0

    :goto_219
    iget-object v0, v1, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    const v1, 0x800053

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    return-void

    nop

    :sswitch_data_228
    .sparse-switch
        -0x4df50173 -> :sswitch_20a
        -0x4df50172 -> :sswitch_201
        -0x4df4ff45 -> :sswitch_1e4
        0x308b46 -> :sswitch_17f
        0x5be4a45 -> :sswitch_175
        0x5be4a57 -> :sswitch_16b
    .end sparse-switch
.end method

.method public final t()V
    .registers 24

    move-object/from16 v0, p0

    iget-object v1, v0, Lsh/q1;->e:Lnh/u;

    iget-object v1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v1, :cond_b

    goto :goto_c

    :cond_b
    const/4 v1, 0x0

    :goto_c
    invoke-virtual {v1}, Log/i0;->d()J

    move-result-wide v1

    new-instance v3, Lsh/h;

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v5, 0x7f13052b

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " : "

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lsh/a1;

    const/4 v6, 0x2

    invoke-direct {v5, v0, v6}, Lsh/a1;-><init>(Lsh/q1;I)V

    const/4 v7, 0x4

    invoke-direct {v3, v4, v5, v7}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const-wide/16 v4, -0x64

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const-wide/16 v8, -0x32

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    neg-long v8, v1

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    const-wide/16 v9, 0x32

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    const-wide/16 v10, 0x64

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    const-wide/16 v11, -0x3e8

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    const-wide/16 v12, -0x320

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    const-wide/16 v13, -0x258

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    const-wide/16 v14, -0x190

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    const-wide/16 v15, -0xc8

    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    const-wide/16 v16, 0xc8

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v16

    const-wide/16 v17, 0x190

    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v17

    const-wide/16 v18, 0x258

    invoke-static/range {v18 .. v19}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v18

    const-wide/16 v19, 0x320

    invoke-static/range {v19 .. v20}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v19

    const-wide/16 v20, 0x3e8

    invoke-static/range {v20 .. v21}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v20

    const/16 v21, 0x2

    const/16 v6, 0xf

    new-array v6, v6, [Ljava/lang/Long;

    const/16 v22, 0x0

    aput-object v4, v6, v22

    const/4 v4, 0x1

    aput-object v5, v6, v4

    aput-object v8, v6, v21

    const/4 v4, 0x3

    aput-object v9, v6, v4

    aput-object v10, v6, v7

    const/4 v4, 0x5

    aput-object v11, v6, v4

    const/4 v4, 0x6

    aput-object v12, v6, v4

    const/4 v4, 0x7

    aput-object v13, v6, v4

    const/16 v4, 0x8

    aput-object v14, v6, v4

    const/16 v4, 0x9

    aput-object v15, v6, v4

    const/16 v4, 0xa

    aput-object v16, v6, v4

    const/16 v4, 0xb

    aput-object v17, v6, v4

    const/16 v4, 0xc

    aput-object v18, v6, v4

    const/16 v4, 0xd

    aput-object v19, v6, v4

    const/16 v4, 0xe

    aput-object v20, v6, v4

    invoke-static {v6}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v21

    :goto_d7
    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_120

    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    add-long v6, v1, v4

    move-wide v8, v4

    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    const-wide/16 v10, 0x0

    cmp-long v5, v8, v10

    if-lez v5, :cond_f7

    const/16 v5, 0x415

    goto :goto_fe

    :cond_f7
    if-gez v5, :cond_fc

    const/16 v5, 0x374

    goto :goto_fe

    :cond_fc
    const/16 v5, 0x3a0

    :goto_fe
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-instance v5, Lsh/l1;

    invoke-direct {v5, v0, v6, v7}, Lsh/l1;-><init>(Lsh/q1;J)V

    const v20, 0xffbe

    move-object/from16 v19, v5

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_d7

    :cond_120
    iget-object v1, v0, Lsh/q1;->e:Lnh/u;

    iget-object v1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v3, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

.method public final u(Lpc/a;)V
    .registers 32
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/a<",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    const/16 v1, 0x566

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-string v1, "player"

    const-string v2, "codecs"

    invoke-static {v1, v2}, Log/b0;->k(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Lsh/h;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v3, 0x7f1303f7

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x4

    move-object/from16 v4, p1

    invoke-direct {v2, v1, v4, v3}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    iget-object v1, v0, Lsh/q1;->e:Lnh/u;

    iget-object v1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    const/16 v28, 0x0

    if-eqz v1, :cond_2f

    goto :goto_31

    :cond_2f
    move-object/from16 v1, v28

    :goto_31
    const v4, 0x7f1303fa

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    instance-of v6, v1, Lpg/m;

    new-instance v5, Lsh/x0;

    const/4 v7, 0x0

    invoke-direct {v5, v0, v7}, Lsh/x0;-><init>(Lsh/q1;I)V

    const v19, 0xffb6

    move-object v3, v4

    const/4 v8, 0x4

    const/4 v4, 0x0

    move-object/from16 v18, v5

    const/4 v5, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x4

    const/4 v8, 0x0

    const/4 v12, 0x0

    const/4 v10, 0x0

    const/4 v13, 0x4

    const/4 v11, 0x0

    const/4 v14, 0x0

    const/4 v12, 0x0

    const/4 v15, 0x4

    const/4 v13, 0x0

    const/16 v16, 0x0

    const/4 v14, 0x0

    const/16 v17, 0x4

    const/4 v15, 0x0

    const/16 v20, 0x0

    const/16 v16, 0x0

    const/16 v21, 0x4

    const/16 v17, 0x0

    invoke-static/range {v2 .. v19}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move/from16 v20, v6

    const v3, 0x7f1301fc

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    instance-of v6, v1, Lrg/g;

    new-instance v4, Lsh/y0;

    const/4 v5, 0x0

    invoke-direct {v4, v0, v5}, Lsh/y0;-><init>(Lsh/q1;I)V

    move-object/from16 v18, v4

    const/4 v4, 0x0

    const/4 v14, 0x0

    const/4 v5, 0x0

    const/16 v16, 0x0

    const/4 v14, 0x0

    const/16 v29, 0x0

    const/16 v16, 0x0

    invoke-static/range {v2 .. v19}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v3, 0x7f1300d4

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    instance-of v6, v1, Lpg/w;

    new-instance v4, Lsh/z0;

    const/4 v5, 0x0

    invoke-direct {v4, v0, v5}, Lsh/z0;-><init>(Lsh/q1;I)V

    move-object/from16 v18, v4

    const/4 v4, 0x0

    const/4 v14, 0x0

    const/4 v5, 0x0

    const/16 v16, 0x0

    const/4 v14, 0x0

    const/16 v29, 0x0

    const/16 v16, 0x0

    invoke-static/range {v2 .. v19}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-static {}, Lhg/b;->b()Z

    move-result v3

    if-eqz v3, :cond_de

    const v3, 0x7f1303fb

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    instance-of v6, v1, Lzg/c;

    new-instance v4, Lsh/a1;

    const/4 v14, 0x0

    invoke-direct {v4, v0, v14}, Lsh/a1;-><init>(Lsh/q1;I)V

    const v19, 0xffb6

    move-object/from16 v18, v4

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-static/range {v2 .. v19}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_de
    if-eqz v20, :cond_183

    const v3, 0x7f130326

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lsh/h;->i(Ljava/lang/String;)V

    check-cast v1, Lpg/m;

    iget-boolean v3, v1, Lpg/m;->v:Z

    if-eqz v3, :cond_101

    const v3, 0x7f1304eb

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    :goto_ff
    move-object v11, v3

    goto :goto_10d

    :cond_101
    const v3, 0x7f1304ec

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_ff

    :goto_10d
    const/16 v3, 0x57d

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    new-instance v3, Lah/z0;

    const/16 v4, 0x8

    invoke-direct {v3, v4, v0, v1}, Lah/z0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v27, 0xffbe

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object v10, v2

    move-object/from16 v26, v3

    invoke-static/range {v10 .. v27}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    sget-object v3, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result v3

    if-nez v3, :cond_183

    invoke-static/range {v28 .. v28}, Lvh/m1;->p(Landroid/view/View;)Z

    move-result v3

    if-nez v3, :cond_183

    const v3, 0x7f130329

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    iget-object v3, v1, Lpg/m;->w:Ljava/lang/Boolean;

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v21

    new-instance v3, Lah/w4;

    const/4 v15, 0x4

    invoke-direct {v3, v15, v0, v1}, Lah/w4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v27, 0xfbfe

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object v10, v2

    move-object/from16 v26, v3

    invoke-static/range {v10 .. v27}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_183
    const v1, 0x7f130491

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lsh/h;->i(Ljava/lang/String;)V

    const v1, 0x7f13048d

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    const/16 v1, 0x613

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    new-instance v1, Lah/r2;

    const/16 v3, 0x10

    invoke-direct {v1, v0, v3}, Lah/r2;-><init>(Ljava/lang/Object;I)V

    const v27, 0xffbe

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v26, v1

    move-object v10, v2

    invoke-static/range {v10 .. v27}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    iget-object v1, v0, Lsh/q1;->e:Lnh/u;

    iget-object v1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v2, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

.method public final v(ILjava/lang/String;Z)V
    .registers 26

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p3

    new-instance v3, Lsh/h;

    const/4 v4, 0x0

    if-eqz v2, :cond_12

    new-instance v5, Lsh/f1;

    const/4 v6, 0x1

    invoke-direct {v5, v0, v6}, Lsh/f1;-><init>(Lsh/q1;I)V

    goto :goto_13

    :cond_12
    move-object v5, v4

    :goto_13
    const/4 v6, 0x4

    move-object/from16 v7, p2

    invoke-direct {v3, v7, v5, v6}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-ne v1, v5, :cond_20

    const/4 v5, 0x1

    goto :goto_21

    :cond_20
    const/4 v5, 0x0

    :goto_21
    if-ne v1, v7, :cond_24

    const/4 v6, 0x1

    :cond_24
    iget-object v7, v0, Lsh/q1;->e:Lnh/u;

    iget-object v7, v7, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v7, v7, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v7, :cond_2d

    move-object v4, v7

    :cond_2d
    invoke-virtual {v4, v1}, Log/i0;->l(I)Ljava/util/List;

    move-result-object v4

    if-nez v5, :cond_35

    if-eqz v6, :cond_3d

    :cond_35
    iget-object v6, v0, Lsh/q1;->e:Lnh/u;

    iget-object v6, v6, Lnh/u;->b:Lng/e;

    invoke-static {v4, v6, v5}, Lag/h0;->o(Ljava/util/List;Lng/e;Z)Ljava/util/List;

    move-result-object v4

    :cond_3d
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v21

    :goto_41
    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6f

    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lqg/d;

    iget-object v5, v4, Lqg/d;->b:Ljava/lang/String;

    new-instance v6, Lsh/k1;

    invoke-direct {v6, v0, v1, v4, v2}, Lsh/k1;-><init>(Lsh/q1;ILqg/d;Z)V

    const v20, 0xfffe

    move-object v4, v5

    const/4 v5, 0x0

    move-object/from16 v19, v6

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_41

    :cond_6f
    iget-object v1, v0, Lsh/q1;->e:Lnh/u;

    iget-object v1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v3, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

.method public final w(Z)V
    .registers 32

    move-object/from16 v0, p0

    const/16 v1, 0x55b

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    if-eqz p1, :cond_11

    const-string v1, "player"

    const-string v2, "pip"

    invoke-static {v1, v2}, Log/b0;->k(Ljava/lang/String;Ljava/lang/String;)V

    :cond_11
    new-instance v10, Lsh/h;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130410

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    const/4 v4, 0x6

    invoke-direct {v10, v1, v3, v4}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    iget-object v1, v0, Lsh/q1;->e:Lnh/u;

    iget-object v5, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v6, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v5, v5, Lstudio/scillarium/ottnavigator/PlayerActivity;->A:Lcc/n;

    invoke-virtual {v5}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Llh/v;

    invoke-virtual {v1}, Lnh/u;->e()Z

    move-result v7

    sget-boolean v8, Lkg/v0$a;->b:Z

    const/4 v11, 0x1

    if-eqz v8, :cond_7d

    sget-object v8, Lkg/g3;->G1:Lkg/g3;

    invoke-virtual {v8, v11}, Lkg/g3;->l(Z)Z

    move-result v8

    if-eqz v8, :cond_7d

    if-nez v7, :cond_7d

    const v8, 0x7f1304e2

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v12

    invoke-virtual {v12, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    const/16 v12, 0x4f2

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    new-instance v12, Lsh/i1;

    invoke-direct {v12, v0, v11}, Lsh/i1;-><init>(Lsh/q1;I)V

    const v27, 0xffae

    move-object/from16 v26, v12

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x1

    const/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object v11, v8

    const/4 v8, 0x1

    invoke-static/range {v10 .. v27}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_7e

    :cond_7d
    const/4 v8, 0x1

    :goto_7e
    invoke-virtual {v5}, Llh/v;->c()Z

    move-result v11

    if-eqz v11, :cond_272

    const v2, 0x7f13040e

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5}, Llh/v;->b()Lng/e;

    move-result-object v7

    if-eqz v7, :cond_9a

    invoke-virtual {v7}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v7

    goto :goto_9b

    :cond_9a
    move-object v7, v3

    :goto_9b
    new-instance v11, Lsh/r0;

    invoke-direct {v11, v0, v8}, Lsh/r0;-><init>(Lsh/q1;I)V

    const v19, 0xffac

    move-object v12, v5

    const/4 v5, 0x0

    move-object v13, v6

    const/4 v6, 0x0

    move-object v4, v7

    const/4 v14, 0x6

    const/4 v7, 0x1

    const/4 v15, 0x1

    const/4 v8, 0x0

    move-object/from16 v16, v3

    move-object v3, v2

    move-object v2, v10

    const/4 v10, 0x0

    move-object/from16 v18, v11

    const/4 v11, 0x0

    move-object/from16 v17, v12

    const/4 v12, 0x0

    move-object/from16 v20, v13

    const/4 v13, 0x0

    const/16 v21, 0x6

    const/4 v14, 0x0

    const/16 v22, 0x1

    const/4 v15, 0x0

    move-object/from16 v23, v16

    const/16 v16, 0x0

    move-object/from16 v24, v17

    const/16 v17, 0x0

    move-object/from16 p1, v20

    move-object/from16 v28, v23

    move-object/from16 v29, v24

    const/4 v0, 0x1

    invoke-static/range {v2 .. v19}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object v10, v2

    invoke-virtual {v1}, Lnh/u;->g()Z

    move-result v2

    const-string v3, ""

    if-eqz v2, :cond_12f

    const v2, 0x7f13040f

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    iget-object v1, v1, Lnh/u;->b:Lng/e;

    invoke-virtual {v1}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual/range {v29 .. v29}, Llh/v;->b()Lng/e;

    move-result-object v2

    if-eqz v2, :cond_f8

    invoke-virtual {v2}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_f9

    :cond_f8
    move-object v2, v3

    :cond_f9
    const-string v4, " \u21ad "

    invoke-static {v1, v4, v2}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    new-instance v1, Lgg/a;

    const/16 v2, 0xf

    invoke-direct {v1, v2}, Lgg/a;-><init>(I)V

    new-instance v2, Lah/v2;

    const/16 v4, 0xb

    move-object/from16 v5, v29

    invoke-direct {v2, v5, v4}, Lah/v2;-><init>(Ljava/lang/Object;I)V

    const v27, 0xffcc

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x1

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v16, v1

    move-object/from16 v26, v2

    invoke-static/range {v10 .. v27}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_131

    :cond_12f
    move-object/from16 v5, v29

    :goto_131
    const v1, 0x7f130338

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    const/16 v1, 0x57d

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    new-instance v1, Lch/f;

    const/16 v2, 0xe

    invoke-direct {v1, v5, v2}, Lch/f;-><init>(Ljava/lang/Object;I)V

    const v27, 0xffae

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x1

    const/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v26, v1

    invoke-static/range {v10 .. v27}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v1, 0x7f130336

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v10, v1}, Lsh/h;->i(Ljava/lang/String;)V

    const v1, 0x7f130142

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    sget-object v1, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lkg/g3;->n:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    sget-object v2, Lkg/g3;->T1:Lkg/g3;

    invoke-virtual {v2, v0}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    if-eqz v1, :cond_1ad

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-nez v1, :cond_1a3

    move-object v1, v3

    goto :goto_1ab

    :cond_1a3
    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    :goto_1ab
    move-object v12, v1

    goto :goto_1af

    :cond_1ad
    move-object/from16 v12, v28

    :goto_1af
    const/16 v1, 0x1b5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    new-instance v1, Lig/a;

    const/4 v2, 0x7

    move-object/from16 v4, p0

    invoke-direct {v1, v2, v5, v4}, Lig/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v27, 0xffac

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x1

    const/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v26, v1

    invoke-static/range {v10 .. v27}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v1, 0x7f130143

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    sget-object v1, Lkg/g3;->o:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    sget-object v2, Lkg/g3;->U1:Lkg/g3;

    invoke-virtual {v2, v0}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v12, v1

    check-cast v12, Ljava/lang/CharSequence;

    const/16 v1, 0x655

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    new-instance v1, Ljg/p0;

    const/4 v14, 0x6

    invoke-direct {v1, v14, v5, v4}, Ljg/p0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const/4 v14, 0x0

    move-object/from16 v26, v1

    invoke-static/range {v10 .. v27}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v1, 0x7f13049e

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    sget-object v1, Lkg/g3;->q:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    sget-object v2, Lkg/g3;->S1:Lkg/g3;

    invoke-virtual {v2, v0}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_23f

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-nez v0, :cond_234

    goto :goto_23d

    :cond_234
    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    move-object v3, v0

    :goto_23d
    move-object v12, v3

    goto :goto_241

    :cond_23f
    move-object/from16 v12, v28

    :goto_241
    new-instance v0, Lgg/a;

    const/16 v1, 0x48

    invoke-direct {v0, v1}, Lgg/a;-><init>(I)V

    new-instance v1, Ljg/q0;

    const/4 v2, 0x5

    invoke-direct {v1, v2, v5, v4}, Ljg/q0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v27, 0xffdc

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v16, v0

    move-object/from16 v26, v1

    invoke-static/range {v10 .. v27}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object/from16 v13, p1

    move-object v0, v4

    goto/16 :goto_306

    :cond_272
    move-object v4, v0

    move-object/from16 p1, v6

    const/4 v0, 0x1

    sget-object v1, Lkg/g3;->E1:Lkg/g3;

    invoke-virtual {v1, v0}, Lkg/g3;->l(Z)Z

    move-result v1

    if-eqz v1, :cond_304

    if-nez v7, :cond_2af

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-instance v1, Lsh/v0;

    invoke-direct {v1, v4, v0}, Lsh/v0;-><init>(Lsh/q1;I)V

    const v19, 0xffae

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x0

    move-object v2, v10

    const v0, 0x7f130410

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object/from16 v0, p0

    move-object/from16 v18, v1

    const v1, 0x7f130410

    invoke-static/range {v2 .. v19}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object v10, v2

    goto :goto_2b3

    :cond_2af
    move-object v0, v4

    const v1, 0x7f130410

    :goto_2b3
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1a

    if-lt v2, v3, :cond_301

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const-string v3, "android.software.picture_in_picture"

    invoke-virtual {v2, v3}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_301

    const v2, 0x7f1300fe

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v12

    const/16 v1, 0x554

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    new-instance v1, Lsh/f1;

    const/4 v2, 0x2

    invoke-direct {v1, v0, v2}, Lsh/f1;-><init>(Lsh/q1;I)V

    const v27, 0xffac

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x1

    const/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v26, v1

    invoke-static/range {v10 .. v27}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_301
    :goto_301
    move-object/from16 v13, p1

    goto :goto_306

    :cond_304
    move-object v0, v4

    goto :goto_301

    :goto_306
    invoke-virtual {v10, v13}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

.method public final x()V
    .registers 23

    move-object/from16 v0, p0

    iget-object v1, v0, Lsh/q1;->e:Lnh/u;

    iget-object v1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v1, :cond_b

    goto :goto_c

    :cond_b
    const/4 v1, 0x0

    :goto_c
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v1, v1, Lrg/g;

    if-eqz v1, :cond_14

    return-void

    :cond_14
    const-string v1, "player"

    const-string v2, "speed"

    invoke-static {v1, v2}, Log/b0;->k(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v3, Lsh/h;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130411

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lsh/t0;

    const/4 v4, 0x1

    invoke-direct {v2, v0, v4}, Lsh/t0;-><init>(Lsh/q1;I)V

    const/4 v5, 0x4

    invoke-direct {v3, v1, v2, v5}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_36
    const/16 v5, 0xa

    if-ge v2, v5, :cond_83

    sget-object v5, Lkg/a3;->a:[D

    aget-wide v6, v5, v2

    sget-object v5, Lkg/a3;->b:[Ljava/lang/String;

    aget-object v5, v5, v2

    iget-object v8, v0, Lsh/q1;->e:Lnh/u;

    iget-wide v8, v8, Lnh/u;->n:D

    cmpg-double v10, v8, v6

    if-nez v10, :cond_4c

    const/4 v8, 0x1

    goto :goto_4d

    :cond_4c
    const/4 v8, 0x0

    :goto_4d
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v14

    new-instance v8, Lsh/d1;

    invoke-direct {v8, v0, v6, v7}, Lsh/d1;-><init>(Lsh/q1;D)V

    const v20, 0xfbfe

    move-object v4, v5

    const/4 v6, 0x1

    const/4 v5, 0x0

    const/4 v7, 0x1

    const/4 v6, 0x0

    const/4 v9, 0x1

    const/4 v7, 0x0

    move-object/from16 v19, v8

    const/4 v8, 0x0

    const/4 v10, 0x1

    const/4 v9, 0x0

    const/4 v11, 0x1

    const/4 v10, 0x0

    const/4 v12, 0x1

    const/4 v11, 0x0

    const/4 v13, 0x1

    const/4 v12, 0x0

    const/4 v15, 0x1

    const/4 v13, 0x0

    const/16 v16, 0x1

    const/4 v15, 0x0

    const/16 v17, 0x1

    const/16 v16, 0x0

    const/16 v18, 0x1

    const/16 v17, 0x0

    const/16 v21, 0x1

    const/16 v18, 0x0

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    add-int/lit8 v2, v2, 0x1

    const/4 v4, 0x1

    goto :goto_36

    :cond_83
    iget-object v1, v0, Lsh/q1;->e:Lnh/u;

    iget-object v1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v3, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

.method public final y()V
    .registers 25

    move-object/from16 v0, p0

    const-string v1, "player"

    const-string v2, "properties"

    invoke-static {v1, v2}, Log/b0;->k(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lsh/q1;->e:Lnh/u;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lnh/u;->m(Z)Lfg/c;

    move-result-object v1

    sget-object v3, Lkg/g3;->y0:Lkg/g3;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lkg/g3;->t(Z)J

    move-result-wide v5

    long-to-int v3, v5

    if-gez v3, :cond_1c

    const/4 v3, 0x1

    goto :goto_1d

    :cond_1c
    const/4 v3, 0x0

    :goto_1d
    new-instance v5, Lsh/h;

    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    const v7, 0x7f130412

    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x6

    const/4 v8, 0x0

    invoke-direct {v5, v6, v8, v7}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    iget-object v6, v0, Lsh/q1;->e:Lnh/u;

    iget-object v6, v6, Lnh/u;->b:Lng/e;

    iget-object v6, v6, Lng/e;->c:Ljava/lang/String;

    if-eqz v1, :cond_3d

    iget-object v7, v1, Lfg/c;->a:Ljava/lang/String;

    if-nez v7, :cond_3f

    :cond_3d
    const-string v7, ""

    :cond_3f
    const-string v9, "\n"

    invoke-static {v6, v9, v7}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x2

    invoke-static {v5, v6, v8, v7}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    if-nez v3, :cond_103

    const v6, 0x7f130406

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v9

    invoke-virtual {v9, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    sget-object v9, Lah/e2;->a:Lah/e2;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v9, Lah/e2;->d:Lah/p2;

    iget-object v10, v0, Lsh/q1;->e:Lnh/u;

    iget-object v10, v10, Lnh/u;->b:Lng/e;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v9, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v10}, Lng/e;->q()Lah/m1;

    move-result-object v10

    iget-object v10, v10, Lah/m1;->n:Ljava/lang/String;

    if-nez v10, :cond_74

    sget-object v10, Lkg/g3;->g3:Lkg/g3;

    invoke-virtual {v10, v4}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v10

    :cond_74
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v10}, Lkg/g3$a;->l(Ljava/lang/String;)I

    move-result v4

    const v9, 0x7f130405

    packed-switch v4, :pswitch_data_388

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_cb

    :pswitch_8a
    const v4, 0x7f130131

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v9

    invoke-virtual {v9, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_cb

    :pswitch_96
    const-string v4, "18:9"

    goto :goto_cb

    :pswitch_99
    const-string v4, "21:9"

    goto :goto_cb

    :pswitch_9c
    const-string v4, "16:9"

    goto :goto_cb

    :pswitch_9f
    const v4, 0x7f130408

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v9

    invoke-virtual {v9, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_cb

    :pswitch_ab
    const v4, 0x7f130407

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v9

    invoke-virtual {v9, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_cb

    :pswitch_b7
    const v4, 0x7f130404

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v9

    invoke-virtual {v9, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_cb

    :pswitch_c3
    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    :goto_cb
    const/16 v9, 0x655

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    new-instance v9, Lsh/r0;

    invoke-direct {v9, v0, v7}, Lsh/r0;-><init>(Lsh/q1;I)V

    const v22, 0xffbc

    move-object v10, v8

    const/4 v8, 0x0

    move-object/from16 v21, v9

    const/4 v9, 0x0

    move-object v11, v10

    const/4 v10, 0x0

    move-object v13, v11

    const/4 v11, 0x0

    move-object v14, v13

    const/4 v13, 0x0

    move-object v15, v14

    const/4 v14, 0x0

    move-object/from16 v16, v15

    const/4 v15, 0x0

    move-object/from16 v17, v16

    const/16 v16, 0x0

    move-object/from16 v18, v17

    const/16 v17, 0x0

    move-object/from16 v19, v18

    const/16 v18, 0x0

    move-object/from16 v20, v19

    const/16 v19, 0x0

    move-object/from16 v23, v20

    const/16 v20, 0x0

    move-object v7, v4

    const/4 v4, 0x2

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_106

    :cond_103
    move-object/from16 v23, v8

    const/4 v4, 0x2

    :goto_106
    if-nez v3, :cond_164

    iget-object v6, v0, Lsh/q1;->e:Lnh/u;

    invoke-virtual {v6}, Lnh/u;->e()Z

    move-result v6

    if-eqz v6, :cond_164

    iget-object v6, v0, Lsh/q1;->e:Lnh/u;

    iget-object v6, v6, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v8, v6, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v8, :cond_119

    goto :goto_11b

    :cond_119
    move-object/from16 v8, v23

    :goto_11b
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v6, v8, Lrg/g;

    if-nez v6, :cond_164

    const v6, 0x7f130411

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    iget-object v7, v0, Lsh/q1;->e:Lnh/u;

    iget-object v7, v7, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v8, v7, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v8, :cond_136

    goto :goto_138

    :cond_136
    move-object/from16 v8, v23

    :goto_138
    invoke-virtual {v8}, Log/i0;->k()D

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0x4c4

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    new-instance v8, Lsh/q0;

    invoke-direct {v8, v0, v2}, Lsh/q0;-><init>(Lsh/q1;I)V

    const v22, 0xffac

    move-object/from16 v21, v8

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_164
    if-nez v3, :cond_1bf

    const v6, 0x7f1303f7

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const v7, 0x7f1303f8

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v8

    invoke-virtual {v8, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0x410

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    new-instance v8, Lsh/r0;

    invoke-direct {v8, v0, v2}, Lsh/r0;-><init>(Lsh/q1;I)V

    const v22, 0xffbc

    move-object/from16 v21, v8

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v6, 0x7f1303f9

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0x613

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    new-instance v7, Lsh/s0;

    invoke-direct {v7, v0, v2}, Lsh/s0;-><init>(Lsh/q1;I)V

    const v22, 0xffbe

    move-object/from16 v21, v7

    const/4 v7, 0x0

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_1bf
    const v6, 0x7f130325

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0x754

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    new-instance v7, Lsh/t0;

    invoke-direct {v7, v0, v2}, Lsh/t0;-><init>(Lsh/q1;I)V

    const v22, 0xffbe

    move-object/from16 v21, v7

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-static {}, Lxg/d;->b()Z

    move-result v6

    if-eqz v6, :cond_231

    iget-object v6, v0, Lsh/q1;->e:Lnh/u;

    iget-object v6, v6, Lnh/u;->l:Lnh/h;

    iget-object v6, v6, Lnh/h;->a:Lfg/c;

    if-eqz v6, :cond_200

    iget-object v8, v6, Lfg/c;->a:Ljava/lang/String;

    goto :goto_202

    :cond_200
    move-object/from16 v8, v23

    :goto_202
    invoke-static {v8}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_231

    const/16 v6, 0x1d9

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    new-instance v6, Ldh/g;

    const/16 v7, 0xd

    invoke-direct {v6, v0, v7}, Ldh/g;-><init>(Ljava/lang/Object;I)V

    const v22, 0xffae

    move-object/from16 v21, v6

    const-string v6, "OpenSubtitles"

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_231
    if-nez v3, :cond_250

    sget-boolean v6, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-nez v6, :cond_250

    sget-boolean v6, Lkg/v0$a;->m:Z

    if-eqz v6, :cond_250

    sget-object v6, Lvh/h0;->a:Ljava/util/concurrent/Semaphore;

    iget-object v6, v0, Lsh/q1;->e:Lnh/u;

    iget-object v6, v6, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    new-instance v7, Ldh/h;

    const/16 v8, 0xe

    invoke-direct {v7, v0, v8}, Ldh/h;-><init>(Ljava/lang/Object;I)V

    new-instance v8, Lsh/u0;

    invoke-direct {v8, v0, v2}, Lsh/u0;-><init>(Lsh/q1;I)V

    invoke-static {v5, v6, v7, v8}, Lvh/h0;->e(Lsh/h;Landroid/app/Activity;Lpc/a;Lpc/a;)V

    :cond_250
    if-nez v3, :cond_29d

    iget-object v6, v0, Lsh/q1;->e:Lnh/u;

    iget-object v6, v6, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v8, v6, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v8, :cond_25b

    goto :goto_25d

    :cond_25b
    move-object/from16 v8, v23

    :goto_25d
    invoke-virtual {v8}, Log/i0;->p()Z

    move-result v6

    if-eqz v6, :cond_29d

    const v6, 0x7f13052b

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const v7, 0x7f13052c

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v8

    invoke-virtual {v8, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0x8ee

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    new-instance v8, Lsh/v0;

    invoke-direct {v8, v0, v2}, Lsh/v0;-><init>(Lsh/q1;I)V

    const v22, 0xffbc

    move-object/from16 v21, v8

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_29d
    const v6, 0x7f1304d3

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    iget-object v7, v0, Lsh/q1;->e:Lnh/u;

    iget-object v7, v7, Lnh/u;->p:Ljava/lang/Integer;

    invoke-static {v7}, Lsh/q1;->F(Ljava/lang/Integer;)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0x4b1

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    new-instance v8, Lsh/w0;

    invoke-direct {v8, v0, v2}, Lsh/w0;-><init>(Lsh/q1;I)V

    const v22, 0xffac

    move-object/from16 v21, v8

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    if-nez v3, :cond_306

    const v6, 0x7f1302d1

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0xde

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    new-instance v7, Lsh/s0;

    invoke-direct {v7, v0, v4}, Lsh/s0;-><init>(Lsh/q1;I)V

    const v22, 0xffae

    move-object/from16 v21, v7

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_306
    if-nez v3, :cond_380

    const v3, 0x7f130491

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Lsh/h;->i(Ljava/lang/String;)V

    const v3, 0x7f13040c

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    iget-object v3, v0, Lsh/q1;->e:Lnh/u;

    iget-object v3, v3, Lnh/u;->b:Lng/e;

    iget-object v7, v3, Lng/e;->c:Ljava/lang/String;

    const/16 v3, 0x837

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    new-instance v3, Lsh/p0;

    invoke-direct {v3, v0, v2}, Lsh/p0;-><init>(Lsh/q1;I)V

    const v22, 0xffbc

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v21, v3

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    if-eqz v1, :cond_380

    const v2, 0x7f13040d

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    iget-object v7, v1, Lfg/c;->a:Ljava/lang/String;

    const/16 v2, 0x447

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    new-instance v2, Lah/b5;

    const/16 v3, 0x9

    invoke-direct {v2, v3, v0, v1}, Lah/b5;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v22, 0xffbc

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v21, v2

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_380
    iget-object v1, v0, Lsh/q1;->e:Lnh/u;

    iget-object v1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v5, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void

    :pswitch_data_388
    .packed-switch 0x1
        :pswitch_c3
        :pswitch_b7
        :pswitch_ab
        :pswitch_9f
        :pswitch_9c
        :pswitch_99
        :pswitch_96
        :pswitch_8a
    .end packed-switch
.end method

.method public final z(Z)V
    .registers 32

    move-object/from16 v0, p0

    move/from16 v1, p1

    const/16 v2, 0x78

    if-eqz v1, :cond_b

    const/16 v3, 0x78

    goto :goto_d

    :cond_b
    const/16 v3, 0x79

    :goto_d
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "scale"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "player"

    invoke-static {v4, v3}, Log/b0;->k(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v3, 0x64

    iget-object v4, v0, Lsh/q1;->e:Lnh/u;

    if-eqz v1, :cond_40

    iget-object v5, v4, Lnh/u;->b:Lng/e;

    invoke-virtual {v5}, Lng/e;->q()Lah/m1;

    move-result-object v5

    const-string v6, "sx"

    iget-object v5, v5, Lah/m1;->u:Ljava/lang/Object;

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    if-eqz v5, :cond_3d

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    goto :goto_56

    :cond_3d
    const/16 v5, 0x64

    goto :goto_56

    :cond_40
    iget-object v5, v4, Lnh/u;->b:Lng/e;

    invoke-virtual {v5}, Lng/e;->q()Lah/m1;

    move-result-object v5

    const-string v6, "sy"

    iget-object v5, v5, Lah/m1;->u:Ljava/lang/Object;

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    if-eqz v5, :cond_3d

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    :goto_56
    iget-object v4, v4, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    const v7, 0x7f130483

    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0x58

    if-eqz v1, :cond_6c

    const/16 v8, 0x58

    goto :goto_6e

    :cond_6c
    const/16 v8, 0x59

    :goto_6e
    invoke-virtual {v6, v7, v8}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Lsh/h;

    const/4 v8, 0x0

    const/4 v9, 0x6

    invoke-direct {v7, v6, v8, v9}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const/4 v6, 0x1

    iput-boolean v6, v7, Lsh/h;->b:Z

    new-instance v8, Lsh/q1$h;

    invoke-direct {v8, v0}, Lsh/q1$h;-><init>(Lsh/q1;)V

    iput-object v8, v7, Lsh/h;->m:Lpc/a;

    const/16 v8, 0x32

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/16 v10, 0x37

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const/16 v11, 0x3c

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const/16 v12, 0x41

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const/16 v13, 0x46

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const/16 v14, 0x4b

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    const/16 v15, 0x50

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    const/16 v16, 0x55

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    const/16 v17, 0x5a

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    const/16 v18, 0x5f

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v19, 0x69

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    const/16 v20, 0x6e

    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    const/16 v21, 0x73

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v22, 0x7d

    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v22

    const/16 v23, 0x82

    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    const/16 v24, 0x87

    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v24

    const/16 v25, 0x8c

    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v25

    const/16 v26, 0x91

    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v26

    const/16 v27, 0x96

    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v27

    const/16 v28, 0x1

    const/16 v6, 0x15

    new-array v6, v6, [Ljava/lang/Integer;

    const/16 v29, 0x0

    aput-object v8, v6, v29

    aput-object v10, v6, v28

    const/4 v8, 0x2

    aput-object v11, v6, v8

    const/4 v8, 0x3

    aput-object v12, v6, v8

    const/4 v8, 0x4

    aput-object v13, v6, v8

    const/4 v8, 0x5

    aput-object v14, v6, v8

    aput-object v15, v6, v9

    const/4 v8, 0x7

    aput-object v16, v6, v8

    const/16 v8, 0x8

    aput-object v17, v6, v8

    const/16 v8, 0x9

    aput-object v18, v6, v8

    const/16 v8, 0xa

    aput-object v3, v6, v8

    const/16 v3, 0xb

    aput-object v19, v6, v3

    const/16 v3, 0xc

    aput-object v20, v6, v3

    const/16 v3, 0xd

    aput-object v21, v6, v3

    const/16 v3, 0xe

    aput-object v2, v6, v3

    const/16 v2, 0xf

    aput-object v22, v6, v2

    const/16 v2, 0x10

    aput-object v23, v6, v2

    const/16 v2, 0x11

    aput-object v24, v6, v2

    const/16 v2, 0x12

    aput-object v25, v6, v2

    const/16 v2, 0x13

    aput-object v26, v6, v2

    const/16 v2, 0x14

    aput-object v27, v6, v2

    invoke-static {v6}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_156
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_19b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    const-string v6, "%"

    invoke-static {v3, v6}, Lcom/applovin/impl/v8;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-ne v3, v5, :cond_170

    const/4 v6, 0x1

    goto :goto_171

    :cond_170
    const/4 v6, 0x0

    :goto_171
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v18

    if-ne v3, v5, :cond_17a

    const/16 v19, 0x1

    goto :goto_17c

    :cond_17a
    const/16 v19, 0x0

    :goto_17c
    new-instance v6, Lsh/q1$i;

    invoke-direct {v6, v3, v0, v1}, Lsh/q1$i;-><init>(ILsh/q1;Z)V

    const v24, 0xf3fe

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object/from16 v23, v6

    invoke-static/range {v7 .. v24}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_156

    :cond_19b
    invoke-virtual {v7, v4}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

###### Class sh.q1.a (sh.q1$a)
.class public final Lsh/q1$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a()Lcc/o;
    .registers 5

    sget-object v0, Lsh/a2;->a:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcc/o;

    iget-object v2, v2, Lcc/o;->a:Ljava/lang/Object;

    sget-object v3, Lkg/g3;->b1:Lkg/g3;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    goto :goto_26

    :cond_25
    const/4 v1, 0x0

    :goto_26
    check-cast v1, Lcc/o;

    if-nez v1, :cond_33

    sget-object v0, Lsh/a2;->a:Ljava/util/List;

    invoke-static {v0}, Ldc/s;->b0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcc/o;

    return-object v0

    :cond_33
    return-object v1
.end method

.method public static b(Landroid/app/Activity;Lfg/c;)V
    .registers 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-nez v1, :cond_7

    return-void

    :cond_7
    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f13040d

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lsh/h;

    const/4 v4, 0x6

    const/4 v5, 0x0

    invoke-direct {v3, v2, v5, v4}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const/4 v2, 0x1

    iput-boolean v2, v3, Lsh/h;->b:Z

    iget-object v2, v1, Lfg/c;->a:Ljava/lang/String;

    const/4 v4, 0x2

    invoke-static {v3, v2, v5, v4}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    sget-object v2, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->f()Z

    move-result v2

    if-eqz v2, :cond_59

    instance-of v2, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-eqz v2, :cond_59

    const v2, 0x7f1301f0

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v2, Lsh/q1$a$a;

    invoke-direct {v2, v0, v1}, Lsh/q1$a$a;-><init>(Landroid/app/Activity;Lfg/c;)V

    const v20, 0xfffe

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object/from16 v19, v2

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_59
    invoke-static {}, Log/a0;->f()Z

    move-result v2

    if-eqz v2, :cond_88

    const v2, 0x7f1304cb

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v2, Lsh/q1$a$b;

    invoke-direct {v2, v0, v1}, Lsh/q1$a$b;-><init>(Landroid/app/Activity;Lfg/c;)V

    const v20, 0xffee

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object/from16 v19, v2

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_88
    new-instance v1, Lsh/q1$a$c;

    invoke-direct {v1, v0}, Lsh/q1$a$c;-><init>(Landroid/app/Activity;)V

    iput-object v1, v3, Lsh/h;->o:Lpc/a;

    invoke-virtual {v3, v0}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

.method public static c()Ljava/util/LinkedHashMap;
    .registers 8

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->d:Lah/p2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "125"

    invoke-static {v0}, Lah/p2;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x6

    if-eqz v0, :cond_20

    new-array v4, v2, [C

    const/16 v5, 0x2c

    aput-char v5, v4, v1

    invoke-static {v0, v4, v3}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v0

    goto :goto_22

    :cond_20
    sget-object v0, Ldc/u;->a:Ldc/u;

    :goto_22
    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v4

    invoke-static {v4}, Ldc/a0;->c(I)I

    move-result v4

    const/16 v5, 0x10

    if-ge v4, v5, :cond_32

    const/16 v4, 0x10

    :cond_32
    new-instance v5, Ljava/util/LinkedHashMap;

    invoke-direct {v5, v4}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_69

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    new-array v6, v2, [C

    const/16 v7, 0x3a

    aput-char v7, v6, v1

    invoke-static {v4, v6, v3}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v5, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3b

    :cond_69
    return-object v5
.end method

###### Class sh.q1.a.C0345a (sh.q1$a$a)
.class public final Lsh/q1$a$a;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/a<",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Landroid/app/Activity;

.field public final synthetic b:Lfg/c;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lfg/c;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/q1$a$a;->a:Landroid/app/Activity;

    iput-object p2, p0, Lsh/q1$a$a;->b:Lfg/c;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    sget-object v0, Lag/g0;->c:Lcc/n;

    new-instance v0, Lsh/p1;

    iget-object v1, p0, Lsh/q1$a$a;->a:Landroid/app/Activity;

    iget-object v2, p0, Lsh/q1$a$a;->b:Lfg/c;

    invoke-direct {v0, v1, v2}, Lsh/p1;-><init>(Landroid/app/Activity;Lfg/c;)V

    invoke-static {v0}, Lag/g0;->d(Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class sh.q1.a.b (sh.q1$a$b)
.class public final Lsh/q1$a$b;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/a<",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Landroid/app/Activity;

.field public final synthetic b:Lfg/c;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lfg/c;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/q1$a$b;->a:Landroid/app/Activity;

    iput-object p2, p0, Lsh/q1$a$b;->b:Lfg/c;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 8

    iget-object v0, p0, Lsh/q1$a$b;->a:Landroid/app/Activity;

    instance-of v1, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-eqz v1, :cond_81

    check-cast v0, Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    move-object v2, v0

    goto :goto_10

    :cond_f
    move-object v2, v1

    :goto_10
    iget-object v2, v2, Lnh/u;->d:Lng/h;

    if-eqz v2, :cond_17

    iget-object v2, v2, Lng/h;->a:Ljava/lang/String;

    goto :goto_18

    :cond_17
    move-object v2, v1

    :goto_18
    if-eqz v0, :cond_1b

    goto :goto_1c

    :cond_1b
    move-object v0, v1

    :goto_1c
    iget-object v0, v0, Lnh/u;->d:Lng/h;

    if-eqz v0, :cond_29

    invoke-virtual {v0}, Lng/h;->u()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    goto :goto_2a

    :cond_29
    move-object v0, v1

    :goto_2a
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lsh/q1$a$b;->b:Lfg/c;

    iget-object v4, v3, Lfg/c;->i:Ljava/lang/String;

    iget-wide v5, v3, Lfg/c;->g:J

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_81

    iget-object v0, p0, Lsh/q1$a$b;->a:Landroid/app/Activity;

    check-cast v0, Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v2, :cond_65

    goto :goto_66

    :cond_65
    move-object v2, v1

    :goto_66
    iget-wide v2, v2, Lnh/u;->f:J

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v0, :cond_6d

    goto :goto_6e

    :cond_6d
    move-object v0, v1

    :goto_6e
    invoke-virtual {v0}, Log/i0;->f()J

    move-result-wide v4

    add-long/2addr v4, v2

    iget-object v0, p0, Lsh/q1$a$b;->b:Lfg/c;

    const-wide/16 v2, 0x3e8

    div-long/2addr v4, v2

    long-to-int v2, v4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x5

    invoke-static {v1, v0, v1, v2, v3}, Lah/k5;->d(Ljh/j;Lfg/c;Lng/h;Ljava/lang/Integer;I)V

    :cond_81
    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->g:Lah/q5;

    iget-object v2, p0, Lsh/q1$a$b;->b:Lfg/c;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Lah/l5;

    invoke-direct {v3, v2, v1}, Lah/l5;-><init>(Lfg/c;Lah/q5;)V

    invoke-static {v0, v3}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class sh.q1.a.c (sh.q1$a$c)
.class public final Lsh/q1$a$c;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/a<",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Landroid/app/Activity;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/q1$a$c;->a:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lsh/q1$a$c;->a:Landroid/app/Activity;

    instance-of v1, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-eqz v1, :cond_16

    new-instance v1, Lsh/q1;

    check-cast v0, Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v0, :cond_f

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    invoke-direct {v1, v0}, Lsh/q1;-><init>(Lnh/u;)V

    invoke-virtual {v1}, Lsh/q1;->y()V

    :cond_16
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class sh.q1.b (sh.q1$b)
.class public final Lsh/q1$b;
.super Landroidx/recyclerview/widget/RecyclerView$d0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

.field public final c:Landroid/widget/TextView;

.field public final d:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 3

    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$d0;-><init>(Landroid/view/View;)V

    const v0, 0x7f0a0c35

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    iput-object v0, p0, Lsh/q1$b;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    const v0, 0x7f0a0c36

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lsh/q1$b;->c:Landroid/widget/TextView;

    const v0, 0x7f0a0c33

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lsh/q1$b;->d:Landroid/widget/TextView;

    return-void
.end method

###### Class sh.q1.c (sh.q1$c)
.class public final enum Lsh/q1$c;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lsh/q1$c;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum l:Lsh/q1$c;

.field public static final enum m:Lsh/q1$c;

.field public static final enum n:Lsh/q1$c;

.field public static final enum o:Lsh/q1$c;

.field public static final synthetic p:[Lsh/q1$c;

.field public static final synthetic q:Ljc/a;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final c:I

.field public final d:Z

.field public final e:Z

.field public final f:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Lnh/u;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public final g:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Lnh/u;",
            "Lcc/o<",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field public final h:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Lnh/u;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final i:Lpc/p;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/p<",
            "Lnh/u;",
            "Lsh/q1;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final j:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Lnh/u;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public final k:Lfh/f0;


# direct methods
.method static constructor <clinit>()V
    .registers 52

    new-instance v0, Lsh/q1$c;

    new-instance v4, Lag/d;

    const/16 v12, 0x11

    invoke-direct {v4, v12}, Lag/d;-><init>(I)V

    new-instance v7, Lkg/b2;

    const/16 v13, 0x1d

    invoke-direct {v7, v13}, Lkg/b2;-><init>(I)V

    new-instance v8, Log/p;

    const/16 v14, 0xa

    invoke-direct {v8, v14}, Log/p;-><init>(I)V

    new-instance v10, Lkg/j2;

    invoke-direct {v10, v13}, Lkg/j2;-><init>(I)V

    const/16 v11, 0x52c

    const-string v1, "SELECT_ANOTHER"

    const/4 v2, 0x0

    const-string v3, "1"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v0 .. v11}, Lsh/q1$c;-><init>(Ljava/lang/String;ILjava/lang/String;Lpc/a;ILkg/m2;Lpc/l;Lpc/l;Lpc/p;Lpc/l;I)V

    sput-object v0, Lsh/q1$c;->l:Lsh/q1$c;

    new-instance v15, Lsh/q1$c;

    new-instance v1, Lbg/b;

    invoke-direct {v1, v14}, Lbg/b;-><init>(I)V

    new-instance v2, Lkg/m2;

    invoke-direct {v2, v13}, Lkg/m2;-><init>(I)V

    new-instance v3, Lsh/g1;

    const/4 v4, 0x3

    invoke-direct {v3, v4}, Lsh/g1;-><init>(I)V

    new-instance v5, Lsh/v1;

    const/4 v6, 0x0

    invoke-direct {v5, v6}, Lsh/v1;-><init>(I)V

    new-instance v7, Lsh/r1;

    const/4 v8, 0x2

    invoke-direct {v7, v8}, Lsh/r1;-><init>(I)V

    const/16 v26, 0x518

    const-string v16, "PAUSE"

    const/16 v17, 0x1

    const-string v18, "2"

    const/high16 v20, -0x80000000

    const/16 v24, 0x0

    move-object/from16 v19, v1

    move-object/from16 v21, v2

    move-object/from16 v22, v3

    move-object/from16 v23, v5

    move-object/from16 v25, v7

    invoke-direct/range {v15 .. v26}, Lsh/q1$c;-><init>(Ljava/lang/String;ILjava/lang/String;Lpc/a;ILkg/m2;Lpc/l;Lpc/l;Lpc/p;Lpc/l;I)V

    sput-object v15, Lsh/q1$c;->m:Lsh/q1$c;

    new-instance v16, Lsh/q1$c;

    new-instance v1, Lag/e0;

    const/16 v2, 0xf

    invoke-direct {v1, v2}, Lag/e0;-><init>(I)V

    new-instance v3, Lkg/e2;

    invoke-direct {v3, v13}, Lkg/e2;-><init>(I)V

    new-instance v5, Loh/v3;

    invoke-direct {v5, v8}, Loh/v3;-><init>(I)V

    new-instance v7, Lsh/h1;

    invoke-direct {v7, v8}, Lsh/h1;-><init>(I)V

    const/16 v27, 0x52c

    const-string v17, "TIMETABLE"

    const/16 v18, 0x2

    const-string v19, "3"

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v25, 0x0

    move-object/from16 v20, v1

    move-object/from16 v23, v3

    move-object/from16 v24, v5

    move-object/from16 v26, v7

    invoke-direct/range {v16 .. v27}, Lsh/q1$c;-><init>(Ljava/lang/String;ILjava/lang/String;Lpc/a;ILkg/m2;Lpc/l;Lpc/l;Lpc/p;Lpc/l;I)V

    new-instance v17, Lsh/q1$c;

    new-instance v1, Lah/m0;

    const/16 v3, 0x12

    invoke-direct {v1, v3}, Lah/m0;-><init>(I)V

    new-instance v5, Log/q;

    const/4 v7, 0x4

    invoke-direct {v5, v7}, Log/q;-><init>(I)V

    new-instance v9, Lfh/v;

    const/4 v10, 0x5

    invoke-direct {v9, v10}, Lfh/v;-><init>(I)V

    const/16 v27, 0x0

    const/16 v28, 0x6ac

    const-string v18, "PARAMETERS"

    const/16 v19, 0x3

    const-string v20, "4"

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v21, v1

    move-object/from16 v24, v5

    move-object/from16 v26, v9

    invoke-direct/range {v17 .. v28}, Lsh/q1$c;-><init>(Ljava/lang/String;ILjava/lang/String;Lpc/a;ILkg/m2;Lpc/l;Lpc/l;Lpc/p;Lpc/l;I)V

    sput-object v17, Lsh/q1$c;->n:Lsh/q1$c;

    new-instance v18, Lsh/q1$c;

    new-instance v1, Lah/l;

    const/16 v5, 0x10

    invoke-direct {v1, v5}, Lah/l;-><init>(I)V

    new-instance v5, Lsh/x1;

    invoke-direct {v5, v6}, Lsh/x1;-><init>(I)V

    new-instance v9, Lsh/t1;

    const/4 v11, 0x1

    invoke-direct {v9, v11}, Lsh/t1;-><init>(I)V

    const/16 v30, 0xa

    new-instance v14, Loh/v3;

    invoke-direct {v14, v11}, Loh/v3;-><init>(I)V

    const/16 v29, 0x53c

    const-string v19, "TIMESHIFT"

    const/16 v20, 0x4

    const-string v21, "5"

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v22, v1

    move-object/from16 v25, v5

    move-object/from16 v26, v9

    move-object/from16 v28, v14

    invoke-direct/range {v18 .. v29}, Lsh/q1$c;-><init>(Ljava/lang/String;ILjava/lang/String;Lpc/a;ILkg/m2;Lpc/l;Lpc/l;Lpc/p;Lpc/l;I)V

    new-instance v31, Lsh/q1$c;

    new-instance v1, Lah/q0;

    invoke-direct {v1, v12}, Lah/q0;-><init>(I)V

    new-instance v5, Log/w;

    invoke-direct {v5, v4}, Log/w;-><init>(I)V

    new-instance v9, Lkg/j2;

    const/16 v14, 0x1c

    invoke-direct {v9, v14}, Lkg/j2;-><init>(I)V

    const/16 v42, 0x5a4

    const-string v32, "LAST_CHANNEL"

    const/16 v33, 0x5

    const-string v34, "6"

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    move-object/from16 v35, v1

    move-object/from16 v38, v5

    move-object/from16 v41, v9

    invoke-direct/range {v31 .. v42}, Lsh/q1$c;-><init>(Ljava/lang/String;ILjava/lang/String;Lpc/a;ILkg/m2;Lpc/l;Lpc/l;Lpc/p;Lpc/l;I)V

    sput-object v31, Lsh/q1$c;->o:Lsh/q1$c;

    new-instance v32, Lsh/q1$c;

    new-instance v1, Lah/r1;

    const/16 v5, 0xe

    invoke-direct {v1, v5}, Lah/r1;-><init>(I)V

    new-instance v9, Lsh/g1;

    invoke-direct {v9, v11}, Lsh/g1;-><init>(I)V

    new-instance v2, Lkg/c2;

    invoke-direct {v2, v13}, Lkg/c2;-><init>(I)V

    new-instance v13, Lsh/r1;

    invoke-direct {v13, v6}, Lsh/r1;-><init>(I)V

    const/16 v43, 0x52c

    const-string v33, "TO_LIVE"

    const/16 v34, 0x6

    const-string v35, "7"

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v41, 0x0

    move-object/from16 v36, v1

    move-object/from16 v40, v2

    move-object/from16 v39, v9

    move-object/from16 v42, v13

    invoke-direct/range {v32 .. v43}, Lsh/q1$c;-><init>(Ljava/lang/String;ILjava/lang/String;Lpc/a;ILkg/m2;Lpc/l;Lpc/l;Lpc/p;Lpc/l;I)V

    new-instance v33, Lsh/q1$c;

    new-instance v1, Lag/e0;

    invoke-direct {v1, v5}, Lag/e0;-><init>(I)V

    new-instance v2, Lsh/h1;

    invoke-direct {v2, v11}, Lsh/h1;-><init>(I)V

    new-instance v9, Log/q;

    invoke-direct {v9, v4}, Log/q;-><init>(I)V

    new-instance v13, Log/y;

    invoke-direct {v13, v10}, Log/y;-><init>(I)V

    const/16 v44, 0x534

    const-string v34, "PIP"

    const/16 v35, 0x7

    const-string v36, "8"

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v42, 0x0

    move-object/from16 v37, v1

    move-object/from16 v40, v2

    move-object/from16 v41, v9

    move-object/from16 v43, v13

    invoke-direct/range {v33 .. v44}, Lsh/q1$c;-><init>(Ljava/lang/String;ILjava/lang/String;Lpc/a;ILkg/m2;Lpc/l;Lpc/l;Lpc/p;Lpc/l;I)V

    new-instance v34, Lsh/q1$c;

    new-instance v1, Lcg/y;

    const/16 v2, 0xb

    invoke-direct {v1, v2}, Lcg/y;-><init>(I)V

    new-instance v9, Log/z;

    invoke-direct {v9, v10}, Log/z;-><init>(I)V

    new-instance v13, Llh/m;

    const/4 v10, 0x6

    invoke-direct {v13, v10}, Llh/m;-><init>(I)V

    new-instance v10, Lsh/c1;

    invoke-direct {v10, v11}, Lsh/c1;-><init>(I)V

    const/16 v45, 0x52c

    const-string v35, "TV_GUIDE"

    const/16 v36, 0x8

    const-string v37, "9"

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v43, 0x0

    move-object/from16 v38, v1

    move-object/from16 v41, v9

    move-object/from16 v44, v10

    move-object/from16 v42, v13

    invoke-direct/range {v34 .. v45}, Lsh/q1$c;-><init>(Ljava/lang/String;ILjava/lang/String;Lpc/a;ILkg/m2;Lpc/l;Lpc/l;Lpc/p;Lpc/l;I)V

    new-instance v35, Lsh/q1$c;

    new-instance v1, Lgh/j;

    invoke-direct {v1, v5}, Lgh/j;-><init>(I)V

    new-instance v9, Log/u;

    invoke-direct {v9, v4}, Log/u;-><init>(I)V

    new-instance v10, Lfh/x;

    invoke-direct {v10, v8}, Lfh/x;-><init>(I)V

    const/16 v45, 0x0

    const/16 v46, 0x6b8

    const-string v36, "SETTINGS"

    const/16 v37, 0x9

    const-string v38, "10"

    const v40, 0x7fffffff

    const/16 v41, 0x0

    move-object/from16 v39, v1

    move-object/from16 v42, v9

    move-object/from16 v44, v10

    invoke-direct/range {v35 .. v46}, Lsh/q1$c;-><init>(Ljava/lang/String;ILjava/lang/String;Lpc/a;ILkg/m2;Lpc/l;Lpc/l;Lpc/p;Lpc/l;I)V

    new-instance v36, Lsh/q1$c;

    new-instance v1, Lah/q0;

    invoke-direct {v1, v3}, Lah/q0;-><init>(I)V

    new-instance v3, Log/w;

    invoke-direct {v3, v7}, Log/w;-><init>(I)V

    new-instance v9, Lkg/m2;

    invoke-direct {v9, v14}, Lkg/m2;-><init>(I)V

    new-instance v10, Lsh/g1;

    invoke-direct {v10, v8}, Lsh/g1;-><init>(I)V

    const/16 v47, 0x534

    const-string v37, "CHANGE_SOURCE"

    const/16 v38, 0xa

    const-string v39, "ch-src"

    const/16 v41, 0x0

    const/16 v42, 0x0

    move-object/from16 v40, v1

    move-object/from16 v43, v3

    move-object/from16 v44, v9

    move-object/from16 v46, v10

    invoke-direct/range {v36 .. v47}, Lsh/q1$c;-><init>(Ljava/lang/String;ILjava/lang/String;Lpc/a;ILkg/m2;Lpc/l;Lpc/l;Lpc/p;Lpc/l;I)V

    new-instance v37, Lsh/q1$c;

    new-instance v1, Lah/w;

    invoke-direct {v1, v12}, Lah/w;-><init>(I)V

    new-instance v3, Lsh/r1;

    invoke-direct {v3, v11}, Lsh/r1;-><init>(I)V

    new-instance v9, Lkg/z1;

    invoke-direct {v9, v14}, Lkg/z1;-><init>(I)V

    new-instance v10, Lsh/s1;

    invoke-direct {v10, v6}, Lsh/s1;-><init>(I)V

    const/16 v48, 0x53c

    const-string v38, "FIND"

    const/16 v39, 0xb

    const-string v40, "find"

    const/16 v42, 0x0

    const/16 v43, 0x0

    const/16 v46, 0x0

    move-object/from16 v41, v1

    move-object/from16 v44, v3

    move-object/from16 v45, v9

    move-object/from16 v47, v10

    invoke-direct/range {v37 .. v48}, Lsh/q1$c;-><init>(Ljava/lang/String;ILjava/lang/String;Lpc/a;ILkg/m2;Lpc/l;Lpc/l;Lpc/p;Lpc/l;I)V

    new-instance v38, Lsh/q1$c;

    new-instance v1, Lah/x1;

    const/16 v3, 0xc

    invoke-direct {v1, v3}, Lah/x1;-><init>(I)V

    new-instance v9, Log/p;

    invoke-direct {v9, v2}, Log/p;-><init>(I)V

    new-instance v10, Log/y;

    const/4 v12, 0x6

    invoke-direct {v10, v12}, Log/y;-><init>(I)V

    new-instance v12, Loh/r1;

    invoke-direct {v12, v8}, Loh/r1;-><init>(I)V

    const/16 v49, 0x534

    const-string v39, "SIMILAR"

    const/16 v40, 0xc

    const-string v41, "similar"

    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v47, 0x0

    move-object/from16 v42, v1

    move-object/from16 v45, v9

    move-object/from16 v46, v10

    move-object/from16 v48, v12

    invoke-direct/range {v38 .. v49}, Lsh/q1$c;-><init>(Ljava/lang/String;ILjava/lang/String;Lpc/a;ILkg/m2;Lpc/l;Lpc/l;Lpc/p;Lpc/l;I)V

    new-instance v39, Lsh/q1$c;

    new-instance v1, Lbg/c;

    const/16 v9, 0xd

    invoke-direct {v1, v9}, Lbg/c;-><init>(I)V

    new-instance v10, Lsh/c1;

    invoke-direct {v10, v8}, Lsh/c1;-><init>(I)V

    new-instance v12, Log/t;

    invoke-direct {v12, v8}, Log/t;-><init>(I)V

    new-instance v13, Log/u;

    invoke-direct {v13, v7}, Log/u;-><init>(I)V

    const/16 v50, 0x53c

    const-string v40, "Movies"

    const/16 v41, 0xd

    const-string v42, "movies"

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v48, 0x0

    move-object/from16 v43, v1

    move-object/from16 v46, v10

    move-object/from16 v47, v12

    move-object/from16 v49, v13

    invoke-direct/range {v39 .. v50}, Lsh/q1$c;-><init>(Ljava/lang/String;ILjava/lang/String;Lpc/a;ILkg/m2;Lpc/l;Lpc/l;Lpc/p;Lpc/l;I)V

    new-instance v40, Lsh/q1$c;

    new-instance v1, Lah/l;

    const/16 v10, 0xf

    invoke-direct {v1, v10}, Lah/l;-><init>(I)V

    new-instance v10, Lsh/t1;

    invoke-direct {v10, v6}, Lsh/t1;-><init>(I)V

    new-instance v12, Log/w;

    const/4 v13, 0x5

    invoke-direct {v12, v13}, Log/w;-><init>(I)V

    new-instance v13, Lsh/u1;

    invoke-direct {v13, v6}, Lsh/u1;-><init>(I)V

    const/16 v51, 0x53c

    const-string v41, "Series"

    const/16 v42, 0xe

    const-string v43, "series"

    const/16 v45, 0x0

    const/16 v46, 0x0

    const/16 v49, 0x0

    move-object/from16 v44, v1

    move-object/from16 v47, v10

    move-object/from16 v48, v12

    move-object/from16 v50, v13

    invoke-direct/range {v40 .. v51}, Lsh/q1$c;-><init>(Ljava/lang/String;ILjava/lang/String;Lpc/a;ILkg/m2;Lpc/l;Lpc/l;Lpc/p;Lpc/l;I)V

    const/16 v10, 0xf

    new-array v1, v10, [Lsh/q1$c;

    aput-object v0, v1, v6

    aput-object v15, v1, v11

    aput-object v16, v1, v8

    aput-object v17, v1, v4

    aput-object v18, v1, v7

    const/16 v20, 0x5

    aput-object v31, v1, v20

    const/16 v21, 0x6

    aput-object v32, v1, v21

    const/4 v0, 0x7

    aput-object v33, v1, v0

    const/16 v0, 0x8

    aput-object v34, v1, v0

    const/16 v0, 0x9

    aput-object v35, v1, v0

    aput-object v36, v1, v30

    aput-object v37, v1, v2

    aput-object v38, v1, v3

    aput-object v39, v1, v9

    aput-object v40, v1, v5

    sput-object v1, Lsh/q1$c;->p:[Lsh/q1$c;

    new-instance v0, Ljc/a;

    invoke-direct {v0, v1}, Ljc/a;-><init>([Ljava/lang/Enum;)V

    sput-object v0, Lsh/q1$c;->q:Ljc/a;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;Lpc/a;ILkg/m2;Lpc/l;Lpc/l;Lpc/p;Lpc/l;I)V
    .registers 16

    and-int/lit8 v0, p11, 0x4

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    const/4 p5, 0x0

    :cond_6
    and-int/lit8 v0, p11, 0x8

    const/4 v2, 0x1

    if-eqz v0, :cond_d

    const/4 v0, 0x0

    goto :goto_e

    :cond_d
    const/4 v0, 0x1

    :goto_e
    and-int/lit8 v3, p11, 0x10

    if-eqz v3, :cond_13

    goto :goto_14

    :cond_13
    const/4 v1, 0x1

    :goto_14
    and-int/lit8 v2, p11, 0x20

    if-eqz v2, :cond_1e

    new-instance p6, Lsh/h1;

    const/4 v2, 0x3

    invoke-direct {p6, v2}, Lsh/h1;-><init>(I)V

    :cond_1e
    and-int/lit16 v2, p11, 0x80

    const/4 v3, 0x0

    if-eqz v2, :cond_24

    move-object p8, v3

    :cond_24
    and-int/lit16 v2, p11, 0x100

    if-eqz v2, :cond_29

    move-object p9, v3

    :cond_29
    and-int/lit16 p11, p11, 0x200

    if-eqz p11, :cond_34

    new-instance p10, Log/p;

    const/16 p11, 0xc

    invoke-direct {p10, p11}, Log/p;-><init>(I)V

    :cond_34
    new-instance p11, Lfh/f0;

    const/4 v2, 0x1

    invoke-direct {p11, v2}, Lfh/f0;-><init>(I)V

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lsh/q1$c;->a:Ljava/lang/String;

    iput-object p4, p0, Lsh/q1$c;->b:Lpc/a;

    iput p5, p0, Lsh/q1$c;->c:I

    iput-boolean v0, p0, Lsh/q1$c;->d:Z

    iput-boolean v1, p0, Lsh/q1$c;->e:Z

    iput-object p6, p0, Lsh/q1$c;->f:Lpc/l;

    iput-object p7, p0, Lsh/q1$c;->g:Lpc/l;

    iput-object p8, p0, Lsh/q1$c;->h:Lpc/l;

    iput-object p9, p0, Lsh/q1$c;->i:Lpc/p;

    iput-object p10, p0, Lsh/q1$c;->j:Lpc/l;

    iput-object p11, p0, Lsh/q1$c;->k:Lfh/f0;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lsh/q1$c;
    .registers 2

    const-class v0, Lsh/q1$c;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lsh/q1$c;

    return-object p0
.end method

.method public static values()[Lsh/q1$c;
    .registers 1

    sget-object v0, Lsh/q1$c;->p:[Lsh/q1$c;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lsh/q1$c;

    return-object v0
.end method

###### Class sh.r1 (sh.r1)
.class public final synthetic Lsh/r1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lsh/r1;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iget v0, p0, Lsh/r1;->a:I

    check-cast p1, Lnh/u;

    packed-switch v0, :pswitch_data_26

    iget-object p1, p1, Lnh/u;->b:Lng/e;

    iget-boolean p1, p1, Lng/e;->k:Z

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_10
    new-instance p1, Lcc/o;

    const/16 v0, 0x90d

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1, v1}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1

    :pswitch_1d
    invoke-virtual {p1}, Lnh/u;->e()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_data_26
    .packed-switch 0x0
        :pswitch_1d
        :pswitch_10
    .end packed-switch
.end method

###### Class sh.q1.d (sh.q1$d)
.class public final Lsh/q1$d;
.super Ljava/lang/Object;

# interfaces
.implements Lmh/b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "d"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lmh/b<",
        "Lsh/q1$b;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field public final a:I

.field public b:J

.field public final synthetic c:Lsh/q1;


# direct methods
.method public constructor <init>(Lsh/q1;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/q1$d;->c:Lsh/q1;

    sget-object p1, Lsh/q1;->j:Lsh/q1$c;

    invoke-static {}, Lsh/q1$a;->a()Lcc/o;

    move-result-object p1

    iget-object p1, p1, Lcc/o;->b:Ljava/lang/Object;

    check-cast p1, Lcc/j;

    iget-object p1, p1, Lcc/j;->b:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    iput p1, p0, Lsh/q1$d;->a:I

    return-void
.end method


# virtual methods
.method public final a(Landroidx/recyclerview/widget/RecyclerView$d0;Ljava/lang/Object;)V
    .registers 11

    check-cast p1, Lsh/q1$b;

    instance-of v0, p2, Lsh/q1$c;

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    move-object v0, p2

    check-cast v0, Lsh/q1$c;

    move-object v4, v0

    goto :goto_d

    :cond_c
    move-object v4, v1

    :goto_d
    instance-of v0, p2, Lng/e;

    if-eqz v0, :cond_14

    move-object v1, p2

    check-cast v1, Lng/e;

    :cond_14
    move-object v7, v1

    if-eqz v4, :cond_1b

    iget-boolean p2, v4, Lsh/q1$c;->d:Z

    move v5, p2

    goto :goto_22

    :cond_1b
    if-eqz v7, :cond_20

    const/4 p2, 0x1

    const/4 v5, 0x1

    goto :goto_22

    :cond_20
    const/4 p2, 0x0

    const/4 v5, 0x0

    :goto_22
    sget-object p2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p2

    invoke-virtual {p2}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result p2

    if-nez p2, :cond_3d

    if-nez v5, :cond_31

    goto :goto_3d

    :cond_31
    iget-object p2, p1, Lsh/q1$b;->c:Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->getPaintFlags()I

    move-result v0

    or-int/lit8 v0, v0, 0x10

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setPaintFlags(I)V

    goto :goto_48

    :cond_3d
    :goto_3d
    iget-object p2, p1, Lsh/q1$b;->c:Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->getPaintFlags()I

    move-result v0

    and-int/lit8 v0, v0, -0x11

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setPaintFlags(I)V

    :goto_48
    iget-object v6, p0, Lsh/q1$d;->c:Lsh/q1;

    if-eqz v4, :cond_93

    iget-object p2, v4, Lsh/q1$c;->g:Lpc/l;

    iget-object v0, v6, Lsh/q1;->e:Lnh/u;

    invoke-interface {p2, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcc/o;

    iget-object v0, p2, Lcc/o;->a:Ljava/lang/Object;

    iget-object v1, p2, Lcc/o;->b:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object p2, p2, Lcc/o;->c:Ljava/lang/Object;

    check-cast p2, Ljava/lang/String;

    instance-of v2, v0, Ljava/lang/Integer;

    if-eqz v2, :cond_70

    iget-object v2, p1, Lsh/q1$b;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {v2, v0}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->a(I)V

    goto :goto_7d

    :cond_70
    instance-of v2, v0, Lgg/a;

    if-eqz v2, :cond_7d

    iget-object v2, p1, Lsh/q1$b;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    check-cast v0, Lgg/a;

    iget v0, v0, Lgg/a;->a:I

    invoke-virtual {v2, v0}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->d(I)V

    :cond_7d
    :goto_7d
    iget-object v0, p1, Lsh/q1$b;->c:Landroid/widget/TextView;

    if-eqz v1, :cond_82

    goto :goto_8a

    :cond_82
    iget-object v1, v4, Lsh/q1$c;->b:Lpc/a;

    invoke-interface {v1}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    :goto_8a
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p1, Lsh/q1$b;->d:Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_aa

    :cond_93
    if-eqz v7, :cond_aa

    iget-object p2, p1, Lsh/q1$b;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    invoke-virtual {p2, v7}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->c(Lng/e;)V

    iget-object p2, p1, Lsh/q1$b;->c:Landroid/widget/TextView;

    invoke-virtual {v7}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p2, p1, Lsh/q1$b;->d:Landroid/widget/TextView;

    const-string v0, ""

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_aa
    :goto_aa
    iget-object p2, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    new-instance v2, Lsh/y1;

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lsh/y1;-><init>(Lsh/q1$d;Lsh/q1$c;ZLsh/q1;Lng/e;)V

    invoke-virtual {p2, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    new-instance p2, Lsh/z1;

    invoke-direct {p2, p0, v4, v6, v7}, Lsh/z1;-><init>(Lsh/q1$d;Lsh/q1$c;Lsh/q1;Lng/e;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method

.method public final b()I
    .registers 2

    iget v0, p0, Lsh/q1$d;->a:I

    return v0
.end method

.method public final c(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$d0;
    .registers 4

    sget-object v0, Lkg/g3;->d4:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    if-eqz v0, :cond_16

    const v0, 0x7f0a0c34

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f08033f

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    :cond_16
    new-instance v0, Lsh/q1$b;

    invoke-direct {v0, p1}, Lsh/q1$b;-><init>(Landroid/view/View;)V

    return-object v0
.end method

.method public final bridge synthetic d(Landroidx/recyclerview/widget/RecyclerView$d0;)V
    .registers 2

    check-cast p1, Lsh/q1$b;

    return-void
.end method

###### Class sh.y1 (sh.y1)
.class public final synthetic Lsh/y1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Lsh/q1$d;

.field public final synthetic b:Lsh/q1$c;

.field public final synthetic c:Z

.field public final synthetic d:Lsh/q1;

.field public final synthetic e:Lng/e;


# direct methods
.method public synthetic constructor <init>(Lsh/q1$d;Lsh/q1$c;ZLsh/q1;Lng/e;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/y1;->a:Lsh/q1$d;

    iput-object p2, p0, Lsh/y1;->b:Lsh/q1$c;

    iput-boolean p3, p0, Lsh/y1;->c:Z

    iput-object p4, p0, Lsh/y1;->d:Lsh/q1;

    iput-object p5, p0, Lsh/y1;->e:Lng/e;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 20

    move-object/from16 v0, p0

    iget-object v1, v0, Lsh/y1;->d:Lsh/q1;

    iget-object v2, v1, Lsh/q1;->e:Lnh/u;

    sget-object v3, Lag/g0;->c:Lcc/n;

    iget-object v3, v0, Lsh/y1;->a:Lsh/q1$d;

    iget-wide v3, v3, Lsh/q1$d;->b:J

    const/16 v5, 0x7d0

    int-to-long v5, v5

    add-long/2addr v3, v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v5, v7

    cmp-long v7, v3, v5

    if-gez v7, :cond_14c

    sget-object v3, Lsh/q1;->j:Lsh/q1$c;

    iget-object v3, v0, Lsh/y1;->b:Lsh/q1$c;

    if-nez v3, :cond_24

    sget-object v4, Lsh/q1$c;->o:Lsh/q1$c;

    goto :goto_25

    :cond_24
    move-object v4, v3

    :goto_25
    sput-object v4, Lsh/q1;->j:Lsh/q1$c;

    invoke-static {}, Lsh/q1$a;->c()Ljava/util/LinkedHashMap;

    move-result-object v5

    new-instance v6, Ljava/util/LinkedHashMap;

    invoke-direct {v6, v5}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    iget-object v4, v4, Lsh/q1$c;->a:Ljava/lang/String;

    invoke-virtual {v6, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    const/4 v7, 0x0

    if-eqz v5, :cond_40

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    goto :goto_41

    :cond_40
    const/4 v5, 0x0

    :goto_41
    add-int/lit8 v5, v5, 0x1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v6, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v4, Lah/e2;->a:Lah/e2;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lah/e2;->d:Lah/p2;

    new-instance v8, Ljava/util/ArrayList;

    invoke-interface {v6}, Ljava/util/Map;->size()I

    move-result v5

    invoke-direct {v8, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v6}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_62
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_8e

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v9, ":"

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_62

    :cond_8e
    const/4 v12, 0x0

    const/16 v13, 0x3e

    const-string v9, ","

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v8 .. v13}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v4, "125"

    invoke-static {v4, v5}, Lcg/k;->l(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v4, v0, Lsh/y1;->c:Z

    const/4 v5, 0x0

    if-eqz v4, :cond_c5

    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v6

    if-nez v6, :cond_c5

    sget-boolean v1, Lvh/m1;->a:Z

    iget-object v1, v2, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    const v2, 0x7f1301de

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v5}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    return-void

    :cond_c5
    if-eqz v4, :cond_e2

    sget-object v4, Lah/e2;->a:Lah/e2;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-boolean v4, Lah/e2;->k:Z

    if-eqz v4, :cond_e2

    iget-object v4, v2, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v4, v4, Lstudio/scillarium/ottnavigator/PlayerActivity;->I:Lnh/f0;

    if-eqz v4, :cond_d7

    goto :goto_d8

    :cond_d7
    move-object v4, v5

    :goto_d8
    iget-wide v8, v4, Lnh/f0;->c:J

    const-wide/16 v10, 0xbb8

    cmp-long v4, v8, v10

    if-lez v4, :cond_e2

    goto/16 :goto_14c

    :cond_e2
    if-eqz v3, :cond_f0

    iget-object v4, v3, Lsh/q1$c;->f:Lpc/l;

    invoke-interface {v4, v2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    :cond_f0
    if-nez v7, :cond_fb

    iget-object v4, v1, Lsh/d;->b:Lsh/w4;

    if-eqz v4, :cond_f7

    goto :goto_f8

    :cond_f7
    move-object v4, v5

    :goto_f8
    invoke-virtual {v4}, Landroid/app/Dialog;->dismiss()V

    :cond_fb
    if-eqz v3, :cond_10c

    iget-object v4, v3, Lsh/q1$c;->h:Lpc/l;

    if-eqz v4, :cond_104

    invoke-interface {v4, v2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_104
    iget-object v3, v3, Lsh/q1$c;->i:Lpc/p;

    if-eqz v3, :cond_13a

    invoke-interface {v3, v2, v1}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_13a

    :cond_10c
    iget-object v11, v0, Lsh/y1;->e:Lng/e;

    if-eqz v11, :cond_13a

    iget-object v8, v2, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    sget-object v2, Lng/b;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lng/c;

    new-instance v12, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v2, :cond_121

    iget-object v2, v2, Lng/c;->c:Ljava/lang/String;

    goto :goto_129

    :cond_121
    iget-object v2, v11, Lng/e;->f:Lng/c;

    if-eqz v2, :cond_128

    iget-object v2, v2, Lng/c;->c:Ljava/lang/String;

    goto :goto_129

    :cond_128
    move-object v2, v5

    :goto_129
    iget-object v3, v11, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v12, v2, v3}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v16, 0x0

    const/16 v17, 0x70

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    invoke-static/range {v8 .. v17}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    :cond_13a
    :goto_13a
    if-eqz v7, :cond_14c

    iget-object v1, v1, Lsh/q1;->h:Lmh/p;

    if-nez v1, :cond_141

    goto :goto_142

    :cond_141
    move-object v5, v1

    :goto_142
    iget-object v1, v5, Lmh/p;->i:Landroidx/recyclerview/widget/RecyclerView$f;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView$f;->notifyDataSetChanged()V

    iget-object v1, v5, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    :cond_14c
    :goto_14c
    return-void
.end method

###### Class sh.z1 (sh.z1)
.class public final synthetic Lsh/z1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic a:Lsh/q1$d;

.field public final synthetic b:Lsh/q1$c;

.field public final synthetic c:Lsh/q1;

.field public final synthetic d:Lng/e;


# direct methods
.method public synthetic constructor <init>(Lsh/q1$d;Lsh/q1$c;Lsh/q1;Lng/e;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/z1;->a:Lsh/q1$d;

    iput-object p2, p0, Lsh/z1;->b:Lsh/q1$c;

    iput-object p3, p0, Lsh/z1;->c:Lsh/q1;

    iput-object p4, p0, Lsh/z1;->d:Lng/e;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .registers 10

    iget-object p1, p0, Lsh/z1;->c:Lsh/q1;

    iget-object v0, p1, Lsh/q1;->e:Lnh/u;

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v3, Lag/g0;->a:J

    add-long/2addr v1, v3

    iget-object v3, p0, Lsh/z1;->a:Lsh/q1$d;

    iput-wide v1, v3, Lsh/q1$d;->b:J

    iget-object v1, p0, Lsh/z1;->b:Lsh/q1$c;

    if-eqz v1, :cond_1b

    iget-object v1, v1, Lsh/q1$c;->k:Lfh/f0;

    invoke-virtual {v1, v0, p1}, Lfh/f0;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_29

    :cond_1b
    iget-object v2, p0, Lsh/z1;->d:Lng/e;

    if-eqz v2, :cond_29

    iget-object v3, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    const/4 v6, 0x0

    const/16 v7, 0x1c

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Loh/c1;->b(Lng/e;Landroid/app/Activity;Lah/v;Lmg/s;Loh/n2;I)V

    :cond_29
    :goto_29
    const/4 p1, 0x1

    return p1
.end method

###### Class sh.q1.e (sh.q1$e)
.class public final synthetic Lsh/q1$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1019
    name = "e"
.end annotation


# static fields
.field public static final synthetic a:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Lkg/e3;->values()[Lkg/e3;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_7
    sget-object v1, Lkg/e3;->Q:Lkg/e3;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_10
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_10} :catch_10

    :catch_10
    sput-object v0, Lsh/q1$e;->a:[I

    return-void
.end method

###### Class sh.q1.f (sh.q1$f)
.class public final Lsh/q1$f;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Comparator;"
    }
.end annotation


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    check-cast p1, Lsh/q1$c;

    iget-object p1, p1, Lsh/q1$c;->b:Lpc/a;

    invoke-interface {p1}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    check-cast p2, Lsh/q1$c;

    iget-object p2, p2, Lsh/q1$c;->b:Lpc/a;

    invoke-interface {p2}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/google/android/gms/common/api/internal/n;->b(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method

###### Class sh.q1.g (sh.q1$g)
.class public final Lsh/q1$g;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lsh/q1;

.field public final synthetic b:Landroid/app/Activity;


# direct methods
.method public constructor <init>(Lsh/q1;Landroid/app/Activity;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/q1$g;->a:Lsh/q1;

    iput-object p2, p0, Lsh/q1$g;->b:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lsh/q1$g;->b:Landroid/app/Activity;

    iget-object v1, p0, Lsh/q1$g;->a:Lsh/q1;

    :try_start_4
    invoke-virtual {v1, v0}, Lsh/q1;->m(Landroid/app/Activity;)V

    invoke-virtual {v1, v0}, Lsh/q1;->p(Landroid/app/Activity;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_a} :catch_b

    return-void

    :catch_b
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class sh.q1.h (sh.q1$h)
.class public final Lsh/q1$h;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/a<",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lsh/q1;


# direct methods
.method public constructor <init>(Lsh/q1;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/q1$h;->a:Lsh/q1;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lsh/q1$h;->a:Lsh/q1;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lsh/q1;->E(Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class sh.q1.i (sh.q1$i)
.class public final Lsh/q1$i;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/a<",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lsh/q1;

.field public final synthetic b:Z

.field public final synthetic c:I


# direct methods
.method public constructor <init>(ILsh/q1;Z)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lsh/q1$i;->a:Lsh/q1;

    iput-boolean p3, p0, Lsh/q1$i;->b:Z

    iput p1, p0, Lsh/q1$i;->c:I

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 6

    iget-object v0, p0, Lsh/q1$i;->a:Lsh/q1;

    iget-object v0, v0, Lsh/q1;->e:Lnh/u;

    iget-object v0, v0, Lnh/u;->b:Lng/e;

    invoke-virtual {v0}, Lng/e;->q()Lah/m1;

    move-result-object v0

    iget-boolean v1, p0, Lsh/q1$i;->b:Z

    iget v2, p0, Lsh/q1$i;->c:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v3, 0x0

    const/16 v4, 0x64

    if-eqz v1, :cond_24

    if-ne v2, v4, :cond_1a

    move-object v1, v3

    goto :goto_1e

    :cond_1a
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :goto_1e
    const-string v2, "sx"

    invoke-virtual {v0, v1, v2}, Lah/m1;->d(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_31

    :cond_24
    if-ne v2, v4, :cond_28

    move-object v1, v3

    goto :goto_2c

    :cond_28
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :goto_2c
    const-string v2, "sy"

    invoke-virtual {v0, v1, v2}, Lah/m1;->d(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_31
    sget-object v0, Lcc/r;->a:Lcc/r;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->i:Lah/v1;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lag/g0;->c:Lcc/n;

    iget-object v0, v0, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v0}, Lah/v1$a;->a()V

    iget-object v0, p0, Lsh/q1$i;->a:Lsh/q1;

    iget-object v0, v0, Lsh/q1;->e:Lnh/u;

    iget-object v0, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v0, :cond_4f

    move-object v3, v0

    :cond_4f
    invoke-virtual {v3}, Log/i0;->a()V

    iget-object v0, p0, Lsh/q1$i;->a:Lsh/q1;

    iget-boolean v1, p0, Lsh/q1$i;->b:Z

    invoke-virtual {v0, v1}, Lsh/q1;->z(Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class sh.b1 (sh.b1)
.class public final synthetic Lsh/b1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lsh/q1;

.field public final synthetic b:Lng/e;

.field public final synthetic c:Z

.field public final synthetic d:Lstudio/scillarium/ottnavigator/PlayerActivity;

.field public final synthetic e:Lng/h;


# direct methods
.method public synthetic constructor <init>(Lsh/q1;Lng/e;ZLstudio/scillarium/ottnavigator/PlayerActivity;Lng/h;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/b1;->a:Lsh/q1;

    iput-object p2, p0, Lsh/b1;->b:Lng/e;

    iput-boolean p3, p0, Lsh/b1;->c:Z

    iput-object p4, p0, Lsh/b1;->d:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iput-object p5, p0, Lsh/b1;->e:Lng/h;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 12

    iget-object v0, p0, Lsh/b1;->a:Lsh/q1;

    iget-object v4, p0, Lsh/b1;->b:Lng/e;

    iget-boolean v1, p0, Lsh/b1;->c:Z

    move v2, v1

    iget-object v1, p0, Lsh/b1;->d:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v3, p0, Lsh/b1;->e:Lng/h;

    sget-object v5, Lah/e2;->a:Lah/e2;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, Lah/e2;->e:Lah/i0;

    iget-object v6, v0, Lsh/q1;->e:Lnh/u;

    iget-object v6, v6, Lnh/u;->b:Lng/e;

    invoke-virtual {v5, v6}, Lah/i0;->s(Lng/e;)V

    const/4 v5, 0x2

    invoke-static {v5, v4}, Lah/r0;->e(ILng/e;)V

    iget-object v5, v0, Lsh/q1;->e:Lnh/u;

    iget-object v5, v5, Lnh/u;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v5, :cond_29

    invoke-virtual {v5}, Lstudio/scillarium/ottnavigator/ui/Bread;->G()Lng/c;

    move-result-object v5

    if-nez v5, :cond_2b

    :cond_29
    iget-object v5, v4, Lng/e;->f:Lng/c;

    :cond_2b
    const/4 v6, 0x0

    if-eqz v2, :cond_4d

    move-object v2, v5

    new-instance v5, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v2, :cond_36

    iget-object v6, v2, Lng/c;->c:Ljava/lang/String;

    goto :goto_3c

    :cond_36
    iget-object v0, v4, Lng/e;->f:Lng/c;

    if-eqz v0, :cond_3c

    iget-object v6, v0, Lng/c;->c:Ljava/lang/String;

    :cond_3c
    :goto_3c
    iget-object v0, v4, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v5, v6, v0}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v9, 0x0

    const/16 v10, 0x60

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v6, 0x4

    const-wide/16 v7, 0x0

    invoke-static/range {v1 .. v10}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    goto :goto_9d

    :cond_4d
    move-object v2, v5

    iget-object v5, v0, Lsh/q1;->e:Lnh/u;

    invoke-virtual {v5}, Lnh/u;->g()Z

    move-result v5

    if-eqz v5, :cond_74

    new-instance v5, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v2, :cond_5d

    iget-object v6, v2, Lng/c;->c:Ljava/lang/String;

    goto :goto_63

    :cond_5d
    iget-object v0, v4, Lng/e;->f:Lng/c;

    if-eqz v0, :cond_63

    iget-object v6, v0, Lng/c;->c:Ljava/lang/String;

    :cond_63
    :goto_63
    iget-object v0, v4, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v5, v6, v0}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v9, 0x0

    const/16 v10, 0x60

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v6, 0x4

    const-wide/16 v7, 0x0

    invoke-static/range {v1 .. v10}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    goto :goto_9d

    :cond_74
    new-instance v5, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v2, :cond_7b

    iget-object v2, v2, Lng/c;->c:Ljava/lang/String;

    goto :goto_83

    :cond_7b
    iget-object v2, v4, Lng/e;->f:Lng/c;

    if-eqz v2, :cond_82

    iget-object v2, v2, Lng/c;->c:Ljava/lang/String;

    goto :goto_83

    :cond_82
    move-object v2, v6

    :goto_83
    iget-object v7, v4, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v5, v2, v7}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v0, Lsh/q1;->e:Lnh/u;

    iget-wide v7, v0, Lnh/u;->f:J

    iget-object v0, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v0, :cond_91

    move-object v6, v0

    :cond_91
    invoke-virtual {v6}, Log/i0;->f()J

    move-result-wide v9

    add-long/2addr v9, v7

    const/4 v7, 0x1

    move-object v2, v4

    move-object v4, v5

    move-wide v5, v9

    invoke-virtual/range {v1 .. v7}, Lstudio/scillarium/ottnavigator/PlayerActivity;->C(Lng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JZ)V

    :goto_9d
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class sh.d1 (sh.d1)
.class public final synthetic Lsh/d1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lsh/q1;

.field public final synthetic b:D


# direct methods
.method public synthetic constructor <init>(Lsh/q1;D)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/d1;->a:Lsh/q1;

    iput-wide p2, p0, Lsh/d1;->b:D

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lsh/d1;->a:Lsh/q1;

    iget-wide v1, p0, Lsh/d1;->b:D

    iget-object v0, v0, Lsh/q1;->e:Lnh/u;

    iput-wide v1, v0, Lnh/u;->n:D

    iget-object v0, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v0, :cond_f

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    invoke-virtual {v0, v1, v2}, Log/i0;->G(D)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class sh.e1 (sh.e1)
.class public final synthetic Lsh/e1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Lsh/q1;

.field public final synthetic b:I

.field public final synthetic c:Z


# direct methods
.method public synthetic constructor <init>(ILsh/q1;Z)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lsh/e1;->a:Lsh/q1;

    iput p1, p0, Lsh/e1;->b:I

    iput-boolean p3, p0, Lsh/e1;->c:Z

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    check-cast p1, Lqg/d;

    iget-object v0, p0, Lsh/e1;->a:Lsh/q1;

    iget-object v1, v0, Lsh/q1;->e:Lnh/u;

    iget-object v1, v1, Lnh/u;->b:Lng/e;

    invoke-virtual {v1}, Lng/e;->q()Lah/m1;

    move-result-object v1

    const/4 v2, 0x1

    iget v3, p0, Lsh/e1;->b:I

    const/4 v4, 0x0

    if-eq v3, v2, :cond_5c

    const/4 v2, 0x2

    if-eq v3, v2, :cond_3a

    const/4 v2, 0x3

    if-eq v3, v2, :cond_19

    goto :goto_7c

    :cond_19
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz p1, :cond_24

    iget p1, p1, Lqg/d;->a:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    :cond_24
    iput-object v4, v1, Lah/m1;->f:Ljava/lang/Integer;

    sget-object p1, Lcc/r;->a:Lcc/r;

    sget-object p1, Lah/e2;->a:Lah/e2;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lah/e2;->i:Lah/v1;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lag/g0;->c:Lcc/n;

    iget-object p1, p1, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {p1}, Lah/v1$a;->a()V

    goto :goto_7c

    :cond_3a
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz p1, :cond_45

    iget p1, p1, Lqg/d;->a:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    :cond_45
    invoke-virtual {v1, v4}, Lah/m1;->f(Ljava/lang/Integer;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    sget-object p1, Lah/e2;->a:Lah/e2;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lah/e2;->i:Lah/v1;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lag/g0;->c:Lcc/n;

    iget-object p1, p1, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {p1}, Lah/v1$a;->a()V

    goto :goto_7c

    :cond_5c
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz p1, :cond_67

    iget p1, p1, Lqg/d;->a:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    :cond_67
    iput-object v4, v1, Lah/m1;->d:Ljava/lang/Integer;

    sget-object p1, Lcc/r;->a:Lcc/r;

    sget-object p1, Lah/e2;->a:Lah/e2;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lah/e2;->i:Lah/v1;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lag/g0;->c:Lcc/n;

    iget-object p1, p1, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {p1}, Lah/v1$a;->a()V

    :goto_7c
    iget-boolean p1, p0, Lsh/e1;->c:Z

    if-eqz p1, :cond_83

    invoke-virtual {v0}, Lsh/q1;->y()V

    :cond_83
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

###### Class sh.j1 (sh.j1)
.class public final synthetic Lsh/j1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lsh/q1;

.field public final synthetic b:I


# direct methods
.method public synthetic constructor <init>(Lsh/q1;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/j1;->a:Lsh/q1;

    iput p2, p0, Lsh/j1;->b:I

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 6

    iget-object v0, p0, Lsh/j1;->a:Lsh/q1;

    iget v1, p0, Lsh/j1;->b:I

    iget-object v2, v0, Lsh/q1;->e:Lnh/u;

    iget-object v2, v2, Lnh/u;->b:Lng/e;

    invoke-virtual {v2}, Lng/e;->q()Lah/m1;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 v3, 0x64

    const/4 v4, 0x0

    if-ne v1, v3, :cond_16

    move-object v1, v4

    goto :goto_1a

    :cond_16
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :goto_1a
    iput-object v1, v2, Lah/m1;->o:Ljava/lang/Integer;

    sget-object v1, Lcc/r;->a:Lcc/r;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->i:Lah/v1;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lag/g0;->c:Lcc/n;

    iget-object v1, v1, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v1}, Lah/v1$a;->a()V

    iget-object v1, v0, Lsh/q1;->e:Lnh/u;

    iget-object v1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v1, :cond_38

    move-object v4, v1

    :cond_38
    invoke-virtual {v4}, Log/i0;->a()V

    invoke-virtual {v0}, Lsh/q1;->A()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class sh.k1 (sh.k1)
.class public final synthetic Lsh/k1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lsh/q1;

.field public final synthetic b:I

.field public final synthetic c:Lqg/d;

.field public final synthetic d:Z


# direct methods
.method public synthetic constructor <init>(Lsh/q1;ILqg/d;Z)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/k1;->a:Lsh/q1;

    iput p2, p0, Lsh/k1;->b:I

    iput-object p3, p0, Lsh/k1;->c:Lqg/d;

    iput-boolean p4, p0, Lsh/k1;->d:Z

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 7

    iget-object v0, p0, Lsh/k1;->a:Lsh/q1;

    iget v1, p0, Lsh/k1;->b:I

    iget-object v2, p0, Lsh/k1;->c:Lqg/d;

    iget-boolean v3, p0, Lsh/k1;->d:Z

    iget-object v4, v0, Lsh/q1;->e:Lnh/u;

    iget-object v4, v4, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v4, v4, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v4, :cond_11

    goto :goto_12

    :cond_11
    const/4 v4, 0x0

    :goto_12
    iget v5, v2, Lqg/d;->a:I

    invoke-virtual {v4, v1, v5}, Log/i0;->E(II)V

    iget-object v4, v0, Lsh/q1;->e:Lnh/u;

    iget-object v4, v4, Lnh/u;->b:Lng/e;

    invoke-virtual {v4}, Lng/e;->q()Lah/m1;

    move-result-object v4

    const/4 v5, 0x1

    if-eq v1, v5, :cond_68

    const/4 v5, 0x2

    if-eq v1, v5, :cond_48

    const/4 v5, 0x3

    if-eq v1, v5, :cond_29

    goto :goto_86

    :cond_29
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v1, v2, Lqg/d;->a:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iput-object v1, v4, Lah/m1;->f:Ljava/lang/Integer;

    sget-object v1, Lcc/r;->a:Lcc/r;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->i:Lah/v1;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lag/g0;->c:Lcc/n;

    iget-object v1, v1, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v1}, Lah/v1$a;->a()V

    goto :goto_86

    :cond_48
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v1, v2, Lqg/d;->a:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v4, v1}, Lah/m1;->f(Ljava/lang/Integer;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->i:Lah/v1;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lag/g0;->c:Lcc/n;

    iget-object v1, v1, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v1}, Lah/v1$a;->a()V

    goto :goto_86

    :cond_68
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v1, v2, Lqg/d;->a:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iput-object v1, v4, Lah/m1;->d:Ljava/lang/Integer;

    sget-object v1, Lcc/r;->a:Lcc/r;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->i:Lah/v1;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lag/g0;->c:Lcc/n;

    iget-object v1, v1, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v1}, Lah/v1$a;->a()V

    :goto_86
    if-eqz v3, :cond_8b

    invoke-virtual {v0}, Lsh/q1;->y()V

    :cond_8b
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class sh.l1 (sh.l1)
.class public final synthetic Lsh/l1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lsh/q1;

.field public final synthetic b:J


# direct methods
.method public synthetic constructor <init>(Lsh/q1;J)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/l1;->a:Lsh/q1;

    iput-wide p2, p0, Lsh/l1;->b:J

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 9

    iget-object v0, p0, Lsh/l1;->a:Lsh/q1;

    iget-wide v1, p0, Lsh/l1;->b:J

    iget-object v3, v0, Lsh/q1;->e:Lnh/u;

    iget-object v3, v3, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v3, v3, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    const/4 v4, 0x0

    if-eqz v3, :cond_e

    goto :goto_f

    :cond_e
    move-object v3, v4

    :goto_f
    invoke-virtual {v3}, Log/i0;->n()Z

    move-result v5

    const-wide/16 v6, 0x0

    if-nez v5, :cond_50

    cmp-long v5, v1, v6

    if-eqz v5, :cond_50

    iget-object v3, v0, Lsh/q1;->e:Lnh/u;

    iget-object v3, v3, Lnh/u;->b:Lng/e;

    invoke-virtual {v3}, Lng/e;->q()Lah/m1;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    long-to-int v2, v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iput-object v1, v3, Lah/m1;->c:Ljava/lang/Integer;

    sget-object v1, Lcc/r;->a:Lcc/r;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->i:Lah/v1;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lag/g0;->c:Lcc/n;

    iget-object v1, v1, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v1}, Lah/v1$a;->a()V

    iget-object v1, v0, Lsh/q1;->e:Lnh/u;

    new-instance v2, Lgh/h;

    const/16 v3, 0x9

    invoke-direct {v2, v0, v3}, Lgh/h;-><init>(Ljava/lang/Object;I)V

    const/4 v0, 0x1

    invoke-static {v0, v1, v2}, Log/i0$a;->c(ILnh/u;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :cond_50
    invoke-virtual {v3, v1, v2}, Log/i0;->F(J)V

    iget-object v3, v0, Lsh/q1;->e:Lnh/u;

    iget-object v3, v3, Lnh/u;->b:Lng/e;

    invoke-virtual {v3}, Lng/e;->q()Lah/m1;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    cmp-long v5, v1, v6

    if-nez v5, :cond_63

    goto :goto_68

    :cond_63
    long-to-int v2, v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    :goto_68
    iput-object v4, v3, Lah/m1;->c:Ljava/lang/Integer;

    sget-object v1, Lcc/r;->a:Lcc/r;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->i:Lah/v1;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lag/g0;->c:Lcc/n;

    iget-object v1, v1, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v1}, Lah/v1$a;->a()V

    invoke-virtual {v0}, Lsh/q1;->t()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class sh.m1 (sh.m1)
.class public final synthetic Lsh/m1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic a:Lfh/e0;


# direct methods
.method public synthetic constructor <init>(Lfh/e0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/m1;->a:Lfh/e0;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 4

    iget-object v0, p0, Lsh/m1;->a:Lfh/e0;

    invoke-virtual {v0, p1, p2}, Lfh/e0;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    return p1
.end method
