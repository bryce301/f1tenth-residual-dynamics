# Levine 一楼训练反馈

- 训练提交：`684d091 Levine 1st floor: separate model trained from scratch on four floor recordings`
- 最终官方校验：**PASS**，16 项全部通过。
- 默认设置完整运行：是。使用发布的 4 份数据和原版 `run_all.py`，脚本及配置均未修改。
- 硬件：AMD Ryzen 9 8945HX，CPU 训练。复用 SuperMimic Python 环境。
- 总耗时：约 37 分 41 秒（以训练日志创建和最后写入时间估算）。
- 正式训练日志中未见警告或报错。64×64 网络触发默认的连续 60 轮无改善早停。开跑前校验仅报告训练产物尚未生成，最终校验全部通过。

## 起始数据切分

```text
train: 156 runs, 745 s, of which sideslip > 10 deg: 289.7 s
held out: 66 runs, 261 s, of which sideslip > 10 deg: 123.9 s
```

## 经典模型拟合参数

卡在上下限的参数：无。

```json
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

## 留出集 RMSE（评估脚本原文）

```text
held-out rollout RMSE (grip: |sideslip| <= 10 deg at the start of the rollout; slide: above)
  horizon 0.5 s (2306 rollouts, 1031 start while sliding)
                                            yaw_rate        speed     sideslip  wheel_speed
    classical                    all           0.326        0.113        0.057        0.325
    classical                    grip          0.270        0.093        0.042        0.227
    classical                    slide         0.385        0.133        0.071        0.416
    classical + residual 32x32   all           0.171        0.069        0.038        0.161
    classical + residual 32x32   grip          0.144        0.057        0.028        0.143
    classical + residual 32x32   slide         0.200        0.082        0.047        0.181
    classical + residual 64x64   all           0.170        0.067        0.038        0.156
    classical + residual 64x64   grip          0.142        0.054        0.029        0.142
    classical + residual 64x64   slide         0.199        0.080        0.046        0.172
  horizon 1.0 s (1976 rollouts, 860 start while sliding)
                                            yaw_rate        speed     sideslip  wheel_speed
    classical                    all           0.429        0.212        0.113        0.451
    classical                    grip          0.332        0.156        0.073        0.255
    classical                    slide         0.529        0.268        0.149        0.618
    classical + residual 32x32   all           0.191        0.091        0.055        0.159
    classical + residual 32x32   grip          0.158        0.070        0.040        0.130
    classical + residual 32x32   slide         0.227        0.113        0.069        0.191
    classical + residual 64x64   all           0.191        0.090        0.055        0.157
    classical + residual 64x64   grip          0.162        0.067        0.041        0.130
    classical + residual 64x64   slide         0.223        0.113        0.069        0.186
  horizon 2.0 s (1417 rollouts, 551 start while sliding)
                                            yaw_rate        speed     sideslip  wheel_speed
    classical                    all           0.506        0.440        0.239        0.703
    classical                    grip          0.393        0.316        0.135        0.423
    classical                    slide         0.644        0.584        0.344        0.995
    classical + residual 32x32   all           0.215        0.160        0.086        0.209
    classical + residual 32x32   grip          0.183        0.133        0.079        0.171
    classical + residual 32x32   slide         0.257        0.196        0.095        0.256
    classical + residual 64x64   all           0.220        0.162        0.099        0.210
    classical + residual 64x64   grip          0.198        0.138        0.104        0.185
    classical + residual 64x64   slide         0.250        0.193        0.091        0.244
```
