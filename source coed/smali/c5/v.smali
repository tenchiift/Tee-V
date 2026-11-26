###### Class c5.v (c5.v)
.class public final synthetic Lc5/v;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/applovin/impl/u4$b;
.implements Ld7/o$a;
.implements Lorg/videolan/libvlc/MediaPlayer$EventListener;


# instance fields
.field public final synthetic a:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .registers 2

    iput-object p1, p0, Lc5/v;->a:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(ZLjava/lang/Object;Ljava/lang/Object;)V
    .registers 5

    iget-object v0, p0, Lc5/v;->a:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/e6;

    check-cast p2, Lcom/applovin/impl/r2;

    check-cast p3, Ljava/lang/Exception;

    invoke-static {v0, p1, p2, p3}, Lcom/applovin/impl/e6;->e(Lcom/applovin/impl/e6;ZLcom/applovin/impl/r2;Ljava/lang/Exception;)V

    return-void
.end method

.method public invoke(Ljava/lang/Object;)V
    .registers 4

    iget-object v0, p0, Lc5/v;->a:Ljava/lang/Object;

    check-cast v0, Lc5/t0;

    check-cast p1, Lc5/g1$b;

    const/4 v1, 0x2

    invoke-interface {p1, v0, v1}, Lc5/g1$b;->R(Lc5/t0;I)V

    return-void
.end method

.method public onEvent(Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;)V
    .registers 4

    iget-object v0, p0, Lc5/v;->a:Ljava/lang/Object;

    check-cast v0, Ltg/f;

    check-cast p1, Lorg/videolan/libvlc/MediaPlayer$Event;

    iget p1, p1, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->type:I

    const/16 v1, 0x109

    if-eq p1, v1, :cond_1d

    const/16 v1, 0x10a

    if-eq p1, v1, :cond_1d

    const/16 v1, 0x112

    if-eq p1, v1, :cond_15

    goto :goto_1c

    :cond_15
    iget-object p1, v0, Ltg/h;->b:Lpc/a;

    if-eqz p1, :cond_1c

    invoke-interface {p1}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_1c
    :goto_1c
    return-void

    :cond_1d
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Ltg/h;->h(Z)V

    return-void
.end method
