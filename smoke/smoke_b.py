import sys, numpy as np, torch, tensorflow as tf
print("python", sys.version.split()[0], "tf", tf.__version__, "torch", torch.__version__, "numpy", np.__version__)
from mcunet.model_zoo import build_model
from mcunet.tinynas.tf_codebase.generate_tflite import generate_tflite_with_weight
m, r, _ = build_model("mcunet-vww0", pretrained=True); m.eval()
calib = [(torch.rand(1, 3, r, r) * 2 - 1, 0) for _ in range(20)]  # dummy calibration for smoke test only
generate_tflite_with_weight(m, r, "vww0_reexport.tflite", calib, n_calibrate_sample=20)
for name in ["vww0_reexport.tflite"]:
    it = tf.lite.Interpreter(model_path=name); it.allocate_tensors()
    i, o = it.get_input_details()[0], it.get_output_details()[0]
    print(name, "in", i["shape"], i["dtype"].__name__, i["quantization"], "| out", o["shape"], o["dtype"].__name__)
    ops = sorted({d["op_name"] for d in it._get_ops_details()}) if hasattr(it, "_get_ops_details") else "n/a"
    print("ops", ops)
