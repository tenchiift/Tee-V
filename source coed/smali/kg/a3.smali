###### Class kg.a3 (kg.a3)
.class public interface abstract Lkg/a3;
.super Ljava/lang/Object;


# static fields
.field public static final a:[D

.field public static final b:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 11

    const/16 v0, 0xa

    new-array v0, v0, [D

    fill-array-data v0, :array_24

    sput-object v0, Lkg/a3;->a:[D

    const-string v9, "0.75\u00d7"

    const-string v10, "0.5\u00d7"

    const-string v1, "1\u00d7"

    const-string v2, "1.1\u00d7"

    const-string v3, "1.2\u00d7"

    const-string v4, "1.3\u00d7"

    const-string v5, "1.5\u00d7"

    const-string v6, "1.75\u00d7"

    const-string v7, "2\u00d7"

    const-string v8, "0.9\u00d7"

    filled-new-array/range {v1 .. v10}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkg/a3;->b:[Ljava/lang/String;

    return-void

    :array_24
    .array-data 8
        0x3ff0000000000000L    # 1.0
        0x3ff199999999999aL    # 1.1
        0x3ff3333333333333L    # 1.2
        0x3ff4cccccccccccdL    # 1.3
        0x3ff8000000000000L    # 1.5
        0x3ffc000000000000L    # 1.75
        0x4000000000000000L    # 2.0
        0x3feccccccccccccdL    # 0.9
        0x3fe8000000000000L    # 0.75
        0x3fe0000000000000L    # 0.5
    .end array-data
.end method
