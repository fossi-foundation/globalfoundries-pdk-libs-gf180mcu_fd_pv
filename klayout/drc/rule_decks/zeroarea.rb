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
# See https://github.com/IHP-GmbH/TO_July2025/issues/22 for the original
# report and for the `raw` requirement.

# Layers are listed as [display name, GDS layer, GDS datatype] and mirror the
# layers extracted in generic_layers.rb.
ZERO_AREA_LAYERS_FEOL = [
  ['comp', 22, 0], ['dnwell', 12, 0], ['nwell', 21, 0], ['lvpwell', 204, 0],
  ['dualgate', 55, 0], ['poly2', 30, 0], ['nplus', 32, 0], ['pplus', 31, 0],
  ['sab', 49, 0], ['esd', 24, 0], ['resistor', 62, 0], ['fhres', 227, 0],
  ['fusetop', 75, 0], ['fusewindow_d', 96, 1], ['polyfuse', 220, 0],
  ['mvsd', 210, 0], ['mvpsd', 11, 39], ['nat', 5, 0], ['comp_dummy', 22, 4],
  ['poly2_dummy', 30, 4], ['schottky_diode', 241, 0], ['zener', 178, 0],
  ['comp_label', 22, 10], ['poly2_label', 30, 10], ['mdiode', 116, 5],
  ['ndmy', 111, 5], ['pmndmy', 152, 5]
].freeze

ZERO_AREA_LAYERS_MARKERS = [
  ['res_mk', 110, 5], ['opc_drc', 124, 5], ['v5_xtor', 112, 1],
  ['cap_mk', 117, 5], ['mos_cap_mk', 166, 5], ['ind_mk', 151, 5],
  ['diode_mk', 115, 5], ['drc_bjt', 127, 5], ['lvs_bjt', 118, 5],
  ['mim_l_mk', 117, 10], ['latchup_mk', 137, 5], ['guard_ring_mk', 167, 5],
  ['otp_mk', 173, 5], ['mtpmark', 122, 5], ['neo_ee_mk', 88, 17],
  ['sramcore', 108, 5], ['lvs_rf', 100, 5], ['lvs_drain', 100, 7],
  ['hvpolyrs', 123, 5], ['lvs_io', 119, 5], ['probe_mk', 13, 17],
  ['esd_mk', 24, 5], ['lvs_source', 100, 8], ['well_diode_mk', 153, 51],
  ['ldmos_xtor', 226, 0], ['plfuse', 125, 5], ['efuse_mk', 80, 5],
  ['mcell_feol_mk', 11, 17], ['ymtp_mk', 86, 17], ['dev_wf_mk', 128, 17],
  ['pad', 37, 0], ['ubmpperi', 183, 0], ['ubmparray', 184, 0],
  ['ubmeplate', 185, 0], ['pr_bndry', 0, 0], ['border', 63, 0]
].freeze

ZERO_AREA_LAYERS_M1M2 = [
  ['contact', 33, 0],
  ['metal1', 34, 0], ['metal1_slot', 34, 3], ['metal1_dummy', 34, 4],
  ['metal1_blk', 34, 5], ['metal1_label', 34, 10], ['metal1_res', 110, 11],
  ['via1', 35, 0],
  ['metal2', 36, 0], ['metal2_slot', 36, 3], ['metal2_dummy', 36, 4],
  ['metal2_blk', 36, 5], ['metal2_label', 36, 10], ['metal2_res', 110, 12]
].freeze

ZERO_AREA_LAYERS_M3 = [
  ['via2', 38, 0],
  ['metal3', 42, 0], ['metal3_slot', 42, 3], ['metal3_dummy', 42, 4],
  ['metal3_blk', 42, 5], ['metal3_label', 42, 10], ['metal3_res', 110, 13]
].freeze

ZERO_AREA_LAYERS_M4 = [
  ['via3', 40, 0],
  ['metal4', 46, 0], ['metal4_slot', 46, 3], ['metal4_dummy', 46, 4],
  ['metal4_blk', 46, 5], ['metal4_label', 46, 10], ['metal4_res', 110, 14]
].freeze

ZERO_AREA_LAYERS_M5 = [
  ['via4', 41, 0],
  ['metal5', 81, 0], ['metal5_slot', 81, 3], ['metal5_dummy', 81, 4],
  ['metal5_blk', 81, 5], ['metal5_label', 81, 10], ['metal5_res', 110, 15]
].freeze

