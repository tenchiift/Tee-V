###### Class c5.o0 (c5.o0)
.class public final Lc5/o0;
.super Ljava/lang/RuntimeException;


# instance fields
.field public final a:I


# direct methods
.method public constructor <init>(I)V
    .registers 3

    const/4 v0, 0x1

    if-eq p1, v0, :cond_12

    const/4 v0, 0x2

    if-eq p1, v0, :cond_f

    const/4 v0, 0x3

    if-eq p1, v0, :cond_c

    const-string v0, "Undefined timeout."

    goto :goto_14

    :cond_c
    const-string v0, "Detaching surface timed out."

    goto :goto_14

    :cond_f
    const-string v0, "Setting foreground mode timed out."

    goto :goto_14

    :cond_12
    const-string v0, "Player release timed out."

    :goto_14
    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    iput p1, p0, Lc5/o0;->a:I

    return-void
.end method
