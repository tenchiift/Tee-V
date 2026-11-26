###### Class kg.k0 (kg.k0)
.class public final synthetic Lkg/k0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroid/util/JsonReader;Ljava/lang/String;Ljava/lang/String;Lvg/u0$a;)V
    .registers 6

    const/4 v0, 0x1

    iput v0, p0, Lkg/k0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkg/k0;->b:Ljava/lang/Object;

    iput-object p4, p0, Lkg/k0;->c:Ljava/lang/Object;

    iput-object p2, p0, Lkg/k0;->d:Ljava/lang/Object;

    iput-object p3, p0, Lkg/k0;->e:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lkg/k;Lkg/z0;Lkg/z0;Lkg/z0;)V
    .registers 6

    const/4 v0, 0x0

    iput v0, p0, Lkg/k0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lkg/k0;->b:Ljava/lang/Object;

    iput-object p1, p0, Lkg/k0;->e:Ljava/lang/Object;

    iput-object p3, p0, Lkg/k0;->c:Ljava/lang/Object;

    iput-object p4, p0, Lkg/k0;->d:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 11

    iget v0, p0, Lkg/k0;->a:I

    iget-object v1, p0, Lkg/k0;->e:Ljava/lang/Object;

    iget-object v2, p0, Lkg/k0;->d:Ljava/lang/Object;

    iget-object v3, p0, Lkg/k0;->c:Ljava/lang/Object;

    iget-object v4, p0, Lkg/k0;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_9c

    check-cast v4, Landroid/util/JsonReader;

    check-cast v3, Lvg/u0$a;

    check-cast v2, Ljava/lang/String;

    check-cast v1, Ljava/lang/String;

    new-instance v0, Lvg/u0$c;

    invoke-direct {v0}, Lvg/u0$c;-><init>()V

    iget-object v3, v3, Lvg/u0$a;->b:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object v3, Lag/k;->a:Lcc/n;

    new-instance v3, Ljh/r;

    invoke-direct {v3, v0, v4, v2, v1}, Ljh/r;-><init>(Lvg/u0$c;Landroid/util/JsonReader;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v4, v3}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_2c
    check-cast v4, Lkg/z0;

    check-cast v1, Lkg/k;

    check-cast v3, Lkg/z0;

    check-cast v2, Lkg/z0;

    iget-object v0, v4, Lkg/z0;->p:Lpc/l;

    const/4 v5, 0x1

    if-eqz v0, :cond_44

    new-instance v4, Lkg/l0;

    invoke-direct {v4, v1, v3, v2, v5}, Lkg/l0;-><init>(Lkg/k;Lkg/z0;Lkg/z0;I)V

    iput-object v4, v1, Lkg/k;->j:Lpc/a;

    invoke-interface {v0, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_99

    :cond_44
    new-instance v0, Lsh/a3;

    iget-object v2, v4, Lkg/z0;->b:Lpc/l;

    const/4 v6, 0x0

    if-eqz v2, :cond_7b

    invoke-interface {v2, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_7b

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_79

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v6}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v8}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v9

    if-eqz v9, :cond_71

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v9

    invoke-static {v8, v9}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    goto :goto_75

    :cond_71
    invoke-static {v8}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v8

    :goto_75
    invoke-static {v7, v8, v2, v5}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    :cond_79
    if-nez v2, :cond_7d

    :cond_7b
    const-string v2, ""

    :cond_7d
    const/16 v7, 0xe

    const/4 v8, 0x0

    invoke-direct {v0, v2, v6, v8, v7}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    iget-object v2, v4, Lkg/z0;->h:Lkg/g3;

    sget-object v6, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v2, v5}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x2

    invoke-static {v0, v2, v6}, Lsh/a3;->p(Lsh/a3;Ljava/lang/CharSequence;I)V

    iget-object v2, v1, Lkg/k;->a:Landroid/app/Activity;

    new-instance v6, Lcg/b;

    invoke-direct {v6, v4, v1, v3, v5}, Lcg/b;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v0, v2, v8, v6}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    :goto_99
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_9c
    .packed-switch 0x0
        :pswitch_2c
    .end packed-switch
.end method
