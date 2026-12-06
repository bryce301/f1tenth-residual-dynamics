# Training feedback

Overall: FAIL

| check | result | detail |
|---|---|---|
| training data identical to the published files | PASS |  |
| protected settings unchanged (vehicle, data, rollout.step_s, rollout.residual_hold_s) | PASS | {"vehicle": {"mass_kg": 3.8, "cg_to_front_m": 0.159, "cg_to_rear_m": 0.171, "wheel_radius_m": 0.0524, "servo_gain": -0.952, "servo_offset": 0.454, "max_wheel_speed_mps": 12.0}, "data": {"steering_delay_s": 0.08, "min_speed_mps": 0.8, "min_run_s": 1.0, "validation_every": 4, "validation_files": ["race3_1130_231326.npz", "race3_1202_143621.npz", "race3_1205_145856.npz"]}, "rollout": {"step_s": 0.002, "residual_hold_s": 0.1}} |
| scripts unchanged | FAIL | modified: ['core.py', 'train_residual.py']; explain every change in the feedback |
| rollout horizon is a whole number of residual intervals | PASS | 0.5 s |
| out/fitted.json exists | PASS |  |
| fitted parameters inside their bounds | PASS |  |
| integration step below the stability limit of the fitted model | PASS | step 2.0 ms, limit 7.87 ms |
| out/evaluation.json exists | PASS |  |
| out/dynamics_model.json exists | PASS |  |
| model format and interface | PASS |  |
| exported integration settings match config.yaml | PASS |  |
| exported parameters equal out/fitted.json | PASS |  |
| residual layer shapes | PASS | [[32, 6], [32, 32], [4, 32]] |
| residual limits and speed fade equal config.yaml | PASS |  |
| export self-check below 1e-4 | PASS | 1.49e-06 |
| reference vectors present | PASS |  |

## parameters at a bound (not determined by the data)

```
[]
```

## fitted parameters

```
{
 "front_cornering_stiffness_nprad": 92.11577606201172,
 "rear_cornering_stiffness_nprad": 99.09905242919922,
 "front_friction_coefficient": 0.39760822057724,
 "rear_friction_coefficient": 0.4659484028816223,
 "yaw_inertia_kgm2": 0.07547283172607422,
 "driven_wheel_inertia_kgm2": 0.0021415092051029205,
 "wheel_torque_per_amp_nm": 0.029030246660113335,
 "loss_torque_nm": 0.3383333683013916
}
```

## controller substeps needed per 0.1 s

```
14
```

## held-out scaled error (lower is better)

```
{
 "classical": {
  "0.5s all": 0.8932,
  "0.5s grip": 0.8556,
  "0.5s slide": 1.0452,
  "1.0s all": 1.2864,
  "1.0s grip": 1.2145,
  "1.0s slide": 1.5738,
  "2.0s all": 1.9666,
  "2.0s grip": 1.8122,
  "2.0s slide": 2.5887
 },
 "classical + residual 32x32": {
  "0.5s all": 0.5373,
  "0.5s grip": 0.5037,
  "0.5s slide": 0.6673,
  "1.0s all": 0.6521,
  "1.0s grip": 0.5771,
  "1.0s slide": 0.9199,
  "2.0s all": 0.9462,
  "2.0s grip": 0.7127,
  "2.0s slide": 1.6663
 },
 "classical + residual 64x64": {
  "0.5s all": 0.5228,
  "0.5s grip": 0.49,
  "0.5s slide": 0.6497,
  "1.0s all": 0.6262,
  "1.0s grip": 0.5571,
  "1.0s slide": 0.8752,
  "2.0s all": 0.9411,
  "2.0s grip": 0.701,
  "2.0s slide": 1.6735
 }
}
```

## held-out RMSE [yaw rate rad/s, speed m/s, sideslip rad, wheel speed m/s]

