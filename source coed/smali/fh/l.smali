###### Class fh.l (fh.l)
.class public final Lfh/l;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/util/LinkedHashMap;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lfh/l;->a:Ljava/util/LinkedHashMap;

    return-void
.end method

###### Class fh.l.a (fh.l$a)
.class public final Lfh/l$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:Ljava/lang/String;

.field public final d:Ljava/util/LinkedHashMap;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/LinkedHashMap;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lfh/l$a;->a:Ljava/lang/String;

    iput-object p2, p0, Lfh/l$a;->b:Ljava/lang/String;

    iput-object p3, p0, Lfh/l$a;->c:Ljava/lang/String;

    iput-object p4, p0, Lfh/l$a;->d:Ljava/util/LinkedHashMap;

    return-void
.end method
