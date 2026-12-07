# frozen_string_literal: true

################################################################################################
# Copyright 2022 GlobalFoundries PDK Authors
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     https://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
################################################################################################

# Rule DF.1a_LV: Min. COMP Width. is 0.22µm
GF180_DRC_REGISTRY.register(
  id: 'df_1a_lv',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  comp_3p3v = comp.not_interacting(v5_xtor).not_interacting(dualgate)
  logger.info('Executing rule DF.1a_LV')
  df1a_l1 = comp_3p3v.width(0.22.um, euclidian)
  df1a_l1.output('DF.1a_LV', 'DF.1a_LV : Min. COMP Width. : 0.22µm')
  df1a_l1.forget
  comp_3p3v.forget
end

# Rule DF.1a_MV: Min. COMP Width. is 0.3µm
GF180_DRC_REGISTRY.register(
  id: 'df_1a_mv',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  comp_56v = comp.overlapping(dualgate)
  logger.info('Executing rule DF.1a_MV')
  df1a_l1 = comp_56v.not(mvsd.or(mvpsd)).width(0.3.um, euclidian)
  df1a_l1.output('DF.1a_MV', 'DF.1a_MV : Min. COMP Width. : 0.3µm')
  df1a_l1.forget
  comp_56v.forget
end

# Rule DF.1b_LV is not a DRC check
## Please refer to https://gf180mcu-pdk.readthedocs.io/en/latest/physical_verification/design_manual/drm_07_06.html

# Rule DF.1b_MV is not a DRC check
## Please refer to https://gf180mcu-pdk.readthedocs.io/en/latest/physical_verification/design_manual/drm_07_06.html

# Rule DF.1c: Min. COMP Width for MOSCAP. is 1µm
GF180_DRC_REGISTRY.register(
  id: 'df_1c',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  logger.info('Executing rule DF.1c')
  df1c_l1 = comp.and(mos_cap_mk).width(1.um, euclidian)
  df1c_l1.output('DF.1c', 'DF.1c : Min. COMP Width for MOSCAP. : 1µm')
  df1c_l1.forget
end

# Rule DF.2a_LV: Min Channel Width. is 0.22µm
GF180_DRC_REGISTRY.register(
  id: 'df_2a_lv',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  comp_3p3v = comp.not_interacting(v5_xtor).not_interacting(dualgate)
  logger.info('Executing rule DF.2a_LV')
  df_2a_3p3v = comp_3p3v.not(poly2_drawn).edges.and(tgate.edges)
  df2a_l1 = df_2a_3p3v.with_length(nil, 0.22.um)
  df2a_l1.output('DF.2a_LV', 'DF.2a_LV : Min Channel Width. : 0.22µm')
  df2a_l1.forget
  df_2a_3p3v.forget
  comp_3p3v.forget
end

# Rule DF.2a_MV: Min Channel Width. is 0.3µm
GF180_DRC_REGISTRY.register(
  id: 'df_2a_mv',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  comp_56v = comp.overlapping(dualgate)
  logger.info('Executing rule DF.2a_MV')
  df_2a_56v = comp_56v.not(poly2_drawn).edges.and(tgate.edges)
  df2a_l1 = df_2a_56v.with_length(nil, 0.3.um)
  df2a_l1.output('DF.2a_MV', 'DF.2a_MV : Min Channel Width. : nil,0.3µm')
  df2a_l1.forget
  df_2a_56v.forget
  comp_56v.forget
end

# Rule DF.2b: Max. COMP width for all cases except those used for capacitors,
## marked by 'MOS_CAP_MK' layer. is 100um
GF180_DRC_REGISTRY.register(
  id: 'df_2b',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  logger.info('Executing rule DF.2b')
  df2b_l1 = comp.not(mos_cap_mk).sized(-50.um).sized(50.um)
  df2b_l1.output('DF.2b',
                 "DF.2b : Max. COMP width for all cases except those used for capacitors,
                  marked by 'MOS_CAP_MK' layer: 100um")
  df2b_l1.forget
end

# Rule DF.3a_LV: Min. COMP Space is : 0.28µm
GF180_DRC_REGISTRY.register(
  id: 'df_3a_lv',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  comp_3p3v = comp.not_interacting(v5_xtor).not_interacting(dualgate)
  logger.info('Executing rule DF.3a_LV')
  df3a_l1 = comp_3p3v.not(otp_mk).space(0.28.um, euclidian)
  df3a_l1.output('DF.3a_LV',
                 'DF.3a_LV : Min. COMP Space is : 0.28µm. [P-substrate tap (PCOMP outside NWELL and DNWELL)
                  can be butted for different voltage devices as the potential is same]')
  df3a_l1.forget
  comp_3p3v.forget
end

# Rule DF.3a_MV: Min. COMP Space is : 0.36µm
GF180_DRC_REGISTRY.register(
  id: 'df_3a_mv',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  comp_56v = comp.overlapping(dualgate)
  logger.info('Executing rule DF.3a_MV')
  df3a_l1 = comp_56v.not(otp_mk).space(0.36.um, euclidian)
  df3a_l1.output('DF.3a_MV',
                 'DF.3a_MV :  Min. COMP Space is : 0.36µm. [P-substrate tap (PCOMP outside NWELL and DNWELL)
                  can be butted for different voltage devices as the potential is same]')
  df3a_l1.forget
  comp_56v.forget
end

# Rule DF.3b: Min./Max. NCOMP Space to PCOMP in the same well for butted COMP.
## (MOSCAP butting is not allowed). is 0 um
GF180_DRC_REGISTRY.register(
  id: 'df_3b',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  ncomp_butted = ncomp.interacting(pcomp)
  logger.info('Executing rule DF.3b')
  df_3b_same_well = ntap.not_outside(pactive).or(ptap.not_outside(nactive))
  df_3b_moscap = ncomp_butted.and(mos_cap_mk)
  df3b_l1 = comp.and(df_3b_same_well.or(df_3b_moscap))
  df3b_l1.output('DF.3b',
                 'DF.3b : Min./Max. NCOMP Space to PCOMP in the same well for butted COMP
                  (MOSCAP butting is not allowed): 0 um')
  df3b_l1.forget
  df_3b_same_well.forget
  df_3b_moscap.forget
  ncomp_butted.forget
end

# Rule DF.3c_LV: Min. COMP Space in BJT area (area marked by DRC_BJT layer). is 0.32µm
GF180_DRC_REGISTRY.register(
  id: 'df_3c_lv',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  comp_3p3v = comp.not_interacting(v5_xtor).not_interacting(dualgate)
  logger.info('Executing rule DF.3c_LV')
  df3c_l1 = comp_3p3v.and(drc_bjt).space(0.32.um, euclidian)
  df3c_l1.output('DF.3c_LV', 'DF.3c_LV : Min. COMP Space in BJT area (area marked by DRC_BJT layer). : 0.32µm')
  df3c_l1.forget
  comp_3p3v.forget
end

# Rule DF.3c_MV: Min. COMP Space in BJT area (area marked by DRC_BJT layer) hasn't been assessed.
GF180_DRC_REGISTRY.register(
  id: 'df_3c_mv',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  comp_56v = comp.overlapping(dualgate)
  logger.info('Executing rule DF.3c_MV')
  df3c_l1 = comp_56v.and(drc_bjt.interacting(comp_56v, 2))
  df3c_l1.output('DF.3c_MV',
                 "DF.3c_MV : Min. COMP Space in BJT area (area marked by DRC_BJT layer) hasn't been assessed.")
  df3c_l1.forget
  comp_56v.forget
end

# Rule DF.4a_LV: Min. (LVPWELL Space to NCOMP well tap) inside DNWELL. is 0.12µm
GF180_DRC_REGISTRY.register(
  id: 'df_4a_lv',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  ntap_dn3p3v = ntap_dn.and(dnwell_3p3v)
  logger.info('Executing rule DF.4a_LV')
  df4a_l1 = ntap_dn3p3v.separation(lvpwell_dn3p3v, 0.12.um, euclidian)
  df4a_l1.output('DF.4a_LV', 'DF.4a_LV : Min. (LVPWELL Space to NCOMP well tap) inside DNWELL. : 0.12µm')
  df4a_l1.forget
  ntap_dn3p3v.forget
end

# Rule DF.4a_MV: Min. (LVPWELL Space to NCOMP well tap) inside DNWELL. is 0.16µm
GF180_DRC_REGISTRY.register(
  id: 'df_4a_mv',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  ntap_dn56v = ntap_dn.and(dnwell_56v)
  logger.info('Executing rule DF.4a_MV')
  df4a_l1 = ntap_dn56v.separation(lvpwell_dn56v, 0.16.um, euclidian)
  df4a_l1.output('DF.4a_MV', 'DF.4a_MV : Min. (LVPWELL Space to NCOMP well tap) inside DNWELL. : 0.16µm')
  df4a_l1.forget
  ntap_dn56v.forget
end

# Rule DF.4b_LV: Min. DNWELL overlap of NCOMP well tap. is 0.62µm
GF180_DRC_REGISTRY.register(
  id: 'df_4b_lv',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  ntap_dn3p3v = ntap_dn.and(dnwell_3p3v)
  logger.info('Executing rule DF.4b_LV')
  df4b_l1 = ntap_dn3p3v.enclosed(dnwell_3p3v, 0.62.um, euclidian)
  df4b_l1.output('DF.4b_LV', 'DF.4b_LV : Min. DNWELL overlap of NCOMP well tap. : 0.62µm')
  df4b_l1.forget
  ntap_dn3p3v.forget
end

# Rule DF.4b_MV: Min. DNWELL overlap of NCOMP well tap. is 0.66µm
GF180_DRC_REGISTRY.register(
  id: 'df_4b_mv',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  ntap_dn56v = ntap_dn.and(dnwell_56v)
  logger.info('Executing rule DF.4b_MV')
  df4b_l1 = ntap_dn56v.enclosed(dnwell_56v, 0.66.um, euclidian)
  df4b_l1.output('DF.4b_MV', 'DF.4b_MV : Min. DNWELL overlap of NCOMP well tap. : 0.66µm')
  df4b_l1.forget
  ntap_dn56v.forget
end

# Rule DF.4c_LV: Min. (Nwell overlap of PCOMP) outside DNWELL. is 0.43µm
GF180_DRC_REGISTRY.register(
  id: 'df_4c_lv',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  logger.info('Executing rule DF.4c_LV')
  nw_n_dn_n_srm = nwell_n_dn.not(sramcore)
  nw_n_dn_n_srm3p3v = nw_n_dn_n_srm.not_interacting(v5_xtor).not_interacting(dualgate)
  df4c_pcomp3p3v = pcomp.and(nw_n_dn_n_srm3p3v)
  df4c_l1 = df4c_pcomp3p3v.enclosed(nw_n_dn_n_srm3p3v, 0.43.um, euclidian)
  df4c_l1.output('DF.4c_LV', 'DF.4c_LV : Min. (Nwell overlap of PCOMP) outside DNWELL. : 0.43µm')
  df4c_l1.forget
  df4c_pcomp3p3v.forget
  nw_n_dn_n_srm3p3v.forget
  nw_n_dn_n_srm.forget
end

# Rule DF.4c_MV: Min. (Nwell overlap of PCOMP) outside DNWELL. is 0.6µm
GF180_DRC_REGISTRY.register(
  id: 'df_4c_mv',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  logger.info('Executing rule DF.4c_MV')
  nw_n_dn_n_srm = nwell_n_dn.not(sramcore)
  nw_n_dn_n_srm56v = nw_n_dn_n_srm.overlapping(dualgate)
  df4c_pcomp56v = pcomp.and(nw_n_dn_n_srm56v)
  df4c_l1 = df4c_pcomp56v.enclosed(nw_n_dn_n_srm, 0.6.um, euclidian)
  df4c_l1.output('DF.4c_MV', 'DF.4c_MV : Min. (Nwell overlap of PCOMP) outside DNWELL. : 0.6µm')
  df4c_l1.forget
  df4c_pcomp56v.forget
  nw_n_dn_n_srm56v.forget
  nw_n_dn_n_srm.forget
end

# Rule DF.4d_LV: Min. (Nwell overlap of NCOMP) outside DNWELL. is 0.12µm
GF180_DRC_REGISTRY.register(
  id: 'df_4d_lv',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  comp_3p3v = comp.not_interacting(v5_xtor).not_interacting(dualgate)
  ncomp_3p3v = nplus.and(comp_3p3v)
  logger.info('Executing rule DF.4d_LV')
  df_4d_nwell = nwell_n_dn.not(ymtp_mk).not(neo_ee_mk)
  df_4d_ncomp3p3v = ncomp_3p3v.and(df_4d_nwell)
  df4d_l1 = df_4d_ncomp3p3v.enclosed(df_4d_nwell, 0.12.um, euclidian)
  df4d_l1.output('DF.4d_LV', 'DF.4d_LV : Min. (Nwell overlap of NCOMP) outside DNWELL. : 0.12µm')
  df4d_l1.forget
  df_4d_ncomp3p3v.forget
  df_4d_nwell.forget
  ncomp_3p3v.forget
  comp_3p3v.forget
end

# Rule DF.4d_MV: Min. (Nwell overlap of NCOMP) outside DNWELL. is 0.16µm
GF180_DRC_REGISTRY.register(
  id: 'df_4d_mv',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  comp_56v = comp.overlapping(dualgate)
  ncomp_56v = nplus.and(comp_56v)
  logger.info('Executing rule DF.4d_MV')
  df_4d_nwell = nwell_n_dn.not(ymtp_mk).not(neo_ee_mk)
  df_4d_ncomp56v = ncomp_56v.and(df_4d_nwell)
  df4d_l1 = df_4d_ncomp56v.enclosed(df_4d_nwell, 0.16.um, euclidian)
  df4d_l1.output('DF.4d_MV', 'DF.4d_MV : Min. (Nwell overlap of NCOMP) outside DNWELL. : 0.16µm')
  df4d_l1.forget
  df_4d_ncomp56v.forget
  df_4d_nwell.forget
  ncomp_56v.forget
  comp_56v.forget
end

# Rule DF.4e_LV: Min. DNWELL overlap of PCOMP. is 0.93µm
GF180_DRC_REGISTRY.register(
  id: 'df_4e_lv',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  pcomp_dn3p3v = pcomp.and(dnwell_3p3v)
  logger.info('Executing rule DF.4e_LV')
  df4e_l1 = pcomp_dn3p3v.enclosed(dnwell_3p3v, 0.93.um, euclidian)
  df4e_l1.output('DF.4e_LV', 'DF.4e_LV : Min. DNWELL overlap of PCOMP. : 0.93µm')
  df4e_l1.forget
  pcomp_dn3p3v.forget
end

# Rule DF.4e_MV: Min. DNWELL overlap of PCOMP. is 1.1µm
GF180_DRC_REGISTRY.register(
  id: 'df_4e_mv',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  pcomp_dn56v = pcomp.and(dnwell_56v)
  logger.info('Executing rule DF.4e_MV')
  df4e_l1 = pcomp_dn56v.enclosed(dnwell_56v, 1.1.um, euclidian)
  df4e_l1.output('DF.4e_MV', 'DF.4e_MV : Min. DNWELL overlap of PCOMP. : 1.1µm')
  df4e_l1.forget
  pcomp_dn56v.forget
end

# Rule DF.5_LV: Min. (LVPWELL overlap of PCOMP well tap) inside DNWELL. is 0.12µm
GF180_DRC_REGISTRY.register(
  id: 'df_5_lv',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  logger.info('Executing rule DF.5_LV')
  df5_l1 = ptap.and(lvpwell_dn3p3v).enclosed(lvpwell_dn3p3v, 0.12.um, euclidian)
  df5_l1.output('DF.5_LV', 'DF.5_LV : Min. (LVPWELL overlap of PCOMP well tap) inside DNWELL. : 0.12µm')
  df5_l1.forget
end

# Rule DF.5_MV: Min. (LVPWELL overlap of PCOMP well tap) inside DNWELL. is 0.16µm
GF180_DRC_REGISTRY.register(
  id: 'df_5_mv',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  logger.info('Executing rule DF.5_MV')
  df5_l1 = ptap.and(lvpwell_dn56v).enclosed(lvpwell_dn56v, 0.16.um, euclidian)
  df5_l1.output('DF.5_MV', 'DF.5_MV : Min. (LVPWELL overlap of PCOMP well tap) inside DNWELL. : 0.16µm')
  df5_l1.forget
end

# Rule DF.6_LV: Min. COMP extend beyond gate (it also means source/drain overhang). is 0.24µm
GF180_DRC_REGISTRY.register(
  id: 'df_6_lv',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  comp_3p3v = comp.not_interacting(v5_xtor).not_interacting(dualgate)
  logger.info('Executing rule DF.6_LV')
  df6_exclude = otp_mk.or(ymtp_mk).or(sramcore).or(mvsd).or(mvpsd)
  df6_comp = comp.interacting(tgate).not(df6_exclude)
  df6_poly = poly2_drawn.not(df6_exclude)
  df6_l1 = comp_3p3v.and(df6_comp).enclosing(df6_poly, 0.24.um, euclidian)
  df6_l1.output('DF.6_LV', 'DF.6_LV : Min. COMP extend beyond gate (it also means source/drain overhang). : 0.24µm')
  df6_l1.forget
  df6_poly.forget
  df6_comp.forget
  df6_exclude.forget
  comp_3p3v.forget
end

# Rule DF.6_MV: Min. COMP extend beyond gate (it also means source/drain overhang). is 0.4µm
GF180_DRC_REGISTRY.register(
  id: 'df_6_mv',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  comp_56v = comp.overlapping(dualgate)
  logger.info('Executing rule DF.6_MV')
  df6_exclude = otp_mk.or(ymtp_mk).or(sramcore)
  df6_comp = comp.interacting(tgate).not_interacting(df6_exclude)
  df6_poly = poly2_drawn.not_interacting(df6_exclude)
  # ignore edges inside mvsd/mvpsd
  df6_l1 = comp_56v.and(df6_comp).enclosing(df6_poly, 0.4.um, euclidian).outside(mvsd).outside(mvpsd)
  df6_l1.output('DF.6_MV', 'DF.6_MV : Min. COMP extend beyond gate (it also means source/drain overhang). : 0.4µm')
  df6_l1.forget
  df6_poly.forget
  df6_comp.forget
  df6_exclude.forget
  comp_56v.forget
end

# Rule DF.7_LV: Min. (LVPWELL Spacer to PCOMP) inside DNWELL. is 0.43µm
GF180_DRC_REGISTRY.register(
  id: 'df_7_lv',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  pcomp_dn3p3v = pcomp.and(dnwell_3p3v)
  logger.info('Executing rule DF.7_LV')
  df7_l1 = pcomp_dn3p3v.separation(lvpwell_dn3p3v, 0.43.um, euclidian)
  df7_l1.output('DF.7_LV', 'DF.7_LV : Min. (LVPWELL Spacer to PCOMP) inside DNWELL. : 0.43µm')
  df7_l1.forget
  pcomp_dn3p3v.forget
end

# Rule DF.7_MV: Min. (LVPWELL Spacer to PCOMP) inside DNWELL. is 0.6µm
GF180_DRC_REGISTRY.register(
  id: 'df_7_mv',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  pcomp_dn56v = pcomp.and(dnwell_56v)
  logger.info('Executing rule DF.7_MV')
  df7_l1 = pcomp_dn56v.not(sramcore).separation(lvpwell_dn56v, 0.6.um, euclidian)
  df7_l1.output('DF.7_MV', 'DF.7_MV : Min. (LVPWELL Spacer to PCOMP) inside DNWELL. : 0.6µm')
  df7_l1.forget
  pcomp_dn56v.forget
end

# Rule DF.8_LV: Min. (LVPWELL overlap of NCOMP) Inside DNWELL. is 0.43µm
GF180_DRC_REGISTRY.register(
  id: 'df_8_lv',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  logger.info('Executing rule DF.8_LV')
  ncomp_dn3p3v = ncomp.and(dnwell_3p3v)
  df8_l1 = ncomp_dn3p3v.and(lvpwell_dn3p3v).enclosed(lvpwell_dn3p3v, 0.43.um, euclidian)
  df8_l1.output('DF.8_LV', 'DF.8_LV : Min. (LVPWELL overlap of NCOMP) Inside DNWELL. : 0.43µm')
  df8_l1.forget
  ncomp_dn3p3v.forget
end

# Rule DF.8_MV: Min. (LVPWELL overlap of NCOMP) Inside DNWELL. is 0.6µm
GF180_DRC_REGISTRY.register(
  id: 'df_8_mv',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  logger.info('Executing rule DF.8_MV')
  ncomp_dn56v = ncomp.and(dnwell_56v)
  df8_l1 = ncomp_dn56v.and(lvpwell_dn56v).not(sramcore).enclosed(lvpwell_dn56v, 0.6.um, euclidian)
  df8_l1.output('DF.8_MV', 'DF.8_MV : Min. (LVPWELL overlap of NCOMP) Inside DNWELL. : 0.6µm')
  df8_l1.forget
  ncomp_dn56v.forget
end

# Rule DF.9: Min. COMP area (um2). is 0.2025µm²
GF180_DRC_REGISTRY.register(
  id: 'df_9',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  logger.info('Executing rule DF.9')
  df9_l1 = comp.not(otp_mk).with_area(nil, 0.2025.um)
  df9_l1.output('DF.9', 'DF.9 : Min. COMP area (um2). : 0.2025µm²')
  df9_l1.forget
end

# Rule DF.10: Min. field area (um2). is 0.26µm²
GF180_DRC_REGISTRY.register(
  id: 'df_10',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  logger.info('Executing rule DF.10')
  df10_l1 = comp.holes.not(comp).with_area(nil, 0.26.um)
  df10_l1.output('DF.10', 'DF.10 : Min. field area (um2). : 0.26µm²')
  df10_l1.forget
end

# Rule DF.11: Min. Length of butting COMP edge. is 0.3µm
GF180_DRC_REGISTRY.register(
  id: 'df_11',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  logger.info('Executing rule DF.11')
  # TODO: total length of two touching edges at 90° is not considered
  df11_l1 = (ncomp.edges & pcomp.edges).with_length(nil, 0.3.um)
  df11_l1.output('DF.11', 'DF.11 : Min. Length of butting COMP edge. : 0.3µm')
  df11_l1.forget
end

# Rule DF.12: COMP not covered by Nplus or Pplus is forbidden (except those COMP under marking).
GF180_DRC_REGISTRY.register(
  id: 'df_12',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  logger.info('Executing rule DF.12')
  df12_l1 = comp.not_interacting(schottky_diode).not(nplus).not(pplus)
  df12_l1.output('DF.12',
                 'DF.12 : COMP not covered by Nplus or Pplus is forbidden (except those COMP under marking).')
  df12_l1.forget
end

# Rule DF.13_LV: Max distance of Nwell tap (NCOMP inside Nwell) from (PCOMP inside Nwell) is 20um.
GF180_DRC_REGISTRY.register(
  id: 'df_13_lv',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  # Size ntap by 20um, staying inside all_nwell, using octagon_limit to approximate a circle.
  # Use steps of 0.5, compatible with min space of nwell (0.6) and of DNWELL (2.5).
  logger.info('Preparations for rule DF.13_LV')
  df13_ntap_sized = ntap.sized(20.um, size_inside(all_nwell), steps(40), octagon_limit)
  df13_ntap_sized_by20 = df13_ntap_sized
  logger.info('Executing rule DF.13_LV')
  pactive_3p3v = pactive.not_interacting(v5_xtor).not_interacting(dualgate)
  df13_l1 = pactive_3p3v.not_interacting(df13_ntap_sized_by20)
  df13_l1.output('DF.13_LV',
                 'DF.13_LV : Max distance of Nwell tap (NCOMP inside Nwell) from (PCOMP inside Nwell): 20um')
  df13_l1.forget
  pactive_3p3v.forget
  df13_ntap_sized_by20.forget
  df13_ntap_sized.forget
end

# Rule DF.13_MV: Max distance of Nwell tap (NCOMP inside Nwell) from (PCOMP inside Nwell) is 15um.
GF180_DRC_REGISTRY.register(
  id: 'df_13_mv',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  # Size ntap by 15um, staying inside all_nwell, using octagon_limit to approximate a circle.
  # Use steps of 0.5, compatible with min space of nwell (0.6) and of DNWELL (2.5).
  logger.info('Preparations for rule DF.13_MV')
  df13_ntap_sized = ntap.sized(15.um, size_inside(all_nwell), steps(30), octagon_limit)
  df13_ntap_sized_by15 = df13_ntap_sized
  logger.info('Executing rule DF.13_MV')
  pactive_56v = pactive.overlapping(dualgate)
  df13_l1 = pactive_56v.not_interacting(df13_ntap_sized_by15)
  df13_l1.output('DF.13_MV',
                 'DF.13_MV : Max distance of Nwell tap (NCOMP inside Nwell) from (PCOMP inside Nwell): 15um')
  df13_l1.forget
  pactive_56v.forget
  df13_ntap_sized_by15.forget
  df13_ntap_sized.forget
end

# Rule DF.14_LV: Max distance of substrate tap (PCOMP outside Nwell) from (NCOMP outside Nwell) is 20um.
GF180_DRC_REGISTRY.register(
  id: 'df_14_lv',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  logger.info('Executing rule DF.14_LV')
  nactive_3p3v = nactive.not_interacting(v5_xtor).not_interacting(dualgate)
  # A tap only counts in its own p-region: the substrate, or one isolated p-well (LVPWELL in DNWELL).
  df14_ptap_sub = ptap.not(dnwell)
  df14_ptap_pw = ptap.and(dnwell_p)
  # Size the taps without crossing a well boundary. octagon_limit reaches 8.3% further toward the
  # corners of the octagon, so size by 18.4um: that is 19.92um at most, and what it reaches is good.
  # Use steps of 0.46, compatible with min width of DNWELL (1.7) and min space of LVPWELL (0.86).
  df14_ptap_sub_sized = df14_ptap_sub.sized(18.4.um, size_outside(dnwell), steps(40), octagon_limit)
  df14_ptap_pw_sized = df14_ptap_pw.sized(18.4.um, size_inside(dnwell_p), steps(40), octagon_limit)
  df14_poss_bad_active = nactive_3p3v.not_interacting(df14_ptap_sub_sized.join(df14_ptap_pw_sized))
  # The final check is the exact distance, where the connection stays in the same p-region too.
  df14_good_sub = df14_poss_bad_active.sep(df14_ptap_sub, 20.um).polygons.outside(dnwell)
  df14_good_pw = df14_poss_bad_active.sep(df14_ptap_pw, 20.um).polygons.inside(dnwell_p)
  df14_l1 = df14_poss_bad_active.not_interacting(df14_good_sub.join(df14_good_pw))
  df14_l1.output('DF.14_LV',
                 'DF.14_LV : Max distance of substrate tap (PCOMP outside Nwell) from (NCOMP outside Nwell): 20um')
  df14_l1.forget
  df14_good_sub.forget
  df14_good_pw.forget
  df14_poss_bad_active.forget
  df14_ptap_sub_sized.forget
  df14_ptap_pw_sized.forget
  df14_ptap_sub.forget
  df14_ptap_pw.forget
  nactive_3p3v.forget
end

# Rule DF.14_MV: Max distance of substrate tap (PCOMP outside Nwell) from (NCOMP outside Nwell) is 15um.
GF180_DRC_REGISTRY.register(
  id: 'df_14_mv',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  logger.info('Executing rule DF.14_MV')
  nactive_56v = nactive.overlapping(dualgate)
  # A tap only counts in its own p-region: the substrate, or one isolated p-well (LVPWELL in DNWELL).
  df14_ptap_sub = ptap.not(dnwell)
  df14_ptap_pw = ptap.and(dnwell_p)
  # Size the taps without crossing a well boundary. octagon_limit reaches 8.3% further toward the
  # corners of the octagon, so size by 13.8um: that is 14.94um at most, and what it reaches is good.
  # Use steps of 0.46, compatible with min width of DNWELL (1.7) and min space of LVPWELL (0.86).
  df14_ptap_sub_sized = df14_ptap_sub.sized(13.8.um, size_outside(dnwell), steps(30), octagon_limit)
  df14_ptap_pw_sized = df14_ptap_pw.sized(13.8.um, size_inside(dnwell_p), steps(30), octagon_limit)
  df14_poss_bad_active = nactive_56v.not_interacting(df14_ptap_sub_sized.join(df14_ptap_pw_sized))
  # The final check is the exact distance, where the connection stays in the same p-region too.
  df14_good_sub = df14_poss_bad_active.sep(df14_ptap_sub, 15.um).polygons.outside(dnwell)
  df14_good_pw = df14_poss_bad_active.sep(df14_ptap_pw, 15.um).polygons.inside(dnwell_p)
  df14_l1 = df14_poss_bad_active.not_interacting(df14_good_sub.join(df14_good_pw))
  df14_l1.output('DF.14_MV',
                 'DF.14_MV : Max distance of substrate tap (PCOMP outside Nwell) from (NCOMP outside Nwell): 15um')
  df14_l1.forget
  df14_good_sub.forget
  df14_good_pw.forget
  df14_poss_bad_active.forget
  df14_ptap_sub_sized.forget
  df14_ptap_pw_sized.forget
  df14_ptap_sub.forget
  df14_ptap_pw.forget
  nactive_56v.forget
end

# Rule DF.15a_LV is not a DRC check
## Please refer to https://gf180mcu-pdk.readthedocs.io/en/latest/physical_verification/design_manual/drm_07_06.html

# Rule DF.15a_MV is not a DRC check
## Please refer to https://gf180mcu-pdk.readthedocs.io/en/latest/physical_verification/design_manual/drm_07_06.html

# Rule DF.15b_LV is not a DRC check
## Please refer to https://gf180mcu-pdk.readthedocs.io/en/latest/physical_verification/design_manual/drm_07_06.html

# Rule DF.15b_MV is not a DRC check
## Please refer to https://gf180mcu-pdk.readthedocs.io/en/latest/physical_verification/design_manual/drm_07_06.html

# Rule DF.16_LV: Min. space from (Nwell outside DNWELL) to (NCOMP outside Nwell and DNWELL). is 0.43µm
GF180_DRC_REGISTRY.register(
  id: 'df_16_lv',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  comp_3p3v   = comp.not_interacting(v5_xtor).not_interacting(dualgate)
  ncomp_3p3v  = nplus.and(comp_3p3v)
  ncomp_out_nw_dn  = ncomp.not(nwell).not(dnwell)
  nwell_n_dn3p3v   = nwell_n_dn.not_interacting(v5_xtor).not_interacting(dualgate)
  logger.info('Executing rule DF.16_LV')
  df16_l1 = ncomp_out_nw_dn.interacting(ncomp_3p3v).not(ymtp_mk.or(sramcore)).separation(
    nwell_n_dn3p3v.not(ymtp_mk), 0.43.um, euclidian
  )
  df16_l1.output('DF.16_LV',
                 'DF.16_LV : Min. space from (Nwell outside DNWELL) to (NCOMP outside Nwell and DNWELL). : 0.43µm')
  df16_l1.forget
  nwell_n_dn3p3v.forget
  ncomp_out_nw_dn.forget
  ncomp_3p3v.forget
  comp_3p3v.forget
end

# Rule DF.16_MV: Min. space from (Nwell outside DNWELL) to (NCOMP outside Nwell and DNWELL). is 0.6µm
GF180_DRC_REGISTRY.register(
  id: 'df_16_mv',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  comp_56v        = comp.overlapping(dualgate)
  ncomp_56v       = nplus.and(comp_56v)
  ncomp_out_nw_dn = ncomp.not(nwell).not(dnwell)
  nwell_n_dn56v   = nwell_n_dn.overlapping(dualgate)
  logger.info('Executing rule DF.16_MV')
  df16_l1 = ncomp_out_nw_dn.interacting(ncomp_56v).not_inside(ymtp_mk.or(sramcore)).separation(
    nwell_n_dn56v.not(ymtp_mk), 0.6.um, euclidian
  )
  df16_l1.output('DF.16_MV',
                 'DF.16_MV : Min. space from (Nwell outside DNWELL) to (NCOMP outside Nwell and DNWELL). : 0.6µm')
  df16_l1.forget
  nwell_n_dn56v.forget
  ncomp_out_nw_dn.forget
  ncomp_56v.forget
  comp_56v.forget
end

# Rule DF.17_LV: Min. space from (Nwell Outside DNWELL) to (PCOMP outside Nwell and DNWELL) is 0.12µm.
GF180_DRC_REGISTRY.register(
  id: 'df_17_lv',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  comp_3p3v = comp.not_interacting(v5_xtor).not_interacting(dualgate)
  pcomp_out_nw_dn = pcomp.not(nwell).not(dnwell)
  nwell_n_dn3p3v  = nwell_n_dn.not_interacting(v5_xtor).not_interacting(dualgate)
  pcomp_3p3v = pplus.and(comp_3p3v)
  logger.info('Executing rule DF.17_LV')
  df17_l1 = pcomp_3p3v.and(pcomp_out_nw_dn).separation(nwell_n_dn3p3v, 0.12.um, euclidian)
  df17_l1.output('DF.17_LV',
                 'DF.17_LV : Min. space from (Nwell Outside DNWELL) to (PCOMP outside Nwell and DNWELL). : 0.12µm')
  df17_l1.forget
  pcomp_3p3v.forget
  nwell_n_dn3p3v.forget
  pcomp_out_nw_dn.forget
  comp_3p3v.forget
end

# Rule DF.17_MV: Min. space from (Nwell Outside DNWELL) to (PCOMP outside Nwell and DNWELL) is 0.16µm.
GF180_DRC_REGISTRY.register(
  id: 'df_17_mv',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  comp_56v        = comp.overlapping(dualgate)
  pcomp_out_nw_dn = pcomp.not(nwell).not(dnwell)
  nwell_n_dn56v   = nwell_n_dn.overlapping(dualgate)
  pcomp_56v       = pplus.and(comp_56v)
  logger.info('Executing rule DF.17_MV')
  df17_l1 = pcomp_56v.and(pcomp_out_nw_dn).separation(nwell_n_dn56v, 0.16.um, euclidian)
  df17_l1.output('DF.17_MV',
                 'DF.17_MV : Min. space from (Nwell Outside DNWELL) to (PCOMP outside Nwell and DNWELL). : 0.16µm')
  df17_l1.forget
  pcomp_56v.forget
  nwell_n_dn56v.forget
  pcomp_out_nw_dn.forget
  comp_56v.forget
end

# Rule DF.18: Min. DNWELL space to (PCOMP outside Nwell and DNWELL) is 2.5µm.
GF180_DRC_REGISTRY.register(
  id: 'df_18',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  pcomp_out_nw_dn = pcomp.not(nwell).not(dnwell)
  logger.info('Executing rule DF.18')
  df18_l1 = pcomp_out_nw_dn.separation(dnwell, 2.5.um, euclidian)
  df18_l1.output('DF.18', 'DF.18 : Min. DNWELL space to (PCOMP outside Nwell and DNWELL). : 2.5µm')
  df18_l1.forget
  pcomp_out_nw_dn.forget
end

# Rule DF.19_LV: Min. DNWELL space to (NCOMP outside Nwell and DNWELL) is 3.2µm.
GF180_DRC_REGISTRY.register(
  id: 'df_19_lv',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  comp_3p3v       = comp.not_interacting(v5_xtor).not_interacting(dualgate)
  ncomp_3p3v      = nplus.and(comp_3p3v)
  ncomp_out_nw_dn = ncomp.not(nwell).not(dnwell)
  logger.info('Executing rule DF.19_LV')
  df19_l1 = ncomp_out_nw_dn.interacting(ncomp_3p3v).separation(dnwell, 3.2.um, euclidian)
  df19_l1.output('DF.19_LV', 'DF.19_LV : Min. DNWELL space to (NCOMP outside Nwell and DNWELL). : 3.2µm')
  df19_l1.forget
  ncomp_out_nw_dn.forget
  ncomp_3p3v.forget
  comp_3p3v.forget
end

# Rule DF.19_MV: Min. DNWELL space to (NCOMP outside Nwell and DNWELL) is 3.28µm.
GF180_DRC_REGISTRY.register(
  id: 'df_19_mv',
  path: __FILE__,
  priority: 0,
  tags: %w[all feol comp]
) do
  comp_56v        = comp.overlapping(dualgate)
  ncomp_56v       = nplus.and(comp_56v)
  ncomp_out_nw_dn = ncomp.not(nwell).not(dnwell)
  logger.info('Executing rule DF.19_MV')
  df19_l1 = ncomp_out_nw_dn.interacting(ncomp_56v).separation(dnwell, 3.28.um, euclidian)
  df19_l1.output('DF.19_MV', 'DF.19_MV : Min. DNWELL space to (NCOMP outside Nwell and DNWELL). : 3.28µm')
  df19_l1.forget
  ncomp_out_nw_dn.forget
  ncomp_56v.forget
  comp_56v.forget
end
