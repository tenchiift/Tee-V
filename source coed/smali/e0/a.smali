###### Class e0.a (e0.a)
.class public final Le0/a;
.super Ljava/lang/Object;


# static fields
.field public static final a:[I

.field public static final b:[I


# direct methods
.method public static constructor <clinit>()V
    .registers 2

    const v0, 0x7f040376

    const v1, 0x7f040581

    filled-new-array {v0, v1}, [I

    move-result-object v0

    sput-object v0, Le0/a;->a:[I

    const/4 v0, 0x7

    new-array v0, v0, [I

    fill-array-data v0, :array_16

    sput-object v0, Le0/a;->b:[I

    return-void

    nop

    :array_16
    .array-data 4
        0x10100b3
        0x7f040387
        0x7f040388
        0x7f040389
        0x7f0403ba
        0x7f0403c4
        0x7f0403c5
    .end array-data
.end method
