###### Class zc.i0 (zc.i0)
.class public final Lzc/i0;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lzc/l0;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-string v0, "kotlinx.coroutines.main.delay"

    sget v1, Led/a0;->a:I

    :try_start_4
    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_8
    .catch Ljava/lang/SecurityException; {:try_start_4 .. :try_end_8} :catch_9

    goto :goto_a

    :catch_9
    const/4 v0, 0x0

    :goto_a
    if-eqz v0, :cond_11

    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    goto :goto_12

    :cond_11
    const/4 v0, 0x0

    :goto_12
    if-nez v0, :cond_17

    sget-object v0, Lzc/h0;->g:Lzc/h0;

    goto :goto_27

    :cond_17
    sget-object v0, Lzc/r0;->a:Lgd/c;

    sget-object v0, Led/r;->a:Lad/g;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v1, v0, Lzc/l0;

    if-nez v1, :cond_25

    sget-object v0, Lzc/h0;->g:Lzc/h0;

    goto :goto_27

    :cond_25
    check-cast v0, Lzc/l0;

    :goto_27
    sput-object v0, Lzc/i0;->a:Lzc/l0;

    return-void
.end method
