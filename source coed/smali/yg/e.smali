###### Class yg.e (yg.e)
.class public final Lyg/e;
.super Lyg/b;


# instance fields
.field public final c:Lstudio/scillarium/ottnavigator/c;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/c;)V
    .registers 5

    const-string v0, "android.intent.action.TIME_SET"

    const-string v1, "android.intent.action.TIMEZONE_CHANGED"

    const-string v2, "android.intent.action.TIME_TICK"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lyg/b;-><init>([Ljava/lang/String;)V

    iput-object p1, p0, Lyg/e;->c:Lstudio/scillarium/ottnavigator/c;

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3a

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p2

    const v0, -0x5a2f0b56

    if-eq p2, v0, :cond_2c

    const v0, 0x1df32313

    if-eq p2, v0, :cond_23

    const v0, 0x1e1f7f95

    if-eq p2, v0, :cond_1a

    goto :goto_3a

    :cond_1a
    const-string p2, "android.intent.action.TIME_SET"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3a

    goto :goto_35

    :cond_23
    const-string p2, "android.intent.action.TIMEZONE_CHANGED"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_35

    goto :goto_3a

    :cond_2c
    const-string p2, "android.intent.action.TIME_TICK"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_35

    goto :goto_3a

    :cond_35
    :goto_35
    iget-object p1, p0, Lyg/e;->c:Lstudio/scillarium/ottnavigator/c;

    invoke-virtual {p1}, Lstudio/scillarium/ottnavigator/c;->o0()V

    :cond_3a
    :goto_3a
    return-void
.end method
