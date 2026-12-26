; Include after forgeaxml.inc. Explicit attr_* macros remain available.
if ~ definite __androidmeta_axml
__androidmeta_axml := 1
include 'android/attr.inc'

macro android_attr? key?*, value?*
    if key.format = android.format.boolean
        attr_bool key.name, value
    else if key.format = android.format.string
        attr_str key.name, value
    else if key.format = android.format.reference
        attr_ref key.name, value
    else if key.format = android.format.color
        attr_color key.name, value
    else if key.format = android.format.float
        attr_float key.name, value
    else if key.format = android.format.integer | (key.format and $30000) <> 0
        attr_int key.name, value
    else
        err 'Choose an explicit attr_* macro for ', key.name
    end if
end macro
