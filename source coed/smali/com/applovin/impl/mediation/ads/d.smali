###### Class com.applovin.impl.mediation.ads.d (com.applovin.impl.mediation.ads.d)
.class public final synthetic Lcom/applovin/impl/mediation/ads/d;
.super Ljava/lang/Object;

# interfaces
.implements Ld7/o$a;
.implements Lx5/i$f;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>()V
    .registers 2

    const/16 v0, 0xa

    iput v0, p0, Lcom/applovin/impl/mediation/ads/d;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ld5/b$a;IJJ)V
    .registers 7

    const/4 p1, 0x5

    iput p1, p0, Lcom/applovin/impl/mediation/ads/d;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ld5/b$a;Lc5/t0;I)V
    .registers 4

    const/4 p1, 0x4

    iput p1, p0, Lcom/applovin/impl/mediation/ads/d;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ld5/b$a;Ljava/lang/String;JJ)V
    .registers 7

    const/4 p1, 0x3

    iput p1, p0, Lcom/applovin/impl/mediation/ads/d;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bridge synthetic b(Ljava/lang/Object;)Landroid/app/ApplicationExitInfo;
    .registers 1

    check-cast p0, Landroid/app/ApplicationExitInfo;

    return-object p0
.end method

.method public static c(ILjava/lang/String;)Ljava/lang/String;
    .registers 3

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static d(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/StringBuilder;
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-object v0
.end method

.method public static e(Ljava/lang/Exception;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static f(Ljava/lang/StringBuilder;Lcom/applovin/mediation/MaxAdListener;Lcom/applovin/impl/sdk/p;Ljava/lang/String;)V
    .registers 4

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p3, p0}, Lcom/applovin/impl/sdk/p;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;)I
    .registers 4

    check-cast p1, Lx5/e;

    iget-object p1, p1, Lx5/e;->a:Ljava/lang/String;

    const-string v0, "OMX.google"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_27

    const-string v0, "c2.android"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_27

    :cond_15
    sget v0, Ld7/j0;->a:I

    const/16 v1, 0x1a

    if-ge v0, v1, :cond_25

    const-string v0, "OMX.MTK.AUDIO.DECODER.RAW"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_25

    const/4 p1, -0x1

    return p1

    :cond_25
    const/4 p1, 0x0

    return p1

    :cond_27
    :goto_27
    const/4 p1, 0x1

    return p1
.end method

.method public invoke(Ljava/lang/Object;)V
    .registers 3

    iget v0, p0, Lcom/applovin/impl/mediation/ads/d;->a:I

    check-cast p1, Ld5/b;

    packed-switch v0, :pswitch_data_1a

    invoke-interface {p1}, Ld5/b;->r()V

    return-void

    :pswitch_b
    invoke-interface {p1}, Ld5/b;->X()V

    return-void

    :pswitch_f
    invoke-interface {p1}, Ld5/b;->M()V

    invoke-interface {p1}, Ld5/b;->A()V

    invoke-interface {p1}, Ld5/b;->m0()V

    return-void

    nop

    :pswitch_data_1a
    .packed-switch 0x3
        :pswitch_f
        :pswitch_b
    .end packed-switch
.end method
