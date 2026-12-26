format binary as 'axml'
include 'forgeaxml.inc'
include '../output/fasmg/axml.inc'

macro _layout
    element 'LinearLayout'
        android_attr android.attr.gravity, android.attr.gravity.center_horizontal or android.attr.gravity.bottom
        android_attr android.attr.orientation, android.attr.orientation.vertical
        attr_dp 'padding', 8
        android_attr android.attr.layout_width, android.attr.layout_width.match_parent
        android_attr android.attr.layout_height, android.attr.layout_height.wrap_content
    end element
end macro

axml_file _layout
