import sys, torch, numpy, torchvision
print("python", sys.version.split()[0], "torch", torch.__version__, "tv", torchvision.__version__, "numpy", numpy.__version__, "threads", torch.get_num_threads())
from mcunet.model_zoo import build_model, download_tflite
from mcunet.utils import count_net_flops, count_parameters
m, r, d = build_model("mcunet-vww0", pretrained=True)
m.eval()
print("res", r, "| classifier", m.classifier.linear, "| MACs %.2fM params %.3fM" % (count_net_flops(m,[1,3,r,r])/1e6, count_parameters(m)/1e6))
print("out", m(torch.zeros(1,3,r,r)).shape)
p = download_tflite("mcunet-vww0"); print("tflite", p)
from code_generator.CodegenUtilTFlite import GenerateSourceFilesFromTFlite
print("peak mem bytes", GenerateSourceFilesFromTFlite(p, life_cycle_path="./lifecycle.png"))
