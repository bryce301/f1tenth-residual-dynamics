# Training feedback

Overall: PASS

| check | result | detail |
|---|---|---|
| training data identical to the published files | PASS |  |
| protected settings unchanged (vehicle, data, rollout.step_s, rollout.residual_hold_s) | PASS | {"vehicle": {"mass_kg": 3.8, "cg_to_front_m": 0.159, "cg_to_rear_m": 0.171, "wheel_radius_m": 0.0524, "servo_gain": -0.952, "servo_offset": 0.454, "max_wheel_speed_mps": 12.0}, "data": {"steering_delay_s": 0.08, "min_speed_mps": 0.8, "min_run_s": 1.0, "validation_every": 4, "validation_files": ["race3_1130_231326.npz", "race3_1202_143621.npz", "race3_1205_145856.npz"]}, "rollout": {"step_s": 0.002, "residual_hold_s": 0.1}} |
| scripts unchanged | PASS |  |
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
| export self-check below 1e-4 | PASS | 2.54e-06 |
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
  "0.5s all": 0.5252,
  "0.5s grip": 0.4927,
  "0.5s slide": 0.6509,
  "1.0s all": 0.6454,
  "1.0s grip": 0.5682,
  "1.0s slide": 0.9189,
  "2.0s all": 0.9672,
  "2.0s grip": 0.7124,
  "2.0s slide": 1.7359
 },
 "classical + residual 64x64": {
  "0.5s all": 0.5255,
  "0.5s grip": 0.4932,
  "0.5s slide": 0.6507,
  "1.0s all": 0.6401,
  "1.0s grip": 0.5706,
  "1.0s slide": 0.8912,
  "2.0s all": 0.9571,
  "2.0s grip": 0.7246,
  "2.0s slide": 1.6777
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
  0.1326,
  0.0754,
  0.0294,
  0.1182
 ],
 "0.5s/classical + residual 32x32/grip": [
  0.1251,
  0.0733,
  0.0265,
  0.1121
 ],
 "0.5s/classical + residual 32x32/slide": [
  0.1618,
  0.0843,
  0.0399,
  0.1424
 ],
 "0.5s/classical + residual 64x64/all": [
  0.1321,
  0.0755,
  0.0294,
  0.1188
 ],
 "0.5s/classical + residual 64x64/grip": [
  0.1242,
  0.0734,
  0.0266,
  0.1128
 ],
 "0.5s/classical + residual 64x64/slide": [
  0.1629,
  0.0842,
  0.0396,
  0.1428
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
  0.1505,
  0.0924,
  0.0401,
  0.1325
 ],
 "1.0s/classical + residual 32x32/grip": [
  0.1316,
  0.0865,
  0.0333,
  0.122
 ],
 "1.0s/classical + residual 32x32/slide": [
  0.2168,
  0.1154,
  0.0624,
  0.1724
 ],
 "1.0s/classical + residual 64x64/all": [
  0.147,
  0.093,
  0.0395,
  0.1334
 ],
 "1.0s/classical + residual 64x64/grip": [
  0.1309,
  0.0869,
  0.0335,
  0.1233
 ],
 "1.0s/classical + residual 64x64/slide": [
  0.2049,
  0.1169,
  0.0596,
  0.1722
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
  0.1665,
  0.1307,
  0.0686,
  0.2025
 ],
 "2.0s/classical + residual 32x32/grip": [
  0.1448,
  0.1108,
  0.0445,
  0.1495
 ],
 "2.0s/classical + residual 32x32/slide": [
  0.246,
  0.2011,
  0.134,
  0.3628
 ],
 "2.0s/classical + residual 64x64/all": [
  0.1612,
  0.1325,
  0.0677,
  0.1992
 ],
 "2.0s/classical + residual 64x64/grip": [
  0.142,
  0.1156,
  0.0445,
  0.1565
 ],
 "2.0s/classical + residual 64x64/slide": [
  0.233,
  0.1947,
  0.1312,
  0.3369
 ]
}
```

## change against the classical model

```
{
 "classical + residual 32x32": {
  "0.5s all": "-41 %",
  "0.5s grip": "-42 %",
  "0.5s slide": "-38 %",
  "1.0s all": "-50 %",
  "1.0s grip": "-53 %",
  "1.0s slide": "-42 %",
  "2.0s all": "-51 %",
  "2.0s grip": "-61 %",
  "2.0s slide": "-33 %"
 },
 "classical + residual 64x64": {
  "0.5s all": "-41 %",
  "0.5s grip": "-42 %",
  "0.5s slide": "-38 %",
  "1.0s all": "-50 %",
  "1.0s grip": "-53 %",
  "1.0s slide": "-43 %",
  "2.0s all": "-51 %",
  "2.0s grip": "-60 %",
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
