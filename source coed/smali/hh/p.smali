###### Class hh.p (hh.p)
.class public final synthetic Lhh/p;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Lhh/p;->a:I

    iput-object p2, p0, Lhh/p;->b:Ljava/lang/Object;

    iput-object p3, p0, Lhh/p;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/ArrayList;)V
    .registers 4

    const/4 p2, 0x3

    iput p2, p0, Lhh/p;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lhh/p;->c:Ljava/lang/Object;

    iput-object p3, p0, Lhh/p;->b:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lfg/c;Landroid/util/JsonReader;Ljava/lang/String;)V
    .registers 4

    const/4 p3, 0x7

    iput p3, p0, Lhh/p;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lhh/p;->b:Ljava/lang/Object;

    iput-object p2, p0, Lhh/p;->c:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 14

    iget v0, p0, Lhh/p;->a:I

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    const-wide/16 v2, 0x3e8

    const/4 v4, 0x0

    const/4 v5, 0x0

    iget-object v6, p0, Lhh/p;->c:Ljava/lang/Object;

    iget-object v7, p0, Lhh/p;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_244

    check-cast v7, Lzg/c;

    check-cast v6, Lpc/a;

    check-cast p1, Lorg/videolan/libvlc/LibVLC;

    iput-object p1, v7, Lzg/c;->s:Lorg/videolan/libvlc/LibVLC;

    invoke-virtual {v7}, Lzg/c;->b()V

    if-eqz v6, :cond_1f

    invoke-interface {v6}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_1f
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_22
    check-cast v7, Lfg/c;

    check-cast v6, Landroid/util/JsonReader;

    check-cast p1, Ljava/lang/String;

    const-wide v4, 0x2a7000000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v0, Lwg/a;->d:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_46

    invoke-virtual {v6}, Landroid/util/JsonReader;->nextInt()I

    move-result p1

    int-to-long v0, p1

    mul-long v0, v0, v2

    iput-wide v0, v7, Lfg/c;->g:J

    goto :goto_84

    :cond_46
    sget-object v0, Lwg/a;->e:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5c

    invoke-virtual {v6}, Landroid/util/JsonReader;->nextInt()I

    move-result p1

    int-to-long v0, p1

    mul-long v0, v0, v2

    iput-wide v0, v7, Lfg/c;->h:J

    goto :goto_84

    :cond_5c
    sget-object v0, Lwg/a;->f:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_77

    invoke-virtual {v6}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    const-wide v2, 0x2a7400000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iput-object p1, v7, Lfg/c;->a:Ljava/lang/String;

    goto :goto_84

    :cond_77
    sget-object p1, Lag/g0;->c:Lcc/n;

    const-wide v0, 0x2a8400000000L

    invoke-static {v0, v1}, Lxa/k;->a(J)Ljava/lang/String;

    invoke-virtual {v6}, Landroid/util/JsonReader;->skipValue()V

    :goto_84
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_87
    check-cast v7, Lsh/r2$c;

    check-cast v6, Lsh/r2;

    check-cast p1, Ljava/lang/String;

    iget-object v0, v7, Lsh/r2$c;->x:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    sget-object v1, Lag/g0;->c:Lcc/n;

    const/16 v1, 0x1f4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v3, Lsh/r2$c$b;

    invoke-direct {v3, v0, v7, p1, v6}, Lsh/r2$c$b;-><init>(ILsh/r2$c;Ljava/lang/String;Lsh/r2;)V

    const-wide/16 v4, 0x0

    cmp-long p1, v1, v4

    if-gtz p1, :cond_b6

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_c1

    :cond_b6
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_c1
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_c4
    check-cast v7, Lng/c;

    check-cast v6, Lpc/a;

    check-cast p1, Ljava/lang/String;

    const-wide v2, 0x723500000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v7}, Lng/c;->p()Lah/r;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v2, 0x723200000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lah/r;->g:Ljava/lang/String;

    sget-object p1, Lcc/r;->a:Lcc/r;

    sget-object p1, Lah/e2;->a:Lah/e2;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lah/e2;->i:Lah/v1;

    invoke-virtual {p1}, Lah/v1;->m()V

    if-eqz v6, :cond_f8

    invoke-interface {v6}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_f8
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_fb
    check-cast v7, Lkg/z0;

    check-cast v6, Lkg/k;

    check-cast p1, Lsh/h$c;

    iget-object v0, v7, Lkg/z0;->b:Lpc/l;

    iget-object v1, v7, Lkg/z0;->i:Lcg/z;

    const/4 v2, 0x1

    if-eqz v0, :cond_139

    invoke-interface {v0, v6}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_139

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_136

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v8}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v9

    if-eqz v9, :cond_12e

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v9

    invoke-static {v8, v9}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    goto :goto_132

    :cond_12e
    invoke-static {v8}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v8

    :goto_132
    invoke-static {v3, v8, v0, v2}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    :cond_136
    if-eqz v0, :cond_139

    goto :goto_16d

    :cond_139
    iget-object v0, v1, Lcg/z;->k:Lpc/a;

    if-eqz v0, :cond_16c

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_16c

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_16d

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v8

    if-eqz v8, :cond_163

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v8

    invoke-static {v4, v8}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    goto :goto_167

    :cond_163
    invoke-static {v4}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v4

    :goto_167
    invoke-static {v3, v4, v0, v2}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    goto :goto_16d

    :cond_16c
    move-object v0, v5

    :cond_16d
    :goto_16d
    iput-object v0, p1, Lsh/h$c;->b:Ljava/lang/CharSequence;

    invoke-virtual {v1}, Lcg/z;->a()Z

    move-result v0

    invoke-virtual {p1, v0}, Lsh/h$c;->a(Z)V

    iget-object v0, v7, Lkg/z0;->d:Lpc/l;

    if-eqz v0, :cond_181

    invoke-interface {v0, v6}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Ljava/lang/CharSequence;

    :cond_181
    iput-object v5, p1, Lsh/h$c;->d:Ljava/lang/CharSequence;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_186
    check-cast v6, Landroid/util/JsonReader;

    check-cast v7, Ljava/util/ArrayList;

    check-cast p1, Ljava/lang/String;

    const-string v0, "title"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a2

    invoke-virtual {v6}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1b3

    invoke-virtual {v7, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1b3

    :cond_1a2
    const-string v0, "id"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1ae

    invoke-virtual {v6}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_1b3

    :cond_1ae
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v6}, Landroid/util/JsonReader;->skipValue()V

    :cond_1b3
    :goto_1b3
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_1b6
    check-cast v7, Lstudio/scillarium/ottnavigator/f;

    check-cast v6, Lstudio/scillarium/ottnavigator/f$d;

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iget-object v0, v7, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    if-eqz v0, :cond_1c5

    move-object v5, v0

    :cond_1c5
    iget-wide v0, v5, Lstudio/scillarium/ottnavigator/f$a;->e:J

    long-to-float v0, v0

    mul-float p1, p1, v0

    float-to-long v0, p1

    invoke-static {v0, v1}, Lvh/j1;->h(J)Ljava/lang/String;

    move-result-object p1

    iget-object v0, v6, Lstudio/scillarium/ottnavigator/f$d;->f:Lcom/ramotion/fluidslider/FluidSlider;

    const-string v1, "0:"

    invoke-static {p1, v1, v4}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_1df

    const/16 v1, 0x3a

    invoke-static {v1, p1, p1}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_1df
    invoke-virtual {v0, p1}, Lcom/ramotion/fluidslider/FluidSlider;->setBubbleText(Ljava/lang/String;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_1e5
    move-object v0, v7

    check-cast v0, Landroidx/fragment/app/FragmentActivity;

    check-cast v6, Lng/c;

    move-object v2, p1

    check-cast v2, Lng/e;

    new-instance v4, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v6, :cond_1f4

    iget-object v5, v6, Lng/c;->c:Ljava/lang/String;

    goto :goto_1fa

    :cond_1f4
    iget-object p1, v2, Lng/e;->f:Lng/c;

    if-eqz p1, :cond_1fa

    iget-object v5, p1, Lng/c;->c:Ljava/lang/String;

    :cond_1fa
    :goto_1fa
    iget-object p1, v2, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v4, v5, p1}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v10, 0x0

    const/16 v11, 0x3e0

    const/4 v1, 0x0

    const/4 v3, 0x0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v0 .. v11}, Lnh/u$a;->a(Landroid/app/Activity;ILng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JLjava/util/Map;ZZII)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_20f
    check-cast v7, Ljava/util/ArrayList;

    check-cast v6, Lhh/v;

    check-cast p1, Lag/m;

    iget-object v0, p1, Lag/m;->a:Loe/m;

    invoke-virtual {v0}, Loe/m;->x()I

    move-result v0

    sget-object v1, Lag/g0;->c:Lcc/n;

    int-to-long v0, v0

    mul-long v0, v0, v2

    const/16 v2, 0x14

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v2

    add-long/2addr v2, v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v8, Lag/g0;->a:J

    add-long/2addr v0, v8

    cmp-long v5, v2, v0

    if-gez v5, :cond_239

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_243

    :cond_239
    new-instance v0, Lhh/t;

    invoke-direct {v0, p1, v7, v6, v4}, Lhh/t;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {p1, v0}, Lag/m;->a(Lpc/a;)Ljava/util/ArrayList;

    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_243
    return-object p1

    :pswitch_data_244
    .packed-switch 0x0
        :pswitch_20f
        :pswitch_1e5
        :pswitch_1b6
        :pswitch_186
        :pswitch_fb
        :pswitch_c4
        :pswitch_87
        :pswitch_22
    .end packed-switch
.end method
