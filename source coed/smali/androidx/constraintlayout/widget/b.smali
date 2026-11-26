###### Class androidx.constraintlayout.widget.b (androidx.constraintlayout.widget.b)
.class public final Landroidx/constraintlayout/widget/b;
.super Ljava/lang/Object;


# static fields
.field public static final d:[I

.field public static final e:Landroid/util/SparseIntArray;

.field public static final f:Landroid/util/SparseIntArray;


# instance fields
.field public final a:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Landroidx/constraintlayout/widget/a;",
            ">;"
        }
    .end annotation
.end field

.field public final b:Z

.field public final c:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Landroidx/constraintlayout/widget/b$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 16

    const/4 v0, 0x0

    const/4 v1, 0x4

    const/16 v2, 0x8

    filled-new-array {v0, v1, v2}, [I

    move-result-object v0

    sput-object v0, Landroidx/constraintlayout/widget/b;->d:[I

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Landroidx/constraintlayout/widget/b;->e:Landroid/util/SparseIntArray;

    new-instance v3, Landroid/util/SparseIntArray;

    invoke-direct {v3}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v3, Landroidx/constraintlayout/widget/b;->f:Landroid/util/SparseIntArray;

    const/16 v4, 0x19

    const/16 v5, 0x52

    invoke-virtual {v0, v5, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x1a

    const/16 v6, 0x53

    invoke-virtual {v0, v6, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x1d

    const/16 v7, 0x55

    invoke-virtual {v0, v7, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x56

    const/16 v8, 0x1e

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x5c

    const/16 v8, 0x24

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x5b

    const/16 v8, 0x23

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x3f

    invoke-virtual {v0, v4, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x3e

    const/4 v8, 0x3

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/4 v4, 0x1

    const/16 v8, 0x3a

    invoke-virtual {v0, v8, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x5b

    const/16 v9, 0x3c

    invoke-virtual {v0, v9, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x5c

    const/16 v10, 0x3b

    invoke-virtual {v0, v10, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x65

    const/4 v11, 0x6

    invoke-virtual {v0, v4, v11}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x66

    const/4 v12, 0x7

    invoke-virtual {v0, v4, v12}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x11

    const/16 v13, 0x46

    invoke-virtual {v0, v13, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x12

    const/16 v14, 0x47

    invoke-virtual {v0, v14, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x13

    const/16 v15, 0x48

    invoke-virtual {v0, v15, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x63

    const/16 v7, 0x36

    invoke-virtual {v0, v7, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/4 v4, 0x0

    const/16 v6, 0x1b

    invoke-virtual {v0, v4, v6}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x20

    const/16 v6, 0x57

    invoke-virtual {v0, v6, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x58

    const/16 v5, 0x21

    invoke-virtual {v0, v4, v5}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0xa

    const/16 v5, 0x45

    invoke-virtual {v0, v5, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x9

    const/16 v15, 0x44

    invoke-virtual {v0, v15, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x6a

    const/16 v14, 0xd

    invoke-virtual {v0, v4, v14}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x6d

    const/16 v13, 0x10

    invoke-virtual {v0, v4, v13}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x6b

    const/16 v5, 0xe

    invoke-virtual {v0, v4, v5}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x68

    const/16 v15, 0xb

    invoke-virtual {v0, v4, v15}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x6c

    const/16 v15, 0xf

    invoke-virtual {v0, v4, v15}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x69

    const/16 v10, 0xc

    invoke-virtual {v0, v4, v10}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x28

    const/16 v10, 0x5f

    invoke-virtual {v0, v10, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x50

    const/16 v8, 0x27

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x4f

    const/16 v8, 0x29

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x5e

    const/16 v8, 0x2a

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x4e

    const/16 v8, 0x14

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x5d

    const/16 v8, 0x25

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x43

    const/4 v8, 0x5

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x51

    invoke-virtual {v0, v4, v6}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x5a

    invoke-virtual {v0, v4, v6}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x54

    invoke-virtual {v0, v4, v6}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x3d

    invoke-virtual {v0, v4, v6}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x39

    invoke-virtual {v0, v4, v6}, Landroid/util/SparseIntArray;->append(II)V

    const/4 v4, 0x5

    const/16 v8, 0x18

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x1c

    invoke-virtual {v0, v12, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x17

    const/16 v8, 0x1f

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x18

    invoke-virtual {v0, v4, v2}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x22

    invoke-virtual {v0, v11, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/4 v4, 0x2

    invoke-virtual {v0, v2, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/4 v4, 0x3

    const/16 v8, 0x17

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x15

    invoke-virtual {v0, v1, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x60

    invoke-virtual {v0, v4, v10}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x49

    const/16 v8, 0x60

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/4 v4, 0x2

    const/16 v8, 0x16

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x2b

    invoke-virtual {v0, v14, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x1a

    const/16 v8, 0x2c

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x15

    const/16 v8, 0x2d

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x16

    const/16 v8, 0x2e

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x14

    invoke-virtual {v0, v4, v9}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x12

    const/16 v8, 0x2f

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x13

    const/16 v8, 0x30

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x31

    invoke-virtual {v0, v5, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x32

    invoke-virtual {v0, v15, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x33

    invoke-virtual {v0, v13, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x11

    const/16 v8, 0x34

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x19

    const/16 v8, 0x35

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x61

    invoke-virtual {v0, v4, v7}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x4a

    const/16 v8, 0x37

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x62

    const/16 v8, 0x38

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x4b

    const/16 v8, 0x39

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x63

    const/16 v8, 0x3a

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x4c

    const/16 v8, 0x3b

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x40

    const/16 v8, 0x3d

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x42

    const/16 v8, 0x3e

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x41

    const/16 v8, 0x3f

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x1c

    const/16 v8, 0x40

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x79

    const/16 v8, 0x41

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x23

    const/16 v8, 0x42

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x7a

    const/16 v8, 0x43

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x71

    const/16 v8, 0x4f

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/4 v4, 0x1

    const/16 v8, 0x26

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x70

    const/16 v8, 0x44

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x64

    const/16 v8, 0x45

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x4d

    const/16 v8, 0x46

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x6f

    const/16 v8, 0x61

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x20

    const/16 v8, 0x47

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x1e

    const/16 v8, 0x48

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x1f

    const/16 v8, 0x49

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x21

    const/16 v8, 0x4a

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x1d

    const/16 v8, 0x4b

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x72

    const/16 v8, 0x4c

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x59

    const/16 v8, 0x4d

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x7b

    const/16 v8, 0x4e

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x38

    const/16 v8, 0x50

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x37

    const/16 v8, 0x51

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x74

    const/16 v8, 0x52

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x78

    const/16 v8, 0x53

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x77

    const/16 v8, 0x54

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x76

    const/16 v8, 0x55

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x75

    const/16 v7, 0x56

    invoke-virtual {v0, v4, v7}, Landroid/util/SparseIntArray;->append(II)V

    invoke-virtual {v3, v8, v11}, Landroid/util/SparseIntArray;->append(II)V

    invoke-virtual {v3, v8, v12}, Landroid/util/SparseIntArray;->append(II)V

    const/4 v0, 0x0

    const/16 v4, 0x1b

    invoke-virtual {v3, v0, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x59

    invoke-virtual {v3, v0, v14}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x5c

    invoke-virtual {v3, v0, v13}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x5a

    invoke-virtual {v3, v0, v5}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0xb

    invoke-virtual {v3, v6, v0}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x5b

    invoke-virtual {v3, v0, v15}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x58

    const/16 v4, 0xc

    invoke-virtual {v3, v0, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x4e

    const/16 v4, 0x28

    invoke-virtual {v3, v0, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x27

    const/16 v8, 0x47

    invoke-virtual {v3, v8, v0}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x29

    const/16 v8, 0x46

    invoke-virtual {v3, v8, v0}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x4d

    const/16 v4, 0x2a

    invoke-virtual {v3, v0, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x14

    const/16 v8, 0x45

    invoke-virtual {v3, v8, v0}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x4c

    const/16 v4, 0x25

    invoke-virtual {v3, v0, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/4 v0, 0x5

    invoke-virtual {v3, v9, v0}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v8, 0x48

    invoke-virtual {v3, v8, v6}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x4b

    invoke-virtual {v3, v0, v6}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x49

    invoke-virtual {v3, v0, v6}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x39

    invoke-virtual {v3, v0, v6}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x38

    invoke-virtual {v3, v0, v6}, Landroid/util/SparseIntArray;->append(II)V

    const/4 v0, 0x5

    const/16 v4, 0x18

    invoke-virtual {v3, v0, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x1c

    invoke-virtual {v3, v12, v0}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x17

    const/16 v4, 0x1f

    invoke-virtual {v3, v0, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x18

    invoke-virtual {v3, v0, v2}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x22

    invoke-virtual {v3, v11, v0}, Landroid/util/SparseIntArray;->append(II)V

    const/4 v0, 0x2

    invoke-virtual {v3, v2, v0}, Landroid/util/SparseIntArray;->append(II)V

    const/4 v0, 0x3

    const/16 v2, 0x17

    invoke-virtual {v3, v0, v2}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x15

    invoke-virtual {v3, v1, v0}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x4f

    invoke-virtual {v3, v0, v10}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x40

    const/16 v1, 0x60

    invoke-virtual {v3, v0, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/4 v0, 0x2

    const/16 v1, 0x16

    invoke-virtual {v3, v0, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x2b

    invoke-virtual {v3, v14, v0}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x1a

    const/16 v1, 0x2c

    invoke-virtual {v3, v0, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x15

    const/16 v1, 0x2d

    invoke-virtual {v3, v0, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x16

    const/16 v1, 0x2e

    invoke-virtual {v3, v0, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x14

    invoke-virtual {v3, v0, v9}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x12

    const/16 v1, 0x2f

    invoke-virtual {v3, v0, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x13

    const/16 v1, 0x30

    invoke-virtual {v3, v0, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x31

    invoke-virtual {v3, v5, v0}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x32

    invoke-virtual {v3, v15, v0}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x33

    invoke-virtual {v3, v13, v0}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x11

    const/16 v1, 0x34

    invoke-virtual {v3, v0, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x19

    const/16 v1, 0x35

    invoke-virtual {v3, v0, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x50

    const/16 v1, 0x36

    invoke-virtual {v3, v0, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x41

    const/16 v1, 0x37

    invoke-virtual {v3, v0, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x51

    const/16 v1, 0x38

    invoke-virtual {v3, v0, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x42

    const/16 v1, 0x39

    invoke-virtual {v3, v0, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x3a

    const/16 v8, 0x52

    invoke-virtual {v3, v8, v0}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x43

    const/16 v8, 0x3b

    invoke-virtual {v3, v1, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x3e

    invoke-virtual {v3, v8, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x3f

    invoke-virtual {v3, v0, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x1c

    const/16 v1, 0x40

    invoke-virtual {v3, v0, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x69

    const/16 v1, 0x41

    invoke-virtual {v3, v0, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x22

    const/16 v1, 0x42

    invoke-virtual {v3, v0, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x6a

    const/16 v1, 0x43

    invoke-virtual {v3, v0, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x60

    const/16 v1, 0x4f

    invoke-virtual {v3, v0, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/4 v0, 0x1

    const/16 v1, 0x26

    invoke-virtual {v3, v0, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x61

    const/16 v1, 0x62

    invoke-virtual {v3, v0, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v8, 0x44

    invoke-virtual {v3, v10, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x53

    const/16 v1, 0x45

    invoke-virtual {v3, v0, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x46

    invoke-virtual {v3, v8, v0}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x20

    const/16 v8, 0x47

    invoke-virtual {v3, v0, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x1e

    const/16 v8, 0x48

    invoke-virtual {v3, v0, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x1f

    const/16 v1, 0x49

    invoke-virtual {v3, v0, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x21

    const/16 v1, 0x4a

    invoke-virtual {v3, v0, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x1d

    const/16 v1, 0x4b

    invoke-virtual {v3, v0, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x62

    const/16 v1, 0x4c

    invoke-virtual {v3, v0, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x4a

    const/16 v1, 0x4d

    invoke-virtual {v3, v0, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x6b

    const/16 v1, 0x4e

    invoke-virtual {v3, v0, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x37

    const/16 v1, 0x50

    invoke-virtual {v3, v0, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x51

    const/16 v1, 0x36

    invoke-virtual {v3, v1, v0}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x64

    const/16 v8, 0x52

    invoke-virtual {v3, v0, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x68

    const/16 v8, 0x53

    invoke-virtual {v3, v0, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x67

    const/16 v1, 0x54

    invoke-virtual {v3, v0, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x66

    const/16 v8, 0x55

    invoke-virtual {v3, v0, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x65

    const/16 v1, 0x56

    invoke-virtual {v3, v0, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v0, 0x5e

    const/16 v1, 0x61

    invoke-virtual {v3, v0, v1}, Landroid/util/SparseIntArray;->append(II)V

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroidx/constraintlayout/widget/b;->a:Ljava/util/HashMap;

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/constraintlayout/widget/b;->b:Z

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroidx/constraintlayout/widget/b;->c:Ljava/util/HashMap;

    return-void
.end method

.method public static c(Landroidx/constraintlayout/widget/Barrier;Ljava/lang/String;)[I
    .registers 12

    const-string v0, ","

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    array-length v1, p1

    new-array v1, v1, [I

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_10
    array-length v5, p1

    if-ge v3, v5, :cond_7b

    aget-object v5, p1, v3

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    :try_start_1a
    const-class v7, Ld0/c;

    invoke-virtual {v7, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v7
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_24} :catch_25

    goto :goto_27

    :catch_25
    nop

    const/4 v7, 0x0

    :goto_27
    if-nez v7, :cond_37

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const-string v8, "id"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v5, v8, v9}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    :cond_37
    if-nez v7, :cond_73

    invoke-virtual {p0}, Landroid/view/View;->isInEditMode()Z

    move-result v8

    if-eqz v8, :cond_73

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v8

    instance-of v8, v8, Landroidx/constraintlayout/widget/ConstraintLayout;

    if-eqz v8, :cond_73

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v8

    check-cast v8, Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-static {v5}, Landroidx/mediarouter/media/x;->e(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_64

    iget-object v9, v8, Landroidx/constraintlayout/widget/ConstraintLayout;->m:Ljava/util/HashMap;

    if-eqz v9, :cond_67

    invoke-virtual {v9, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_67

    iget-object v6, v8, Landroidx/constraintlayout/widget/ConstraintLayout;->m:Ljava/util/HashMap;

    invoke-virtual {v6, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    goto :goto_67

    :cond_64
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_67
    :goto_67
    if-eqz v6, :cond_73

    instance-of v5, v6, Ljava/lang/Integer;

    if-eqz v5, :cond_73

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v7

    :cond_73
    add-int/lit8 v5, v4, 0x1

    aput v7, v1, v4

    add-int/lit8 v3, v3, 0x1

    move v4, v5

    goto :goto_10

    :cond_7b
    array-length p0, p1

    if-eq v4, p0, :cond_82

    invoke-static {v1, v4}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v1

    :cond_82
    return-object v1
.end method

.method public static d(Landroid/content/Context;Landroid/util/AttributeSet;Z)Landroidx/constraintlayout/widget/b$a;
    .registers 23

    new-instance v0, Landroidx/constraintlayout/widget/b$a;

    invoke-direct {v0}, Landroidx/constraintlayout/widget/b$a;-><init>()V

    if-eqz p2, :cond_e

    sget-object v1, Ld0/d;->c:[I

    :goto_9
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    goto :goto_11

    :cond_e
    sget-object v1, Ld0/d;->a:[I

    goto :goto_9

    :goto_11
    invoke-virtual {v2, v3, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v1

    iget-object v2, v0, Landroidx/constraintlayout/widget/b$a;->b:Landroidx/constraintlayout/widget/b$d;

    iget-object v3, v0, Landroidx/constraintlayout/widget/b$a;->e:Landroidx/constraintlayout/widget/b$e;

    iget-object v4, v0, Landroidx/constraintlayout/widget/b$a;->c:Landroidx/constraintlayout/widget/b$c;

    iget-object v5, v0, Landroidx/constraintlayout/widget/b$a;->d:Landroidx/constraintlayout/widget/b$b;

    sget-object v6, Landroidx/constraintlayout/widget/b;->d:[I

    sget-object v9, Lz/a;->b:[Ljava/lang/String;

    const-string v10, "CURRENTLY UNSUPPORTED"

    const-string v11, "/"

    const-string v12, "unused attribute 0x"

    const-string v13, "Unknown attribute 0x"

    sget-object v14, Landroidx/constraintlayout/widget/b;->e:Landroid/util/SparseIntArray;

    const-string v7, "   "

    const-string v8, "ConstraintSet"

    if-eqz p2, :cond_59a

    invoke-virtual {v1}, Landroid/content/res/TypedArray;->getIndexCount()I

    move-result v15

    move-object/from16 v16, v6

    new-instance v6, Landroidx/constraintlayout/widget/b$a$a;

    invoke-direct {v6}, Landroidx/constraintlayout/widget/b$a$a;-><init>()V

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object/from16 v17, v9

    const/4 v9, 0x0

    :goto_48
    if-ge v9, v15, :cond_ae7

    move/from16 p2, v15

    invoke-virtual {v1, v9}, Landroid/content/res/TypedArray;->getIndex(I)I

    move-result v15

    move/from16 v18, v9

    sget-object v9, Landroidx/constraintlayout/widget/b;->f:Landroid/util/SparseIntArray;

    invoke-virtual {v9, v15}, Landroid/util/SparseIntArray;->get(I)I

    move-result v9

    packed-switch v9, :pswitch_data_aec

    :pswitch_5b
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v19, v13

    invoke-static {v15}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v15}, Landroid/util/SparseIntArray;->get(I)I

    move-result v13

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_592

    :pswitch_7c
    move-object/from16 v19, v13

    iget-boolean v9, v5, Landroidx/constraintlayout/widget/b$b;->g:Z

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v9

    const/16 v13, 0x63

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->d(IZ)V

    goto/16 :goto_592

    :pswitch_8b
    move-object/from16 v19, v13

    sget v9, Landroidx/constraintlayout/motion/widget/MotionLayout;->F:I

    invoke-virtual {v1, v15}, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;

    move-result-object v9

    iget v9, v9, Landroid/util/TypedValue;->type:I

    const/4 v13, 0x3

    if-ne v9, v13, :cond_9d

    invoke-virtual {v1, v15}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    goto/16 :goto_592

    :cond_9d
    iget v9, v0, Landroidx/constraintlayout/widget/b$a;->a:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v9

    iput v9, v0, Landroidx/constraintlayout/widget/b$a;->a:I

    goto/16 :goto_592

    :pswitch_a7
    move-object/from16 v19, v13

    iget v9, v5, Landroidx/constraintlayout/widget/b$b;->o0:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v9

    const/16 v13, 0x61

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto/16 :goto_592

    :pswitch_b6
    move-object/from16 v19, v13

    const/4 v9, 0x1

    invoke-static {v6, v1, v15, v9}, Landroidx/constraintlayout/widget/b;->g(Ljava/lang/Object;Landroid/content/res/TypedArray;II)V

    goto/16 :goto_592

    :pswitch_be
    move-object/from16 v19, v13

    const/4 v9, 0x0

    invoke-static {v6, v1, v15, v9}, Landroidx/constraintlayout/widget/b;->g(Ljava/lang/Object;Landroid/content/res/TypedArray;II)V

    goto/16 :goto_592

    :pswitch_c6
    move-object/from16 v19, v13

    iget v9, v5, Landroidx/constraintlayout/widget/b$b;->S:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v9

    const/16 v13, 0x5e

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto/16 :goto_592

    :pswitch_d5
    move-object/from16 v19, v13

    iget v9, v5, Landroidx/constraintlayout/widget/b$b;->L:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v9

    const/16 v13, 0x5d

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto/16 :goto_592

    :pswitch_e4
    move-object/from16 v19, v13

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v15}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v15}, Landroid/util/SparseIntArray;->get(I)I

    move-result v13

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_592

    :pswitch_105
    move-object/from16 v19, v13

    invoke-virtual {v1, v15}, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;

    move-result-object v9

    iget v9, v9, Landroid/util/TypedValue;->type:I

    const/4 v13, 0x1

    if-ne v9, v13, :cond_128

    const/4 v13, -0x1

    invoke-virtual {v1, v15, v13}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v9

    iput v9, v4, Landroidx/constraintlayout/widget/b$c;->i:I

    const/16 v15, 0x59

    invoke-virtual {v6, v15, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    iget v9, v4, Landroidx/constraintlayout/widget/b$c;->i:I

    if-eq v9, v13, :cond_592

    const/4 v9, -0x2

    const/16 v13, 0x58

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto/16 :goto_592

    :cond_128
    const/4 v13, 0x3

    if-ne v9, v13, :cond_15a

    invoke-virtual {v1, v15}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v4, Landroidx/constraintlayout/widget/b$c;->h:Ljava/lang/String;

    const/16 v13, 0x5a

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->c(ILjava/lang/String;)V

    iget-object v9, v4, Landroidx/constraintlayout/widget/b$c;->h:Ljava/lang/String;

    invoke-virtual {v9, v11}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v9

    if-lez v9, :cond_152

    const/4 v13, -0x1

    invoke-virtual {v1, v15, v13}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v9

    iput v9, v4, Landroidx/constraintlayout/widget/b$c;->i:I

    const/16 v15, 0x59

    invoke-virtual {v6, v15, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    const/4 v9, -0x2

    const/16 v15, 0x58

    invoke-virtual {v6, v15, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto/16 :goto_592

    :cond_152
    const/4 v13, -0x1

    const/16 v15, 0x58

    invoke-virtual {v6, v15, v13}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto/16 :goto_592

    :cond_15a
    const/16 v13, 0x58

    iget v9, v4, Landroidx/constraintlayout/widget/b$c;->i:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v9

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto/16 :goto_592

    :pswitch_167
    move-object/from16 v19, v13

    iget v9, v4, Landroidx/constraintlayout/widget/b$c;->f:F

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v9

    const/16 v13, 0x55

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->a(IF)V

    goto/16 :goto_592

    :pswitch_176
    move-object/from16 v19, v13

    iget v9, v4, Landroidx/constraintlayout/widget/b$c;->g:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v9

    const/16 v13, 0x54

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto/16 :goto_592

    :pswitch_185
    move-object/from16 v19, v13

    iget v9, v3, Landroidx/constraintlayout/widget/b$e;->h:I

    invoke-static {v1, v15, v9}, Landroidx/constraintlayout/widget/b;->f(Landroid/content/res/TypedArray;II)I

    move-result v9

    const/16 v13, 0x53

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto/16 :goto_592

    :pswitch_194
    move-object/from16 v19, v13

    iget v9, v4, Landroidx/constraintlayout/widget/b$c;->b:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v9

    const/16 v13, 0x52

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto/16 :goto_592

    :pswitch_1a3
    move-object/from16 v19, v13

    iget-boolean v9, v5, Landroidx/constraintlayout/widget/b$b;->m0:Z

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v9

    const/16 v13, 0x51

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->d(IZ)V

    goto/16 :goto_592

    :pswitch_1b2
    move-object/from16 v19, v13

    iget-boolean v9, v5, Landroidx/constraintlayout/widget/b$b;->l0:Z

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v9

    const/16 v13, 0x50

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->d(IZ)V

    goto/16 :goto_592

    :pswitch_1c1
    move-object/from16 v19, v13

    iget v9, v4, Landroidx/constraintlayout/widget/b$c;->d:F

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v9

    const/16 v13, 0x4f

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->a(IF)V

    goto/16 :goto_592

    :pswitch_1d0
    move-object/from16 v19, v13

    iget v9, v2, Landroidx/constraintlayout/widget/b$d;->b:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v9

    const/16 v13, 0x4e

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto/16 :goto_592

    :pswitch_1df
    move-object/from16 v19, v13

    const/16 v9, 0x4d

    invoke-virtual {v1, v15}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v6, v9, v13}, Landroidx/constraintlayout/widget/b$a$a;->c(ILjava/lang/String;)V

    goto/16 :goto_592

    :pswitch_1ec
    move-object/from16 v19, v13

    iget v9, v4, Landroidx/constraintlayout/widget/b$c;->c:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v9

    const/16 v13, 0x4c

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto/16 :goto_592

    :pswitch_1fb
    move-object/from16 v19, v13

    iget-boolean v9, v5, Landroidx/constraintlayout/widget/b$b;->n0:Z

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v9

    const/16 v13, 0x4b

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->d(IZ)V

    goto/16 :goto_592

    :pswitch_20a
    move-object/from16 v19, v13

    const/16 v9, 0x4a

    invoke-virtual {v1, v15}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v6, v9, v13}, Landroidx/constraintlayout/widget/b$a$a;->c(ILjava/lang/String;)V

    goto/16 :goto_592

    :pswitch_217
    move-object/from16 v19, v13

    iget v9, v5, Landroidx/constraintlayout/widget/b$b;->g0:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v9

    const/16 v13, 0x49

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto/16 :goto_592

    :pswitch_226
    move-object/from16 v19, v13

    iget v9, v5, Landroidx/constraintlayout/widget/b$b;->f0:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v9

    const/16 v13, 0x48

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto/16 :goto_592

    :pswitch_235
    move-object/from16 v19, v13

    invoke-static {v8, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_592

    :pswitch_23c
    move-object/from16 v19, v13

    const/16 v9, 0x46

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-virtual {v1, v15, v13}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v15

    invoke-virtual {v6, v9, v15}, Landroidx/constraintlayout/widget/b$a$a;->a(IF)V

    goto/16 :goto_592

    :pswitch_24b
    move-object/from16 v19, v13

    const/high16 v13, 0x3f800000    # 1.0f

    const/16 v9, 0x45

    invoke-virtual {v1, v15, v13}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v15

    invoke-virtual {v6, v9, v15}, Landroidx/constraintlayout/widget/b$a$a;->a(IF)V

    goto/16 :goto_592

    :pswitch_25a
    move-object/from16 v19, v13

    iget v9, v2, Landroidx/constraintlayout/widget/b$d;->d:F

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v9

    const/16 v13, 0x44

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->a(IF)V

    goto/16 :goto_592

    :pswitch_269
    move-object/from16 v19, v13

    iget v9, v4, Landroidx/constraintlayout/widget/b$c;->e:F

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v9

    const/16 v13, 0x43

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->a(IF)V

    goto/16 :goto_592

    :pswitch_278
    move-object/from16 v19, v13

    const/16 v9, 0x42

    const/4 v13, 0x0

    invoke-virtual {v1, v15, v13}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v15

    invoke-virtual {v6, v9, v15}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto/16 :goto_592

    :pswitch_286
    move-object/from16 v19, v13

    const/4 v13, 0x0

    invoke-virtual {v1, v15}, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;

    move-result-object v9

    iget v9, v9, Landroid/util/TypedValue;->type:I

    const/4 v13, 0x3

    if-ne v9, v13, :cond_29d

    invoke-virtual {v1, v15}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v9

    const/16 v13, 0x41

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->c(ILjava/lang/String;)V

    goto/16 :goto_592

    :cond_29d
    const/4 v9, 0x0

    const/16 v13, 0x41

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v15

    aget-object v9, v17, v15

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->c(ILjava/lang/String;)V

    goto/16 :goto_592

    :pswitch_2ab
    move-object/from16 v19, v13

    iget v9, v4, Landroidx/constraintlayout/widget/b$c;->a:I

    invoke-static {v1, v15, v9}, Landroidx/constraintlayout/widget/b;->f(Landroid/content/res/TypedArray;II)I

    move-result v9

    const/16 v13, 0x40

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto/16 :goto_592

    :pswitch_2ba
    move-object/from16 v19, v13

    iget v9, v5, Landroidx/constraintlayout/widget/b$b;->B:F

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v9

    const/16 v13, 0x3f

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->a(IF)V

    goto/16 :goto_592

    :pswitch_2c9
    move-object/from16 v19, v13

    iget v9, v5, Landroidx/constraintlayout/widget/b$b;->A:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v9

    const/16 v13, 0x3e

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto/16 :goto_592

    :pswitch_2d8
    move-object/from16 v19, v13

    iget v9, v3, Landroidx/constraintlayout/widget/b$e;->a:F

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v9

    const/16 v13, 0x3c

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->a(IF)V

    goto/16 :goto_592

    :pswitch_2e7
    move-object/from16 v19, v13

    iget v9, v5, Landroidx/constraintlayout/widget/b$b;->c0:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v9

    const/16 v13, 0x3b

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto/16 :goto_592

    :pswitch_2f6
    move-object/from16 v19, v13

    iget v9, v5, Landroidx/constraintlayout/widget/b$b;->b0:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v9

    const/16 v13, 0x3a

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto/16 :goto_592

    :pswitch_305
    move-object/from16 v19, v13

    iget v9, v5, Landroidx/constraintlayout/widget/b$b;->a0:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v9

    const/16 v13, 0x39

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto/16 :goto_592

    :pswitch_314
    move-object/from16 v19, v13

    iget v9, v5, Landroidx/constraintlayout/widget/b$b;->Z:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v9

    const/16 v13, 0x38

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto/16 :goto_592

    :pswitch_323
    move-object/from16 v19, v13

    iget v9, v5, Landroidx/constraintlayout/widget/b$b;->Y:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v9

    const/16 v13, 0x37

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto/16 :goto_592

    :pswitch_332
    move-object/from16 v19, v13

    iget v9, v5, Landroidx/constraintlayout/widget/b$b;->X:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v9

    const/16 v13, 0x36

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto/16 :goto_592

    :pswitch_341
    move-object/from16 v19, v13

    iget v9, v3, Landroidx/constraintlayout/widget/b$e;->k:F

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v9

    const/16 v13, 0x35

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->a(IF)V

    goto/16 :goto_592

    :pswitch_350
    move-object/from16 v19, v13

    iget v9, v3, Landroidx/constraintlayout/widget/b$e;->j:F

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v9

    const/16 v13, 0x34

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->a(IF)V

    goto/16 :goto_592

    :pswitch_35f
    move-object/from16 v19, v13

    iget v9, v3, Landroidx/constraintlayout/widget/b$e;->i:F

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v9

    const/16 v13, 0x33

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->a(IF)V

    goto/16 :goto_592

    :pswitch_36e
    move-object/from16 v19, v13

    iget v9, v3, Landroidx/constraintlayout/widget/b$e;->g:F

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v9

    const/16 v13, 0x32

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->a(IF)V

    goto/16 :goto_592

    :pswitch_37d
    move-object/from16 v19, v13

    iget v9, v3, Landroidx/constraintlayout/widget/b$e;->f:F

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v9

    const/16 v13, 0x31

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->a(IF)V

    goto/16 :goto_592

    :pswitch_38c
    move-object/from16 v19, v13

    iget v9, v3, Landroidx/constraintlayout/widget/b$e;->e:F

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v9

    const/16 v13, 0x30

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->a(IF)V

    goto/16 :goto_592

    :pswitch_39b
    move-object/from16 v19, v13

    iget v9, v3, Landroidx/constraintlayout/widget/b$e;->d:F

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v9

    const/16 v13, 0x2f

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->a(IF)V

    goto/16 :goto_592

    :pswitch_3aa
    move-object/from16 v19, v13

    iget v9, v3, Landroidx/constraintlayout/widget/b$e;->c:F

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v9

    const/16 v13, 0x2e

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->a(IF)V

    goto/16 :goto_592

    :pswitch_3b9
    move-object/from16 v19, v13

    iget v9, v3, Landroidx/constraintlayout/widget/b$e;->b:F

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v9

    const/16 v13, 0x2d

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->a(IF)V

    goto/16 :goto_592

    :pswitch_3c8
    move-object/from16 v19, v13

    const/16 v9, 0x2c

    const/4 v13, 0x1

    invoke-virtual {v6, v9, v13}, Landroidx/constraintlayout/widget/b$a$a;->d(IZ)V

    iget v13, v3, Landroidx/constraintlayout/widget/b$e;->m:F

    invoke-virtual {v1, v15, v13}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v13

    invoke-virtual {v6, v9, v13}, Landroidx/constraintlayout/widget/b$a$a;->a(IF)V

    goto/16 :goto_592

    :pswitch_3db
    move-object/from16 v19, v13

    iget v9, v2, Landroidx/constraintlayout/widget/b$d;->c:F

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v9

    const/16 v13, 0x2b

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->a(IF)V

    goto/16 :goto_592

    :pswitch_3ea
    move-object/from16 v19, v13

    iget v9, v5, Landroidx/constraintlayout/widget/b$b;->W:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v9

    const/16 v13, 0x2a

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto/16 :goto_592

    :pswitch_3f9
    move-object/from16 v19, v13

    iget v9, v5, Landroidx/constraintlayout/widget/b$b;->V:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v9

    const/16 v13, 0x29

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto/16 :goto_592

    :pswitch_408
    move-object/from16 v19, v13

    iget v9, v5, Landroidx/constraintlayout/widget/b$b;->T:F

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v9

    const/16 v13, 0x28

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->a(IF)V

    goto/16 :goto_592

    :pswitch_417
    move-object/from16 v19, v13

    iget v9, v5, Landroidx/constraintlayout/widget/b$b;->U:F

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v9

    const/16 v13, 0x27

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->a(IF)V

    goto/16 :goto_592

    :pswitch_426
    move-object/from16 v19, v13

    iget v9, v0, Landroidx/constraintlayout/widget/b$a;->a:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v9

    iput v9, v0, Landroidx/constraintlayout/widget/b$a;->a:I

    const/16 v13, 0x26

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto/16 :goto_592

    :pswitch_437
    move-object/from16 v19, v13

    iget v9, v5, Landroidx/constraintlayout/widget/b$b;->x:F

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v9

    const/16 v13, 0x25

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->a(IF)V

    goto/16 :goto_592

    :pswitch_446
    move-object/from16 v19, v13

    iget v9, v5, Landroidx/constraintlayout/widget/b$b;->H:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v9

    const/16 v13, 0x22

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto/16 :goto_592

    :pswitch_455
    move-object/from16 v19, v13

    iget v9, v5, Landroidx/constraintlayout/widget/b$b;->K:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v9

    const/16 v13, 0x1f

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto/16 :goto_592

    :pswitch_464
    move-object/from16 v19, v13

    iget v9, v5, Landroidx/constraintlayout/widget/b$b;->G:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v9

    const/16 v13, 0x1c

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto/16 :goto_592

    :pswitch_473
    move-object/from16 v19, v13

    iget v9, v5, Landroidx/constraintlayout/widget/b$b;->E:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v9

    const/16 v13, 0x1b

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto/16 :goto_592

    :pswitch_482
    move-object/from16 v19, v13

    iget v9, v5, Landroidx/constraintlayout/widget/b$b;->F:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v9

    const/16 v13, 0x18

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto/16 :goto_592

    :pswitch_491
    move-object/from16 v19, v13

    iget v9, v5, Landroidx/constraintlayout/widget/b$b;->b:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getLayoutDimension(II)I

    move-result v9

    const/16 v13, 0x17

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto/16 :goto_592

    :pswitch_4a0
    move-object/from16 v19, v13

    iget v9, v2, Landroidx/constraintlayout/widget/b$d;->a:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v9

    aget v9, v16, v9

    const/16 v13, 0x16

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto/16 :goto_592

    :pswitch_4b1
    move-object/from16 v19, v13

    iget v9, v5, Landroidx/constraintlayout/widget/b$b;->c:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getLayoutDimension(II)I

    move-result v9

    const/16 v13, 0x15

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto/16 :goto_592

    :pswitch_4c0
    move-object/from16 v19, v13

    iget v9, v5, Landroidx/constraintlayout/widget/b$b;->w:F

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v9

    const/16 v13, 0x14

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->a(IF)V

    goto/16 :goto_592

    :pswitch_4cf
    move-object/from16 v19, v13

    iget v9, v5, Landroidx/constraintlayout/widget/b$b;->f:F

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v9

    const/16 v13, 0x13

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->a(IF)V

    goto/16 :goto_592

    :pswitch_4de
    move-object/from16 v19, v13

    iget v9, v5, Landroidx/constraintlayout/widget/b$b;->e:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v9

    const/16 v13, 0x12

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto/16 :goto_592

    :pswitch_4ed
    move-object/from16 v19, v13

    iget v9, v5, Landroidx/constraintlayout/widget/b$b;->d:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v9

    const/16 v13, 0x11

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto/16 :goto_592

    :pswitch_4fc
    move-object/from16 v19, v13

    iget v9, v5, Landroidx/constraintlayout/widget/b$b;->N:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v9

    const/16 v13, 0x10

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto/16 :goto_592

    :pswitch_50b
    move-object/from16 v19, v13

    iget v9, v5, Landroidx/constraintlayout/widget/b$b;->R:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v9

    const/16 v13, 0xf

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto/16 :goto_592

    :pswitch_51a
    move-object/from16 v19, v13

    iget v9, v5, Landroidx/constraintlayout/widget/b$b;->O:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v9

    const/16 v13, 0xe

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto/16 :goto_592

    :pswitch_529
    move-object/from16 v19, v13

    iget v9, v5, Landroidx/constraintlayout/widget/b$b;->M:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v9

    const/16 v13, 0xd

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto :goto_592

    :pswitch_537
    move-object/from16 v19, v13

    iget v9, v5, Landroidx/constraintlayout/widget/b$b;->Q:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v9

    const/16 v13, 0xc

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto :goto_592

    :pswitch_545
    move-object/from16 v19, v13

    iget v9, v5, Landroidx/constraintlayout/widget/b$b;->P:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v9

    const/16 v13, 0xb

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto :goto_592

    :pswitch_553
    move-object/from16 v19, v13

    iget v9, v5, Landroidx/constraintlayout/widget/b$b;->J:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v9

    const/16 v13, 0x8

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto :goto_592

    :pswitch_561
    move-object/from16 v19, v13

    iget v9, v5, Landroidx/constraintlayout/widget/b$b;->D:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v9

    const/4 v13, 0x7

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto :goto_592

    :pswitch_56e
    move-object/from16 v19, v13

    iget v9, v5, Landroidx/constraintlayout/widget/b$b;->C:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v9

    const/4 v13, 0x6

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    goto :goto_592

    :pswitch_57b
    move-object/from16 v19, v13

    const/4 v9, 0x5

    invoke-virtual {v1, v15}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v6, v9, v13}, Landroidx/constraintlayout/widget/b$a$a;->c(ILjava/lang/String;)V

    goto :goto_592

    :pswitch_586
    move-object/from16 v19, v13

    iget v9, v5, Landroidx/constraintlayout/widget/b$b;->I:I

    invoke-virtual {v1, v15, v9}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v9

    const/4 v13, 0x2

    invoke-virtual {v6, v13, v9}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    :cond_592
    :goto_592
    add-int/lit8 v9, v18, 0x1

    move/from16 v15, p2

    move-object/from16 v13, v19

    goto/16 :goto_48

    :cond_59a
    move-object/from16 v16, v6

    move-object/from16 v17, v9

    move-object/from16 v19, v13

    invoke-virtual {v1}, Landroid/content/res/TypedArray;->getIndexCount()I

    move-result v6

    const/4 v9, 0x0

    :goto_5a5
    if-ge v9, v6, :cond_ae0

    invoke-virtual {v1, v9}, Landroid/content/res/TypedArray;->getIndex(I)I

    move-result v13

    const/4 v15, 0x1

    if-eq v13, v15, :cond_5c0

    const/16 v15, 0x17

    if-eq v15, v13, :cond_5c0

    const/16 v15, 0x18

    if-eq v15, v13, :cond_5c2

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_5c2

    :cond_5c0
    const/16 v15, 0x18

    :cond_5c2
    :goto_5c2
    invoke-virtual {v14, v13}, Landroid/util/SparseIntArray;->get(I)I

    move-result v18

    packed-switch v18, :pswitch_data_bb4

    :pswitch_5c9
    new-instance v15, Ljava/lang/StringBuilder;

    move/from16 p2, v6

    move-object/from16 v6, v19

    invoke-direct {v15, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v13}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v13}, Landroid/util/SparseIntArray;->get(I)I

    move-result v6

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v8, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5ea
    :goto_5ea
    const/4 v15, 0x0

    goto/16 :goto_ada

    :pswitch_5ed
    move/from16 p2, v6

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->o0:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->o0:I

    goto :goto_5ea

    :pswitch_5f8
    move/from16 p2, v6

    const/4 v15, 0x1

    invoke-static {v5, v1, v13, v15}, Landroidx/constraintlayout/widget/b;->g(Ljava/lang/Object;Landroid/content/res/TypedArray;II)V

    goto :goto_5ea

    :pswitch_5ff
    move/from16 p2, v6

    const/4 v6, 0x0

    invoke-static {v5, v1, v13, v6}, Landroidx/constraintlayout/widget/b;->g(Ljava/lang/Object;Landroid/content/res/TypedArray;II)V

    goto :goto_5ea

    :pswitch_606
    move/from16 p2, v6

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->S:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->S:I

    goto :goto_5ea

    :pswitch_611
    move/from16 p2, v6

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->L:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->L:I

    goto :goto_5ea

    :pswitch_61c
    move/from16 p2, v6

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->r:I

    invoke-static {v1, v13, v6}, Landroidx/constraintlayout/widget/b;->f(Landroid/content/res/TypedArray;II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->r:I

    goto :goto_5ea

    :pswitch_627
    move/from16 p2, v6

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->q:I

    invoke-static {v1, v13, v6}, Landroidx/constraintlayout/widget/b;->f(Landroid/content/res/TypedArray;II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->q:I

    goto :goto_5ea

    :pswitch_632
    move/from16 p2, v6

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v13}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v13}, Landroid/util/SparseIntArray;->get(I)I

    move-result v13

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v8, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5ea

    :pswitch_652
    move/from16 p2, v6

    invoke-virtual {v1, v13}, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;

    move-result-object v6

    iget v6, v6, Landroid/util/TypedValue;->type:I

    const/4 v15, 0x1

    if-ne v6, v15, :cond_665

    const/4 v15, -0x1

    invoke-virtual {v1, v13, v15}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v6

    iput v6, v4, Landroidx/constraintlayout/widget/b$c;->i:I

    goto :goto_5ea

    :cond_665
    const/4 v15, 0x3

    if-ne v6, v15, :cond_67d

    invoke-virtual {v1, v13}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v4, Landroidx/constraintlayout/widget/b$c;->h:Ljava/lang/String;

    invoke-virtual {v6, v11}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    if-lez v6, :cond_5ea

    const/4 v15, -0x1

    invoke-virtual {v1, v13, v15}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v6

    iput v6, v4, Landroidx/constraintlayout/widget/b$c;->i:I

    goto/16 :goto_5ea

    :cond_67d
    const/4 v15, -0x1

    iget v6, v4, Landroidx/constraintlayout/widget/b$c;->i:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getInteger(II)I

    goto/16 :goto_5ea

    :pswitch_685
    move/from16 p2, v6

    const/4 v15, -0x1

    iget v6, v4, Landroidx/constraintlayout/widget/b$c;->f:F

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v6

    iput v6, v4, Landroidx/constraintlayout/widget/b$c;->f:F

    goto/16 :goto_5ea

    :pswitch_692
    move/from16 p2, v6

    const/4 v15, -0x1

    iget v6, v4, Landroidx/constraintlayout/widget/b$c;->g:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v6

    iput v6, v4, Landroidx/constraintlayout/widget/b$c;->g:I

    goto/16 :goto_5ea

    :pswitch_69f
    move/from16 p2, v6

    const/4 v15, -0x1

    iget v6, v3, Landroidx/constraintlayout/widget/b$e;->h:I

    invoke-static {v1, v13, v6}, Landroidx/constraintlayout/widget/b;->f(Landroid/content/res/TypedArray;II)I

    move-result v6

    iput v6, v3, Landroidx/constraintlayout/widget/b$e;->h:I

    goto/16 :goto_5ea

    :pswitch_6ac
    move/from16 p2, v6

    const/4 v15, -0x1

    iget v6, v4, Landroidx/constraintlayout/widget/b$c;->b:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v6

    iput v6, v4, Landroidx/constraintlayout/widget/b$c;->b:I

    goto/16 :goto_5ea

    :pswitch_6b9
    move/from16 p2, v6

    const/4 v15, -0x1

    iget-boolean v6, v5, Landroidx/constraintlayout/widget/b$b;->m0:Z

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v6

    iput-boolean v6, v5, Landroidx/constraintlayout/widget/b$b;->m0:Z

    goto/16 :goto_5ea

    :pswitch_6c6
    move/from16 p2, v6

    const/4 v15, -0x1

    iget-boolean v6, v5, Landroidx/constraintlayout/widget/b$b;->l0:Z

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v6

    iput-boolean v6, v5, Landroidx/constraintlayout/widget/b$b;->l0:Z

    goto/16 :goto_5ea

    :pswitch_6d3
    move/from16 p2, v6

    const/4 v15, -0x1

    iget v6, v4, Landroidx/constraintlayout/widget/b$c;->d:F

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v6

    iput v6, v4, Landroidx/constraintlayout/widget/b$c;->d:F

    goto/16 :goto_5ea

    :pswitch_6e0
    move/from16 p2, v6

    const/4 v15, -0x1

    iget v6, v2, Landroidx/constraintlayout/widget/b$d;->b:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    iput v6, v2, Landroidx/constraintlayout/widget/b$d;->b:I

    goto/16 :goto_5ea

    :pswitch_6ed
    move/from16 p2, v6

    const/4 v15, -0x1

    invoke-virtual {v1, v13}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Landroidx/constraintlayout/widget/b$b;->k0:Ljava/lang/String;

    goto/16 :goto_5ea

    :pswitch_6f8
    move/from16 p2, v6

    const/4 v15, -0x1

    iget v6, v4, Landroidx/constraintlayout/widget/b$c;->c:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    iput v6, v4, Landroidx/constraintlayout/widget/b$c;->c:I

    goto/16 :goto_5ea

    :pswitch_705
    move/from16 p2, v6

    const/4 v15, -0x1

    iget-boolean v6, v5, Landroidx/constraintlayout/widget/b$b;->n0:Z

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v6

    iput-boolean v6, v5, Landroidx/constraintlayout/widget/b$b;->n0:Z

    goto/16 :goto_5ea

    :pswitch_712
    move/from16 p2, v6

    const/4 v15, -0x1

    invoke-virtual {v1, v13}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Landroidx/constraintlayout/widget/b$b;->j0:Ljava/lang/String;

    goto/16 :goto_5ea

    :pswitch_71d
    move/from16 p2, v6

    const/4 v15, -0x1

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->g0:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->g0:I

    goto/16 :goto_5ea

    :pswitch_72a
    move/from16 p2, v6

    const/4 v15, -0x1

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->f0:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->f0:I

    goto/16 :goto_5ea

    :pswitch_737
    move/from16 p2, v6

    const/4 v15, -0x1

    invoke-static {v8, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_5ea

    :pswitch_73f
    move/from16 p2, v6

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v15, -0x1

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v13

    iput v13, v5, Landroidx/constraintlayout/widget/b$b;->e0:F

    goto/16 :goto_5ea

    :pswitch_74c
    move/from16 p2, v6

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v15, -0x1

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v13

    iput v13, v5, Landroidx/constraintlayout/widget/b$b;->d0:F

    goto/16 :goto_5ea

    :pswitch_759
    move/from16 p2, v6

    const/4 v15, -0x1

    iget v6, v2, Landroidx/constraintlayout/widget/b$d;->d:F

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v6

    iput v6, v2, Landroidx/constraintlayout/widget/b$d;->d:F

    goto/16 :goto_5ea

    :pswitch_766
    move/from16 p2, v6

    const/4 v15, -0x1

    iget v6, v4, Landroidx/constraintlayout/widget/b$c;->e:F

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v6

    iput v6, v4, Landroidx/constraintlayout/widget/b$c;->e:F

    goto/16 :goto_5ea

    :pswitch_773
    move/from16 p2, v6

    const/4 v6, 0x0

    const/4 v15, -0x1

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getInt(II)I

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto/16 :goto_5ea

    :pswitch_77f
    move/from16 p2, v6

    const/4 v6, 0x0

    invoke-virtual {v1, v13}, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;

    move-result-object v15

    iget v15, v15, Landroid/util/TypedValue;->type:I

    const/4 v6, 0x3

    if-ne v15, v6, :cond_793

    invoke-virtual {v1, v13}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto/16 :goto_5ea

    :cond_793
    const/4 v15, 0x0

    invoke-virtual {v1, v13, v15}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v13

    aget-object v13, v17, v13

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto/16 :goto_ada

    :pswitch_79f
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v4, Landroidx/constraintlayout/widget/b$c;->a:I

    invoke-static {v1, v13, v6}, Landroidx/constraintlayout/widget/b;->f(Landroid/content/res/TypedArray;II)I

    move-result v6

    iput v6, v4, Landroidx/constraintlayout/widget/b$c;->a:I

    goto/16 :goto_ada

    :pswitch_7ac
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->B:F

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->B:F

    goto/16 :goto_ada

    :pswitch_7b9
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->A:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->A:I

    goto/16 :goto_ada

    :pswitch_7c6
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->z:I

    invoke-static {v1, v13, v6}, Landroidx/constraintlayout/widget/b;->f(Landroid/content/res/TypedArray;II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->z:I

    goto/16 :goto_ada

    :pswitch_7d3
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v3, Landroidx/constraintlayout/widget/b$e;->a:F

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v6

    iput v6, v3, Landroidx/constraintlayout/widget/b$e;->a:F

    goto/16 :goto_ada

    :pswitch_7e0
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->c0:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->c0:I

    goto/16 :goto_ada

    :pswitch_7ed
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->b0:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->b0:I

    goto/16 :goto_ada

    :pswitch_7fa
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->a0:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->a0:I

    goto/16 :goto_ada

    :pswitch_807
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->Z:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->Z:I

    goto/16 :goto_ada

    :pswitch_814
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->Y:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->Y:I

    goto/16 :goto_ada

    :pswitch_821
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->X:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->X:I

    goto/16 :goto_ada

    :pswitch_82e
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v3, Landroidx/constraintlayout/widget/b$e;->k:F

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v6

    iput v6, v3, Landroidx/constraintlayout/widget/b$e;->k:F

    goto/16 :goto_ada

    :pswitch_83b
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v3, Landroidx/constraintlayout/widget/b$e;->j:F

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v6

    iput v6, v3, Landroidx/constraintlayout/widget/b$e;->j:F

    goto/16 :goto_ada

    :pswitch_848
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v3, Landroidx/constraintlayout/widget/b$e;->i:F

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v6

    iput v6, v3, Landroidx/constraintlayout/widget/b$e;->i:F

    goto/16 :goto_ada

    :pswitch_855
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v3, Landroidx/constraintlayout/widget/b$e;->g:F

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v6

    iput v6, v3, Landroidx/constraintlayout/widget/b$e;->g:F

    goto/16 :goto_ada

    :pswitch_862
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v3, Landroidx/constraintlayout/widget/b$e;->f:F

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v6

    iput v6, v3, Landroidx/constraintlayout/widget/b$e;->f:F

    goto/16 :goto_ada

    :pswitch_86f
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v3, Landroidx/constraintlayout/widget/b$e;->e:F

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v6

    iput v6, v3, Landroidx/constraintlayout/widget/b$e;->e:F

    goto/16 :goto_ada

    :pswitch_87c
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v3, Landroidx/constraintlayout/widget/b$e;->d:F

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v6

    iput v6, v3, Landroidx/constraintlayout/widget/b$e;->d:F

    goto/16 :goto_ada

    :pswitch_889
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v3, Landroidx/constraintlayout/widget/b$e;->c:F

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v6

    iput v6, v3, Landroidx/constraintlayout/widget/b$e;->c:F

    goto/16 :goto_ada

    :pswitch_896
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v3, Landroidx/constraintlayout/widget/b$e;->b:F

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v6

    iput v6, v3, Landroidx/constraintlayout/widget/b$e;->b:F

    goto/16 :goto_ada

    :pswitch_8a3
    move/from16 p2, v6

    const/4 v6, 0x1

    const/4 v15, 0x0

    iput-boolean v6, v3, Landroidx/constraintlayout/widget/b$e;->l:Z

    iget v6, v3, Landroidx/constraintlayout/widget/b$e;->m:F

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v6

    iput v6, v3, Landroidx/constraintlayout/widget/b$e;->m:F

    goto/16 :goto_ada

    :pswitch_8b3
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v2, Landroidx/constraintlayout/widget/b$d;->c:F

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v6

    iput v6, v2, Landroidx/constraintlayout/widget/b$d;->c:F

    goto/16 :goto_ada

    :pswitch_8c0
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->W:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->W:I

    goto/16 :goto_ada

    :pswitch_8cd
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->V:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->V:I

    goto/16 :goto_ada

    :pswitch_8da
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->T:F

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->T:F

    goto/16 :goto_ada

    :pswitch_8e7
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->U:F

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->U:F

    goto/16 :goto_ada

    :pswitch_8f4
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v0, Landroidx/constraintlayout/widget/b$a;->a:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v6

    iput v6, v0, Landroidx/constraintlayout/widget/b$a;->a:I

    goto/16 :goto_ada

    :pswitch_901
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->x:F

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->x:F

    goto/16 :goto_ada

    :pswitch_90e
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->l:I

    invoke-static {v1, v13, v6}, Landroidx/constraintlayout/widget/b;->f(Landroid/content/res/TypedArray;II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->l:I

    goto/16 :goto_ada

    :pswitch_91b
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->m:I

    invoke-static {v1, v13, v6}, Landroidx/constraintlayout/widget/b;->f(Landroid/content/res/TypedArray;II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->m:I

    goto/16 :goto_ada

    :pswitch_928
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->H:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->H:I

    goto/16 :goto_ada

    :pswitch_935
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->t:I

    invoke-static {v1, v13, v6}, Landroidx/constraintlayout/widget/b;->f(Landroid/content/res/TypedArray;II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->t:I

    goto/16 :goto_ada

    :pswitch_942
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->s:I

    invoke-static {v1, v13, v6}, Landroidx/constraintlayout/widget/b;->f(Landroid/content/res/TypedArray;II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->s:I

    goto/16 :goto_ada

    :pswitch_94f
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->K:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->K:I

    goto/16 :goto_ada

    :pswitch_95c
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->k:I

    invoke-static {v1, v13, v6}, Landroidx/constraintlayout/widget/b;->f(Landroid/content/res/TypedArray;II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->k:I

    goto/16 :goto_ada

    :pswitch_969
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->j:I

    invoke-static {v1, v13, v6}, Landroidx/constraintlayout/widget/b;->f(Landroid/content/res/TypedArray;II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->j:I

    goto/16 :goto_ada

    :pswitch_976
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->G:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->G:I

    goto/16 :goto_ada

    :pswitch_983
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->E:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->E:I

    goto/16 :goto_ada

    :pswitch_990
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->i:I

    invoke-static {v1, v13, v6}, Landroidx/constraintlayout/widget/b;->f(Landroid/content/res/TypedArray;II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->i:I

    goto/16 :goto_ada

    :pswitch_99d
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->h:I

    invoke-static {v1, v13, v6}, Landroidx/constraintlayout/widget/b;->f(Landroid/content/res/TypedArray;II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->h:I

    goto/16 :goto_ada

    :pswitch_9aa
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->F:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->F:I

    goto/16 :goto_ada

    :pswitch_9b7
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->b:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getLayoutDimension(II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->b:I

    goto/16 :goto_ada

    :pswitch_9c4
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v2, Landroidx/constraintlayout/widget/b$d;->a:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    iput v6, v2, Landroidx/constraintlayout/widget/b$d;->a:I

    aget v6, v16, v6

    iput v6, v2, Landroidx/constraintlayout/widget/b$d;->a:I

    goto/16 :goto_ada

    :pswitch_9d5
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->c:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getLayoutDimension(II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->c:I

    goto/16 :goto_ada

    :pswitch_9e2
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->w:F

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->w:F

    goto/16 :goto_ada

    :pswitch_9ef
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->f:F

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->f:F

    goto/16 :goto_ada

    :pswitch_9fc
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->e:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->e:I

    goto/16 :goto_ada

    :pswitch_a09
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->d:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->d:I

    goto/16 :goto_ada

    :pswitch_a16
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->N:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->N:I

    goto/16 :goto_ada

    :pswitch_a23
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->R:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->R:I

    goto/16 :goto_ada

    :pswitch_a30
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->O:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->O:I

    goto/16 :goto_ada

    :pswitch_a3d
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->M:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->M:I

    goto/16 :goto_ada

    :pswitch_a4a
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->Q:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->Q:I

    goto/16 :goto_ada

    :pswitch_a57
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->P:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->P:I

    goto/16 :goto_ada

    :pswitch_a64
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->u:I

    invoke-static {v1, v13, v6}, Landroidx/constraintlayout/widget/b;->f(Landroid/content/res/TypedArray;II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->u:I

    goto/16 :goto_ada

    :pswitch_a71
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->v:I

    invoke-static {v1, v13, v6}, Landroidx/constraintlayout/widget/b;->f(Landroid/content/res/TypedArray;II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->v:I

    goto :goto_ada

    :pswitch_a7d
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->J:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->J:I

    goto :goto_ada

    :pswitch_a89
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->D:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->D:I

    goto :goto_ada

    :pswitch_a95
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->C:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->C:I

    goto :goto_ada

    :pswitch_aa1
    move/from16 p2, v6

    const/4 v15, 0x0

    invoke-virtual {v1, v13}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Landroidx/constraintlayout/widget/b$b;->y:Ljava/lang/String;

    goto :goto_ada

    :pswitch_aab
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->n:I

    invoke-static {v1, v13, v6}, Landroidx/constraintlayout/widget/b;->f(Landroid/content/res/TypedArray;II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->n:I

    goto :goto_ada

    :pswitch_ab7
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->o:I

    invoke-static {v1, v13, v6}, Landroidx/constraintlayout/widget/b;->f(Landroid/content/res/TypedArray;II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->o:I

    goto :goto_ada

    :pswitch_ac3
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->I:I

    invoke-virtual {v1, v13, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->I:I

    goto :goto_ada

    :pswitch_acf
    move/from16 p2, v6

    const/4 v15, 0x0

    iget v6, v5, Landroidx/constraintlayout/widget/b$b;->p:I

    invoke-static {v1, v13, v6}, Landroidx/constraintlayout/widget/b;->f(Landroid/content/res/TypedArray;II)I

    move-result v6

    iput v6, v5, Landroidx/constraintlayout/widget/b$b;->p:I

    :goto_ada
    add-int/lit8 v9, v9, 0x1

    move/from16 v6, p2

    goto/16 :goto_5a5

    :cond_ae0
    iget-object v2, v5, Landroidx/constraintlayout/widget/b$b;->j0:Ljava/lang/String;

    if-eqz v2, :cond_ae7

    const/4 v2, 0x0

    iput-object v2, v5, Landroidx/constraintlayout/widget/b$b;->i0:[I

    :cond_ae7
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    return-object v0

    nop

    :pswitch_data_aec
    .packed-switch 0x2
        :pswitch_586
        :pswitch_5b
        :pswitch_5b
        :pswitch_57b
        :pswitch_56e
        :pswitch_561
        :pswitch_553
        :pswitch_5b
        :pswitch_5b
        :pswitch_545
        :pswitch_537
        :pswitch_529
        :pswitch_51a
        :pswitch_50b
        :pswitch_4fc
        :pswitch_4ed
        :pswitch_4de
        :pswitch_4cf
        :pswitch_4c0
        :pswitch_4b1
        :pswitch_4a0
        :pswitch_491
        :pswitch_482
        :pswitch_5b
        :pswitch_5b
        :pswitch_473
        :pswitch_464
        :pswitch_5b
        :pswitch_5b
        :pswitch_455
        :pswitch_5b
        :pswitch_5b
        :pswitch_446
        :pswitch_5b
        :pswitch_5b
        :pswitch_437
        :pswitch_426
        :pswitch_417
        :pswitch_408
        :pswitch_3f9
        :pswitch_3ea
        :pswitch_3db
        :pswitch_3c8
        :pswitch_3b9
        :pswitch_3aa
        :pswitch_39b
        :pswitch_38c
        :pswitch_37d
        :pswitch_36e
        :pswitch_35f
        :pswitch_350
        :pswitch_341
        :pswitch_332
        :pswitch_323
        :pswitch_314
        :pswitch_305
        :pswitch_2f6
        :pswitch_2e7
        :pswitch_2d8
        :pswitch_5b
        :pswitch_2c9
        :pswitch_2ba
        :pswitch_2ab
        :pswitch_286
        :pswitch_278
        :pswitch_269
        :pswitch_25a
        :pswitch_24b
        :pswitch_23c
        :pswitch_235
        :pswitch_226
        :pswitch_217
        :pswitch_20a
        :pswitch_1fb
        :pswitch_1ec
        :pswitch_1df
        :pswitch_1d0
        :pswitch_1c1
        :pswitch_1b2
        :pswitch_1a3
        :pswitch_194
        :pswitch_185
        :pswitch_176
        :pswitch_167
        :pswitch_105
        :pswitch_e4
        :pswitch_5b
        :pswitch_5b
        :pswitch_5b
        :pswitch_5b
        :pswitch_5b
        :pswitch_d5
        :pswitch_c6
        :pswitch_be
        :pswitch_b6
        :pswitch_a7
        :pswitch_8b
        :pswitch_7c
    .end packed-switch

    :pswitch_data_bb4
    .packed-switch 0x1
        :pswitch_acf
        :pswitch_ac3
        :pswitch_ab7
        :pswitch_aab
        :pswitch_aa1
        :pswitch_a95
        :pswitch_a89
        :pswitch_a7d
        :pswitch_a71
        :pswitch_a64
        :pswitch_a57
        :pswitch_a4a
        :pswitch_a3d
        :pswitch_a30
        :pswitch_a23
        :pswitch_a16
        :pswitch_a09
        :pswitch_9fc
        :pswitch_9ef
        :pswitch_9e2
        :pswitch_9d5
        :pswitch_9c4
        :pswitch_9b7
        :pswitch_9aa
        :pswitch_99d
        :pswitch_990
        :pswitch_983
        :pswitch_976
        :pswitch_969
        :pswitch_95c
        :pswitch_94f
        :pswitch_942
        :pswitch_935
        :pswitch_928
        :pswitch_91b
        :pswitch_90e
        :pswitch_901
        :pswitch_8f4
        :pswitch_8e7
        :pswitch_8da
        :pswitch_8cd
        :pswitch_8c0
        :pswitch_8b3
        :pswitch_8a3
        :pswitch_896
        :pswitch_889
        :pswitch_87c
        :pswitch_86f
        :pswitch_862
        :pswitch_855
        :pswitch_848
        :pswitch_83b
        :pswitch_82e
        :pswitch_821
        :pswitch_814
        :pswitch_807
        :pswitch_7fa
        :pswitch_7ed
        :pswitch_7e0
        :pswitch_7d3
        :pswitch_7c6
        :pswitch_7b9
        :pswitch_7ac
        :pswitch_79f
        :pswitch_77f
        :pswitch_773
        :pswitch_766
        :pswitch_759
        :pswitch_74c
        :pswitch_73f
        :pswitch_737
        :pswitch_72a
        :pswitch_71d
        :pswitch_712
        :pswitch_705
        :pswitch_6f8
        :pswitch_6ed
        :pswitch_6e0
        :pswitch_6d3
        :pswitch_6c6
        :pswitch_6b9
        :pswitch_6ac
        :pswitch_69f
        :pswitch_692
        :pswitch_685
        :pswitch_652
        :pswitch_632
        :pswitch_5c9
        :pswitch_5c9
        :pswitch_5c9
        :pswitch_627
        :pswitch_61c
        :pswitch_611
        :pswitch_606
        :pswitch_5ff
        :pswitch_5f8
        :pswitch_5ed
    .end packed-switch
.end method

.method public static f(Landroid/content/res/TypedArray;II)I
    .registers 4

    invoke-virtual {p0, p1, p2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    const/4 v0, -0x1

    if-ne p2, v0, :cond_c

    invoke-virtual {p0, p1, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p0

    return p0

    :cond_c
    return p2
.end method

.method public static g(Ljava/lang/Object;Landroid/content/res/TypedArray;II)V
    .registers 11

    if-nez p0, :cond_4

    goto/16 :goto_170

    :cond_4
    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;

    move-result-object v0

    iget v0, v0, Landroid/util/TypedValue;->type:I

    const/4 v1, 0x3

    const/4 v2, 0x1

    const/16 v3, 0x17

    const/16 v4, 0x15

    const/4 v5, 0x5

    const/4 v6, 0x0

    if-eq v0, v1, :cond_6f

    if-eq v0, v5, :cond_2c

    invoke-virtual {p1, p2, v6}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    const/4 p2, -0x4

    const/4 v0, -0x2

    if-eq p1, p2, :cond_2a

    const/4 p2, -0x3

    if-eq p1, p2, :cond_26

    if-eq p1, v0, :cond_28

    const/4 p2, -0x1

    if-eq p1, p2, :cond_28

    :cond_26
    :goto_26
    const/4 v2, 0x0

    goto :goto_31

    :cond_28
    :goto_28
    move v6, p1

    goto :goto_26

    :cond_2a
    const/4 v6, -0x2

    goto :goto_31

    :cond_2c
    invoke-virtual {p1, p2, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    goto :goto_28

    :goto_31
    instance-of p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;

    if-eqz p1, :cond_43

    check-cast p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;

    if-nez p3, :cond_3e

    iput v6, p0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    iput-boolean v2, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->W:Z

    return-void

    :cond_3e
    iput v6, p0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    iput-boolean v2, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->X:Z

    return-void

    :cond_43
    instance-of p1, p0, Landroidx/constraintlayout/widget/b$b;

    if-eqz p1, :cond_55

    check-cast p0, Landroidx/constraintlayout/widget/b$b;

    if-nez p3, :cond_50

    iput v6, p0, Landroidx/constraintlayout/widget/b$b;->b:I

    iput-boolean v2, p0, Landroidx/constraintlayout/widget/b$b;->l0:Z

    return-void

    :cond_50
    iput v6, p0, Landroidx/constraintlayout/widget/b$b;->c:I

    iput-boolean v2, p0, Landroidx/constraintlayout/widget/b$b;->m0:Z

    return-void

    :cond_55
    instance-of p1, p0, Landroidx/constraintlayout/widget/b$a$a;

    if-eqz p1, :cond_170

    check-cast p0, Landroidx/constraintlayout/widget/b$a$a;

    if-nez p3, :cond_66

    invoke-virtual {p0, v3, v6}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    const/16 p1, 0x50

    invoke-virtual {p0, p1, v2}, Landroidx/constraintlayout/widget/b$a$a;->d(IZ)V

    return-void

    :cond_66
    invoke-virtual {p0, v4, v6}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    const/16 p1, 0x51

    invoke-virtual {p0, p1, v2}, Landroidx/constraintlayout/widget/b$a$a;->d(IZ)V

    return-void

    :cond_6f
    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_77

    goto/16 :goto_170

    :cond_77
    const/16 p2, 0x3d

    invoke-virtual {p1, p2}, Ljava/lang/String;->indexOf(I)I

    move-result p2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez p2, :cond_170

    sub-int/2addr v0, v2

    if-ge p2, v0, :cond_170

    invoke-virtual {p1, v6, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    add-int/2addr p2, v2

    invoke-virtual {p1, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_170

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ratio"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c9

    instance-of p2, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;

    if-eqz p2, :cond_b6

    check-cast p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;

    if-nez p3, :cond_b0

    iput v6, p0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    goto :goto_b2

    :cond_b0
    iput v6, p0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    :goto_b2
    invoke-static {p0, p1}, Landroidx/constraintlayout/widget/b;->h(Landroidx/constraintlayout/widget/ConstraintLayout$a;Ljava/lang/String;)V

    return-void

    :cond_b6
    instance-of p2, p0, Landroidx/constraintlayout/widget/b$b;

    if-eqz p2, :cond_bf

    check-cast p0, Landroidx/constraintlayout/widget/b$b;

    iput-object p1, p0, Landroidx/constraintlayout/widget/b$b;->y:Ljava/lang/String;

    return-void

    :cond_bf
    instance-of p2, p0, Landroidx/constraintlayout/widget/b$a$a;

    if-eqz p2, :cond_170

    check-cast p0, Landroidx/constraintlayout/widget/b$a$a;

    invoke-virtual {p0, v5, p1}, Landroidx/constraintlayout/widget/b$a$a;->c(ILjava/lang/String;)V

    return-void

    :cond_c9
    const-string v0, "weight"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_113

    :try_start_d1
    invoke-static {p1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p1

    instance-of p2, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;

    if-eqz p2, :cond_e7

    check-cast p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;

    if-nez p3, :cond_e2

    iput v6, p0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->H:F

    return-void

    :cond_e2
    iput v6, p0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->I:F

    return-void

    :cond_e7
    instance-of p2, p0, Landroidx/constraintlayout/widget/b$b;

    if-eqz p2, :cond_f9

    check-cast p0, Landroidx/constraintlayout/widget/b$b;

    if-nez p3, :cond_f4

    iput v6, p0, Landroidx/constraintlayout/widget/b$b;->b:I

    iput p1, p0, Landroidx/constraintlayout/widget/b$b;->U:F

    return-void

    :cond_f4
    iput v6, p0, Landroidx/constraintlayout/widget/b$b;->c:I

    iput p1, p0, Landroidx/constraintlayout/widget/b$b;->T:F

    return-void

    :cond_f9
    instance-of p2, p0, Landroidx/constraintlayout/widget/b$a$a;

    if-eqz p2, :cond_170

    check-cast p0, Landroidx/constraintlayout/widget/b$a$a;

    if-nez p3, :cond_10a

    invoke-virtual {p0, v3, v6}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    const/16 p2, 0x27

    invoke-virtual {p0, p2, p1}, Landroidx/constraintlayout/widget/b$a$a;->a(IF)V

    return-void

    :cond_10a
    invoke-virtual {p0, v4, v6}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    const/16 p2, 0x28

    invoke-virtual {p0, p2, p1}, Landroidx/constraintlayout/widget/b$a$a;->a(IF)V
    :try_end_112
    .catch Ljava/lang/NumberFormatException; {:try_start_d1 .. :try_end_112} :catch_170

    return-void

    :cond_113
    const-string v0, "parent"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_170

    :try_start_11b
    invoke-static {p1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p1

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-static {p2, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 p2, 0x0

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    instance-of p2, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;

    const/4 v0, 0x2

    if-eqz p2, :cond_141

    check-cast p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;

    if-nez p3, :cond_13a

    iput v6, p0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->R:F

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->L:I

    return-void

    :cond_13a
    iput v6, p0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->S:F

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->M:I

    return-void

    :cond_141
    instance-of p2, p0, Landroidx/constraintlayout/widget/b$b;

    if-eqz p2, :cond_157

    check-cast p0, Landroidx/constraintlayout/widget/b$b;

    if-nez p3, :cond_150

    iput v6, p0, Landroidx/constraintlayout/widget/b$b;->b:I

    iput p1, p0, Landroidx/constraintlayout/widget/b$b;->d0:F

    iput v0, p0, Landroidx/constraintlayout/widget/b$b;->X:I

    return-void

    :cond_150
    iput v6, p0, Landroidx/constraintlayout/widget/b$b;->c:I

    iput p1, p0, Landroidx/constraintlayout/widget/b$b;->e0:F

    iput v0, p0, Landroidx/constraintlayout/widget/b$b;->Y:I

    return-void

    :cond_157
    instance-of p1, p0, Landroidx/constraintlayout/widget/b$a$a;

    if-eqz p1, :cond_170

    check-cast p0, Landroidx/constraintlayout/widget/b$a$a;

    if-nez p3, :cond_168

    invoke-virtual {p0, v3, v6}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    const/16 p1, 0x36

    invoke-virtual {p0, p1, v0}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    return-void

    :cond_168
    invoke-virtual {p0, v4, v6}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V

    const/16 p1, 0x37

    invoke-virtual {p0, p1, v0}, Landroidx/constraintlayout/widget/b$a$a;->b(II)V
    :try_end_170
    .catch Ljava/lang/NumberFormatException; {:try_start_11b .. :try_end_170} :catch_170

    :catch_170
    :cond_170
    :goto_170
    return-void
.end method

.method public static h(Landroidx/constraintlayout/widget/ConstraintLayout$a;Ljava/lang/String;)V
    .registers 9

    if-eqz p1, :cond_7a

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x2c

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, -0x1

    if-lez v1, :cond_30

    add-int/lit8 v5, v0, -0x1

    if-ge v1, v5, :cond_30

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    const-string v6, "W"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_22

    goto :goto_2d

    :cond_22
    const-string v2, "H"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2c

    const/4 v2, 0x1

    goto :goto_2d

    :cond_2c
    const/4 v2, -0x1

    :goto_2d
    add-int/2addr v1, v3

    move v4, v2

    move v2, v1

    :cond_30
    const/16 v1, 0x3a

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-ltz v1, :cond_6d

    sub-int/2addr v0, v3

    if-ge v1, v0, :cond_6d

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    add-int/2addr v1, v3

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_7a

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_7a

    :try_start_50
    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    const/4 v2, 0x0

    cmpl-float v5, v0, v2

    if-lez v5, :cond_7a

    cmpl-float v2, v1, v2

    if-lez v2, :cond_7a

    if-ne v4, v3, :cond_68

    div-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    goto :goto_7a

    :cond_68
    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F
    :try_end_6c
    .catch Ljava/lang/NumberFormatException; {:try_start_50 .. :try_end_6c} :catch_7a

    goto :goto_7a

    :cond_6d
    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_7a

    :try_start_77
    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F
    :try_end_7a
    .catch Ljava/lang/NumberFormatException; {:try_start_77 .. :try_end_7a} :catch_7a

    :catch_7a
    :cond_7a
    :goto_7a
    iput-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->G:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a(Landroidx/constraintlayout/widget/ConstraintLayout;)V
    .registers 26

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    new-instance v4, Ljava/util/HashSet;

    iget-object v5, v1, Landroidx/constraintlayout/widget/b;->c:Ljava/util/HashMap;

    invoke-virtual {v5}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-direct {v4, v0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    const/4 v7, 0x0

    :goto_14
    const/4 v8, 0x1

    if-ge v7, v3, :cond_330

    invoke-virtual {v2, v7}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9}, Landroid/view/View;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v5, v10}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    const-string v11, "ConstraintSet"

    if-nez v10, :cond_57

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v8, "id unknown "

    invoke-direct {v0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :try_start_32
    invoke-virtual {v9}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v9}, Landroid/view/View;->getId()I

    move-result v9

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v8
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_32 .. :try_end_42} :catch_43

    goto :goto_45

    :catch_43
    const-string v8, "UNKNOWN"

    :goto_45
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_4f
    move-object/from16 v19, v4

    move/from16 v20, v7

    const/16 v16, 0x0

    goto/16 :goto_328

    :cond_57
    iget-boolean v10, v1, Landroidx/constraintlayout/widget/b;->b:Z

    const/4 v12, -0x1

    if-eqz v10, :cond_67

    if-eq v0, v12, :cond_5f

    goto :goto_67

    :cond_5f
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v2, "All children of ConstraintLayout must have ids to use ConstraintSet"

    invoke-direct {v0, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_67
    :goto_67
    if-ne v0, v12, :cond_6a

    :goto_69
    goto :goto_4f

    :cond_6a
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v5, v10}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_311

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v4, v10}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v5, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroidx/constraintlayout/widget/b$a;

    if-nez v10, :cond_88

    goto :goto_69

    :cond_88
    iget-object v11, v10, Landroidx/constraintlayout/widget/b$a;->b:Landroidx/constraintlayout/widget/b$d;

    iget-object v13, v10, Landroidx/constraintlayout/widget/b$a;->d:Landroidx/constraintlayout/widget/b$b;

    iget-object v14, v10, Landroidx/constraintlayout/widget/b$a;->e:Landroidx/constraintlayout/widget/b$e;

    instance-of v15, v9, Landroidx/constraintlayout/widget/Barrier;

    if-eqz v15, :cond_be

    iput v8, v13, Landroidx/constraintlayout/widget/b$b;->h0:I

    move-object v15, v9

    check-cast v15, Landroidx/constraintlayout/widget/Barrier;

    invoke-virtual {v15, v0}, Landroid/view/View;->setId(I)V

    iget v0, v13, Landroidx/constraintlayout/widget/b$b;->f0:I

    invoke-virtual {v15, v0}, Landroidx/constraintlayout/widget/Barrier;->setType(I)V

    iget v0, v13, Landroidx/constraintlayout/widget/b$b;->g0:I

    invoke-virtual {v15, v0}, Landroidx/constraintlayout/widget/Barrier;->setMargin(I)V

    iget-boolean v0, v13, Landroidx/constraintlayout/widget/b$b;->n0:Z

    invoke-virtual {v15, v0}, Landroidx/constraintlayout/widget/Barrier;->setAllowsGoneWidget(Z)V

    iget-object v0, v13, Landroidx/constraintlayout/widget/b$b;->i0:[I

    if-eqz v0, :cond_b1

    invoke-virtual {v15, v0}, Landroidx/constraintlayout/widget/ConstraintHelper;->setReferencedIds([I)V

    goto :goto_be

    :cond_b1
    iget-object v0, v13, Landroidx/constraintlayout/widget/b$b;->j0:Ljava/lang/String;

    if-eqz v0, :cond_be

    invoke-static {v15, v0}, Landroidx/constraintlayout/widget/b;->c(Landroidx/constraintlayout/widget/Barrier;Ljava/lang/String;)[I

    move-result-object v0

    iput-object v0, v13, Landroidx/constraintlayout/widget/b$b;->i0:[I

    invoke-virtual {v15, v0}, Landroidx/constraintlayout/widget/ConstraintHelper;->setReferencedIds([I)V

    :cond_be
    :goto_be
    invoke-virtual {v9}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Landroidx/constraintlayout/widget/ConstraintLayout$a;

    invoke-virtual {v13}, Landroidx/constraintlayout/widget/ConstraintLayout$a;->a()V

    invoke-virtual {v10, v13}, Landroidx/constraintlayout/widget/b$a;->a(Landroidx/constraintlayout/widget/ConstraintLayout$a;)V

    iget-object v10, v10, Landroidx/constraintlayout/widget/b$a;->f:Ljava/util/HashMap;

    const-string v15, "\" not found on "

    const/16 v16, 0x0

    const-string v6, " Custom Attribute \""

    const-string v12, "TransitionLayout"

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v10}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :goto_e1
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_25c

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v10, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/constraintlayout/widget/a;

    move-object/from16 v19, v4

    iget-boolean v4, v0, Landroidx/constraintlayout/widget/a;->a:Z

    if-nez v4, :cond_103

    const-string v4, "set"

    invoke-static {v4, v1}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :goto_100
    move/from16 v20, v7

    goto :goto_105

    :cond_103
    move-object v4, v1

    goto :goto_100

    :goto_105
    :try_start_105
    iget-object v7, v0, Landroidx/constraintlayout/widget/a;->c:Landroidx/constraintlayout/widget/a$a;

    invoke-virtual {v7}, Ljava/lang/Enum;->ordinal()I

    move-result v7
    :try_end_10b
    .catch Ljava/lang/NoSuchMethodException; {:try_start_105 .. :try_end_10b} :catch_20d
    .catch Ljava/lang/IllegalAccessException; {:try_start_105 .. :try_end_10b} :catch_209
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_105 .. :try_end_10b} :catch_205

    sget-object v21, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    sget-object v22, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    packed-switch v7, :pswitch_data_3ca

    move-object/from16 v23, v10

    goto/16 :goto_252

    :pswitch_116
    move-object/from16 v23, v10

    const/4 v7, 0x1

    :try_start_119
    new-array v10, v7, [Ljava/lang/Class;

    aput-object v22, v10, v16

    invoke-virtual {v8, v4, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v10

    iget v0, v0, Landroidx/constraintlayout/widget/a;->d:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object/from16 v21, v0

    new-array v0, v7, [Ljava/lang/Object;

    aput-object v21, v0, v16

    invoke-virtual {v10, v9, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_252

    :catch_132
    move-exception v0

    goto/16 :goto_211

    :catch_135
    move-exception v0

    goto/16 :goto_224

    :catch_138
    move-exception v0

    goto/16 :goto_237

    :pswitch_13b
    move-object/from16 v23, v10

    const/4 v7, 0x1

    new-array v10, v7, [Ljava/lang/Class;

    aput-object v21, v10, v16

    invoke-virtual {v8, v4, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v10

    iget v0, v0, Landroidx/constraintlayout/widget/a;->e:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    move-object/from16 v21, v0

    new-array v0, v7, [Ljava/lang/Object;

    aput-object v21, v0, v16

    invoke-virtual {v10, v9, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_252

    :pswitch_157
    move-object/from16 v23, v10

    const/4 v7, 0x1

    new-array v10, v7, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v7, v10, v16

    invoke-virtual {v8, v4, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    iget-boolean v0, v0, Landroidx/constraintlayout/widget/a;->g:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    move-object/from16 v21, v0

    const/4 v10, 0x1

    new-array v0, v10, [Ljava/lang/Object;

    aput-object v21, v0, v16

    invoke-virtual {v7, v9, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_252

    :pswitch_176
    move-object/from16 v23, v10

    const/4 v7, 0x1

    new-array v10, v7, [Ljava/lang/Class;

    const-class v17, Ljava/lang/CharSequence;

    aput-object v17, v10, v16

    invoke-virtual {v8, v4, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v10

    iget-object v0, v0, Landroidx/constraintlayout/widget/a;->f:Ljava/lang/String;

    move-object/from16 v21, v0

    new-array v0, v7, [Ljava/lang/Object;

    aput-object v21, v0, v16

    invoke-virtual {v10, v9, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_252

    :pswitch_190
    move-object/from16 v23, v10

    const/4 v7, 0x1

    new-array v10, v7, [Ljava/lang/Class;

    const-class v7, Landroid/graphics/drawable/Drawable;

    aput-object v7, v10, v16

    invoke-virtual {v8, v4, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    new-instance v10, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v10}, Landroid/graphics/drawable/ColorDrawable;-><init>()V

    iget v0, v0, Landroidx/constraintlayout/widget/a;->h:I

    invoke-virtual {v10, v0}, Landroid/graphics/drawable/ColorDrawable;->setColor(I)V

    move-object/from16 v21, v10

    const/4 v10, 0x1

    new-array v0, v10, [Ljava/lang/Object;

    aput-object v21, v0, v16

    invoke-virtual {v7, v9, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_252

    :pswitch_1b3
    move-object/from16 v23, v10

    const/4 v7, 0x1

    new-array v10, v7, [Ljava/lang/Class;

    aput-object v22, v10, v16

    invoke-virtual {v8, v4, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v10

    iget v0, v0, Landroidx/constraintlayout/widget/a;->h:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object/from16 v21, v0

    new-array v0, v7, [Ljava/lang/Object;

    aput-object v21, v0, v16

    invoke-virtual {v10, v9, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_252

    :pswitch_1cf
    move-object/from16 v23, v10

    const/4 v7, 0x1

    new-array v10, v7, [Ljava/lang/Class;

    aput-object v21, v10, v16

    invoke-virtual {v8, v4, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v10

    iget v0, v0, Landroidx/constraintlayout/widget/a;->e:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    move-object/from16 v21, v0

    new-array v0, v7, [Ljava/lang/Object;

    aput-object v21, v0, v16

    invoke-virtual {v10, v9, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_252

    :pswitch_1ea
    move-object/from16 v23, v10

    const/4 v7, 0x1

    new-array v10, v7, [Ljava/lang/Class;

    aput-object v22, v10, v16

    invoke-virtual {v8, v4, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v10

    iget v0, v0, Landroidx/constraintlayout/widget/a;->d:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object/from16 v21, v0

    new-array v0, v7, [Ljava/lang/Object;

    aput-object v21, v0, v16

    invoke-virtual {v10, v9, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_204
    .catch Ljava/lang/NoSuchMethodException; {:try_start_119 .. :try_end_204} :catch_138
    .catch Ljava/lang/IllegalAccessException; {:try_start_119 .. :try_end_204} :catch_135
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_119 .. :try_end_204} :catch_132

    goto :goto_252

    :catch_205
    move-exception v0

    move-object/from16 v23, v10

    goto :goto_211

    :catch_209
    move-exception v0

    move-object/from16 v23, v10

    goto :goto_224

    :catch_20d
    move-exception v0

    move-object/from16 v23, v10

    goto :goto_237

    :goto_211
    invoke-static {v6, v1, v15}, Landroidx/appcompat/app/r;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v8}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v12, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_252

    :goto_224
    invoke-static {v6, v1, v15}, Landroidx/appcompat/app/r;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v8}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v12, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_252

    :goto_237
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " must have a method "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v12, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_252
    move-object/from16 v1, p0

    move-object/from16 v4, v19

    move/from16 v7, v20

    move-object/from16 v10, v23

    goto/16 :goto_e1

    :cond_25c
    move-object/from16 v19, v4

    move/from16 v20, v7

    invoke-virtual {v9, v13}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget v0, v11, Landroidx/constraintlayout/widget/b$d;->b:I

    if-nez v0, :cond_26c

    iget v0, v11, Landroidx/constraintlayout/widget/b$d;->a:I

    invoke-virtual {v9, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_26c
    iget v0, v11, Landroidx/constraintlayout/widget/b$d;->c:F

    invoke-virtual {v9, v0}, Landroid/view/View;->setAlpha(F)V

    iget v0, v14, Landroidx/constraintlayout/widget/b$e;->a:F

    invoke-virtual {v9, v0}, Landroid/view/View;->setRotation(F)V

    iget v0, v14, Landroidx/constraintlayout/widget/b$e;->b:F

    invoke-virtual {v9, v0}, Landroid/view/View;->setRotationX(F)V

    iget v0, v14, Landroidx/constraintlayout/widget/b$e;->c:F

    invoke-virtual {v9, v0}, Landroid/view/View;->setRotationY(F)V

    iget v0, v14, Landroidx/constraintlayout/widget/b$e;->d:F

    invoke-virtual {v9, v0}, Landroid/view/View;->setScaleX(F)V

    iget v0, v14, Landroidx/constraintlayout/widget/b$e;->e:F

    invoke-virtual {v9, v0}, Landroid/view/View;->setScaleY(F)V

    iget v0, v14, Landroidx/constraintlayout/widget/b$e;->h:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_2de

    invoke-virtual {v9}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    iget v1, v14, Landroidx/constraintlayout/widget/b$e;->h:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_2f8

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v4

    add-int/2addr v4, v1

    int-to-float v1, v4

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v1, v4

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v6

    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v0

    add-int/2addr v0, v6

    int-to-float v0, v0

    div-float/2addr v0, v4

    invoke-virtual {v9}, Landroid/view/View;->getRight()I

    move-result v4

    invoke-virtual {v9}, Landroid/view/View;->getLeft()I

    move-result v6

    sub-int/2addr v4, v6

    if-lez v4, :cond_2f8

    invoke-virtual {v9}, Landroid/view/View;->getBottom()I

    move-result v4

    invoke-virtual {v9}, Landroid/view/View;->getTop()I

    move-result v6

    sub-int/2addr v4, v6

    if-lez v4, :cond_2f8

    invoke-virtual {v9}, Landroid/view/View;->getLeft()I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v0, v4

    invoke-virtual {v9}, Landroid/view/View;->getTop()I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v1, v4

    invoke-virtual {v9, v0}, Landroid/view/View;->setPivotX(F)V

    invoke-virtual {v9, v1}, Landroid/view/View;->setPivotY(F)V

    goto :goto_2f8

    :cond_2de
    iget v0, v14, Landroidx/constraintlayout/widget/b$e;->f:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_2eb

    iget v0, v14, Landroidx/constraintlayout/widget/b$e;->f:F

    invoke-virtual {v9, v0}, Landroid/view/View;->setPivotX(F)V

    :cond_2eb
    iget v0, v14, Landroidx/constraintlayout/widget/b$e;->g:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_2f8

    iget v0, v14, Landroidx/constraintlayout/widget/b$e;->g:F

    invoke-virtual {v9, v0}, Landroid/view/View;->setPivotY(F)V

    :cond_2f8
    :goto_2f8
    iget v0, v14, Landroidx/constraintlayout/widget/b$e;->i:F

    invoke-virtual {v9, v0}, Landroid/view/View;->setTranslationX(F)V

    iget v0, v14, Landroidx/constraintlayout/widget/b$e;->j:F

    invoke-virtual {v9, v0}, Landroid/view/View;->setTranslationY(F)V

    iget v0, v14, Landroidx/constraintlayout/widget/b$e;->k:F

    invoke-virtual {v9, v0}, Landroid/view/View;->setTranslationZ(F)V

    iget-boolean v0, v14, Landroidx/constraintlayout/widget/b$e;->l:Z

    if-eqz v0, :cond_328

    iget v0, v14, Landroidx/constraintlayout/widget/b$e;->m:F

    invoke-virtual {v9, v0}, Landroid/view/View;->setElevation(F)V

    goto :goto_328

    :cond_311
    move-object/from16 v19, v4

    move/from16 v20, v7

    const/16 v16, 0x0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "WARNING NO CONSTRAINTS for view "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_328
    :goto_328
    add-int/lit8 v7, v20, 0x1

    move-object/from16 v1, p0

    move-object/from16 v4, v19

    goto/16 :goto_14

    :cond_330
    move-object/from16 v19, v4

    const/16 v16, 0x0

    invoke-virtual/range {v19 .. v19}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_338
    :goto_338
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3b6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v5, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/constraintlayout/widget/b$a;

    if-nez v4, :cond_34d

    goto :goto_338

    :cond_34d
    iget-object v6, v4, Landroidx/constraintlayout/widget/b$a;->d:Landroidx/constraintlayout/widget/b$b;

    iget v7, v6, Landroidx/constraintlayout/widget/b$b;->h0:I

    const/4 v8, -0x2

    const/4 v10, 0x1

    if-ne v7, v10, :cond_394

    new-instance v7, Landroidx/constraintlayout/widget/Barrier;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v7, v9}, Landroidx/constraintlayout/widget/Barrier;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v9

    invoke-virtual {v7, v9}, Landroid/view/View;->setId(I)V

    iget-object v9, v6, Landroidx/constraintlayout/widget/b$b;->i0:[I

    if-eqz v9, :cond_36d

    invoke-virtual {v7, v9}, Landroidx/constraintlayout/widget/ConstraintHelper;->setReferencedIds([I)V

    goto :goto_37a

    :cond_36d
    iget-object v9, v6, Landroidx/constraintlayout/widget/b$b;->j0:Ljava/lang/String;

    if-eqz v9, :cond_37a

    invoke-static {v7, v9}, Landroidx/constraintlayout/widget/b;->c(Landroidx/constraintlayout/widget/Barrier;Ljava/lang/String;)[I

    move-result-object v9

    iput-object v9, v6, Landroidx/constraintlayout/widget/b$b;->i0:[I

    invoke-virtual {v7, v9}, Landroidx/constraintlayout/widget/ConstraintHelper;->setReferencedIds([I)V

    :cond_37a
    :goto_37a
    iget v9, v6, Landroidx/constraintlayout/widget/b$b;->f0:I

    invoke-virtual {v7, v9}, Landroidx/constraintlayout/widget/Barrier;->setType(I)V

    iget v9, v6, Landroidx/constraintlayout/widget/b$b;->g0:I

    invoke-virtual {v7, v9}, Landroidx/constraintlayout/widget/Barrier;->setMargin(I)V

    sget-object v9, Landroidx/constraintlayout/widget/ConstraintLayout;->p:Landroidx/constraintlayout/widget/c;

    new-instance v9, Landroidx/constraintlayout/widget/ConstraintLayout$a;

    invoke-direct {v9, v8, v8}, Landroidx/constraintlayout/widget/ConstraintLayout$a;-><init>(II)V

    invoke-virtual {v7}, Landroidx/constraintlayout/widget/ConstraintHelper;->m()V

    invoke-virtual {v4, v9}, Landroidx/constraintlayout/widget/b$a;->a(Landroidx/constraintlayout/widget/ConstraintLayout$a;)V

    invoke-virtual {v2, v7, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_394
    iget-boolean v6, v6, Landroidx/constraintlayout/widget/b$b;->a:Z

    if-eqz v6, :cond_338

    new-instance v6, Landroidx/constraintlayout/widget/Guideline;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v6, v7}, Landroidx/constraintlayout/widget/Guideline;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v6, v1}, Landroid/view/View;->setId(I)V

    sget-object v1, Landroidx/constraintlayout/widget/ConstraintLayout;->p:Landroidx/constraintlayout/widget/c;

    new-instance v1, Landroidx/constraintlayout/widget/ConstraintLayout$a;

    invoke-direct {v1, v8, v8}, Landroidx/constraintlayout/widget/ConstraintLayout$a;-><init>(II)V

    invoke-virtual {v4, v1}, Landroidx/constraintlayout/widget/b$a;->a(Landroidx/constraintlayout/widget/ConstraintLayout$a;)V

    invoke-virtual {v2, v6, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_338

    :cond_3b6
    const/4 v6, 0x0

    :goto_3b7
    if-ge v6, v3, :cond_3c9

    invoke-virtual {v2, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Landroidx/constraintlayout/widget/ConstraintHelper;

    if-eqz v1, :cond_3c6

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintHelper;

    invoke-virtual {v0, v2}, Landroidx/constraintlayout/widget/ConstraintHelper;->f(Landroidx/constraintlayout/widget/ConstraintLayout;)V

    :cond_3c6
    add-int/lit8 v6, v6, 0x1

    goto :goto_3b7

    :cond_3c9
    return-void

    :pswitch_data_3ca
    .packed-switch 0x0
        :pswitch_1ea
        :pswitch_1cf
        :pswitch_1b3
        :pswitch_190
        :pswitch_176
        :pswitch_157
        :pswitch_13b
        :pswitch_116
    .end packed-switch
.end method

.method public final b(Landroidx/constraintlayout/widget/ConstraintLayout;)V
    .registers 23

    move-object/from16 v1, p0

    invoke-virtual/range {p1 .. p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    iget-object v3, v1, Landroidx/constraintlayout/widget/b;->c:Ljava/util/HashMap;

    invoke-virtual {v3}, Ljava/util/HashMap;->clear()V

    const/4 v0, 0x0

    const/4 v4, 0x0

    :goto_d
    if-ge v4, v2, :cond_1b1

    move-object/from16 v5, p1

    invoke-virtual {v5, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Landroidx/constraintlayout/widget/ConstraintLayout$a;

    invoke-virtual {v6}, Landroid/view/View;->getId()I

    move-result v8

    iget-boolean v0, v1, Landroidx/constraintlayout/widget/b;->b:Z

    if-eqz v0, :cond_30

    const/4 v0, -0x1

    if-eq v8, v0, :cond_28

    goto :goto_30

    :cond_28
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v2, "All children of ConstraintLayout must have ids to use ConstraintSet"

    invoke-direct {v0, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_30
    :goto_30
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_46

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v9, Landroidx/constraintlayout/widget/b$a;

    invoke-direct {v9}, Landroidx/constraintlayout/widget/b$a;-><init>()V

    invoke-virtual {v3, v0, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_46
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Landroidx/constraintlayout/widget/b$a;

    if-nez v9, :cond_5b

    move/from16 v16, v2

    move-object/from16 v17, v3

    move/from16 v18, v4

    goto/16 :goto_1a7

    :cond_5b
    iget-object v10, v9, Landroidx/constraintlayout/widget/b$a;->b:Landroidx/constraintlayout/widget/b$d;

    iget-object v11, v9, Landroidx/constraintlayout/widget/b$a;->d:Landroidx/constraintlayout/widget/b$b;

    iget-object v12, v9, Landroidx/constraintlayout/widget/b$a;->e:Landroidx/constraintlayout/widget/b$e;

    const-string v13, "\" not found on "

    const-string v14, " Custom Attribute \""

    const-string v15, "TransitionLayout"

    move/from16 v16, v2

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    move-object/from16 v17, v3

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    move/from16 v18, v4

    iget-object v4, v1, Landroidx/constraintlayout/widget/b;->a:Ljava/util/HashMap;

    invoke-virtual {v4}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v19

    :goto_80
    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_126

    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/constraintlayout/widget/a;

    move-object/from16 v20, v4

    :try_start_95
    const-string v4, "BackgroundColor"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_ba

    invoke-virtual {v6}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    check-cast v4, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {v4}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-instance v5, Landroidx/constraintlayout/widget/a;

    invoke-direct {v5, v0, v4}, Landroidx/constraintlayout/widget/a;-><init>(Landroidx/constraintlayout/widget/a;Ljava/lang/Object;)V

    invoke-virtual {v2, v1, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_11e

    :catch_b4
    move-exception v0

    goto :goto_dd

    :catch_b6
    move-exception v0

    goto :goto_f0

    :catch_b8
    move-exception v0

    goto :goto_103

    :cond_ba
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getMap"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    invoke-virtual {v4, v6, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    new-instance v5, Landroidx/constraintlayout/widget/a;

    invoke-direct {v5, v0, v4}, Landroidx/constraintlayout/widget/a;-><init>(Landroidx/constraintlayout/widget/a;Ljava/lang/Object;)V

    invoke-virtual {v2, v1, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_dc
    .catch Ljava/lang/NoSuchMethodException; {:try_start_95 .. :try_end_dc} :catch_b8
    .catch Ljava/lang/IllegalAccessException; {:try_start_95 .. :try_end_dc} :catch_b6
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_95 .. :try_end_dc} :catch_b4

    goto :goto_11e

    :goto_dd
    invoke-static {v14, v1, v13}, Landroidx/appcompat/app/r;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v15, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_11e

    :goto_f0
    invoke-static {v14, v1, v13}, Landroidx/appcompat/app/r;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v15, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_11e

    :goto_103
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " must have a method "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v15, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_11e
    move-object/from16 v1, p0

    move-object/from16 v5, p1

    move-object/from16 v4, v20

    goto/16 :goto_80

    :cond_126
    iput-object v2, v9, Landroidx/constraintlayout/widget/b$a;->f:Ljava/util/HashMap;

    invoke-virtual {v9, v8, v7}, Landroidx/constraintlayout/widget/b$a;->b(ILandroidx/constraintlayout/widget/ConstraintLayout$a;)V

    invoke-virtual {v6}, Landroid/view/View;->getVisibility()I

    move-result v0

    iput v0, v10, Landroidx/constraintlayout/widget/b$d;->a:I

    invoke-virtual {v6}, Landroid/view/View;->getAlpha()F

    move-result v0

    iput v0, v10, Landroidx/constraintlayout/widget/b$d;->c:F

    invoke-virtual {v6}, Landroid/view/View;->getRotation()F

    move-result v0

    iput v0, v12, Landroidx/constraintlayout/widget/b$e;->a:F

    invoke-virtual {v6}, Landroid/view/View;->getRotationX()F

    move-result v0

    iput v0, v12, Landroidx/constraintlayout/widget/b$e;->b:F

    invoke-virtual {v6}, Landroid/view/View;->getRotationY()F

    move-result v0

    iput v0, v12, Landroidx/constraintlayout/widget/b$e;->c:F

    invoke-virtual {v6}, Landroid/view/View;->getScaleX()F

    move-result v0

    iput v0, v12, Landroidx/constraintlayout/widget/b$e;->d:F

    invoke-virtual {v6}, Landroid/view/View;->getScaleY()F

    move-result v0

    iput v0, v12, Landroidx/constraintlayout/widget/b$e;->e:F

    invoke-virtual {v6}, Landroid/view/View;->getPivotX()F

    move-result v0

    invoke-virtual {v6}, Landroid/view/View;->getPivotY()F

    move-result v1

    float-to-double v2, v0

    const-wide/16 v4, 0x0

    cmpl-double v7, v2, v4

    if-nez v7, :cond_169

    float-to-double v2, v1

    cmpl-double v7, v2, v4

    if-eqz v7, :cond_16d

    :cond_169
    iput v0, v12, Landroidx/constraintlayout/widget/b$e;->f:F

    iput v1, v12, Landroidx/constraintlayout/widget/b$e;->g:F

    :cond_16d
    invoke-virtual {v6}, Landroid/view/View;->getTranslationX()F

    move-result v0

    iput v0, v12, Landroidx/constraintlayout/widget/b$e;->i:F

    invoke-virtual {v6}, Landroid/view/View;->getTranslationY()F

    move-result v0

    iput v0, v12, Landroidx/constraintlayout/widget/b$e;->j:F

    invoke-virtual {v6}, Landroid/view/View;->getTranslationZ()F

    move-result v0

    iput v0, v12, Landroidx/constraintlayout/widget/b$e;->k:F

    iget-boolean v0, v12, Landroidx/constraintlayout/widget/b$e;->l:Z

    if-eqz v0, :cond_189

    invoke-virtual {v6}, Landroid/view/View;->getElevation()F

    move-result v0

    iput v0, v12, Landroidx/constraintlayout/widget/b$e;->m:F

    :cond_189
    instance-of v0, v6, Landroidx/constraintlayout/widget/Barrier;

    if-eqz v0, :cond_1a7

    check-cast v6, Landroidx/constraintlayout/widget/Barrier;

    invoke-virtual {v6}, Landroidx/constraintlayout/widget/Barrier;->getAllowsGoneWidget()Z

    move-result v0

    iput-boolean v0, v11, Landroidx/constraintlayout/widget/b$b;->n0:Z

    invoke-virtual {v6}, Landroidx/constraintlayout/widget/ConstraintHelper;->getReferencedIds()[I

    move-result-object v0

    iput-object v0, v11, Landroidx/constraintlayout/widget/b$b;->i0:[I

    invoke-virtual {v6}, Landroidx/constraintlayout/widget/Barrier;->getType()I

    move-result v0

    iput v0, v11, Landroidx/constraintlayout/widget/b$b;->f0:I

    invoke-virtual {v6}, Landroidx/constraintlayout/widget/Barrier;->getMargin()I

    move-result v0

    iput v0, v11, Landroidx/constraintlayout/widget/b$b;->g0:I

    :cond_1a7
    :goto_1a7
    add-int/lit8 v4, v18, 0x1

    move-object/from16 v1, p0

    move/from16 v2, v16

    move-object/from16 v3, v17

    goto/16 :goto_d

    :cond_1b1
    return-void
.end method

.method public final e(ILandroid/content/Context;)V
    .registers 10

    const-string v0, "Error parsing resource: "

    const-string v1, "ConstraintSet"

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object v2

    :try_start_c
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v3

    :goto_10
    const/4 v4, 0x1

    if-eq v3, v4, :cond_64

    const/4 v5, 0x2

    if-eq v3, v5, :cond_17

    goto :goto_40

    :cond_17
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2}, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;

    move-result-object v5

    const/4 v6, 0x0

    invoke-static {p2, v5, v6}, Landroidx/constraintlayout/widget/b;->d(Landroid/content/Context;Landroid/util/AttributeSet;Z)Landroidx/constraintlayout/widget/b$a;

    move-result-object v5

    const-string v6, "Guideline"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_35

    iget-object v3, v5, Landroidx/constraintlayout/widget/b$a;->d:Landroidx/constraintlayout/widget/b$b;

    iput-boolean v4, v3, Landroidx/constraintlayout/widget/b$b;->a:Z

    goto :goto_35

    :catch_31
    move-exception p2

    goto :goto_45

    :catch_33
    move-exception p2

    goto :goto_55

    :cond_35
    :goto_35
    iget-object v3, p0, Landroidx/constraintlayout/widget/b;->c:Ljava/util/HashMap;

    iget v4, v5, Landroidx/constraintlayout/widget/b$a;->a:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_40
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v3
    :try_end_44
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_c .. :try_end_44} :catch_33
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_44} :catch_31

    goto :goto_10

    :goto_45
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_64

    :goto_55
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_64
    :goto_64
    return-void
.end method

###### Class androidx.constraintlayout.widget.b.a (androidx.constraintlayout.widget.b$a)
.class public final Landroidx/constraintlayout/widget/b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/constraintlayout/widget/b$a$a;
    }
.end annotation


# instance fields
.field public a:I

.field public final b:Landroidx/constraintlayout/widget/b$d;

.field public final c:Landroidx/constraintlayout/widget/b$c;

.field public final d:Landroidx/constraintlayout/widget/b$b;

.field public final e:Landroidx/constraintlayout/widget/b$e;

.field public f:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Landroidx/constraintlayout/widget/a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroidx/constraintlayout/widget/b$d;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x0

    iput v1, v0, Landroidx/constraintlayout/widget/b$d;->a:I

    iput v1, v0, Landroidx/constraintlayout/widget/b$d;->b:I

    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, v0, Landroidx/constraintlayout/widget/b$d;->c:F

    const/high16 v3, 0x7fc00000    # Float.NaN

    iput v3, v0, Landroidx/constraintlayout/widget/b$d;->d:F

    iput-object v0, p0, Landroidx/constraintlayout/widget/b$a;->b:Landroidx/constraintlayout/widget/b$d;

    new-instance v0, Landroidx/constraintlayout/widget/b$c;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/4 v4, -0x1

    iput v4, v0, Landroidx/constraintlayout/widget/b$c;->a:I

    iput v1, v0, Landroidx/constraintlayout/widget/b$c;->b:I

    iput v4, v0, Landroidx/constraintlayout/widget/b$c;->c:I

    iput v3, v0, Landroidx/constraintlayout/widget/b$c;->d:F

    iput v3, v0, Landroidx/constraintlayout/widget/b$c;->e:F

    iput v3, v0, Landroidx/constraintlayout/widget/b$c;->f:F

    iput v4, v0, Landroidx/constraintlayout/widget/b$c;->g:I

    const/4 v5, 0x0

    iput-object v5, v0, Landroidx/constraintlayout/widget/b$c;->h:Ljava/lang/String;

    iput v4, v0, Landroidx/constraintlayout/widget/b$c;->i:I

    iput-object v0, p0, Landroidx/constraintlayout/widget/b$a;->c:Landroidx/constraintlayout/widget/b$c;

    new-instance v0, Landroidx/constraintlayout/widget/b$b;

    invoke-direct {v0}, Landroidx/constraintlayout/widget/b$b;-><init>()V

    iput-object v0, p0, Landroidx/constraintlayout/widget/b$a;->d:Landroidx/constraintlayout/widget/b$b;

    new-instance v0, Landroidx/constraintlayout/widget/b$e;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/4 v5, 0x0

    iput v5, v0, Landroidx/constraintlayout/widget/b$e;->a:F

    iput v5, v0, Landroidx/constraintlayout/widget/b$e;->b:F

    iput v5, v0, Landroidx/constraintlayout/widget/b$e;->c:F

    iput v2, v0, Landroidx/constraintlayout/widget/b$e;->d:F

    iput v2, v0, Landroidx/constraintlayout/widget/b$e;->e:F

    iput v3, v0, Landroidx/constraintlayout/widget/b$e;->f:F

    iput v3, v0, Landroidx/constraintlayout/widget/b$e;->g:F

    iput v4, v0, Landroidx/constraintlayout/widget/b$e;->h:I

    iput v5, v0, Landroidx/constraintlayout/widget/b$e;->i:F

    iput v5, v0, Landroidx/constraintlayout/widget/b$e;->j:F

    iput v5, v0, Landroidx/constraintlayout/widget/b$e;->k:F

    iput-boolean v1, v0, Landroidx/constraintlayout/widget/b$e;->l:Z

    iput v5, v0, Landroidx/constraintlayout/widget/b$e;->m:F

    iput-object v0, p0, Landroidx/constraintlayout/widget/b$a;->e:Landroidx/constraintlayout/widget/b$e;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroidx/constraintlayout/widget/b$a;->f:Ljava/util/HashMap;

    return-void
.end method


# virtual methods
.method public final a(Landroidx/constraintlayout/widget/ConstraintLayout$a;)V
    .registers 4

    iget-object v0, p0, Landroidx/constraintlayout/widget/b$a;->d:Landroidx/constraintlayout/widget/b$b;

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->h:I

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->e:I

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->i:I

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->f:I

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->j:I

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->g:I

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->k:I

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->h:I

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->l:I

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->i:I

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->m:I

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->j:I

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->n:I

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->k:I

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->o:I

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->l:I

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->p:I

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->m:I

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->q:I

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->n:I

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->r:I

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->o:I

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->s:I

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->s:I

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->t:I

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->t:I

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->u:I

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->u:I

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->v:I

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->v:I

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->F:I

    iput v1, p1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->G:I

    iput v1, p1, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->H:I

    iput v1, p1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->I:I

    iput v1, p1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->R:I

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->A:I

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->Q:I

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->B:I

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->N:I

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->x:I

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->P:I

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->z:I

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->w:F

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->E:F

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->x:F

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->F:F

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->z:I

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->p:I

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->A:I

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->q:I

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->B:F

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->r:F

    iget-object v1, v0, Landroidx/constraintlayout/widget/b$b;->y:Ljava/lang/String;

    iput-object v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->G:Ljava/lang/String;

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->C:I

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->T:I

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->D:I

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->U:I

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->T:F

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->I:F

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->U:F

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->H:F

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->W:I

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->K:I

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->V:I

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->J:I

    iget-boolean v1, v0, Landroidx/constraintlayout/widget/b$b;->l0:Z

    iput-boolean v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->W:Z

    iget-boolean v1, v0, Landroidx/constraintlayout/widget/b$b;->m0:Z

    iput-boolean v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->X:Z

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->X:I

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->L:I

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->Y:I

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->M:I

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->Z:I

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->P:I

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->a0:I

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->Q:I

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->b0:I

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->N:I

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->c0:I

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->O:I

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->d0:F

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->R:F

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->e0:F

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->S:F

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->E:I

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->V:I

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->f:F

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->c:F

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->d:I

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->a:I

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->e:I

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->b:I

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->b:I

    iput v1, p1, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->c:I

    iput v1, p1, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    iget-object v1, v0, Landroidx/constraintlayout/widget/b$b;->k0:Ljava/lang/String;

    if-eqz v1, :cond_d4

    iput-object v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->Y:Ljava/lang/String;

    :cond_d4
    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->o0:I

    iput v1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->Z:I

    iget v1, v0, Landroidx/constraintlayout/widget/b$b;->K:I

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    iget v0, v0, Landroidx/constraintlayout/widget/b$b;->J:I

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {p1}, Landroidx/constraintlayout/widget/ConstraintLayout$a;->a()V

    return-void
.end method

.method public final b(ILandroidx/constraintlayout/widget/ConstraintLayout$a;)V
    .registers 4

    iput p1, p0, Landroidx/constraintlayout/widget/b$a;->a:I

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->e:I

    iget-object v0, p0, Landroidx/constraintlayout/widget/b$a;->d:Landroidx/constraintlayout/widget/b$b;

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->h:I

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->f:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->i:I

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->g:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->j:I

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->h:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->k:I

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->i:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->l:I

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->j:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->m:I

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->k:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->n:I

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->l:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->o:I

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->m:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->p:I

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->n:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->q:I

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->o:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->r:I

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->s:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->s:I

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->t:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->t:I

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->u:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->u:I

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->v:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->v:I

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->E:F

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->w:F

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->F:F

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->x:F

    iget-object p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->G:Ljava/lang/String;

    iput-object p1, v0, Landroidx/constraintlayout/widget/b$b;->y:Ljava/lang/String;

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->p:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->z:I

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->q:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->A:I

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->r:F

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->B:F

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->T:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->C:I

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->U:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->D:I

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->V:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->E:I

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->c:F

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->f:F

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->a:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->d:I

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->b:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->e:I

    iget p1, p2, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->b:I

    iget p1, p2, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->c:I

    iget p1, p2, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->F:I

    iget p1, p2, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->G:I

    iget p1, p2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->H:I

    iget p1, p2, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->I:I

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->D:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->L:I

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->I:F

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->T:F

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->H:F

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->U:F

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->K:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->W:I

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->J:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->V:I

    iget-boolean p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->W:Z

    iput-boolean p1, v0, Landroidx/constraintlayout/widget/b$b;->l0:Z

    iget-boolean p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->X:Z

    iput-boolean p1, v0, Landroidx/constraintlayout/widget/b$b;->m0:Z

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->L:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->X:I

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->M:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->Y:I

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->P:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->Z:I

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->Q:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->a0:I

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->N:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->b0:I

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->O:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->c0:I

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->R:F

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->d0:F

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->S:F

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->e0:F

    iget-object p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->Y:Ljava/lang/String;

    iput-object p1, v0, Landroidx/constraintlayout/widget/b$b;->k0:Ljava/lang/String;

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->x:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->N:I

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->z:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->P:I

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->w:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->M:I

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->y:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->O:I

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->A:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->R:I

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->B:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->Q:I

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->C:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->S:I

    iget p1, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->Z:I

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->o0:I

    invoke-virtual {p2}, Landroid/view/ViewGroup$MarginLayoutParams;->getMarginEnd()I

    move-result p1

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->J:I

    invoke-virtual {p2}, Landroid/view/ViewGroup$MarginLayoutParams;->getMarginStart()I

    move-result p1

    iput p1, v0, Landroidx/constraintlayout/widget/b$b;->K:I

    return-void
.end method

.method public final c(ILandroidx/constraintlayout/widget/Constraints$a;)V
    .registers 4

    invoke-virtual {p0, p1, p2}, Landroidx/constraintlayout/widget/b$a;->b(ILandroidx/constraintlayout/widget/ConstraintLayout$a;)V

    iget-object p1, p0, Landroidx/constraintlayout/widget/b$a;->b:Landroidx/constraintlayout/widget/b$d;

    iget v0, p2, Landroidx/constraintlayout/widget/Constraints$a;->r0:F

    iput v0, p1, Landroidx/constraintlayout/widget/b$d;->c:F

    iget p1, p2, Landroidx/constraintlayout/widget/Constraints$a;->u0:F

    iget-object v0, p0, Landroidx/constraintlayout/widget/b$a;->e:Landroidx/constraintlayout/widget/b$e;

    iput p1, v0, Landroidx/constraintlayout/widget/b$e;->a:F

    iget p1, p2, Landroidx/constraintlayout/widget/Constraints$a;->v0:F

    iput p1, v0, Landroidx/constraintlayout/widget/b$e;->b:F

    iget p1, p2, Landroidx/constraintlayout/widget/Constraints$a;->w0:F

    iput p1, v0, Landroidx/constraintlayout/widget/b$e;->c:F

    iget p1, p2, Landroidx/constraintlayout/widget/Constraints$a;->x0:F

    iput p1, v0, Landroidx/constraintlayout/widget/b$e;->d:F

    iget p1, p2, Landroidx/constraintlayout/widget/Constraints$a;->y0:F

    iput p1, v0, Landroidx/constraintlayout/widget/b$e;->e:F

    iget p1, p2, Landroidx/constraintlayout/widget/Constraints$a;->z0:F

    iput p1, v0, Landroidx/constraintlayout/widget/b$e;->f:F

    iget p1, p2, Landroidx/constraintlayout/widget/Constraints$a;->A0:F

    iput p1, v0, Landroidx/constraintlayout/widget/b$e;->g:F

    iget p1, p2, Landroidx/constraintlayout/widget/Constraints$a;->B0:F

    iput p1, v0, Landroidx/constraintlayout/widget/b$e;->i:F

    iget p1, p2, Landroidx/constraintlayout/widget/Constraints$a;->C0:F

    iput p1, v0, Landroidx/constraintlayout/widget/b$e;->j:F

    iget p1, p2, Landroidx/constraintlayout/widget/Constraints$a;->D0:F

    iput p1, v0, Landroidx/constraintlayout/widget/b$e;->k:F

    iget p1, p2, Landroidx/constraintlayout/widget/Constraints$a;->t0:F

    iput p1, v0, Landroidx/constraintlayout/widget/b$e;->m:F

    iget-boolean p1, p2, Landroidx/constraintlayout/widget/Constraints$a;->s0:Z

    iput-boolean p1, v0, Landroidx/constraintlayout/widget/b$e;->l:Z

    return-void
.end method

.method public final clone()Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    new-instance v0, Landroidx/constraintlayout/widget/b$a;

    invoke-direct {v0}, Landroidx/constraintlayout/widget/b$a;-><init>()V

    iget-object v1, v0, Landroidx/constraintlayout/widget/b$a;->d:Landroidx/constraintlayout/widget/b$b;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, p0, Landroidx/constraintlayout/widget/b$a;->d:Landroidx/constraintlayout/widget/b$b;

    iget-boolean v3, v2, Landroidx/constraintlayout/widget/b$b;->a:Z

    iput-boolean v3, v1, Landroidx/constraintlayout/widget/b$b;->a:Z

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->b:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->b:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->c:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->c:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->d:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->d:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->e:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->e:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->f:F

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->f:F

    iget-boolean v3, v2, Landroidx/constraintlayout/widget/b$b;->g:Z

    iput-boolean v3, v1, Landroidx/constraintlayout/widget/b$b;->g:Z

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->h:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->h:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->i:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->i:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->j:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->j:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->k:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->k:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->l:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->l:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->m:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->m:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->n:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->n:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->o:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->o:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->p:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->p:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->q:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->q:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->r:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->r:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->s:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->s:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->t:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->t:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->u:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->u:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->v:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->v:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->w:F

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->w:F

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->x:F

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->x:F

    iget-object v3, v2, Landroidx/constraintlayout/widget/b$b;->y:Ljava/lang/String;

    iput-object v3, v1, Landroidx/constraintlayout/widget/b$b;->y:Ljava/lang/String;

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->z:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->z:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->A:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->A:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->B:F

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->B:F

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->C:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->C:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->D:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->D:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->E:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->E:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->F:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->F:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->G:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->G:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->H:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->H:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->I:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->I:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->J:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->J:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->K:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->K:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->L:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->L:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->M:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->M:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->N:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->N:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->O:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->O:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->P:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->P:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->Q:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->Q:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->R:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->R:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->S:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->S:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->T:F

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->T:F

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->U:F

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->U:F

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->V:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->V:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->W:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->W:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->X:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->X:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->Y:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->Y:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->Z:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->Z:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->a0:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->a0:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->b0:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->b0:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->c0:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->c0:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->d0:F

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->d0:F

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->e0:F

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->e0:F

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->f0:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->f0:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->g0:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->g0:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$b;->h0:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$b;->h0:I

    iget-object v3, v2, Landroidx/constraintlayout/widget/b$b;->k0:Ljava/lang/String;

    iput-object v3, v1, Landroidx/constraintlayout/widget/b$b;->k0:Ljava/lang/String;

    iget-object v3, v2, Landroidx/constraintlayout/widget/b$b;->i0:[I

    if-eqz v3, :cond_110

    iget-object v4, v2, Landroidx/constraintlayout/widget/b$b;->j0:Ljava/lang/String;

    if-nez v4, :cond_110

    array-length v4, v3

    invoke-static {v3, v4}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v3

    iput-object v3, v1, Landroidx/constraintlayout/widget/b$b;->i0:[I

    goto :goto_113

    :cond_110
    const/4 v3, 0x0

    iput-object v3, v1, Landroidx/constraintlayout/widget/b$b;->i0:[I

    :goto_113
    iget-object v3, v2, Landroidx/constraintlayout/widget/b$b;->j0:Ljava/lang/String;

    iput-object v3, v1, Landroidx/constraintlayout/widget/b$b;->j0:Ljava/lang/String;

    iget-boolean v3, v2, Landroidx/constraintlayout/widget/b$b;->l0:Z

    iput-boolean v3, v1, Landroidx/constraintlayout/widget/b$b;->l0:Z

    iget-boolean v3, v2, Landroidx/constraintlayout/widget/b$b;->m0:Z

    iput-boolean v3, v1, Landroidx/constraintlayout/widget/b$b;->m0:Z

    iget-boolean v3, v2, Landroidx/constraintlayout/widget/b$b;->n0:Z

    iput-boolean v3, v1, Landroidx/constraintlayout/widget/b$b;->n0:Z

    iget v2, v2, Landroidx/constraintlayout/widget/b$b;->o0:I

    iput v2, v1, Landroidx/constraintlayout/widget/b$b;->o0:I

    iget-object v1, v0, Landroidx/constraintlayout/widget/b$a;->c:Landroidx/constraintlayout/widget/b$c;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, p0, Landroidx/constraintlayout/widget/b$a;->c:Landroidx/constraintlayout/widget/b$c;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v3, v2, Landroidx/constraintlayout/widget/b$c;->a:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$c;->a:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$c;->c:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$c;->c:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$c;->e:F

    iput v3, v1, Landroidx/constraintlayout/widget/b$c;->e:F

    iget v2, v2, Landroidx/constraintlayout/widget/b$c;->d:F

    iput v2, v1, Landroidx/constraintlayout/widget/b$c;->d:F

    iget-object v1, p0, Landroidx/constraintlayout/widget/b$a;->b:Landroidx/constraintlayout/widget/b$d;

    iget v2, v1, Landroidx/constraintlayout/widget/b$d;->a:I

    iget-object v3, v0, Landroidx/constraintlayout/widget/b$a;->b:Landroidx/constraintlayout/widget/b$d;

    iput v2, v3, Landroidx/constraintlayout/widget/b$d;->a:I

    iget v2, v1, Landroidx/constraintlayout/widget/b$d;->c:F

    iput v2, v3, Landroidx/constraintlayout/widget/b$d;->c:F

    iget v2, v1, Landroidx/constraintlayout/widget/b$d;->d:F

    iput v2, v3, Landroidx/constraintlayout/widget/b$d;->d:F

    iget v1, v1, Landroidx/constraintlayout/widget/b$d;->b:I

    iput v1, v3, Landroidx/constraintlayout/widget/b$d;->b:I

    iget-object v1, v0, Landroidx/constraintlayout/widget/b$a;->e:Landroidx/constraintlayout/widget/b$e;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, p0, Landroidx/constraintlayout/widget/b$a;->e:Landroidx/constraintlayout/widget/b$e;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v3, v2, Landroidx/constraintlayout/widget/b$e;->a:F

    iput v3, v1, Landroidx/constraintlayout/widget/b$e;->a:F

    iget v3, v2, Landroidx/constraintlayout/widget/b$e;->b:F

    iput v3, v1, Landroidx/constraintlayout/widget/b$e;->b:F

    iget v3, v2, Landroidx/constraintlayout/widget/b$e;->c:F

    iput v3, v1, Landroidx/constraintlayout/widget/b$e;->c:F

    iget v3, v2, Landroidx/constraintlayout/widget/b$e;->d:F

    iput v3, v1, Landroidx/constraintlayout/widget/b$e;->d:F

    iget v3, v2, Landroidx/constraintlayout/widget/b$e;->e:F

    iput v3, v1, Landroidx/constraintlayout/widget/b$e;->e:F

    iget v3, v2, Landroidx/constraintlayout/widget/b$e;->f:F

    iput v3, v1, Landroidx/constraintlayout/widget/b$e;->f:F

    iget v3, v2, Landroidx/constraintlayout/widget/b$e;->g:F

    iput v3, v1, Landroidx/constraintlayout/widget/b$e;->g:F

    iget v3, v2, Landroidx/constraintlayout/widget/b$e;->h:I

    iput v3, v1, Landroidx/constraintlayout/widget/b$e;->h:I

    iget v3, v2, Landroidx/constraintlayout/widget/b$e;->i:F

    iput v3, v1, Landroidx/constraintlayout/widget/b$e;->i:F

    iget v3, v2, Landroidx/constraintlayout/widget/b$e;->j:F

    iput v3, v1, Landroidx/constraintlayout/widget/b$e;->j:F

    iget v3, v2, Landroidx/constraintlayout/widget/b$e;->k:F

    iput v3, v1, Landroidx/constraintlayout/widget/b$e;->k:F

    iget-boolean v3, v2, Landroidx/constraintlayout/widget/b$e;->l:Z

    iput-boolean v3, v1, Landroidx/constraintlayout/widget/b$e;->l:Z

    iget v2, v2, Landroidx/constraintlayout/widget/b$e;->m:F

    iput v2, v1, Landroidx/constraintlayout/widget/b$e;->m:F

    iget v1, p0, Landroidx/constraintlayout/widget/b$a;->a:I

    iput v1, v0, Landroidx/constraintlayout/widget/b$a;->a:I

    return-object v0
.end method

###### Class androidx.constraintlayout.widget.b.a.C0018a (androidx.constraintlayout.widget.b$a$a)
.class public final Landroidx/constraintlayout/widget/b$a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public a:[I

.field public b:[I

.field public c:I

.field public d:[I

.field public e:[F

.field public f:I

.field public g:[I

.field public h:[Ljava/lang/String;

.field public i:I

.field public j:[I

.field public k:[Z

.field public l:I


# direct methods
.method public constructor <init>()V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xa

    new-array v1, v0, [I

    iput-object v1, p0, Landroidx/constraintlayout/widget/b$a$a;->a:[I

    new-array v1, v0, [I

    iput-object v1, p0, Landroidx/constraintlayout/widget/b$a$a;->b:[I

    const/4 v1, 0x0

    iput v1, p0, Landroidx/constraintlayout/widget/b$a$a;->c:I

    new-array v2, v0, [I

    iput-object v2, p0, Landroidx/constraintlayout/widget/b$a$a;->d:[I

    new-array v0, v0, [F

    iput-object v0, p0, Landroidx/constraintlayout/widget/b$a$a;->e:[F

    iput v1, p0, Landroidx/constraintlayout/widget/b$a$a;->f:I

    const/4 v0, 0x5

    new-array v2, v0, [I

    iput-object v2, p0, Landroidx/constraintlayout/widget/b$a$a;->g:[I

    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, Landroidx/constraintlayout/widget/b$a$a;->h:[Ljava/lang/String;

    iput v1, p0, Landroidx/constraintlayout/widget/b$a$a;->i:I

    const/4 v0, 0x4

    new-array v2, v0, [I

    iput-object v2, p0, Landroidx/constraintlayout/widget/b$a$a;->j:[I

    new-array v0, v0, [Z

    iput-object v0, p0, Landroidx/constraintlayout/widget/b$a$a;->k:[Z

    iput v1, p0, Landroidx/constraintlayout/widget/b$a$a;->l:I

    return-void
.end method


# virtual methods
.method public final a(IF)V
    .registers 6

    iget v0, p0, Landroidx/constraintlayout/widget/b$a$a;->f:I

    iget-object v1, p0, Landroidx/constraintlayout/widget/b$a$a;->d:[I

    array-length v2, v1

    if-lt v0, v2, :cond_1b

    array-length v0, v1

    mul-int/lit8 v0, v0, 0x2

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    iput-object v0, p0, Landroidx/constraintlayout/widget/b$a$a;->d:[I

    iget-object v0, p0, Landroidx/constraintlayout/widget/b$a$a;->e:[F

    array-length v1, v0

    mul-int/lit8 v1, v1, 0x2

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v0

    iput-object v0, p0, Landroidx/constraintlayout/widget/b$a$a;->e:[F

    :cond_1b
    iget-object v0, p0, Landroidx/constraintlayout/widget/b$a$a;->d:[I

    iget v1, p0, Landroidx/constraintlayout/widget/b$a$a;->f:I

    aput p1, v0, v1

    iget-object p1, p0, Landroidx/constraintlayout/widget/b$a$a;->e:[F

    add-int/lit8 v0, v1, 0x1

    iput v0, p0, Landroidx/constraintlayout/widget/b$a$a;->f:I

    aput p2, p1, v1

    return-void
.end method

.method public final b(II)V
    .registers 6

    iget v0, p0, Landroidx/constraintlayout/widget/b$a$a;->c:I

    iget-object v1, p0, Landroidx/constraintlayout/widget/b$a$a;->a:[I

    array-length v2, v1

    if-lt v0, v2, :cond_1b

    array-length v0, v1

    mul-int/lit8 v0, v0, 0x2

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    iput-object v0, p0, Landroidx/constraintlayout/widget/b$a$a;->a:[I

    iget-object v0, p0, Landroidx/constraintlayout/widget/b$a$a;->b:[I

    array-length v1, v0

    mul-int/lit8 v1, v1, 0x2

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    iput-object v0, p0, Landroidx/constraintlayout/widget/b$a$a;->b:[I

    :cond_1b
    iget-object v0, p0, Landroidx/constraintlayout/widget/b$a$a;->a:[I

    iget v1, p0, Landroidx/constraintlayout/widget/b$a$a;->c:I

    aput p1, v0, v1

    iget-object p1, p0, Landroidx/constraintlayout/widget/b$a$a;->b:[I

    add-int/lit8 v0, v1, 0x1

    iput v0, p0, Landroidx/constraintlayout/widget/b$a$a;->c:I

    aput p2, p1, v1

    return-void
.end method

.method public final c(ILjava/lang/String;)V
    .registers 6

    iget v0, p0, Landroidx/constraintlayout/widget/b$a$a;->i:I

    iget-object v1, p0, Landroidx/constraintlayout/widget/b$a$a;->g:[I

    array-length v2, v1

    if-lt v0, v2, :cond_1d

    array-length v0, v1

    mul-int/lit8 v0, v0, 0x2

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    iput-object v0, p0, Landroidx/constraintlayout/widget/b$a$a;->g:[I

    iget-object v0, p0, Landroidx/constraintlayout/widget/b$a$a;->h:[Ljava/lang/String;

    array-length v1, v0

    mul-int/lit8 v1, v1, 0x2

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    iput-object v0, p0, Landroidx/constraintlayout/widget/b$a$a;->h:[Ljava/lang/String;

    :cond_1d
    iget-object v0, p0, Landroidx/constraintlayout/widget/b$a$a;->g:[I

    iget v1, p0, Landroidx/constraintlayout/widget/b$a$a;->i:I

    aput p1, v0, v1

    iget-object p1, p0, Landroidx/constraintlayout/widget/b$a$a;->h:[Ljava/lang/String;

    add-int/lit8 v0, v1, 0x1

    iput v0, p0, Landroidx/constraintlayout/widget/b$a$a;->i:I

    aput-object p2, p1, v1

    return-void
.end method

.method public final d(IZ)V
    .registers 6

    iget v0, p0, Landroidx/constraintlayout/widget/b$a$a;->l:I

    iget-object v1, p0, Landroidx/constraintlayout/widget/b$a$a;->j:[I

    array-length v2, v1

    if-lt v0, v2, :cond_1b

    array-length v0, v1

    mul-int/lit8 v0, v0, 0x2

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    iput-object v0, p0, Landroidx/constraintlayout/widget/b$a$a;->j:[I

    iget-object v0, p0, Landroidx/constraintlayout/widget/b$a$a;->k:[Z

    array-length v1, v0

    mul-int/lit8 v1, v1, 0x2

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([ZI)[Z

    move-result-object v0

    iput-object v0, p0, Landroidx/constraintlayout/widget/b$a$a;->k:[Z

    :cond_1b
    iget-object v0, p0, Landroidx/constraintlayout/widget/b$a$a;->j:[I

    iget v1, p0, Landroidx/constraintlayout/widget/b$a$a;->l:I

    aput p1, v0, v1

    iget-object p1, p0, Landroidx/constraintlayout/widget/b$a$a;->k:[Z

    add-int/lit8 v0, v1, 0x1

    iput v0, p0, Landroidx/constraintlayout/widget/b$a$a;->l:I

    aput-boolean p2, p1, v1

    return-void
.end method

###### Class androidx.constraintlayout.widget.b.C0019b (androidx.constraintlayout.widget.b$b)
.class public final Landroidx/constraintlayout/widget/b$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# static fields
.field public static final p0:Landroid/util/SparseIntArray;


# instance fields
.field public A:I

.field public B:F

.field public C:I

.field public D:I

.field public E:I

.field public F:I

.field public G:I

.field public H:I

.field public I:I

.field public J:I

.field public K:I

.field public L:I

.field public M:I

.field public N:I

.field public O:I

.field public P:I

.field public Q:I

.field public R:I

.field public S:I

.field public T:F

.field public U:F

.field public V:I

.field public W:I

.field public X:I

.field public Y:I

.field public Z:I

.field public a:Z

.field public a0:I

.field public b:I

.field public b0:I

.field public c:I

.field public c0:I

.field public d:I

.field public d0:F

.field public e:I

.field public e0:F

.field public f:F

.field public f0:I

.field public g:Z

.field public g0:I

.field public h:I

.field public h0:I

.field public i:I

.field public i0:[I

.field public j:I

.field public j0:Ljava/lang/String;

.field public k:I

.field public k0:Ljava/lang/String;

.field public l:I

.field public l0:Z

.field public m:I

.field public m0:Z

.field public n:I

.field public n0:Z

.field public o:I

.field public o0:I

.field public p:I

.field public q:I

.field public r:I

.field public s:I

.field public t:I

.field public u:I

.field public v:I

.field public w:F

.field public x:F

.field public y:Ljava/lang/String;

.field public z:I


# direct methods
.method static constructor <clinit>()V
    .registers 16

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Landroidx/constraintlayout/widget/b$b;->p0:Landroid/util/SparseIntArray;

    const/16 v1, 0x2b

    const/16 v2, 0x18

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x2c

    const/16 v3, 0x19

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x2e

    const/16 v4, 0x1c

    invoke-virtual {v0, v1, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x2f

    const/16 v5, 0x1d

    invoke-virtual {v0, v1, v5}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x34

    const/16 v6, 0x23

    invoke-virtual {v0, v1, v6}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x33

    const/16 v6, 0x22

    invoke-virtual {v0, v1, v6}, Landroid/util/SparseIntArray;->append(II)V

    const/4 v1, 0x4

    invoke-virtual {v0, v2, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v2, 0x17

    const/4 v7, 0x3

    invoke-virtual {v0, v2, v7}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v8, 0x13

    const/4 v9, 0x1

    invoke-virtual {v0, v8, v9}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v10, 0x3d

    const/4 v11, 0x6

    invoke-virtual {v0, v10, v11}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v12, 0x3e

    const/4 v13, 0x7

    invoke-virtual {v0, v12, v13}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v14, 0x1f

    const/16 v15, 0x11

    invoke-virtual {v0, v14, v15}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v12, 0x20

    const/16 v3, 0x12

    invoke-virtual {v0, v12, v3}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v10, 0x21

    invoke-virtual {v0, v10, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v8, 0xf

    const/16 v15, 0x5a

    invoke-virtual {v0, v8, v15}, Landroid/util/SparseIntArray;->append(II)V

    const/4 v15, 0x0

    const/16 v6, 0x1a

    invoke-virtual {v0, v15, v6}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v6, 0x30

    invoke-virtual {v0, v6, v14}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v6, 0x31

    invoke-virtual {v0, v6, v12}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v6, 0x1e

    const/16 v12, 0xa

    invoke-virtual {v0, v6, v12}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v6, 0x9

    invoke-virtual {v0, v5, v6}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v5, 0x42

    const/16 v6, 0xd

    invoke-virtual {v0, v5, v6}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v5, 0x45

    const/16 v6, 0x10

    invoke-virtual {v0, v5, v6}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v5, 0x43

    const/16 v6, 0xe

    invoke-virtual {v0, v5, v6}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v5, 0x40

    const/16 v6, 0xb

    invoke-virtual {v0, v5, v6}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v5, 0x44

    invoke-virtual {v0, v5, v8}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v5, 0x41

    const/16 v6, 0xc

    invoke-virtual {v0, v5, v6}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v5, 0x37

    const/16 v6, 0x26

    invoke-virtual {v0, v5, v6}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v5, 0x29

    const/16 v6, 0x25

    invoke-virtual {v0, v5, v6}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v5, 0x28

    const/16 v6, 0x27

    invoke-virtual {v0, v5, v6}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v5, 0x36

    const/16 v6, 0x28

    invoke-virtual {v0, v5, v6}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v5, 0x27

    const/16 v6, 0x14

    invoke-virtual {v0, v5, v6}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v5, 0x35

    const/16 v6, 0x24

    invoke-virtual {v0, v5, v6}, Landroid/util/SparseIntArray;->append(II)V

    const/4 v5, 0x5

    invoke-virtual {v0, v4, v5}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x2a

    const/16 v5, 0x5b

    invoke-virtual {v0, v4, v5}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x32

    invoke-virtual {v0, v4, v5}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x2d

    invoke-virtual {v0, v4, v5}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v4, 0x16

    invoke-virtual {v0, v4, v5}, Landroid/util/SparseIntArray;->append(II)V

    invoke-virtual {v0, v3, v5}, Landroid/util/SparseIntArray;->append(II)V

    invoke-virtual {v0, v7, v2}, Landroid/util/SparseIntArray;->append(II)V

    const/4 v2, 0x5

    const/16 v3, 0x1b

    invoke-virtual {v0, v2, v3}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v2, 0x1e

    invoke-virtual {v0, v13, v2}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v2, 0x8

    const/16 v3, 0x8

    invoke-virtual {v0, v2, v3}, Landroid/util/SparseIntArray;->append(II)V

    invoke-virtual {v0, v1, v10}, Landroid/util/SparseIntArray;->append(II)V

    const/4 v1, 0x2

    invoke-virtual {v0, v11, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x16

    invoke-virtual {v0, v9, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/4 v1, 0x2

    const/16 v2, 0x15

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x38

    const/16 v2, 0x29

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x2a

    const/16 v2, 0x22

    invoke-virtual {v0, v2, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x57

    const/16 v2, 0x11

    invoke-virtual {v0, v2, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x10

    const/16 v2, 0x58

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x47

    const/16 v2, 0x4c

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x19

    const/16 v2, 0x3d

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x1b

    const/16 v2, 0x3e

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x1a

    const/16 v2, 0x3f

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x3c

    const/16 v2, 0x45

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x26

    const/16 v2, 0x46

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0xc

    const/16 v2, 0x47

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0xa

    const/16 v2, 0x48

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0xb

    const/16 v2, 0x49

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0xd

    const/16 v2, 0x4a

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x9

    const/16 v2, 0x4b

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x3a

    const/16 v2, 0x54

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x3b

    const/16 v2, 0x56

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x3a

    const/16 v2, 0x53

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x25

    const/16 v2, 0x55

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x38

    const/16 v2, 0x57

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x58

    const/16 v2, 0x22

    invoke-virtual {v0, v2, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x59

    invoke-virtual {v0, v5, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x5a

    invoke-virtual {v0, v8, v1}, Landroid/util/SparseIntArray;->append(II)V

    return-void
.end method

.method public constructor <init>()V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/constraintlayout/widget/b$b;->a:Z

    const/4 v1, -0x1

    iput v1, p0, Landroidx/constraintlayout/widget/b$b;->d:I

    iput v1, p0, Landroidx/constraintlayout/widget/b$b;->e:I

    const/high16 v2, -0x40800000    # -1.0f

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->f:F

    const/4 v3, 0x1

    iput-boolean v3, p0, Landroidx/constraintlayout/widget/b$b;->g:Z

    iput v1, p0, Landroidx/constraintlayout/widget/b$b;->h:I

    iput v1, p0, Landroidx/constraintlayout/widget/b$b;->i:I

    iput v1, p0, Landroidx/constraintlayout/widget/b$b;->j:I

    iput v1, p0, Landroidx/constraintlayout/widget/b$b;->k:I

    iput v1, p0, Landroidx/constraintlayout/widget/b$b;->l:I

    iput v1, p0, Landroidx/constraintlayout/widget/b$b;->m:I

    iput v1, p0, Landroidx/constraintlayout/widget/b$b;->n:I

    iput v1, p0, Landroidx/constraintlayout/widget/b$b;->o:I

    iput v1, p0, Landroidx/constraintlayout/widget/b$b;->p:I

    iput v1, p0, Landroidx/constraintlayout/widget/b$b;->q:I

    iput v1, p0, Landroidx/constraintlayout/widget/b$b;->r:I

    iput v1, p0, Landroidx/constraintlayout/widget/b$b;->s:I

    iput v1, p0, Landroidx/constraintlayout/widget/b$b;->t:I

    iput v1, p0, Landroidx/constraintlayout/widget/b$b;->u:I

    iput v1, p0, Landroidx/constraintlayout/widget/b$b;->v:I

    const/high16 v4, 0x3f000000    # 0.5f

    iput v4, p0, Landroidx/constraintlayout/widget/b$b;->w:F

    iput v4, p0, Landroidx/constraintlayout/widget/b$b;->x:F

    const/4 v4, 0x0

    iput-object v4, p0, Landroidx/constraintlayout/widget/b$b;->y:Ljava/lang/String;

    iput v1, p0, Landroidx/constraintlayout/widget/b$b;->z:I

    iput v0, p0, Landroidx/constraintlayout/widget/b$b;->A:I

    const/4 v4, 0x0

    iput v4, p0, Landroidx/constraintlayout/widget/b$b;->B:F

    iput v1, p0, Landroidx/constraintlayout/widget/b$b;->C:I

    iput v1, p0, Landroidx/constraintlayout/widget/b$b;->D:I

    iput v1, p0, Landroidx/constraintlayout/widget/b$b;->E:I

    iput v0, p0, Landroidx/constraintlayout/widget/b$b;->F:I

    iput v0, p0, Landroidx/constraintlayout/widget/b$b;->G:I

    iput v0, p0, Landroidx/constraintlayout/widget/b$b;->H:I

    iput v0, p0, Landroidx/constraintlayout/widget/b$b;->I:I

    iput v0, p0, Landroidx/constraintlayout/widget/b$b;->J:I

    iput v0, p0, Landroidx/constraintlayout/widget/b$b;->K:I

    iput v0, p0, Landroidx/constraintlayout/widget/b$b;->L:I

    const/high16 v4, -0x80000000

    iput v4, p0, Landroidx/constraintlayout/widget/b$b;->M:I

    iput v4, p0, Landroidx/constraintlayout/widget/b$b;->N:I

    iput v4, p0, Landroidx/constraintlayout/widget/b$b;->O:I

    iput v4, p0, Landroidx/constraintlayout/widget/b$b;->P:I

    iput v4, p0, Landroidx/constraintlayout/widget/b$b;->Q:I

    iput v4, p0, Landroidx/constraintlayout/widget/b$b;->R:I

    iput v4, p0, Landroidx/constraintlayout/widget/b$b;->S:I

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->T:F

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->U:F

    iput v0, p0, Landroidx/constraintlayout/widget/b$b;->V:I

    iput v0, p0, Landroidx/constraintlayout/widget/b$b;->W:I

    iput v0, p0, Landroidx/constraintlayout/widget/b$b;->X:I

    iput v0, p0, Landroidx/constraintlayout/widget/b$b;->Y:I

    iput v0, p0, Landroidx/constraintlayout/widget/b$b;->Z:I

    iput v0, p0, Landroidx/constraintlayout/widget/b$b;->a0:I

    iput v0, p0, Landroidx/constraintlayout/widget/b$b;->b0:I

    iput v0, p0, Landroidx/constraintlayout/widget/b$b;->c0:I

    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->d0:F

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->e0:F

    iput v1, p0, Landroidx/constraintlayout/widget/b$b;->f0:I

    iput v0, p0, Landroidx/constraintlayout/widget/b$b;->g0:I

    iput v1, p0, Landroidx/constraintlayout/widget/b$b;->h0:I

    iput-boolean v0, p0, Landroidx/constraintlayout/widget/b$b;->l0:Z

    iput-boolean v0, p0, Landroidx/constraintlayout/widget/b$b;->m0:Z

    iput-boolean v3, p0, Landroidx/constraintlayout/widget/b$b;->n0:Z

    iput v0, p0, Landroidx/constraintlayout/widget/b$b;->o0:I

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 11

    sget-object v0, Ld0/d;->g:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->getIndexCount()I

    move-result p2

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_c
    if-ge v1, p2, :cond_2e8

    invoke-virtual {p1, v1}, Landroid/content/res/TypedArray;->getIndex(I)I

    move-result v2

    sget-object v3, Landroidx/constraintlayout/widget/b$b;->p0:Landroid/util/SparseIntArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseIntArray;->get(I)I

    move-result v4

    packed-switch v4, :pswitch_data_2ec

    packed-switch v4, :pswitch_data_344

    const/high16 v5, 0x3f800000    # 1.0f

    const-string v6, "   "

    const-string v7, "ConstraintSet"

    packed-switch v4, :pswitch_data_34e

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Unknown attribute 0x"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Landroid/util/SparseIntArray;->get(I)I

    move-result v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_2e4

    :pswitch_48
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "unused attribute 0x"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Landroid/util/SparseIntArray;->get(I)I

    move-result v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_2e4

    :pswitch_69
    iget-boolean v3, p0, Landroidx/constraintlayout/widget/b$b;->g:Z

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v2

    iput-boolean v2, p0, Landroidx/constraintlayout/widget/b$b;->g:Z

    goto/16 :goto_2e4

    :pswitch_73
    invoke-virtual {p1, v2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Landroidx/constraintlayout/widget/b$b;->k0:Ljava/lang/String;

    goto/16 :goto_2e4

    :pswitch_7b
    iget-boolean v3, p0, Landroidx/constraintlayout/widget/b$b;->m0:Z

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v2

    iput-boolean v2, p0, Landroidx/constraintlayout/widget/b$b;->m0:Z

    goto/16 :goto_2e4

    :pswitch_85
    iget-boolean v3, p0, Landroidx/constraintlayout/widget/b$b;->l0:Z

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v2

    iput-boolean v2, p0, Landroidx/constraintlayout/widget/b$b;->l0:Z

    goto/16 :goto_2e4

    :pswitch_8f
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->b0:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->b0:I

    goto/16 :goto_2e4

    :pswitch_99
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->c0:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->c0:I

    goto/16 :goto_2e4

    :pswitch_a3
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->Z:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->Z:I

    goto/16 :goto_2e4

    :pswitch_ad
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->a0:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->a0:I

    goto/16 :goto_2e4

    :pswitch_b7
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->Y:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->Y:I

    goto/16 :goto_2e4

    :pswitch_c1
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->X:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->X:I

    goto/16 :goto_2e4

    :pswitch_cb
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->L:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->L:I

    goto/16 :goto_2e4

    :pswitch_d5
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->S:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->S:I

    goto/16 :goto_2e4

    :pswitch_df
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->r:I

    invoke-static {p1, v2, v3}, Landroidx/constraintlayout/widget/b;->f(Landroid/content/res/TypedArray;II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->r:I

    goto/16 :goto_2e4

    :pswitch_e9
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->q:I

    invoke-static {p1, v2, v3}, Landroidx/constraintlayout/widget/b;->f(Landroid/content/res/TypedArray;II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->q:I

    goto/16 :goto_2e4

    :pswitch_f3
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->o0:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->o0:I

    goto/16 :goto_2e4

    :pswitch_fd
    iget-boolean v3, p0, Landroidx/constraintlayout/widget/b$b;->n0:Z

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v2

    iput-boolean v2, p0, Landroidx/constraintlayout/widget/b$b;->n0:Z

    goto/16 :goto_2e4

    :pswitch_107
    invoke-virtual {p1, v2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Landroidx/constraintlayout/widget/b$b;->j0:Ljava/lang/String;

    goto/16 :goto_2e4

    :pswitch_10f
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->g0:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->g0:I

    goto/16 :goto_2e4

    :pswitch_119
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->f0:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->f0:I

    goto/16 :goto_2e4

    :pswitch_123
    const-string v2, "CURRENTLY UNSUPPORTED"

    invoke-static {v7, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_2e4

    :pswitch_12a
    invoke-virtual {p1, v2, v5}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->e0:F

    goto/16 :goto_2e4

    :pswitch_132
    invoke-virtual {p1, v2, v5}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->d0:F

    goto/16 :goto_2e4

    :pswitch_13a
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->B:F

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->B:F

    goto/16 :goto_2e4

    :pswitch_144
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->A:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->A:I

    goto/16 :goto_2e4

    :pswitch_14e
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->z:I

    invoke-static {p1, v2, v3}, Landroidx/constraintlayout/widget/b;->f(Landroid/content/res/TypedArray;II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->z:I

    goto/16 :goto_2e4

    :pswitch_158
    const/4 v3, 0x1

    invoke-static {p0, p1, v2, v3}, Landroidx/constraintlayout/widget/b;->g(Ljava/lang/Object;Landroid/content/res/TypedArray;II)V

    goto/16 :goto_2e4

    :pswitch_15e
    invoke-static {p0, p1, v2, v0}, Landroidx/constraintlayout/widget/b;->g(Ljava/lang/Object;Landroid/content/res/TypedArray;II)V

    goto/16 :goto_2e4

    :pswitch_163
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->W:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->W:I

    goto/16 :goto_2e4

    :pswitch_16d
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->V:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->V:I

    goto/16 :goto_2e4

    :pswitch_177
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->T:F

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->T:F

    goto/16 :goto_2e4

    :pswitch_181
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->U:F

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->U:F

    goto/16 :goto_2e4

    :pswitch_18b
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->x:F

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->x:F

    goto/16 :goto_2e4

    :pswitch_195
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->l:I

    invoke-static {p1, v2, v3}, Landroidx/constraintlayout/widget/b;->f(Landroid/content/res/TypedArray;II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->l:I

    goto/16 :goto_2e4

    :pswitch_19f
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->m:I

    invoke-static {p1, v2, v3}, Landroidx/constraintlayout/widget/b;->f(Landroid/content/res/TypedArray;II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->m:I

    goto/16 :goto_2e4

    :pswitch_1a9
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->H:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->H:I

    goto/16 :goto_2e4

    :pswitch_1b3
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->t:I

    invoke-static {p1, v2, v3}, Landroidx/constraintlayout/widget/b;->f(Landroid/content/res/TypedArray;II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->t:I

    goto/16 :goto_2e4

    :pswitch_1bd
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->s:I

    invoke-static {p1, v2, v3}, Landroidx/constraintlayout/widget/b;->f(Landroid/content/res/TypedArray;II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->s:I

    goto/16 :goto_2e4

    :pswitch_1c7
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->K:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->K:I

    goto/16 :goto_2e4

    :pswitch_1d1
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->k:I

    invoke-static {p1, v2, v3}, Landroidx/constraintlayout/widget/b;->f(Landroid/content/res/TypedArray;II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->k:I

    goto/16 :goto_2e4

    :pswitch_1db
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->j:I

    invoke-static {p1, v2, v3}, Landroidx/constraintlayout/widget/b;->f(Landroid/content/res/TypedArray;II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->j:I

    goto/16 :goto_2e4

    :pswitch_1e5
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->G:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->G:I

    goto/16 :goto_2e4

    :pswitch_1ef
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->E:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->E:I

    goto/16 :goto_2e4

    :pswitch_1f9
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->i:I

    invoke-static {p1, v2, v3}, Landroidx/constraintlayout/widget/b;->f(Landroid/content/res/TypedArray;II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->i:I

    goto/16 :goto_2e4

    :pswitch_203
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->h:I

    invoke-static {p1, v2, v3}, Landroidx/constraintlayout/widget/b;->f(Landroid/content/res/TypedArray;II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->h:I

    goto/16 :goto_2e4

    :pswitch_20d
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->F:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->F:I

    goto/16 :goto_2e4

    :pswitch_217
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->b:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getLayoutDimension(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->b:I

    goto/16 :goto_2e4

    :pswitch_221
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->c:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getLayoutDimension(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->c:I

    goto/16 :goto_2e4

    :pswitch_22b
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->w:F

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->w:F

    goto/16 :goto_2e4

    :pswitch_235
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->f:F

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->f:F

    goto/16 :goto_2e4

    :pswitch_23f
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->e:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->e:I

    goto/16 :goto_2e4

    :pswitch_249
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->d:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->d:I

    goto/16 :goto_2e4

    :pswitch_253
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->N:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->N:I

    goto/16 :goto_2e4

    :pswitch_25d
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->R:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->R:I

    goto/16 :goto_2e4

    :pswitch_267
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->O:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->O:I

    goto/16 :goto_2e4

    :pswitch_271
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->M:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->M:I

    goto/16 :goto_2e4

    :pswitch_27b
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->Q:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->Q:I

    goto :goto_2e4

    :pswitch_284
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->P:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->P:I

    goto :goto_2e4

    :pswitch_28d
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->u:I

    invoke-static {p1, v2, v3}, Landroidx/constraintlayout/widget/b;->f(Landroid/content/res/TypedArray;II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->u:I

    goto :goto_2e4

    :pswitch_296
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->v:I

    invoke-static {p1, v2, v3}, Landroidx/constraintlayout/widget/b;->f(Landroid/content/res/TypedArray;II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->v:I

    goto :goto_2e4

    :pswitch_29f
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->J:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->J:I

    goto :goto_2e4

    :pswitch_2a8
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->D:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->D:I

    goto :goto_2e4

    :pswitch_2b1
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->C:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->C:I

    goto :goto_2e4

    :pswitch_2ba
    invoke-virtual {p1, v2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Landroidx/constraintlayout/widget/b$b;->y:Ljava/lang/String;

    goto :goto_2e4

    :pswitch_2c1
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->n:I

    invoke-static {p1, v2, v3}, Landroidx/constraintlayout/widget/b;->f(Landroid/content/res/TypedArray;II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->n:I

    goto :goto_2e4

    :pswitch_2ca
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->o:I

    invoke-static {p1, v2, v3}, Landroidx/constraintlayout/widget/b;->f(Landroid/content/res/TypedArray;II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->o:I

    goto :goto_2e4

    :pswitch_2d3
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->I:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->I:I

    goto :goto_2e4

    :pswitch_2dc
    iget v3, p0, Landroidx/constraintlayout/widget/b$b;->p:I

    invoke-static {p1, v2, v3}, Landroidx/constraintlayout/widget/b;->f(Landroid/content/res/TypedArray;II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$b;->p:I

    :goto_2e4
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_c

    :cond_2e8
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void

    :pswitch_data_2ec
    .packed-switch 0x1
        :pswitch_2dc
        :pswitch_2d3
        :pswitch_2ca
        :pswitch_2c1
        :pswitch_2ba
        :pswitch_2b1
        :pswitch_2a8
        :pswitch_29f
        :pswitch_296
        :pswitch_28d
        :pswitch_284
        :pswitch_27b
        :pswitch_271
        :pswitch_267
        :pswitch_25d
        :pswitch_253
        :pswitch_249
        :pswitch_23f
        :pswitch_235
        :pswitch_22b
        :pswitch_221
        :pswitch_217
        :pswitch_20d
        :pswitch_203
        :pswitch_1f9
        :pswitch_1ef
        :pswitch_1e5
        :pswitch_1db
        :pswitch_1d1
        :pswitch_1c7
        :pswitch_1bd
        :pswitch_1b3
        :pswitch_1a9
        :pswitch_19f
        :pswitch_195
        :pswitch_18b
        :pswitch_181
        :pswitch_177
        :pswitch_16d
        :pswitch_163
        :pswitch_15e
        :pswitch_158
    .end packed-switch

    :pswitch_data_344
    .packed-switch 0x3d
        :pswitch_14e
        :pswitch_144
        :pswitch_13a
    .end packed-switch

    :pswitch_data_34e
    .packed-switch 0x45
        :pswitch_132
        :pswitch_12a
        :pswitch_123
        :pswitch_119
        :pswitch_10f
        :pswitch_107
        :pswitch_fd
        :pswitch_f3
        :pswitch_e9
        :pswitch_df
        :pswitch_d5
        :pswitch_cb
        :pswitch_c1
        :pswitch_b7
        :pswitch_ad
        :pswitch_a3
        :pswitch_99
        :pswitch_8f
        :pswitch_85
        :pswitch_7b
        :pswitch_73
        :pswitch_69
        :pswitch_48
    .end packed-switch
.end method

###### Class androidx.constraintlayout.widget.b.c (androidx.constraintlayout.widget.b$c)
.class public final Landroidx/constraintlayout/widget/b$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# static fields
.field public static final j:Landroid/util/SparseIntArray;


# instance fields
.field public a:I

.field public b:I

.field public c:I

.field public d:F

.field public e:F

.field public f:F

.field public g:I

.field public h:Ljava/lang/String;

.field public i:I


# direct methods
.method static constructor <clinit>()V
    .registers 6

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Landroidx/constraintlayout/widget/b$c;->j:Landroid/util/SparseIntArray;

    const/4 v1, 0x3

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    const/4 v3, 0x5

    const/4 v4, 0x2

    invoke-virtual {v0, v3, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v5, 0x9

    invoke-virtual {v0, v5, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/4 v1, 0x4

    invoke-virtual {v0, v4, v1}, Landroid/util/SparseIntArray;->append(II)V

    invoke-virtual {v0, v2, v3}, Landroid/util/SparseIntArray;->append(II)V

    const/4 v2, 0x0

    const/4 v3, 0x6

    invoke-virtual {v0, v2, v3}, Landroid/util/SparseIntArray;->append(II)V

    const/4 v2, 0x7

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x8

    invoke-virtual {v0, v1, v1}, Landroid/util/SparseIntArray;->append(II)V

    invoke-virtual {v0, v2, v5}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0xa

    invoke-virtual {v0, v3, v1}, Landroid/util/SparseIntArray;->append(II)V

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 10

    sget-object v0, Ld0/d;->h:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->getIndexCount()I

    move-result p2

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_c
    if-ge v1, p2, :cond_a8

    invoke-virtual {p1, v1}, Landroid/content/res/TypedArray;->getIndex(I)I

    move-result v2

    sget-object v3, Landroidx/constraintlayout/widget/b$c;->j:Landroid/util/SparseIntArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseIntArray;->get(I)I

    move-result v3

    const/4 v4, 0x3

    packed-switch v3, :pswitch_data_ac

    goto/16 :goto_a4

    :pswitch_1e
    invoke-virtual {p1, v2}, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;

    move-result-object v3

    iget v3, v3, Landroid/util/TypedValue;->type:I

    const/4 v5, -0x1

    const/4 v6, 0x1

    if-ne v3, v6, :cond_30

    invoke-virtual {p1, v2, v5}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$c;->i:I

    goto/16 :goto_a4

    :cond_30
    if-ne v3, v4, :cond_47

    invoke-virtual {p1, v2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Landroidx/constraintlayout/widget/b$c;->h:Ljava/lang/String;

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    if-lez v3, :cond_a4

    invoke-virtual {p1, v2, v5}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$c;->i:I

    goto :goto_a4

    :cond_47
    iget v3, p0, Landroidx/constraintlayout/widget/b$c;->i:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getInteger(II)I

    goto :goto_a4

    :pswitch_4d
    iget v3, p0, Landroidx/constraintlayout/widget/b$c;->f:F

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$c;->f:F

    goto :goto_a4

    :pswitch_56
    iget v3, p0, Landroidx/constraintlayout/widget/b$c;->g:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$c;->g:I

    goto :goto_a4

    :pswitch_5f
    iget v3, p0, Landroidx/constraintlayout/widget/b$c;->d:F

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$c;->d:F

    goto :goto_a4

    :pswitch_68
    iget v3, p0, Landroidx/constraintlayout/widget/b$c;->b:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$c;->b:I

    goto :goto_a4

    :pswitch_71
    iget v3, p0, Landroidx/constraintlayout/widget/b$c;->a:I

    invoke-static {p1, v2, v3}, Landroidx/constraintlayout/widget/b;->f(Landroid/content/res/TypedArray;II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$c;->a:I

    goto :goto_a4

    :pswitch_7a
    invoke-virtual {p1, v2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    goto :goto_a4

    :pswitch_7e
    invoke-virtual {p1, v2}, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;

    move-result-object v3

    iget v3, v3, Landroid/util/TypedValue;->type:I

    if-ne v3, v4, :cond_8a

    invoke-virtual {p1, v2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    goto :goto_a4

    :cond_8a
    sget-object v3, Lz/a;->b:[Ljava/lang/String;

    invoke-virtual {p1, v2, v0}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v2

    aget-object v2, v3, v2

    goto :goto_a4

    :pswitch_93
    iget v3, p0, Landroidx/constraintlayout/widget/b$c;->c:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$c;->c:I

    goto :goto_a4

    :pswitch_9c
    iget v3, p0, Landroidx/constraintlayout/widget/b$c;->e:F

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/widget/b$c;->e:F

    :cond_a4
    :goto_a4
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_c

    :cond_a8
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void

    :pswitch_data_ac
    .packed-switch 0x1
        :pswitch_9c
        :pswitch_93
        :pswitch_7e
        :pswitch_7a
        :pswitch_71
        :pswitch_68
        :pswitch_5f
        :pswitch_56
        :pswitch_4d
        :pswitch_1e
    .end packed-switch
.end method

###### Class androidx.constraintlayout.widget.b.d (androidx.constraintlayout.widget.b$d)
.class public final Landroidx/constraintlayout/widget/b$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation


# instance fields
.field public a:I

.field public b:I

.field public c:F

.field public d:F


# virtual methods
.method public final a(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 6

    sget-object v0, Ld0/d;->j:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->getIndexCount()I

    move-result p2

    const/4 v0, 0x0

    :goto_b
    if-ge v0, p2, :cond_48

    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->getIndex(I)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1d

    iget v2, p0, Landroidx/constraintlayout/widget/b$d;->c:F

    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v1

    iput v1, p0, Landroidx/constraintlayout/widget/b$d;->c:F

    goto :goto_45

    :cond_1d
    if-nez v1, :cond_2e

    iget v2, p0, Landroidx/constraintlayout/widget/b$d;->a:I

    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v1

    iput v1, p0, Landroidx/constraintlayout/widget/b$d;->a:I

    sget-object v2, Landroidx/constraintlayout/widget/b;->d:[I

    aget v1, v2, v1

    iput v1, p0, Landroidx/constraintlayout/widget/b$d;->a:I

    goto :goto_45

    :cond_2e
    const/4 v2, 0x4

    if-ne v1, v2, :cond_3a

    iget v2, p0, Landroidx/constraintlayout/widget/b$d;->b:I

    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v1

    iput v1, p0, Landroidx/constraintlayout/widget/b$d;->b:I

    goto :goto_45

    :cond_3a
    const/4 v2, 0x3

    if-ne v1, v2, :cond_45

    iget v2, p0, Landroidx/constraintlayout/widget/b$d;->d:F

    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v1

    iput v1, p0, Landroidx/constraintlayout/widget/b$d;->d:F

    :cond_45
    :goto_45
    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    :cond_48
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

###### Class androidx.constraintlayout.widget.b.e (androidx.constraintlayout.widget.b$e)
.class public final Landroidx/constraintlayout/widget/b$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "e"
.end annotation


# static fields
.field public static final n:Landroid/util/SparseIntArray;


# instance fields
.field public a:F

.field public b:F

.field public c:F

.field public d:F

.field public e:F

.field public f:F

.field public g:F

.field public h:I

.field public i:F

.field public j:F

.field public k:F

.field public l:Z

.field public m:F


# direct methods
.method static constructor <clinit>()V
    .registers 8

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Landroidx/constraintlayout/widget/b$e;->n:Landroid/util/SparseIntArray;

    const/4 v1, 0x6

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    const/4 v3, 0x7

    const/4 v4, 0x2

    invoke-virtual {v0, v3, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v5, 0x8

    const/4 v6, 0x3

    invoke-virtual {v0, v5, v6}, Landroid/util/SparseIntArray;->append(II)V

    const/4 v7, 0x4

    invoke-virtual {v0, v7, v7}, Landroid/util/SparseIntArray;->append(II)V

    const/4 v7, 0x5

    invoke-virtual {v0, v7, v7}, Landroid/util/SparseIntArray;->append(II)V

    const/4 v7, 0x0

    invoke-virtual {v0, v7, v1}, Landroid/util/SparseIntArray;->append(II)V

    invoke-virtual {v0, v2, v3}, Landroid/util/SparseIntArray;->append(II)V

    invoke-virtual {v0, v4, v5}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x9

    invoke-virtual {v0, v6, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v2, 0xa

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0xb

    invoke-virtual {v0, v2, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v2, 0xc

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 6

    sget-object v0, Ld0/d;->l:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->getIndexCount()I

    move-result p2

    const/4 v0, 0x0

    :goto_b
    if-ge v0, p2, :cond_8e

    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->getIndex(I)I

    move-result v1

    sget-object v2, Landroidx/constraintlayout/widget/b$e;->n:Landroid/util/SparseIntArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseIntArray;->get(I)I

    move-result v2

    packed-switch v2, :pswitch_data_92

    goto/16 :goto_8a

    :pswitch_1c
    iget v2, p0, Landroidx/constraintlayout/widget/b$e;->h:I

    invoke-static {p1, v1, v2}, Landroidx/constraintlayout/widget/b;->f(Landroid/content/res/TypedArray;II)I

    move-result v1

    iput v1, p0, Landroidx/constraintlayout/widget/b$e;->h:I

    goto :goto_8a

    :pswitch_25
    const/4 v2, 0x1

    iput-boolean v2, p0, Landroidx/constraintlayout/widget/b$e;->l:Z

    iget v2, p0, Landroidx/constraintlayout/widget/b$e;->m:F

    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v1

    iput v1, p0, Landroidx/constraintlayout/widget/b$e;->m:F

    goto :goto_8a

    :pswitch_31
    iget v2, p0, Landroidx/constraintlayout/widget/b$e;->k:F

    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v1

    iput v1, p0, Landroidx/constraintlayout/widget/b$e;->k:F

    goto :goto_8a

    :pswitch_3a
    iget v2, p0, Landroidx/constraintlayout/widget/b$e;->j:F

    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v1

    iput v1, p0, Landroidx/constraintlayout/widget/b$e;->j:F

    goto :goto_8a

    :pswitch_43
    iget v2, p0, Landroidx/constraintlayout/widget/b$e;->i:F

    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v1

    iput v1, p0, Landroidx/constraintlayout/widget/b$e;->i:F

    goto :goto_8a

    :pswitch_4c
    iget v2, p0, Landroidx/constraintlayout/widget/b$e;->g:F

    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v1

    iput v1, p0, Landroidx/constraintlayout/widget/b$e;->g:F

    goto :goto_8a

    :pswitch_55
    iget v2, p0, Landroidx/constraintlayout/widget/b$e;->f:F

    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v1

    iput v1, p0, Landroidx/constraintlayout/widget/b$e;->f:F

    goto :goto_8a

    :pswitch_5e
    iget v2, p0, Landroidx/constraintlayout/widget/b$e;->e:F

    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v1

    iput v1, p0, Landroidx/constraintlayout/widget/b$e;->e:F

    goto :goto_8a

    :pswitch_67
    iget v2, p0, Landroidx/constraintlayout/widget/b$e;->d:F

    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v1

    iput v1, p0, Landroidx/constraintlayout/widget/b$e;->d:F

    goto :goto_8a

    :pswitch_70
    iget v2, p0, Landroidx/constraintlayout/widget/b$e;->c:F

    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v1

    iput v1, p0, Landroidx/constraintlayout/widget/b$e;->c:F

    goto :goto_8a

    :pswitch_79
    iget v2, p0, Landroidx/constraintlayout/widget/b$e;->b:F

    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v1

    iput v1, p0, Landroidx/constraintlayout/widget/b$e;->b:F

    goto :goto_8a

    :pswitch_82
    iget v2, p0, Landroidx/constraintlayout/widget/b$e;->a:F

    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v1

    iput v1, p0, Landroidx/constraintlayout/widget/b$e;->a:F

    :goto_8a
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_b

    :cond_8e
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void

    :pswitch_data_92
    .packed-switch 0x1
        :pswitch_82
        :pswitch_79
        :pswitch_70
        :pswitch_67
        :pswitch_5e
        :pswitch_55
        :pswitch_4c
        :pswitch_43
        :pswitch_3a
        :pswitch_31
        :pswitch_25
        :pswitch_1c
    .end packed-switch
.end method
