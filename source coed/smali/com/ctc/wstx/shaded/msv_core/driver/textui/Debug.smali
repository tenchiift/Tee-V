###### Class com.ctc.wstx.shaded.msv_core.driver.textui.Debug (com.ctc.wstx.shaded.msv_core.driver.textui.Debug)
.class public Lcom/ctc/wstx/shaded/msv_core/driver/textui/Debug;
.super Ljava/lang/Object;


# static fields
.field public static debug:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/4 v0, 0x0

    :try_start_1
    const-string v1, "com.ctc.wstx.shaded.msv_core.debug"

    invoke-static {v1}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_b

    const/4 v1, 0x1

    goto :goto_c

    :cond_b
    const/4 v1, 0x0

    :goto_c
    sput-boolean v1, Lcom/ctc/wstx/shaded/msv_core/driver/textui/Debug;->debug:Z
    :try_end_e
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_e} :catch_f

    return-void

    :catch_f
    sput-boolean v0, Lcom/ctc/wstx/shaded/msv_core/driver/textui/Debug;->debug:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
