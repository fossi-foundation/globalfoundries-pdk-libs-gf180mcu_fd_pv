# frozen_string_literal: true

# SPDX-FileCopyrightText: Copyright 2026 GlobalFoundries PDK Authors
# SPDX-License-Identifier: Apache License 2.0

#================================================
#--------------ZERO-AREA POLYGONS----------------
#================================================
#
# A zero-area polygon is a shape whose vertices enclose no area: a box with
# zero width or height, a polygon collapsed onto a single line, or the "point"
# polygon left behind by double-clicking while drawing a rectangle or a path.
# Such a shape carries no mask pattern, but it is still a legal GDS record, so
# it survives in the database, enlarges the bounding box of its cell and is
# routinely reported by foundry prechecks.
#
# Three properties of this check are easy to get wrong, and each one makes it
# fail silently -- the rule runs, reports nothing, and looks like a pass:
#
#   1. It must run with merged semantics OFF.  `with_area` merges its input by
#      default, and merging discards zero-area polygons before they can be
#      selected.
#
#   2. It must not use the generic layers.  The layers built in
#      generic_layers.rb are `.merged` in every run mode except `deep`, so the
#      zero-area shapes are already gone by the time a rule deck sees them.
#
#   3. It must not go through the DRC layer pipeline at all.  A zero-area
#      polygon does not survive `deep` (the deep shape store drops it on load)
#      nor `tiling` (the tiled processor drops it during evaluation), and
#      `deep` is the default run mode.  Only `flat` keeps it.
#
# Therefore the check reads the shapes straight from the source layout into an
# RBA::Region built by the *constructor* -- `RBA::Region.new(iterator)` keeps
# zero-area polygons, whereas `Region#insert` normalises them away -- with
# merged semantics switched off.  That is independent of the run mode, so the
# rule behaves identically under flat, deep and tiling.
#
# The layers to check are taken from ctx.source_layers, which generic_layers.rb
# fills in as it extracts them.  The layer numbers therefore live in exactly
# one place, and this check covers whatever the selected metal stack extracted,
# without repeating the metal-level conditions.
#
# See https://github.com/IHP-GmbH/TO_July2025/issues/22 for the original
# report and for the `raw` requirement.

# Selects the zero-area polygons of one GDS layer, bypassing the DRC layer
# pipeline.  Returns an empty region if the layout does not have the layer.
def zero_area_region(layout, cell, layer, datatype)
  index = layout.find_layer(layer, datatype)
  return RBA::Region.new if index.nil?

  # The constructor keeps zero-area polygons; Region#insert would drop them.
  shapes = RBA::Region.new(cell.begin_shapes_rec(index))
  shapes.merged_semantics = false
  shapes.with_area(0, false)
end

GF180_DRC_REGISTRY.register(
  id: 'zeroarea',
  path: __FILE__,
  priority: 10,
  tags: %w[all zeroarea]
) do
  logger.info('ZERO-AREA section (zeroarea)')

  layout = source.layout
  cell = source.cell_obj

  source_layers.each do |name, (layer, datatype)|
    logger.info("Executing rule #{name}_ZEROAREA")
    region = zero_area_region(layout, cell, layer, datatype)
    DRC::DRCLayer.new(drc, region)
                 .output("#{name}_ZEROAREA", "ZEROAREA : zero-area polygon on #{name}")
  end
end
