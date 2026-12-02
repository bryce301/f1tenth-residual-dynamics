# race3 赛道训练反馈

- 训练提交：`53482df race3 floor: separate model trained from scratch on seven race3 recordings`
- 最终官方校验：**PASS**，16 项全部通过。
- 默认设置完整运行：是。使用发布的 7 份数据和原版 `run_all.py`，脚本及配置均未修改。
- 硬件：AMD Ryzen 9 8945HX，CPU 训练。复用 SuperMimic Python 环境。
- 总耗时：约 32 分 59 秒（以训练日志创建和最后写入时间估算）。
- 正式训练日志中未见警告或报错。开跑前校验报告的缺失项是尚未生成的训练产物，正式运行结束后全部通过。

## 起始数据切分

```text
train: 56 runs, 538 s, of which sideslip > 10 deg: 136.7 s
held out: 24 runs, 198 s, of which sideslip > 10 deg: 74.2 s
```

## 经典模型拟合参数

卡在上下限的参数：无。

```json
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

## 留出集 RMSE（评估脚本原文）

```text
held-out rollout RMSE (grip: |sideslip| <= 10 deg at the start of the rollout; slide: above)
  horizon 0.5 s (1873 rollouts, 688 start while sliding)
                                            yaw_rate        speed     sideslip  wheel_speed
    classical                    all           0.278        0.101        0.053        0.229
    classical                    grip          0.258        0.093        0.046        0.214
    classical                    slide         0.310        0.113        0.064        0.253
    classical + residual 32x32   all           0.168        0.071        0.036        0.159
    classical + residual 32x32   grip          0.157        0.067        0.028        0.156
    classical + residual 32x32   slide         0.187        0.078        0.048        0.162
    classical + residual 64x64   all           0.165        0.070        0.036        0.156
    classical + residual 64x64   grip          0.160        0.067        0.028        0.155
    classical + residual 64x64   slide         0.173        0.075        0.046        0.158
  horizon 1.0 s (1753 rollouts, 621 start while sliding)
                                            yaw_rate        speed     sideslip  wheel_speed
    classical                    all           0.355        0.175        0.104        0.286
    classical                    grip          0.315        0.157        0.089        0.267
    classical                    slide         0.417        0.203        0.126        0.318
    classical + residual 32x32   all           0.210        0.097        0.057        0.170
    classical + residual 32x32   grip          0.182        0.085        0.041        0.156
    classical + residual 32x32   slide         0.253        0.114        0.079        0.194
    classical + residual 64x64   all           0.203        0.097        0.056        0.175
    classical + residual 64x64   grip          0.188        0.086        0.043        0.160
    classical + residual 64x64   slide         0.226        0.113        0.074        0.198
  horizon 2.0 s (1531 rollouts, 472 start while sliding)
                                            yaw_rate        speed     sideslip  wheel_speed
    classical                    all           0.427        0.336        0.171        0.490
    classical                    grip          0.387        0.305        0.136        0.421
    classical                    slide         0.506        0.397        0.231        0.616
    classical + residual 32x32   all           0.274        0.171        0.096        0.219
    classical + residual 32x32   grip          0.228        0.135        0.069        0.198
    classical + residual 32x32   slide         0.355        0.233        0.139        0.260
    classical + residual 64x64   all           0.264        0.162        0.089        0.214
    classical + residual 64x64   grip          0.232        0.135        0.071        0.207
    classical + residual 64x64   slide         0.325        0.211        0.120        0.230
```
