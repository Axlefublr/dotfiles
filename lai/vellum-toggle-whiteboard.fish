#!/usr/bin/env fish

if vellum status whiteboard --check
    vellum deactivate
else
    vellum whiteboard show
    vellum set filled --target text false
    mouse_mode_indicate
end
