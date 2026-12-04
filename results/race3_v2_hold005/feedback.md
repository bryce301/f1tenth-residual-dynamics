# Training feedback

Overall: FAIL

| check | result | detail |
|---|---|---|
| training data identical to the published files | PASS |  |
| protected settings unchanged (vehicle, data, rollout.step_s, rollout.residual_hold_s) | FAIL | {"vehicle": {"mass_kg": 3.8, "cg_to_front_m": 0.159, "cg_to_rear_m": 0.171, "wheel_radius_m": 0.0524, "servo_gain": -0.952, "servo_offset": 0.454, "max_wheel_speed_mps": 12.0}, "data": {"steering_delay_s": 0.08, "min_speed_mps": 0.8, "min_run_s": 1.0, "validation_every": 4, "validation_files": ["race3_1130_231326.npz", "race3_1202_143621.npz"]}, "rollout": {"step_s": 0.002, "residual_hold_s": 0.05}} |
| scripts unchanged | FAIL | modified: ['core.py', 'fit_classical.py', 'train_residual.py']; explain every change in the feedback |
| rollout horizon is a whole number of residual intervals | PASS | 0.5 s |
| out/fitted.json exists | PASS |  |
| fitted parameters inside their bounds | PASS |  |
| integration step below the stability limit of the fitted model | PASS | step 2.0 ms, limit 5.30 ms |
| out/evaluation.json exists | PASS |  |
| out/dynamics_model.json exists | PASS |  |
| model format and interface | PASS |  |
| exported integration settings match config.yaml | PASS |  |
| exported parameters equal out/fitted.json | PASS |  |
| residual layer shapes | PASS | [[32, 6], [32, 32], [4, 32]] |
| residual limits and speed fade equal config.yaml | PASS |  |
| export self-check below 1e-4 | PASS | 1.92e-06 |
| reference vectors present | PASS |  |

## parameters at a bound (not determined by the data)

```
[]
```

## fitted parameters

```
{
 "front_cornering_stiffness_nprad": 92.7685317993164,
 "rear_cornering_stiffness_nprad": 99.52506256103516,
 "front_friction_coefficient": 0.39025044441223145,
 "rear_friction_coefficient": 0.46325013041496277,
 "yaw_inertia_kgm2": 0.07195062190294266,
 "driven_wheel_inertia_kgm2": 0.0014490426983684301,
 "wheel_torque_per_amp_nm": 0.02865014038980007,
 "loss_torque_nm": 0.3151015639305115
}
```

## controller substeps needed per 0.1 s

```
20
```

## held-out scaled error (lower is better)

```
{
 "classical": {
  "0.5s all": 0.7981,
  "0.5s grip": 0.7438,
  "0.5s slide": 1.0484,
  "1.0s all": 1.0979,
  "1.0s grip": 1.0006,
  "1.0s slide": 1.5358,
  "2.0s all": 1.5277,
  "2.0s grip": 1.3992,
  "2.0s slide": 2.1713
 },
 "classical + residual 32x32": {
  "0.5s all": 0.4963,
  "0.5s grip": 0.4653,
  "0.5s slide": 0.6407,
  "1.0s all": 0.5942,
  "1.0s grip": 0.5366,
  "1.0s slide": 0.8495,
  "2.0s all": 0.7968,
  "2.0s grip": 0.678,
  "2.0s slide": 1.3204
 },
 "classical + residual 64x64": {
  "0.5s all": 0.4944,
  "0.5s grip": 0.4589,
  "0.5s slide": 0.6564,
  "1.0s all": 0.6077,
  "1.0s grip": 0.5394,
  "1.0s slide": 0.9011,
  "2.0s all": 0.8287,
  "2.0s grip": 0.6969,
  "2.0s slide": 1.3998
 }
}
```

## held-out RMSE [yaw rate rad/s, speed m/s, sideslip rad, wheel speed m/s]

