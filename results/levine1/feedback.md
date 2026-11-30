# Training feedback

Overall: PASS

| check | result | detail |
|---|---|---|
| training data identical to the published files | PASS |  |
| protected settings unchanged (vehicle, data, rollout.step_s, rollout.residual_hold_s) | PASS | {"vehicle": {"mass_kg": 3.8, "cg_to_front_m": 0.159, "cg_to_rear_m": 0.171, "wheel_radius_m": 0.0524, "servo_gain": -0.952, "servo_offset": 0.454, "max_wheel_speed_mps": 12.0}, "data": {"steering_delay_s": 0.08, "min_speed_mps": 0.8, "min_run_s": 1.0, "validation_every": 4, "validation_files": ["levine1_1129_195903.npz"]}, "rollout": {"step_s": 0.002, "residual_hold_s": 0.1}} |
| scripts unchanged | PASS |  |
| rollout horizon is a whole number of residual intervals | PASS | 0.5 s |
| out/fitted.json exists | PASS |  |
| fitted parameters inside their bounds | PASS |  |
| integration step below the stability limit of the fitted model | PASS | step 2.0 ms, limit 6.56 ms |
| out/evaluation.json exists | PASS |  |
| out/dynamics_model.json exists | PASS |  |
| model format and interface | PASS |  |
| exported integration settings match config.yaml | PASS |  |
| exported parameters equal out/fitted.json | PASS |  |
| residual layer shapes | PASS | [[32, 6], [32, 32], [4, 32]] |
| residual limits and speed fade equal config.yaml | PASS |  |
| export self-check below 1e-4 | PASS | 8.77e-07 |
| reference vectors present | PASS |  |

## parameters at a bound (not determined by the data)

```
[]
```

## fitted parameters

```
{
 "front_cornering_stiffness_nprad": 78.16857147216797,
 "rear_cornering_stiffness_nprad": 93.0632553100586,
 "front_friction_coefficient": 0.3632887005805969,
 "rear_friction_coefficient": 0.4189806580543518,
 "yaw_inertia_kgm2": 0.07597615569829941,
 "driven_wheel_inertia_kgm2": 0.0016759996069595218,
 "wheel_torque_per_amp_nm": 0.028672276064753532,
 "loss_torque_nm": 0.3122035264968872
}
```

## controller substeps needed per 0.1 s

```
17
```

## held-out scaled error (lower is better)

```
{
 "classical": {
  "0.5s all": 1.1473,
  "0.5s grip": 0.8791,
  "0.5s slide": 1.4102,
  "1.0s all": 1.8215,
  "1.0s grip": 1.2275,
  "1.0s slide": 2.3808,
  "2.0s all": 3.2971,
  "2.0s grip": 2.0663,
  "2.0s slide": 4.6094
 },
 "classical + residual 32x32": {
  "0.5s all": 0.6458,
  "0.5s grip": 0.5288,
  "0.5s slide": 0.7662,
  "1.0s all": 0.7992,
  "1.0s grip": 0.6163,
  "1.0s slide": 0.9872,
  "2.0s all": 1.1762,
  "2.0s grip": 1.0389,
  "2.0s slide": 1.3644
 },
 "classical + residual 64x64": {
  "0.5s all": 0.6357,
  "0.5s grip": 0.5253,
  "0.5s slide": 0.7501,
  "1.0s all": 0.7989,
  "1.0s grip": 0.6276,
  "1.0s slide": 0.9774,
  "2.0s all": 1.2835,
  "2.0s grip": 1.2625,
  "2.0s slide": 1.3158
 }
}
```

## held-out RMSE [yaw rate rad/s, speed m/s, sideslip rad, wheel speed m/s]

