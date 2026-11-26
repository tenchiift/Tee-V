###### Class t2.b (t2.b)
.class public final Lt2/b;
.super Lv1/b;


# instance fields
.field public final synthetic d:I


# direct methods
.method public synthetic constructor <init>(Lv1/g;I)V
    .registers 3

    iput p2, p0, Lt2/b;->d:I

    invoke-direct {p0, p1}, Lv1/k;-><init>(Lv1/g;)V

    return-void
.end method


# virtual methods
.method public final b()Ljava/lang/String;
    .registers 2

    iget v0, p0, Lt2/b;->d:I

    packed-switch v0, :pswitch_data_c

    const-string v0, "INSERT OR IGNORE INTO `WorkTag` (`tag`,`work_spec_id`) VALUES (?,?)"

    return-object v0

    :pswitch_8
    const-string v0, "INSERT OR IGNORE INTO `Dependency` (`work_spec_id`,`prerequisite_id`) VALUES (?,?)"

    return-object v0

    nop

    :pswitch_data_c
    .packed-switch 0x0
        :pswitch_8
    .end packed-switch
.end method

.method public final d(La2/e;Ljava/lang/Object;)V
    .registers 5

    iget v0, p0, Lt2/b;->d:I

    packed-switch v0, :pswitch_data_3c

    check-cast p2, Lt2/a0;

    iget-object v0, p2, Lt2/a0;->a:Ljava/lang/String;

    const/4 v1, 0x1

    if-nez v0, :cond_10

    invoke-virtual {p1, v1}, La2/d;->d(I)V

    goto :goto_13

    :cond_10
    invoke-virtual {p1, v1, v0}, La2/d;->h(ILjava/lang/String;)V

    :goto_13
    iget-object p2, p2, Lt2/a0;->b:Ljava/lang/String;

    const/4 v0, 0x2

    if-nez p2, :cond_1c

    invoke-virtual {p1, v0}, La2/d;->d(I)V

    goto :goto_1f

    :cond_1c
    invoke-virtual {p1, v0, p2}, La2/d;->h(ILjava/lang/String;)V

    :goto_1f
    return-void

    :pswitch_20
    check-cast p2, Lt2/a;

    iget-object v0, p2, Lt2/a;->a:Ljava/lang/String;

    const/4 v1, 0x1

    if-nez v0, :cond_2b

    invoke-virtual {p1, v1}, La2/d;->d(I)V

    goto :goto_2e

    :cond_2b
    invoke-virtual {p1, v1, v0}, La2/d;->h(ILjava/lang/String;)V

    :goto_2e
    iget-object p2, p2, Lt2/a;->b:Ljava/lang/String;

    const/4 v0, 0x2

    if-nez p2, :cond_37

    invoke-virtual {p1, v0}, La2/d;->d(I)V

    goto :goto_3a

    :cond_37
    invoke-virtual {p1, v0, p2}, La2/d;->h(ILjava/lang/String;)V

    :goto_3a
    return-void

    nop

    :pswitch_data_3c
    .packed-switch 0x0
        :pswitch_20
    .end packed-switch
.end method