```
{
 "0.5s/classical/all": [
  0.2397,
  0.0971,
  0.0411,
  0.1828
 ],
 "0.5s/classical/grip": [
  0.2266,
  0.095,
  0.0362,
  0.1707
 ],
 "0.5s/classical/slide": [
  0.3023,
  0.1081,
  0.0613,
  0.2386
 ],
 "0.5s/classical + residual 32x32/all": [
  0.1304,
  0.0672,
  0.0269,
  0.1181
 ],
 "0.5s/classical + residual 32x32/grip": [
  0.124,
  0.0661,
  0.0232,
  0.1149
 ],
 "0.5s/classical + residual 32x32/slide": [
  0.1615,
  0.0729,
  0.0418,
  0.1345
 ],
 "0.5s/classical + residual 64x64/all": [
  0.1298,
  0.0666,
  0.027,
  0.1172
 ],
 "0.5s/classical + residual 64x64/grip": [
  0.1226,
  0.0656,
  0.0227,
  0.1131
 ],
 "0.5s/classical + residual 64x64/slide": [
  0.1638,
  0.0722,
  0.0436,
  0.1376
 ],
 "1.0s/classical/all": [
  0.2751,
  0.1579,
  0.0653,
  0.2229
 ],
 "1.0s/classical/grip": [
  0.2542,
  0.1503,
  0.0564,
  0.2084
 ],
 "1.0s/classical/slide": [
  0.3717,
  0.1955,
  0.102,
  0.2915
 ],
 "1.0s/classical + residual 32x32/all": [
  0.1465,
  0.0833,
  0.0359,
  0.1242
 ],
 "1.0s/classical + residual 32x32/grip": [
  0.1336,
  0.0809,
  0.0294,
  0.1198
 ],
 "1.0s/classical + residual 32x32/slide": [
  0.2045,
  0.0954,
  0.0606,
  0.1467
 ],
 "1.0s/classical + residual 64x64/all": [
  0.149,
  0.0836,
  0.0373,
  0.126
 ],
 "1.0s/classical + residual 64x64/grip": [
  0.1341,
  0.08,
  0.0302,
  0.1194
 ],
 "1.0s/classical + residual 64x64/slide": [
  0.2148,
  0.1015,
  0.0643,
  0.1581
 ],
 "2.0s/classical/all": [
  0.2996,
  0.2717,
  0.0873,
  0.3133
 ],
 "2.0s/classical/grip": [
  0.2777,
  0.2607,
  0.073,
  0.3008
 ],
 "2.0s/classical/slide": [
  0.4122,
  0.333,
  0.1488,
  0.3834
 ],
 "2.0s/classical + residual 32x32/all": [
  0.166,
  0.12,
  0.0522,
  0.152
 ],
 "2.0s/classical + residual 32x32/grip": [
  0.1453,
  0.1103,
  0.0397,
  0.1439
 ],
 "2.0s/classical + residual 32x32/slide": [
  0.2614,
  0.1687,
  0.1,
  0.1957
 ],
 "2.0s/classical + residual 64x64/all": [
  0.1736,
  0.1207,
  0.0556,
  0.1543
 ],
 "2.0s/classical + residual 64x64/grip": [
  0.15,
  0.1095,
  0.0423,
  0.1448
 ],
 "2.0s/classical + residual 64x64/slide": [
  0.2798,
  0.176,
  0.1065,
  0.2048
 ]
}
```

## change against the classical model

```
{
 "classical + residual 32x32": {
  "0.5s all": "-38 %",
  "0.5s grip": "-37 %",
  "0.5s slide": "-39 %",
  "1.0s all": "-46 %",
  "1.0s grip": "-46 %",
  "1.0s slide": "-45 %",
  "2.0s all": "-48 %",
  "2.0s grip": "-52 %",
  "2.0s slide": "-39 %"
 },
 "classical + residual 64x64": {
  "0.5s all": "-38 %",
  "0.5s grip": "-38 %",
  "0.5s slide": "-37 %",
  "1.0s all": "-45 %",
  "1.0s grip": "-46 %",
  "1.0s slide": "-41 %",
  "2.0s all": "-46 %",
  "2.0s grip": "-50 %",
  "2.0s slide": "-36 %"
 }
}
```

## held-out rollouts

```
{
 "0.5s/classical/all": 5513,
 "0.5s/classical/grip": 4667,
 "0.5s/classical/slide": 846,
 "1.0s/classical/all": 5263,
 "1.0s/classical/grip": 4472,
 "1.0s/classical/slide": 791,
 "2.0s/classical/all": 4815,
 "2.0s/classical/grip": 4158,
 "2.0s/classical/slide": 657
}
```

## exported residual

```
"32x32"
```

## environment

```
{
 "python": "3.12.3",
 "torch": "2.11.0+cu128",
 "platform": "Linux-6.8.0-149-generic-x86_64-with-glibc2.39",
 "commit": "0751c326d8165055eb11f74bf2df8f7bccc7f630",
 "uncommitted": "?? final_project/test/residual_race3_hold005/config.yaml\n?? final_project/test/residual_race3_hold005/core.py\n?? final_project/test/residual_race3_hold005/evaluate.py\n?? final_project/test/residual_race3_hold005/export_model.py\n?? final_project/test/residual_race3_hold005/fit_classical.py\n?? final_project/test/residual_race3_hold005/train_residual.py\n?? final_project/test/residual_race3_hold005/verify.py"
}
```

## settings

```
{
 "rollout": {
  "step_s": 0.002,
  "residual_hold_s": 0.05,
  "horizon_s": 0.5,
  "stride_s": 0.1,
  "error_scale": [
   0.5,
   0.3,
   0.1,
   0.5
  ]
 },
 "classical": {
  "epochs": 300,
  "learning_rate": 0.05
 },
 "residual": {
  "hidden": [
   32,
   32
  ],
  "limit": [
   8.0,
   4.0,
   2.0,
   12.0
  ],
  "fade_speed_mps": [
   0.8,
   1.5
  ],
  "epochs": 600,
  "batch_size": 2048,
  "learning_rate": 0.002,
  "weight_decay": 0.0001,
  "patience": 60
 }
}
```
