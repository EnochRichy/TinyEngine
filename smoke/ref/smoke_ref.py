import numpy as np
from code_generator.CodeGenerator import CodeGenerator
def _safe(self, Lindex, bias, input_offset, weight, channel, bias_name=None, is_const=True):
    fp = self.header_handle; c = "const " if is_const else ""
    bias = np.asarray(bias, dtype=np.int64); weight = np.asarray(weight, dtype=np.int64).reshape(-1, channel); input_offset = np.int64(input_offset)
    k = None
    vals = bias + weight.sum(axis=0) * input_offset
    fp.write(f"{c}int32_t offsetBias{Lindex}[{len(bias)}] = {{" + "".join(str(int(self.int32_clip(v)))+", " for v in vals) + "};\n")
    fp.write(f"{c}int32_t offsetRBias{Lindex}[{len(bias)}] = {{" + "".join(str(v-int(self.int32_clip(v)))+", " for v in vals) + "};\n")
    if bias_name is not None: fp.write(f"{c}int32_t* {bias_name}=offsetRBias{Lindex};\n")
CodeGenerator._parseoffsetBias = _safe
from mcunet.model_zoo import download_tflite
from code_generator.CodegenUtilTFlite import GenerateSourceFilesFromTFlite
GenerateSourceFilesFromTFlite(download_tflite("mcunet-vww0"), life_cycle_path="./lc.png")
