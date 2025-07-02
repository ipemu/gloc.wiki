# Changes in program options

| parameter  | new option | removed option  | note                       |
| ---------- | ---------- | --------------- | -------------------------  |
| MAPLINE    | GMT_YX_K   |                 | Krovak map coordinates     |
| LOCFILES   |            | All <sup>[1](#foot1)</sup> except native NLL formats| input formats of phase file |
| LOCFILES   | HYPO3D     |                 | phase file format [HYPO3D] |
| LOCHYPOUT  |            |`SAVE_HYPO71_ALL`  | output format of location| 
|            |            |`SAVE_HYPO71_SUM`  |                          | 
|            |            |`SAVE_HYPOELL_ALL` |                          | 
|            |            |`SAVE_HYPOELL_SUM` |                          | 
|            |            |`SAVE_HYPOINV_SUM` |                          | 
|            |            |`SAVE_HYPOINVERSE_Y2000_ARC`|                 | 
|            |            |`SAVE_ALBERTO_3D_4`|                          | 
|            |            |`SAVE_FMAMP`       |                          | 
|            |            |`SAVE_SNAP_SUM`    |                          | 
| TRANS      |            | GLOBAL            | mode GLOBAL              |
| TRANS      |            | SIMPLE            | map projection           |
|            |            | SDC               |                          |
|            |            | LAMBERT           |                          |
|            |            | TRANS_MERC        |                          |


<a name="foot1">1</a>: Removed input formats of phase file
```
RENASS_DEP,
UUSS,
HYPO71, HYPO71_OV, HYPOELLIPSE, HYPO71_OV, HYPOINVERSE_Y2000_ARC,
INGV_BOLL, INGV_BOLL_LOCAL, INGV_ARCH, INGV_ARCH, INGV_ARCH, INGV_BOLL_LOCAL,
INGV_AUTOPICKS,
NCSN_Y2K_5,
PAOLO_OV,
ALBERTO_3D, ALBERTO_3D_4, ALBERTO_3D_4,
SIMULPS,
VELEST,
SED_LOC, SED_LOC_ERR, SED_LOC_ERR, SED_LOC_OLD,
ETH_LOC,
NEIC, NEIC_LATEST_EQS,
GEM,
ISC_IMS1.0,
CSEM_GSE2.0, CSEM_ALERT,
TEXNET_BULLETIN, TEXNET_BULLETIN__ZERO_WT_X, TEXNET_BULLETIN__ZERO_WT_X,
NCEDC_UCB,
HYPOCENTER,
HYPODD_PHA, HYPODD_CC, HYPODD_CT, HYPODD_,
RENASS_WWW, RENASS_DEP,
SEISAN,
NORDIC,
SAFOD,
INERIS,
EW_PKFILTER, EW_PTWC_HAWAII,
GEOFON
```

[HYPO3D]: https://github.com/firbas/hypo3d/wiki/file_hyp
