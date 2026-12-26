#!/bin/bash
# This file is sourced by xinit(1) or a display manager's Xsession, not executed.

case ":$GTK3_MODULES:" in
    *:xapp-gtk3-module:*)
        # Already set, loading the module twice can crash applications
        ;;
    *)
        GTK3_MODULES="${GTK3_MODULES:+$GTK3_MODULES:}xapp-gtk3-module"
        ;;
esac

export GTK3_MODULES
