package com.meowarex.rlmobile.nothing

import android.os.Build

/** What only exists on phones with Nothing OS. */
object NothingPhone {
    val isNothing: Boolean = Build.MANUFACTURER.equals("Nothing", ignoreCase = true)
}
