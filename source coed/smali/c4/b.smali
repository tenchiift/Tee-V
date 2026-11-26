###### Class c4.b (c4.b)
.class public final Lc4/b;
.super Ljava/lang/Object;


# static fields
.field public static final a:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    sget v0, Lb5/r;->a:I

    const/16 v1, 0x17

    if-ge v0, v1, :cond_9

    const/16 v0, 0x3fc

    goto :goto_b

    :cond_9
    const/16 v0, 0x18fc

    :goto_b
    sput v0, Lc4/b;->a:I

    return-void
.end method
