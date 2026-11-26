###### Class wg.c (wg.c)
.class public final synthetic Lwg/c;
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
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 6

    iput p5, p0, Lwg/c;->a:I

    iput-object p1, p0, Lwg/c;->b:Ljava/lang/Object;

    iput-object p2, p0, Lwg/c;->c:Ljava/lang/Object;

    iput-object p3, p0, Lwg/c;->d:Ljava/lang/Object;

    iput-object p4, p0, Lwg/c;->e:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 8

    iget v0, p0, Lwg/c;->a:I

    iget-object v1, p0, Lwg/c;->e:Ljava/lang/Object;

    iget-object v2, p0, Lwg/c;->d:Ljava/lang/Object;

    iget-object v3, p0, Lwg/c;->c:Ljava/lang/Object;

    iget-object v4, p0, Lwg/c;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_56

    check-cast v4, Lzf/h$a;

    check-cast v3, Lzf/a;

    check-cast v2, Lpc/p;

    check-cast v1, Lpc/l;

    invoke-virtual {v4, v3, v2, v1}, Lzf/h$a;->d(Lzf/a;Lpc/p;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1b
    check-cast v4, Landroid/util/JsonReader;

    check-cast v3, Lng/e;

    check-cast v2, Ljava/lang/String;

    check-cast v1, Ljava/util/ArrayList;

    new-instance v0, Lfg/c;

    invoke-direct {v0}, Lfg/c;-><init>()V

    iget-object v3, v3, Lng/e;->a:Ljava/lang/String;

    iput-object v3, v0, Lfg/c;->i:Ljava/lang/String;

    sget-object v3, Lag/k;->a:Lcc/n;

    new-instance v3, Lhh/p;

    invoke-direct {v3, v0, v4, v2}, Lhh/p;-><init>(Lfg/c;Landroid/util/JsonReader;Ljava/lang/String;)V

    invoke-static {v4, v3}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    iget-wide v2, v0, Lfg/c;->g:J

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-lez v6, :cond_4d

    iget-wide v4, v0, Lfg/c;->h:J

    cmp-long v6, v4, v2

    if-lez v6, :cond_4d

    iget-object v2, v0, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v2}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4d

    goto :goto_4e

    :cond_4d
    const/4 v0, 0x0

    :goto_4e
    if-eqz v0, :cond_53

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_53
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_56
    .packed-switch 0x0
        :pswitch_1b
    .end packed-switch
.end method
