# Training feedback

Overall: PASS

| check | result | detail |
|---|---|---|
| training data identical to the published files | PASS |  |
| protected settings unchanged (vehicle, data, rollout.step_s, rollout.residual_hold_s) | PASS | {"vehicle": {"mass_kg": 3.8, "cg_to_front_m": 0.159, "cg_to_rear_m": 0.171, "wheel_radius_m": 0.0524, "servo_gain": -0.952, "servo_offset": 0.454, "max_wheel_speed_mps": 12.0}, "data": {"steering_delay_s": 0.08, "min_speed_mps": 0.8, "min_run_s": 1.0, "validation_every": 4, "validation_files": ["race3_1130_231326.npz"]}, "rollout": {"step_s": 0.002, "residual_hold_s": 0.1}} |
| scripts unchanged | PASS |  |
| rollout horizon is a whole number of residual intervals | PASS | 0.5 s |
| out/fitted.json exists | PASS |  |
| fitted parameters inside their bounds | PASS |  |
| integration step below the stability limit of the fitted model | PASS | step 2.0 ms, limit 4.37 ms |
| out/evaluation.json exists | PASS |  |
| out/dynamics_model.json exists | PASS |  |
| model format and interface | PASS |  |
| exported integration settings match config.yaml | PASS |  |
| exported parameters equal out/fitted.json | PASS |  |
| residual layer shapes | PASS | [[32, 6], [32, 32], [4, 32]] |
| residual limits and speed fade equal config.yaml | PASS |  |
| export self-check below 1e-4 | PASS | 1.74e-06 |
| reference vectors present | PASS |  |

## parameters at a bound (not determined by the data)

```
[]
```

## fitted parameters

```
{
 "front_cornering_stiffness_nprad": 85.1902847290039,
 "rear_cornering_stiffness_nprad": 99.71172332763672,
 "front_friction_coefficient": 0.4007166624069214,
 "rear_friction_coefficient": 0.46969443559646606,
 "yaw_inertia_kgm2": 0.06916001439094543,
 "driven_wheel_inertia_kgm2": 0.0011957746464759111,
 "wheel_torque_per_amp_nm": 0.02841634675860405,
 "loss_torque_nm": 0.3098166882991791
}
```

## controller substeps needed per 0.1 s

```
24
```

## held-out scaled error (lower is better)

```
{
 "classical": {
  "0.5s all": 0.9565,
  "0.5s grip": 0.8682,
  "0.5s slide": 1.0919,
  "1.0s all": 1.4975,
  "1.0s grip": 1.3212,
  "1.0s slide": 1.7743,
  "2.0s all": 2.4209,
  "2.0s grip": 2.0441,
  "2.0s slide": 3.1039
 },
 "classical + residual 32x32": {
  "0.5s all": 0.635,
  "0.5s grip": 0.5698,
  "0.5s slide": 0.7338,
  "1.0s all": 0.8507,
  "1.0s grip": 0.6894,
  "1.0s slide": 1.0847,
  "2.0s all": 1.3191,
  "2.0s grip": 1.0193,
  "2.0s slide": 1.8201
 },
 "classical + residual 64x64": {
  "0.5s all": 0.6259,
  "0.5s grip": 0.5743,
  "0.5s slide": 0.706,
  "1.0s all": 0.8376,
  "1.0s grip": 0.7149,
  "1.0s slide": 1.0242,
  "2.0s all": 1.2469,
  "2.0s grip": 1.0484,
  "2.0s slide": 1.6053
 }
}
```

## held-out RMSE [yaw rate rad/s, speed m/s, sideslip rad, wheel speed m/s]