ZERO_AREA_LAYERS_METALTOP = [
  ['via5', 82, 0],
  ['metaltop', 53, 0], ['metaltop_slot', 53, 3], ['metaltop_dummy', 53, 4],
  ['metaltop_blk', 53, 5], ['metaltop_label', 53, 10], ['metal6_res', 110, 16]
].freeze

# Shared helper in same file
#
# Collects the zero-area polygons of one layer, in top-cell coordinates.
# Returns an empty region when the layer is absent from the layout, so that
# the rule is still reported as "ran with no violations".
def zero_area_region(layout, cell, layer, datatype)
  index = layout.find_layer(layer, datatype)
  return RBA::Region.new if index.nil?

  # The constructor keeps zero-area polygons; Region#insert would drop them.
  shapes = RBA::Region.new(cell.begin_shapes_rec(index))
  shapes.merged_semantics = false
  shapes.with_area(0, false)
end

def zero_area_check(layers)
  layout = source.layout
  cell = source.cell_obj

  layers.each do |name, layer, datatype|
    logger.info("Executing rule #{name}_ZEROAREA")
    region = zero_area_region(layout, cell, layer, datatype)
    DRC::DRCLayer.new(drc, region)
                 .output("#{name}_ZEROAREA", "ZEROAREA : zero-area polygon on #{name}")
  end
end

# =========================================================
# FEOL
# =========================================================
GF180_DRC_REGISTRY.register(
  id: 'zeroarea_feol',
  path: __FILE__,
  priority: 10,
  tags: %w[all zeroarea]
) do
  logger.info('ZERO-AREA section (zeroarea_feol)')

  zero_area_check(ZERO_AREA_LAYERS_FEOL)
end

# =========================================================
# Markers / top-level
# =========================================================
GF180_DRC_REGISTRY.register(
  id: 'zeroarea_markers',
  path: __FILE__,
  priority: 10,
  tags: %w[all zeroarea]
) do
  logger.info('ZERO-AREA section (zeroarea_markers)')

  zero_area_check(ZERO_AREA_LAYERS_MARKERS)
end

# =========================================================
# M1/M2 + VIA1/CONTACT
# =========================================================
GF180_DRC_REGISTRY.register(
  id: 'zeroarea_m1m2',
  path: __FILE__,
  priority: 10,
  tags: %w[all zeroarea]
) do
  logger.info('ZERO-AREA section (zeroarea_m1m2)')

  zero_area_check(ZERO_AREA_LAYERS_M1M2)
end

# =========================================================
# M3/VIA2
# =========================================================
GF180_DRC_REGISTRY.register(
  id: 'zeroarea_m3',
  path: __FILE__,
  priority: 10,
  tags: %w[all zeroarea]
) do
  next unless ctx.metal_level_numerical >= 3

  logger.info('ZERO-AREA section (zeroarea_m3)')

  zero_area_check(ZERO_AREA_LAYERS_M3)
end

# =========================================================
# M4/VIA3
# =========================================================
GF180_DRC_REGISTRY.register(
  id: 'zeroarea_m4',
  path: __FILE__,
  priority: 10,
  tags: %w[all zeroarea]
) do
  next unless ctx.metal_level_numerical >= 4

  logger.info('ZERO-AREA section (zeroarea_m4)')

  zero_area_check(ZERO_AREA_LAYERS_M4)
end

# =========================================================
# M5/VIA4
# =========================================================
GF180_DRC_REGISTRY.register(
  id: 'zeroarea_m5',
  path: __FILE__,
  priority: 10,
  tags: %w[all zeroarea]
) do
  next unless ctx.metal_level_numerical >= 5

  logger.info('ZERO-AREA section (zeroarea_m5)')

  zero_area_check(ZERO_AREA_LAYERS_M5)
end

# =========================================================
# METALTOP/VIA5
# =========================================================
GF180_DRC_REGISTRY.register(
  id: 'zeroarea_metaltop',
  path: __FILE__,
  priority: 10,
  tags: %w[all zeroarea]
) do
  next unless ctx.metal_level_numerical >= 6

  logger.info('ZERO-AREA section (zeroarea_metaltop)')

  zero_area_check(ZERO_AREA_LAYERS_METALTOP)
end
