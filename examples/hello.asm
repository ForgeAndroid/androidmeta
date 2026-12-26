format binary as 'dex'
org 0

include 'forgedex.inc'
; For the entire SDK, replace these five lines with include '../output/fasmg/android.inc'.
include '../output/fasmg/android/app.inc'
include '../output/fasmg/android/graphics.inc'
include '../output/fasmg/android/os.inc'
include '../output/fasmg/android/widget.inc'
include '../output/fasmg/java/lang.inc'

macro _references
    deftype java.lang.Object
    deffield android.os.Build.VERSION.SDK_INT
end macro

macro _activity
    defclass 'Ldemo/MainActivity;', ACC_PUBLIC, android.app.Activity

    method '-><init>()V', ACC_PUBLIC, locals 0
        invoke_direct android.app.Activity.new, p0
        return_void
    end method

    method '->onCreate(Landroid/os/Bundle;)V', ACC_PUBLIC, locals 2
        invoke_super android.app.Activity.onCreate.Bundle, p0, p1
        new_instance v0, android.widget.TextView
        invoke_direct android.widget.TextView.new.Context, v0, p0

        sget v1, android.os.Build.VERSION.SDK_INT
        invoke_static java.lang.String.valueOf.int, v1
        move_result_object v1
        invoke_virtual android.widget.TextView.setText.CharSequence, v0, v1
        const v1, android.graphics.Color.BLUE.value
        invoke_virtual android.widget.TextView.setTextColor.int, v0, v1
        invoke_virtual android.app.Activity.setContentView.View, p0, v0
        return_void
    end method
end macro

dex_lists _activity, _references
dex_file
