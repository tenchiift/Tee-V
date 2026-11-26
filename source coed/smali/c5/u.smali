###### Class c5.u (c5.u)
.class public final synthetic Lc5/u;
.super Ljava/lang/Object;

# interfaces
.implements Ld7/o$b;
.implements Lq/a;
.implements Lcom/applovin/shadow/okhttp3/EventListener$Factory;
.implements Lj5/a$e;


# instance fields
.field public final synthetic a:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .registers 2

    iput-object p1, p0, Lc5/u;->a:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;Ld7/i;)V
    .registers 5

    iget-object v0, p0, Lc5/u;->a:Ljava/lang/Object;

    check-cast v0, Lc5/e;

    check-cast p1, Lc5/g1$b;

    new-instance v1, Lc5/g1$c;

    invoke-direct {v1, p2}, Lc5/g1$c;-><init>(Ld7/i;)V

    invoke-interface {p1, v0, v1}, Lc5/g1$b;->i(Lc5/g1;Lc5/g1$c;)V

    return-void
.end method

.method public apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lc5/u;->a:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/ad/b;

    check-cast p1, Lcom/applovin/impl/j5;

    invoke-static {v0, p1}, Lcom/applovin/impl/sdk/ad/b;->q(Lcom/applovin/impl/sdk/ad/b;Lcom/applovin/impl/j5;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public b(Lc5/g1;)Landroid/support/v4/media/MediaMetadataCompat;
    .registers 7

    iget-object p1, p0, Lc5/u;->a:Ljava/lang/Object;

    check-cast p1, Lpg/m;

    new-instance v0, Landroid/support/v4/media/MediaMetadataCompat$b;

    invoke-direct {v0}, Landroid/support/v4/media/MediaMetadataCompat$b;-><init>()V

    iget-object p1, p1, Log/i0;->a:Lnh/u;

    iget-object v1, p1, Lnh/u;->b:Lng/e;

    const/4 v2, 0x6

    invoke-static {v2, v1}, Lah/u;->c(ILng/e;)Lah/u$a;

    move-result-object v1

    iget-object v1, v1, Lah/u$a;->a:Landroid/net/Uri;

    const/4 v2, 0x0

    if-eqz v1, :cond_1c

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1d

    :cond_1c
    move-object v1, v2

    :goto_1d
    const-string v3, "android.media.metadata.DISPLAY_ICON_URI"

    invoke-virtual {v0, v3, v1}, Landroid/support/v4/media/MediaMetadataCompat$b;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lnh/u;->m(Z)Lfg/c;

    move-result-object v3

    if-eqz v3, :cond_2f

    invoke-virtual {v3}, Lfg/c;->e()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_35

    :cond_2f
    iget-object v3, p1, Lnh/u;->b:Lng/e;

    invoke-virtual {v3}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v3

    :cond_35
    const-string v4, "android.media.metadata.DISPLAY_TITLE"

    invoke-virtual {v0, v4, v3}, Landroid/support/v4/media/MediaMetadataCompat$b;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v3, p1, Lnh/u;->b:Lng/e;

    invoke-virtual {v3}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "android.media.metadata.DISPLAY_SUBTITLE"

    invoke-virtual {v0, v4, v3}, Landroid/support/v4/media/MediaMetadataCompat$b;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Lnh/u;->m(Z)Lfg/c;

    move-result-object p1

    if-eqz p1, :cond_4f

    invoke-virtual {p1}, Lfg/c;->i()Ljava/lang/String;

    move-result-object v2

    :cond_4f
    const-string p1, "android.media.metadata.DISPLAY_DESCRIPTION"

    invoke-virtual {v0, p1, v2}, Landroid/support/v4/media/MediaMetadataCompat$b;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/support/v4/media/MediaMetadataCompat$b;->a()Landroid/support/v4/media/MediaMetadataCompat;

    move-result-object p1

    return-object p1
.end method

.method public create(Lcom/applovin/shadow/okhttp3/Call;)Lcom/applovin/shadow/okhttp3/EventListener;
    .registers 3

    iget-object v0, p0, Lc5/u;->a:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/shadow/okhttp3/EventListener;

    invoke-static {v0, p1}, Lcom/applovin/shadow/okhttp3/internal/Util;->a(Lcom/applovin/shadow/okhttp3/EventListener;Lcom/applovin/shadow/okhttp3/Call;)Lcom/applovin/shadow/okhttp3/EventListener;

    move-result-object p1

    return-object p1
.end method
