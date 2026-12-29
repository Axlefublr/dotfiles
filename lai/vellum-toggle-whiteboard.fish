#!/usr/bin/env fish

if vellum status whiteboard --check
    vellum deactivate
else
    vellum whiteboard show
    mouse_mode_indicate
end
