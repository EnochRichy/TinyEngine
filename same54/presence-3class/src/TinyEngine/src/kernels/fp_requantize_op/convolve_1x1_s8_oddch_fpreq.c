/* ----------------------------------------------------------------------
 * Project: TinyEngine (PIC32CZ port)
 * Title:   convolve_1x1_s8_oddch_fpreq.c
 *
 * 1x1 convolution, int8, float requantisation, for an ODD number of output
 * channels.
 *
 * Why: TinyEngine's code generator (code_generator/operators/conv2d.py)
 * selects "convolve_1x1_s8_oddch" + "_fpreq" whenever output_c is odd, but
 * that kernel was never implemented upstream. The 3-class classifier head
 * (160 -> 3, 1x1 spatial) is the first layer in this project with an odd
 * channel count.
 *
 * How: convolve_1x1_s8_fpreq computes two output channels at a time
 * (mat_mult_kernel_s8_s16_reordered_fpreq), so it needs an even output_ch.
 * Its left-over-column path computes one channel at a time and has no such
 * restriction. This kernel runs every pixel through that same per-channel
 * path, with identical arithmetic (SMLAD accumulation, float scale,
 * truncating cast, offset, clamp). The result is the same as
 * convolve_1x1_s8_fpreq would give for an even channel count.
 * -------------------------------------------------------------------- */

#include "arm_nnfunctions.h"
#include "img2col_element.h"
#include "tinyengine_function.h"

#define DIM_KER_X (1U)
#define DIM_KER_Y (1U)

tinyengine_status convolve_1x1_s8_oddch_fpreq(const q7_t *input,
		const uint16_t input_x, const uint16_t input_y, const uint16_t input_ch,
		const q7_t *kernel, const int32_t *bias, const float *scales,
		const int32_t out_offset, const int32_t input_offset,
		const int32_t out_activation_min, const int32_t out_activation_max,
		q7_t *output, const uint16_t output_x, const uint16_t output_y,
		const uint16_t output_ch, q15_t *runtime_buf) {
	if (input_ch % 4 != 0) {
		return PARAM_NO_SUPPORT;
	}
	(void) input_x;
	(void) input_y;

	q7_t *out = output;
	const int32_t num_elements = output_x * output_y;
	const int channel_div4 = (input_ch >> 2);

	const int16_t inoff16 = input_offset;
	q31_t offset_q15x2 = __PKHBT(inoff16, inoff16, 16);

	for (int32_t i_element = 0; i_element < num_elements; i_element++) {
		/* im2col for one column: q7 -> q15 with input offset, reordered */
		const q7_t *ker_a = kernel;
		q7_t *src = (q7_t *) &input[i_element * input_ch];
		q15_t *dst = runtime_buf;

		/* variables used by the q7_q15_offset_reordered_ele macro */
		q31_t in_q7x4;
		q31_t in_q15x2_1;
		q31_t in_q15x2_2;
		q31_t out_q15x2_1;
		q31_t out_q15x2_2;

		int cnt = channel_div4;
		while (cnt > 0) {
			q7_q15_offset_reordered_ele(src, dst)
			cnt--;
		}

		for (int32_t i_ch_out = 0; i_ch_out < output_ch; i_ch_out++) {
			q31_t sum = bias[i_ch_out];

			const q15_t *ip_as_col = runtime_buf;
			uint16_t col_count = (input_ch * DIM_KER_X * DIM_KER_Y) >> 2;

			while (col_count) {
				q31_t ker_a1, ker_a2;
				q31_t in_b1, in_b2;
				ker_a = read_and_pad_reordered(ker_a, &ker_a1, &ker_a2);

				in_b1 = arm_nn_read_q15x2_ia(&ip_as_col);
				sum = SMLAD(ker_a1, in_b1, sum);
				in_b2 = arm_nn_read_q15x2_ia(&ip_as_col);
				sum = SMLAD(ker_a2, in_b2, sum);

				col_count--;
			}

			sum = (q31_t) ((float) sum * scales[i_ch_out]);
			sum += out_offset;
			sum = MAX(sum, out_activation_min);
			sum = MIN(sum, out_activation_max);
			*out++ = (q7_t) sum;
		}
	}

	return STATE_SUCCESS;
}