```
{
 "0.5s/classical/all": [
  0.2535,
  0.1135,
  0.0439,
  0.2265
 ],
 "0.5s/classical/grip": [
  0.2445,
  0.1128,
  0.0396,
  0.2208
 ],
 "0.5s/classical/slide": [
  0.2903,
  0.1169,
  0.0594,
  0.2503
 ],
 "0.5s/classical + residual 32x32/all": [
  0.1361,
  0.0773,
  0.0298,
  0.1216
 ],
 "0.5s/classical + residual 32x32/grip": [
  0.1281,
  0.075,
  0.0271,
  0.1144
 ],
 "0.5s/classical + residual 32x32/slide": [
  0.1671,
  0.0871,
  0.0399,
  0.1498
 ],
 "0.5s/classical + residual 64x64/all": [
  0.1323,
  0.0751,
  0.0293,
  0.1172
 ],
 "0.5s/classical + residual 64x64/grip": [
  0.1241,
  0.0728,
  0.0266,
  0.1102
 ],
 "0.5s/classical + residual 64x64/slide": [
  0.1637,
  0.0847,
  0.039,
  0.1444
 ],
 "1.0s/classical/all": [
  0.2974,
  0.1865,
  0.073,
  0.309
 ],
 "1.0s/classical/grip": [
  0.2793,
  0.1868,
  0.0647,
  0.2988
 ],
 "1.0s/classical/slide": [
  0.3689,
  0.1852,
  0.1027,
  0.352
 ],
 "1.0s/classical + residual 32x32/all": [
  0.1519,
  0.0954,
  0.0402,
  0.1325
 ],
 "1.0s/classical + residual 32x32/grip": [
  0.1336,
  0.0893,
  0.0337,
  0.1216
 ],
 "1.0s/classical + residual 32x32/slide": [
  0.2164,
  0.1192,
  0.0617,
  0.1737
 ],
 "1.0s/classical + residual 64x64/all": [
  0.1466,
  0.0912,
  0.0384,
  0.1284
 ],
 "1.0s/classical + residual 64x64/grip": [
  0.1302,
  0.0851,
  0.0327,
  0.1175
 ],
 "1.0s/classical + residual 64x64/slide": [
  0.2053,
  0.1153,
  0.0578,
  0.1698
 ],
 "2.0s/classical/all": [
  0.3351,
  0.3298,
  0.1175,
  0.455
 ],
 "2.0s/classical/grip": [
  0.3182,
  0.3303,
  0.0957,
  0.4334
 ],
 "2.0s/classical/slide": [
  0.4074,
  0.3273,
  0.191,
  0.5478
 ],
 "2.0s/classical + residual 32x32/all": [
  0.1652,
  0.1322,
  0.0662,
  0.1959
 ],
 "2.0s/classical + residual 32x32/grip": [
  0.1427,
  0.1148,
  0.0439,
  0.1476
 ],
 "2.0s/classical + residual 32x32/slide": [
  0.2467,
  0.1958,
  0.1277,
  0.345
 ],
 "2.0s/classical + residual 64x64/all": [
  0.1609,
  0.1295,
  0.0662,
  0.198
 ],
 "2.0s/classical + residual 64x64/grip": [
  0.1413,
  0.1109,
  0.0436,
  0.1453
 ],
 "2.0s/classical + residual 64x64/slide": [
  0.234,
  0.1962,
  0.1283,
  0.3565
 ]
}
```

## change against the classical model

```
{
 "classical + residual 32x32": {
  "0.5s all": "-40 %",
  "0.5s grip": "-41 %",
  "0.5s slide": "-36 %",
  "1.0s all": "-49 %",
  "1.0s grip": "-52 %",
  "1.0s slide": "-42 %",
  "2.0s all": "-52 %",
  "2.0s grip": "-61 %",
  "2.0s slide": "-36 %"
 },
 "classical + residual 64x64": {
  "0.5s all": "-41 %",
  "0.5s grip": "-43 %",
  "0.5s slide": "-38 %",
  "1.0s all": "-51 %",
  "1.0s grip": "-54 %",
  "1.0s slide": "-44 %",
  "2.0s all": "-52 %",
  "2.0s grip": "-61 %",
  "2.0s slide": "-35 %"
 }
}
```

## held-out rollouts

```
{
 "0.5s/classical/all": 10726,
 "0.5s/classical/grip": 8768,
 "0.5s/classical/slide": 1958,
 "1.0s/classical/all": 10241,
 "1.0s/classical/grip": 8401,
 "1.0s/classical/slide": 1840,
 "2.0s/classical/all": 9411,
 "2.0s/classical/grip": 7804,
 "2.0s/classical/slide": 1607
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
 "platform": "Linux-6.8.0-151-generic-x86_64-with-glibc2.39",
 "commit": "08397e3af3df78513b2bd3928c320695234cd066",
 "uncommitted": "M core.py\n M train_residual.py"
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
