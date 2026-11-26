###### Class ah.d (ah.d)
.class public final synthetic Lah/d;
.super Ljava/lang/Object;


# static fields
.field public static final synthetic a:[I


# direct methods
.method static constructor <clinit>()V
    .registers 4

    invoke-static {}, Log/i;->values()[Log/i;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    const/4 v1, 0x1

    :try_start_8
    sget-object v2, Log/i;->d:Lcc/n;

    const/4 v2, 0x6

    aput v1, v0, v2
    :try_end_d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_8 .. :try_end_d} :catch_d

    :catch_d
    const/4 v2, 0x2

    :try_start_e
    sget-object v3, Log/i;->d:Lcc/n;

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_e .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v1, Log/i;->d:Lcc/n;

    const/4 v1, 0x3

    aput v1, v0, v2
    :try_end_17
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_17} :catch_17

    :catch_17
    const/4 v1, 0x4

    :try_start_18
    sget-object v2, Log/i;->d:Lcc/n;

    const/16 v2, 0x8

    aput v1, v0, v2
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_18 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v2, Log/i;->d:Lcc/n;

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_23
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_23} :catch_23

    :catch_23
    sput-object v0, Lah/d;->a:[I

    return-void
.end method