```
{
 "0.5s/classical/all": [
  0.2781,
  0.1006,
  0.0532,
  0.229
 ],
 "0.5s/classical/grip": [
  0.2577,
  0.093,
  0.0458,
  0.2137
 ],
 "0.5s/classical/slide": [
  0.3101,
  0.1126,
  0.0641,
  0.2533
 ],
 "0.5s/classical + residual 32x32/all": [
  0.1683,
  0.0713,
  0.0365,
  0.1585
 ],
 "0.5s/classical + residual 32x32/grip": [
  0.1566,
  0.0672,
  0.0281,
  0.1563
 ],
 "0.5s/classical + residual 32x32/slide": [
  0.1866,
  0.0778,
  0.0476,
  0.1622
 ],
 "0.5s/classical + residual 64x64/all": [
  0.1649,
  0.0703,
  0.0361,
  0.1564
 ],
 "0.5s/classical + residual 64x64/grip": [
  0.1598,
  0.0674,
  0.0284,
  0.1551
 ],
 "0.5s/classical + residual 64x64/slide": [
  0.1733,
  0.0751,
  0.0464,
  0.1585
 ],
 "1.0s/classical/all": [
  0.3547,
  0.1746,
  0.1036,
  0.2864
 ],
 "1.0s/classical/grip": [
  0.3151,
  0.1566,
  0.0889,
  0.2674
 ],
 "1.0s/classical/slide": [
  0.4173,
  0.2033,
  0.126,
  0.3182
 ],
 "1.0s/classical + residual 32x32/all": [
  0.2101,
  0.0966,
  0.0573,
  0.17
 ],
 "1.0s/classical + residual 32x32/grip": [
  0.1823,
  0.0852,
  0.0406,
  0.1556
 ],
 "1.0s/classical + residual 32x32/slide": [
  0.253,
  0.1144,
  0.0791,
  0.1935
 ],
 "1.0s/classical + residual 64x64/all": [
  0.2026,
  0.0966,
  0.0558,
  0.1748
 ],
 "1.0s/classical + residual 64x64/grip": [
  0.1882,
  0.0862,
  0.0429,
  0.1604
 ],
 "1.0s/classical + residual 64x64/slide": [
  0.2264,
  0.113,
  0.0738,
  0.1984
 ],
 "2.0s/classical/all": [
  0.4269,
  0.336,
  0.1708,
  0.4896
 ],
 "2.0s/classical/grip": [
  0.3865,
  0.3052,
  0.1355,
  0.4213
 ],
 "2.0s/classical/slide": [
  0.5059,
  0.3965,
  0.2312,
  0.6158
 ],
 "2.0s/classical + residual 32x32/all": [
  0.2736,
  0.1715,
  0.096,
  0.2193
 ],
 "2.0s/classical + residual 32x32/grip": [
  0.228,
  0.1353,
  0.0686,
  0.1985
 ],
 "2.0s/classical + residual 32x32/slide": [
  0.3553,
  0.2331,
  0.1391,
  0.2601
 ],
 "2.0s/classical + residual 64x64/all": [
  0.2643,
  0.1623,
  0.0894,
  0.2145
 ],
 "2.0s/classical + residual 64x64/grip": [
  0.232,
  0.1352,
  0.0713,
  0.2073
 ],
 "2.0s/classical + residual 64x64/slide": [
  0.3254,
  0.2108,
  0.1204,
  0.2296
 ]
}
```

## change against the classical model

```
{
 "classical + residual 32x32": {
  "0.5s all": "-34 %",
  "0.5s grip": "-34 %",
  "0.5s slide": "-33 %",
  "1.0s all": "-43 %",
  "1.0s grip": "-48 %",
  "1.0s slide": "-39 %",
  "2.0s all": "-46 %",
  "2.0s grip": "-50 %",
  "2.0s slide": "-41 %"
 },
 "classical + residual 64x64": {
  "0.5s all": "-35 %",
  "0.5s grip": "-34 %",
  "0.5s slide": "-35 %",
  "1.0s all": "-44 %",
  "1.0s grip": "-46 %",
  "1.0s slide": "-42 %",
  "2.0s all": "-48 %",
  "2.0s grip": "-49 %",
  "2.0s slide": "-48 %"
 }
}
```

## held-out rollouts

```
{
 "0.5s/classical/all": 1873,
 "0.5s/classical/grip": 1185,
 "0.5s/classical/slide": 688,
 "1.0s/classical/all": 1753,
 "1.0s/classical/grip": 1132,
 "1.0s/classical/slide": 621,
 "2.0s/classical/all": 1531,
 "2.0s/classical/grip": 1059,
 "2.0s/classical/slide": 472
}
```

## exported residual

```
"32x32"
```

## environment

```
{
 "python": "3.12.16",
 "torch": "2.9.1+cu128",
 "platform": "Linux-7.0.0-44-generic-x86_64-with-glibc2.43",
 "commit": "53482df0c47114a8c5b31d38ed1ce22f80092463",
 "uncommitted": ""
}
```

## settings

```
{
 "rollout": {
  "step_s": 0.002,
  "residual_hold_s": 0.1,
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
