# frozen_string_literal: true

# SPDX-FileCopyrightText: Copyright 2026 GlobalFoundries PDK Authors
# SPDX-License-Identifier: Apache License 2.0

module GF180DRC
  # Connects electrically the appropriate layers
  module Connectivity
    BASE_CONNECTIONS = [
      %i[tgate poly2_drawn],
      %i[nom_gate poly2_drawn],
      %i[thick_gate poly2_drawn],
      %i[poly2_drawn contact],
      %i[dnwell_n ncomp_con],
      %i[dnwell dnwell_n],
      %i[lvpwell_out pcomp_con],
      %i[lvpwell_dn pcomp_con],
      %i[nwell ncomp_con],
      %i[mvsd ncomp_con],
      %i[mvpsd pcomp_con],
      %i[ncomp_con contact],
      %i[pcomp_con contact],
      %i[natcomp_con contact],
      %i[contact metal1_drawn],
      %i[metal1_drawn via1],
      %i[via1 metal2_drawn]
    ].freeze

    METAL_STACK = [
      [3, :metal2_drawn, :via2, :metal3_drawn],
      [4, :metal3_drawn, :via3, :metal4_drawn],
      [5, :metal4_drawn, :via4, :metal5_drawn],
      [6, :metal5_drawn, :via5, :metaltop_drawn]
    ].freeze

    def self.build(ctx, drc)
      BASE_CONNECTIONS.each { |a, b| drc.connect(ctx[a], ctx[b]) }

      mim_level = case ctx.mim_option
                  when 'A' then 3
                  when 'B' then ctx.metal_level_numerical
                  end

      METAL_STACK.each do |entry|
        level = entry[0]
        next unless ctx.metal_level_numerical >= level

        connect_metal_level(ctx, drc, entry, level == mim_level)
      end
    end

    def self.connect_metal_level(ctx, drc, stack_entry, split_mim)
      _level, from, via, to = stack_entry
      if split_mim
        via_no_mim = ctx[via].not(ctx[:fusetop])
        via_mim = ctx[via].and(ctx[:fusetop])
        drc.connect(ctx[from], via_no_mim)
        drc.connect(via_no_mim, ctx[to])
        drc.connect(ctx[:fusetop], via_mim)
        drc.connect(via_mim, ctx[to])
      else
        drc.connect(ctx[from], ctx[via])
        drc.connect(ctx[via], ctx[to])
      end
    end
  end
end
