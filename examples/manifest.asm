format binary as 'axml'
include 'forgeaxml.inc'
include '../output/fasmg/axml.inc'

macro _manifest
    element 'manifest'
        attr_plain 'package', 'demo'
        element 'application'
            element 'activity'
                android_attr android.attr.name, 'demo.MainActivity'
                android_attr android.attr.exported, 1
                android_attr android.attr.launchMode, android.attr.launchMode.singleTask
                android_attr android.attr.screenOrientation, android.attr.screenOrientation.landscape
                android_attr android.attr.resizeableActivity, 1
            end element
        end element
    end element
end macro

axml_file _manifest