```
{
 "0.5s/classical/all": [
  0.3263,
  0.1127,
  0.0571,
  0.3251
 ],
 "0.5s/classical/grip": [
  0.2696,
  0.0932,
  0.0424,
  0.2269
 ],
 "0.5s/classical/slide": [
  0.3851,
  0.133,
  0.0713,
  0.4155
 ],
 "0.5s/classical + residual 32x32/all": [
  0.1711,
  0.0691,
  0.0379,
  0.1609
 ],
 "0.5s/classical + residual 32x32/grip": [
  0.1436,
  0.0565,
  0.0283,
  0.1426
 ],
 "0.5s/classical + residual 32x32/slide": [
  0.2,
  0.082,
  0.047,
  0.181
 ],
 "0.5s/classical + residual 64x64/all": [
  0.1699,
  0.0668,
  0.0377,
  0.1558
 ],
 "0.5s/classical + residual 64x64/grip": [
  0.142,
  0.0543,
  0.0287,
  0.1416
 ],
 "0.5s/classical + residual 64x64/slide": [
  0.1991,
  0.0796,
  0.0465,
  0.1717
 ],
 "1.0s/classical/all": [
  0.4293,
  0.2118,
  0.1127,
  0.4506
 ],
 "1.0s/classical/grip": [
  0.3322,
  0.1556,
  0.0733,
  0.2547
 ],
 "1.0s/classical/slide": [
  0.5293,
  0.2677,
  0.149,
  0.6184
 ],
 "1.0s/classical + residual 32x32/all": [
  0.191,
  0.0912,
  0.0547,
  0.1592
 ],
 "1.0s/classical + residual 32x32/grip": [
  0.1578,
  0.0696,
  0.0399,
  0.1297
 ],
 "1.0s/classical + residual 32x32/slide": [
  0.227,
  0.1133,
  0.0693,
  0.1909
 ],
 "1.0s/classical + residual 64x64/all": [
  0.191,
  0.0902,
  0.0551,
  0.157
 ],
 "1.0s/classical + residual 64x64/grip": [
  0.1616,
  0.0673,
  0.0414,
  0.13
 ],
 "1.0s/classical + residual 64x64/slide": [
  0.2234,
  0.1133,
  0.0689,
  0.1863
 ],
 "2.0s/classical/all": [
  0.5056,
  0.4403,
  0.2391,
  0.7032
 ],
 "2.0s/classical/grip": [
  0.393,
  0.3161,
  0.1351,
  0.4232
 ],
 "2.0s/classical/slide": [
  0.644,
  0.5843,
  0.344,
  0.995
 ],
 "2.0s/classical + residual 32x32/all": [
  0.2148,
  0.1604,
  0.086,
  0.2086
 ],
 "2.0s/classical + residual 32x32/grip": [
  0.1832,
  0.1332,
  0.0794,
  0.1715
 ],
 "2.0s/classical + residual 32x32/slide": [
  0.2568,
  0.1957,
  0.0954,
  0.2563
 ],
 "2.0s/classical + residual 64x64/all": [
  0.2196,
  0.1616,
  0.0994,
  0.2097
 ],
 "2.0s/classical + residual 64x64/grip": [
  0.1977,
  0.1378,
  0.1044,
  0.1848
 ],
 "2.0s/classical + residual 64x64/slide": [
  0.2503,
  0.1931,
  0.091,
  0.2437
 ]
}
```

## change against the classical model

```
{
 "classical + residual 32x32": {
  "0.5s all": "-44 %",
  "0.5s grip": "-40 %",
  "0.5s slide": "-46 %",
  "1.0s all": "-56 %",
  "1.0s grip": "-50 %",
  "1.0s slide": "-59 %",
  "2.0s all": "-64 %",
  "2.0s grip": "-50 %",
  "2.0s slide": "-70 %"
 },
 "classical + residual 64x64": {
  "0.5s all": "-45 %",
  "0.5s grip": "-40 %",
  "0.5s slide": "-47 %",
  "1.0s all": "-56 %",
  "1.0s grip": "-49 %",
  "1.0s slide": "-59 %",
  "2.0s all": "-61 %",
  "2.0s grip": "-39 %",
  "2.0s slide": "-71 %"
 }
}
```

## held-out rollouts

```
{
 "0.5s/classical/all": 2306,
 "0.5s/classical/grip": 1275,
 "0.5s/classical/slide": 1031,
 "1.0s/classical/all": 1976,
 "1.0s/classical/grip": 1116,
 "1.0s/classical/slide": 860,
 "2.0s/classical/all": 1417,
 "2.0s/classical/grip": 866,
 "2.0s/classical/slide": 551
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
 "commit": "684d091d1740aec76b1ab9e747fe5c8eed3b2538",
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
