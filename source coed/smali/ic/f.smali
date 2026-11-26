###### Class ic.f (ic.f)
.class public final Lic/f;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lic/f$a;

.field public static b:Lic/f$a;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lic/f$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, v1}, Lic/f$a;-><init>(Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;)V

    sput-object v0, Lic/f;->a:Lic/f$a;

    return-void
.end method

###### Class ic.f.a (ic.f$a)
.class public final Lic/f$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/lang/reflect/Method;

.field public final b:Ljava/lang/reflect/Method;

.field public final c:Ljava/lang/reflect/Method;


# direct methods
.method public constructor <init>(Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lic/f$a;->a:Ljava/lang/reflect/Method;

    iput-object p2, p0, Lic/f$a;->b:Ljava/lang/reflect/Method;

    iput-object p3, p0, Lic/f$a;->c:Ljava/lang/reflect/Method;

    return-void
.end method
