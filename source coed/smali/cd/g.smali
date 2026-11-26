###### Class cd.g (cd.g)
.class public final Lcd/g;
.super Lic/c;


# annotations
.annotation runtime Lic/e;
    c = "kotlinx.coroutines.flow.FlowKt__ChannelsKt"
    f = "Channels.kt"
    l = {
        0x20,
        0x21
    }
    m = "emitAllImpl$FlowKt__ChannelsKt"
.end annotation


# instance fields
.field public a:Lcd/e;

.field public b:Lbd/w;

.field public c:Lbd/i;

.field public d:Z

.field public synthetic e:Ljava/lang/Object;

.field public f:I


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lcd/g;->e:Ljava/lang/Object;

    iget p1, p0, Lcd/g;->f:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcd/g;->f:I

    const/4 p1, 0x0

    const/4 v0, 0x0

    invoke-static {p1, p1, v0, p0}, Lag/h0;->n(Lcd/e;Lbd/t;ZLic/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
