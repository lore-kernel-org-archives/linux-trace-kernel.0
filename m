Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997165;
	b=uy5L3hSTeyeEgkHxKZbm+8ahQKndjf1le6csJ11rDjC0k6XBv/3NetVAo4s+ByKW0H/H
	 N6zHJT2fyYwpDfOP5grv/Mc8ij42wUo5PlP/BO5fpKX7MKpvdgDjAXtqlV/K/PXJyIeZE
	 FAtP/uFfTqb0YeDxJER0huNm7qhdkRIvQkJUzTozRAJ0EuvfwAMZWfowTGnQMWk7noyn/
	 Ziv20rXvUsokF/WKxup/YtwgJKhLQceNkSa+ildfJA4o7Hll7+Nq9clIivSyFDsHgZjid
	 a3LnM599aKieAOai6RaVLd38Hj77cFQuIhaTJrUsBI1gvEkxvmHFIssZsP8czkDN41g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997165;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=d70v+IDweV4Y2Ju61WMZ+15hp3h9yZOCdpGEA2It8Vw=;
	b=qa6Nm44dTMlbxeAeHoaM6Y80XFoeCi4PKWFHvjByo9+yhev7VWkKmZY8lLd141MX/jf4
	 t/6AtMt8DGDxGXz8ZHhWtjz6sQ7y9wL+6w+3bSEJU0Mqt/H4glB0qFn+YRsyDVXayIqwz
	 zdc881xMXPhVQK+LMmSU7Fuo3qZHWng4fr89/2b1qlxkxnc4iXUgt2Z4CTwHoI1zP3LNq
	 lLn/C/IWqt4ArmNCLq7KuaTxFkt0RHSC13QUXaM6aHcDG+OEQlYpUscFodIIBzuyFDrdi
	 76muP95pVYrYm5pzXIY4mm45g6lniNMLAegCQ8VduFY1iAyPmroEgWEacXs5CqmKqAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=UNfFOGBO;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 553C7606A681;
	Fri, 11 Dec 2026 13:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 553C7606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=UNfFOGBO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796997162;
	bh=B6ItjEcoB7jxeLYtj+wErfDdvCJAZPK/vQtRX/dMP2g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=UNfFOGBO5JPfH9nOOMRwDQkx8MtX6UBQKIOsMIA4QKSZ5n0bplyYSP56sLvRcgHM/
	 uW04riueIp9aH/im6ULqNWhMXNsXwPeRAzsEPSTDV2rEeCO/FpUPSSQmQ5AbJHHV8q
	 SEM4LXLUEKVHXBrsh0KzDzFXZmMckCLf0mMTOsVQTjXI+t1fj3/MeSyjuelrVJI0y8
	 UClzml5EA2rVq6cbup43T3sBP1pzANvzCKy8U7XESLd5ThpteoSnsG6bJkh3tnyOul
	 hV35AD0Aayq7v2zsm71meeGUh+sKnNArXQ2f+ovK5czUuhbrHZveRL2fwjNjDa0WKc
	 NyUn5xAVAJLjA==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 7647C17E035A;
	Fri, 11 Dec 2026 14:52:40 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Date: Fri, 11 Dec 2026 08:52:25 -0500
Subject: [PATCH v6 5/8] media: v4l2-ctrls: Trace stateless controls when
 they are set
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-v4l2-add-ftrace-v6-5-6204ba8e0db8@collabora.com>
References: <20261211-v4l2-add-ftrace-v6-0-6204ba8e0db8@collabora.com>
In-Reply-To: <20261211-v4l2-add-ftrace-v6-0-6204ba8e0db8@collabora.com>
To: Daniel Almeida <daniel.almeida@collabora.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Heiko Stuebner <heiko@sntech.de>, 
 Tomasz Figa <tfiga@chromium.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Detlev Casanova <detlev.casanova@collabora.com>, kernel@collabora.com, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linux-trace-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.15.2

Add a trace operation to struct v4l2_ctrl_type_ops. The standard
implementation, v4l2_ctrl_type_op_trace(), fires the v4l2_controls trace
events matching the stateless codec control type.

Call it from try_set_ext_ctrls_common() once the controls have been
successfully set or stored in a request, before copying the values back
to userspace, so that a failure there doesn't hide values that were
already applied. Each control set by userspace is traced from its p_new
value, along with the client_id of the file handle that set it. Drivers
that provide their own type_ops need to implement the trace operation to
get the events.

Dynamic array controls (HEVC slice parameters, HEVC ext SPS short and
long term RPS, AV1 tile group entries) emit one event per element.
Only the active entries of the arrays embedded in the controls are
traced: the H.264 reference lists up to their active count, for the
slice types that use them, the valid H.264 DPB entries and the active
HEVC DPB entries.

Also remove the traces from visl, as the generic v4l2_controls traces
now cover it, along with the control lookups that were only used by
them.

This allows all stateless drivers to inherit traceability, with just a
small overhead when the events are disabled.

Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
 drivers/media/test-drivers/visl/visl-dec.c |  93 ------------------
 drivers/media/test-drivers/visl/visl-dec.h |  17 ----
 drivers/media/v4l2-core/v4l2-ctrls-api.c   |  15 +++
 drivers/media/v4l2-core/v4l2-ctrls-core.c  | 151 +++++++++++++++++++++++++++++
 include/media/v4l2-ctrls.h                 |  15 +++
 5 files changed, 181 insertions(+), 110 deletions(-)

diff --git a/drivers/media/test-drivers/visl/visl-dec.c b/drivers/media/test-drivers/visl/visl-dec.c
index 8c3fb397fef6..d1384c359c0d 100644
--- a/drivers/media/test-drivers/visl/visl-dec.c
+++ b/drivers/media/test-drivers/visl/visl-dec.c
@@ -12,7 +12,6 @@
 #include <linux/workqueue.h>
 #include <media/v4l2-mem2mem.h>
 #include <media/tpg/v4l2-tpg.h>
-#include <trace/events/v4l2_controls.h>
 
 #define LAST_BUF_IDX (V4L2_AV1_REF_LAST_FRAME - V4L2_AV1_REF_LAST_FRAME)
 #define LAST2_BUF_IDX (V4L2_AV1_REF_LAST2_FRAME - V4L2_AV1_REF_LAST_FRAME)
@@ -486,77 +485,6 @@ static void visl_tpg_fill(struct visl_ctx *ctx, struct visl_run *run)
 	}
 }
 
-static void visl_trace_ctrls(struct visl_ctx *ctx, struct visl_run *run)
-{
-	int i;
-	struct v4l2_fh *fh = &ctx->fh;
-
-	switch (ctx->current_codec) {
-	default:
-	case VISL_CODEC_NONE:
-		break;
-	case VISL_CODEC_FWHT:
-		trace_v4l2_ctrl_fwht_params(fh->client_id, run->fwht.params);
-		break;
-	case VISL_CODEC_MPEG2:
-		trace_v4l2_ctrl_mpeg2_sequence(fh->client_id, run->mpeg2.seq);
-		trace_v4l2_ctrl_mpeg2_picture(fh->client_id, run->mpeg2.pic);
-		trace_v4l2_ctrl_mpeg2_quantisation(fh->client_id, run->mpeg2.quant);
-		break;
-	case VISL_CODEC_VP8:
-		trace_v4l2_ctrl_vp8_frame(fh->client_id, run->vp8.frame);
-		trace_v4l2_ctrl_vp8_entropy(fh->client_id, run->vp8.frame);
-		break;
-	case VISL_CODEC_VP9:
-		trace_v4l2_ctrl_vp9_frame(fh->client_id, run->vp9.frame);
-		trace_v4l2_ctrl_vp9_compressed_hdr(fh->client_id, run->vp9.probs);
-		trace_v4l2_ctrl_vp9_compressed_coeff(fh->client_id, run->vp9.probs);
-		trace_v4l2_vp9_mv_probs(fh->client_id, &run->vp9.probs->mv);
-		break;
-	case VISL_CODEC_H264:
-		trace_v4l2_ctrl_h264_sps(fh->client_id, run->h264.sps);
-		trace_v4l2_ctrl_h264_pps(fh->client_id, run->h264.pps);
-		trace_v4l2_ctrl_h264_scaling_matrix(fh->client_id, run->h264.sm);
-		trace_v4l2_ctrl_h264_slice_params(fh->client_id, run->h264.spram);
-
-		for (i = 0; i < ARRAY_SIZE(run->h264.spram->ref_pic_list0); i++)
-			trace_v4l2_h264_ref_pic_list0(fh->client_id,
-						      &run->h264.spram->ref_pic_list0[i], i);
-		for (i = 0; i < ARRAY_SIZE(run->h264.spram->ref_pic_list0); i++)
-			trace_v4l2_h264_ref_pic_list1(fh->client_id,
-						      &run->h264.spram->ref_pic_list1[i], i);
-
-		trace_v4l2_ctrl_h264_decode_params(fh->client_id, run->h264.dpram);
-
-		for (i = 0; i < ARRAY_SIZE(run->h264.dpram->dpb); i++)
-			trace_v4l2_h264_dpb_entry(fh->client_id, &run->h264.dpram->dpb[i], i);
-
-		trace_v4l2_ctrl_h264_pred_weights(fh->client_id, run->h264.pwht);
-		break;
-	case VISL_CODEC_HEVC:
-		trace_v4l2_ctrl_hevc_sps(fh->client_id, run->hevc.sps);
-		trace_v4l2_ctrl_hevc_pps(fh->client_id, run->hevc.pps);
-		trace_v4l2_ctrl_hevc_slice_params(fh->client_id, run->hevc.spram);
-		trace_v4l2_ctrl_hevc_scaling_matrix(fh->client_id, run->hevc.sm);
-		trace_v4l2_ctrl_hevc_decode_params(fh->client_id, run->hevc.dpram);
-
-		for (i = 0; i < ARRAY_SIZE(run->hevc.dpram->dpb); i++)
-			trace_v4l2_hevc_dpb_entry(fh->client_id, &run->hevc.dpram->dpb[i], i);
-
-		trace_v4l2_hevc_pred_weight_table(fh->client_id,
-						  &run->hevc.spram->pred_weight_table);
-		trace_v4l2_ctrl_hevc_ext_sps_lt_rps(fh->client_id, run->hevc.rps_lt);
-		trace_v4l2_ctrl_hevc_ext_sps_st_rps(fh->client_id, run->hevc.rps_st);
-		break;
-	case VISL_CODEC_AV1:
-		trace_v4l2_ctrl_av1_sequence(fh->client_id, run->av1.seq);
-		trace_v4l2_ctrl_av1_frame(fh->client_id, run->av1.frame);
-		trace_v4l2_ctrl_av1_film_grain(fh->client_id, run->av1.grain);
-		trace_v4l2_ctrl_av1_tile_group_entry(fh->client_id, run->av1.tge);
-		break;
-	}
-}
-
 void visl_device_run(void *priv)
 {
 	struct visl_ctx *ctx = priv;
@@ -585,42 +513,22 @@ void visl_device_run(void *priv)
 		run.fwht.params = visl_find_control_data(ctx, V4L2_CID_STATELESS_FWHT_PARAMS);
 		break;
 	case VISL_CODEC_MPEG2:
-		run.mpeg2.seq = visl_find_control_data(ctx, V4L2_CID_STATELESS_MPEG2_SEQUENCE);
 		run.mpeg2.pic = visl_find_control_data(ctx, V4L2_CID_STATELESS_MPEG2_PICTURE);
-		run.mpeg2.quant = visl_find_control_data(ctx,
-							 V4L2_CID_STATELESS_MPEG2_QUANTISATION);
 		break;
 	case VISL_CODEC_VP8:
 		run.vp8.frame = visl_find_control_data(ctx, V4L2_CID_STATELESS_VP8_FRAME);
 		break;
 	case VISL_CODEC_VP9:
 		run.vp9.frame = visl_find_control_data(ctx, V4L2_CID_STATELESS_VP9_FRAME);
-		run.vp9.probs = visl_find_control_data(ctx, V4L2_CID_STATELESS_VP9_COMPRESSED_HDR);
 		break;
 	case VISL_CODEC_H264:
-		run.h264.sps = visl_find_control_data(ctx, V4L2_CID_STATELESS_H264_SPS);
-		run.h264.pps = visl_find_control_data(ctx, V4L2_CID_STATELESS_H264_PPS);
-		run.h264.sm = visl_find_control_data(ctx, V4L2_CID_STATELESS_H264_SCALING_MATRIX);
-		run.h264.spram = visl_find_control_data(ctx, V4L2_CID_STATELESS_H264_SLICE_PARAMS);
 		run.h264.dpram = visl_find_control_data(ctx, V4L2_CID_STATELESS_H264_DECODE_PARAMS);
-		run.h264.pwht = visl_find_control_data(ctx, V4L2_CID_STATELESS_H264_PRED_WEIGHTS);
 		break;
 	case VISL_CODEC_HEVC:
-		run.hevc.sps = visl_find_control_data(ctx, V4L2_CID_STATELESS_HEVC_SPS);
-		run.hevc.pps = visl_find_control_data(ctx, V4L2_CID_STATELESS_HEVC_PPS);
-		run.hevc.spram = visl_find_control_data(ctx, V4L2_CID_STATELESS_HEVC_SLICE_PARAMS);
-		run.hevc.sm = visl_find_control_data(ctx, V4L2_CID_STATELESS_HEVC_SCALING_MATRIX);
 		run.hevc.dpram = visl_find_control_data(ctx, V4L2_CID_STATELESS_HEVC_DECODE_PARAMS);
-		run.hevc.rps_lt = visl_find_control_data(ctx,
-							 V4L2_CID_STATELESS_HEVC_EXT_SPS_LT_RPS);
-		run.hevc.rps_st = visl_find_control_data(ctx,
-							 V4L2_CID_STATELESS_HEVC_EXT_SPS_ST_RPS);
 		break;
 	case VISL_CODEC_AV1:
-		run.av1.seq = visl_find_control_data(ctx, V4L2_CID_STATELESS_AV1_SEQUENCE);
 		run.av1.frame = visl_find_control_data(ctx, V4L2_CID_STATELESS_AV1_FRAME);
-		run.av1.tge = visl_find_control_data(ctx, V4L2_CID_STATELESS_AV1_TILE_GROUP_ENTRY);
-		run.av1.grain = visl_find_control_data(ctx, V4L2_CID_STATELESS_AV1_FILM_GRAIN);
 		break;
 	}
 
@@ -633,7 +541,6 @@ void visl_device_run(void *priv)
 		      run.dst->sequence, run.dst->vb2_buf.timestamp);
 
 	visl_tpg_fill(ctx, &run);
-	visl_trace_ctrls(ctx, &run);
 
 	if (bitstream_trace_frame_start > -1 &&
 	    run.dst->sequence >= bitstream_trace_frame_start &&
diff --git a/drivers/media/test-drivers/visl/visl-dec.h b/drivers/media/test-drivers/visl/visl-dec.h
index 6e7562e555bb..2e512f8dc1d1 100644
--- a/drivers/media/test-drivers/visl/visl-dec.h
+++ b/drivers/media/test-drivers/visl/visl-dec.h
@@ -15,9 +15,7 @@ struct visl_fwht_run {
 };
 
 struct visl_mpeg2_run {
-	const struct v4l2_ctrl_mpeg2_sequence *seq;
 	const struct v4l2_ctrl_mpeg2_picture *pic;
-	const struct v4l2_ctrl_mpeg2_quantisation *quant;
 };
 
 struct visl_vp8_run {
@@ -26,33 +24,18 @@ struct visl_vp8_run {
 
 struct visl_vp9_run {
 	const struct v4l2_ctrl_vp9_frame *frame;
-	const struct v4l2_ctrl_vp9_compressed_hdr *probs;
 };
 
 struct visl_h264_run {
-	const struct v4l2_ctrl_h264_sps *sps;
-	const struct v4l2_ctrl_h264_pps *pps;
-	const struct v4l2_ctrl_h264_scaling_matrix *sm;
-	const struct v4l2_ctrl_h264_slice_params *spram;
 	const struct v4l2_ctrl_h264_decode_params *dpram;
-	const struct v4l2_ctrl_h264_pred_weights *pwht;
 };
 
 struct visl_hevc_run {
-	const struct v4l2_ctrl_hevc_sps *sps;
-	const struct v4l2_ctrl_hevc_pps *pps;
-	const struct v4l2_ctrl_hevc_slice_params *spram;
-	const struct v4l2_ctrl_hevc_scaling_matrix *sm;
 	const struct v4l2_ctrl_hevc_decode_params *dpram;
-	const struct v4l2_ctrl_hevc_ext_sps_lt_rps *rps_lt;
-	const struct v4l2_ctrl_hevc_ext_sps_st_rps *rps_st;
 };
 
 struct visl_av1_run {
-	const struct v4l2_ctrl_av1_sequence *seq;
 	const struct v4l2_ctrl_av1_frame *frame;
-	const struct v4l2_ctrl_av1_tile_group_entry *tge;
-	const struct v4l2_ctrl_av1_film_grain *grain;
 };
 
 struct visl_run {
diff --git a/drivers/media/v4l2-core/v4l2-ctrls-api.c b/drivers/media/v4l2-core/v4l2-ctrls-api.c
index 93d8d4012d0f..4f07b42a5dcb 100644
--- a/drivers/media/v4l2-core/v4l2-ctrls-api.c
+++ b/drivers/media/v4l2-core/v4l2-ctrls-api.c
@@ -523,6 +523,12 @@ int v4l2_g_ext_ctrls(struct v4l2_ctrl_handler *hdl, struct video_device *vdev,
 }
 EXPORT_SYMBOL(v4l2_g_ext_ctrls);
 
+static void trace_ext_ctrl(struct v4l2_fh *fh, const struct v4l2_ctrl *ctrl)
+{
+	if (fh && ctrl->type_ops->trace)
+		ctrl->type_ops->trace(fh, ctrl, ctrl->p_new);
+}
+
 /* Validate a new control */
 static int validate_new(const struct v4l2_ctrl *ctrl, union v4l2_ctrl_ptr p_new)
 {
@@ -702,6 +708,14 @@ int try_set_ext_ctrls_common(struct v4l2_fh *fh,
 			}
 		}
 
+		if (!ret && set) {
+			idx = i;
+			do {
+				trace_ext_ctrl(fh, helpers[idx].ref->ctrl);
+				idx = helpers[idx].next;
+			} while (idx);
+		}
+
 		/* Copy the new values back to userspace. */
 		if (!ret) {
 			idx = i;
@@ -711,6 +725,7 @@ int try_set_ext_ctrls_common(struct v4l2_fh *fh,
 				idx = helpers[idx].next;
 			} while (!ret && idx);
 		}
+
 		v4l2_ctrl_unlock(master);
 	}
 
diff --git a/drivers/media/v4l2-core/v4l2-ctrls-core.c b/drivers/media/v4l2-core/v4l2-ctrls-core.c
index 6e751a043a21..8e88e2d23da5 100644
--- a/drivers/media/v4l2-core/v4l2-ctrls-core.c
+++ b/drivers/media/v4l2-core/v4l2-ctrls-core.c
@@ -10,8 +10,11 @@
 #include <linux/slab.h>
 #include <media/v4l2-ctrls.h>
 #include <media/v4l2-event.h>
+#include <media/v4l2-fh.h>
 #include <media/v4l2-fwnode.h>
 
+#include <trace/events/v4l2_controls.h>
+
 #include "v4l2-ctrls-priv.h"
 
 static const union v4l2_ctrl_ptr ptr_null;
@@ -1546,12 +1549,160 @@ int v4l2_ctrl_type_op_validate(const struct v4l2_ctrl *ctrl,
 }
 EXPORT_SYMBOL(v4l2_ctrl_type_op_validate);
 
+void v4l2_ctrl_type_op_trace(const struct v4l2_fh *fh,
+			     const struct v4l2_ctrl *ctrl, union v4l2_ctrl_ptr ptr)
+{
+	int i;
+
+	switch ((u32)ctrl->type) {
+	case V4L2_CTRL_TYPE_FWHT_PARAMS:
+		trace_v4l2_ctrl_fwht_params(fh->client_id, ptr.p_fwht_params);
+		break;
+	case V4L2_CTRL_TYPE_MPEG2_SEQUENCE:
+		trace_v4l2_ctrl_mpeg2_sequence(fh->client_id, ptr.p_mpeg2_sequence);
+		break;
+	case V4L2_CTRL_TYPE_MPEG2_PICTURE:
+		trace_v4l2_ctrl_mpeg2_picture(fh->client_id, ptr.p_mpeg2_picture);
+		break;
+	case V4L2_CTRL_TYPE_MPEG2_QUANTISATION:
+		trace_v4l2_ctrl_mpeg2_quantisation(fh->client_id, ptr.p_mpeg2_quantisation);
+		break;
+	case V4L2_CTRL_TYPE_VP8_FRAME:
+		trace_v4l2_ctrl_vp8_frame(fh->client_id, ptr.p_vp8_frame);
+		trace_v4l2_ctrl_vp8_entropy(fh->client_id, ptr.p_vp8_frame);
+		break;
+	case V4L2_CTRL_TYPE_VP9_FRAME:
+		trace_v4l2_ctrl_vp9_frame(fh->client_id, ptr.p_vp9_frame);
+		break;
+	case V4L2_CTRL_TYPE_VP9_COMPRESSED_HDR:
+		trace_v4l2_ctrl_vp9_compressed_hdr(fh->client_id, ptr.p_vp9_compressed_hdr_probs);
+		trace_v4l2_ctrl_vp9_compressed_coeff(fh->client_id,
+						     ptr.p_vp9_compressed_hdr_probs);
+		trace_v4l2_vp9_mv_probs(fh->client_id, &ptr.p_vp9_compressed_hdr_probs->mv);
+		break;
+	case V4L2_CTRL_TYPE_H264_SPS:
+		trace_v4l2_ctrl_h264_sps(fh->client_id, ptr.p_h264_sps);
+		break;
+	case V4L2_CTRL_TYPE_H264_PPS:
+		trace_v4l2_ctrl_h264_pps(fh->client_id, ptr.p_h264_pps);
+		break;
+	case V4L2_CTRL_TYPE_H264_SCALING_MATRIX:
+		trace_v4l2_ctrl_h264_scaling_matrix(fh->client_id, ptr.p_h264_scaling_matrix);
+		break;
+	case V4L2_CTRL_TYPE_H264_SLICE_PARAMS:
+	{
+		struct v4l2_ctrl_h264_slice_params *sp = ptr.p_h264_slice_params;
+		int num_l0 = 0, num_l1 = 0;
+
+		trace_v4l2_ctrl_h264_slice_params(fh->client_id, sp);
+
+		/*
+		 * Active counts are bounded by std_validate_compound(). List 0 is
+		 * only used by P, SP and B slices, list 1 only by B slices.
+		 */
+		if (sp->slice_type != V4L2_H264_SLICE_TYPE_I &&
+		    sp->slice_type != V4L2_H264_SLICE_TYPE_SI)
+			num_l0 = sp->num_ref_idx_l0_active_minus1 + 1;
+		if (sp->slice_type == V4L2_H264_SLICE_TYPE_B)
+			num_l1 = sp->num_ref_idx_l1_active_minus1 + 1;
+
+		for (i = 0; i < num_l0; i++)
+			trace_v4l2_h264_ref_pic_list0(fh->client_id, &sp->ref_pic_list0[i], i);
+		for (i = 0; i < num_l1; i++)
+			trace_v4l2_h264_ref_pic_list1(fh->client_id, &sp->ref_pic_list1[i], i);
+
+		break;
+	}
+	case V4L2_CTRL_TYPE_H264_DECODE_PARAMS:
+	{
+		struct v4l2_ctrl_h264_decode_params *dp = ptr.p_h264_decode_params;
+
+		trace_v4l2_ctrl_h264_decode_params(fh->client_id, dp);
+
+		for (i = 0; i < ARRAY_SIZE(dp->dpb); i++) {
+			if (dp->dpb[i].flags & V4L2_H264_DPB_ENTRY_FLAG_VALID)
+				trace_v4l2_h264_dpb_entry(fh->client_id, &dp->dpb[i], i);
+		}
+
+		break;
+	}
+	case V4L2_CTRL_TYPE_H264_PRED_WEIGHTS:
+		trace_v4l2_ctrl_h264_pred_weights(fh->client_id, ptr.p_h264_pred_weights);
+		break;
+	case V4L2_CTRL_TYPE_HEVC_SPS:
+		trace_v4l2_ctrl_hevc_sps(fh->client_id, ptr.p_hevc_sps);
+		break;
+	case V4L2_CTRL_TYPE_HEVC_PPS:
+		trace_v4l2_ctrl_hevc_pps(fh->client_id, ptr.p_hevc_pps);
+		break;
+	case V4L2_CTRL_TYPE_HEVC_SLICE_PARAMS:
+	{
+		const struct v4l2_ctrl_hevc_slice_params *sp = ptr.p_hevc_slice_params;
+
+		for (i = 0; i < ctrl->new_elems; i++) {
+			trace_v4l2_ctrl_hevc_slice_params(fh->client_id, &sp[i]);
+			trace_v4l2_hevc_pred_weight_table(fh->client_id, &sp[i].pred_weight_table);
+		}
+
+		break;
+	}
+	case V4L2_CTRL_TYPE_HEVC_SCALING_MATRIX:
+		trace_v4l2_ctrl_hevc_scaling_matrix(fh->client_id, ptr.p_hevc_scaling_matrix);
+		break;
+	case V4L2_CTRL_TYPE_HEVC_DECODE_PARAMS:
+	{
+		struct v4l2_ctrl_hevc_decode_params *dp = ptr.p_hevc_decode_params;
+
+		trace_v4l2_ctrl_hevc_decode_params(fh->client_id, dp);
+
+		for (i = 0; i < dp->num_active_dpb_entries; i++)
+			trace_v4l2_hevc_dpb_entry(fh->client_id, &dp->dpb[i], i);
+
+		break;
+	}
+	case V4L2_CTRL_TYPE_HEVC_EXT_SPS_ST_RPS:
+	{
+		const struct v4l2_ctrl_hevc_ext_sps_st_rps *st = ptr.p_hevc_ext_sps_st_rps;
+
+		for (i = 0; i < ctrl->new_elems; i++)
+			trace_v4l2_ctrl_hevc_ext_sps_st_rps(fh->client_id, &st[i]);
+
+		break;
+	}
+	case V4L2_CTRL_TYPE_HEVC_EXT_SPS_LT_RPS:
+	{
+		const struct v4l2_ctrl_hevc_ext_sps_lt_rps *lt = ptr.p_hevc_ext_sps_lt_rps;
+
+		for (i = 0; i < ctrl->new_elems; i++)
+			trace_v4l2_ctrl_hevc_ext_sps_lt_rps(fh->client_id, &lt[i]);
+
+		break;
+	}
+	case V4L2_CTRL_TYPE_AV1_SEQUENCE:
+		trace_v4l2_ctrl_av1_sequence(fh->client_id, ptr.p_av1_sequence);
+		break;
+	case V4L2_CTRL_TYPE_AV1_FRAME:
+		trace_v4l2_ctrl_av1_frame(fh->client_id, ptr.p_av1_frame);
+		break;
+	case V4L2_CTRL_TYPE_AV1_FILM_GRAIN:
+		trace_v4l2_ctrl_av1_film_grain(fh->client_id, ptr.p_av1_film_grain);
+		break;
+	case V4L2_CTRL_TYPE_AV1_TILE_GROUP_ENTRY:
+		for (i = 0; i < ctrl->new_elems; i++)
+			trace_v4l2_ctrl_av1_tile_group_entry(fh->client_id,
+							     &ptr.p_av1_tile_group_entry[i]);
+		break;
+	}
+}
+EXPORT_SYMBOL(v4l2_ctrl_type_op_trace);
+
 static const struct v4l2_ctrl_type_ops std_type_ops = {
 	.equal = v4l2_ctrl_type_op_equal,
 	.init = v4l2_ctrl_type_op_init,
 	.minimum = v4l2_ctrl_type_op_minimum,
 	.maximum = v4l2_ctrl_type_op_maximum,
 	.log = v4l2_ctrl_type_op_log,
+	.trace = v4l2_ctrl_type_op_trace,
 	.validate = v4l2_ctrl_type_op_validate,
 };
 
diff --git a/include/media/v4l2-ctrls.h b/include/media/v4l2-ctrls.h
index 54c60ecac753..c322879008eb 100644
--- a/include/media/v4l2-ctrls.h
+++ b/include/media/v4l2-ctrls.h
@@ -144,6 +144,7 @@ struct v4l2_ctrl_ops {
  * @minimum: set the value to the minimum value of the control.
  * @maximum: set the value to the maximum value of the control.
  * @log: log the value.
+ * @trace: trace the value of the control with Ftrace.
  * @validate: validate the value for ctrl->new_elems array elements.
  *	Return 0 on success and a negative value otherwise.
  */
@@ -157,6 +158,8 @@ struct v4l2_ctrl_type_ops {
 	void (*maximum)(const struct v4l2_ctrl *ctrl, u32 idx,
 			union v4l2_ctrl_ptr ptr);
 	void (*log)(const struct v4l2_ctrl *ctrl);
+	void (*trace)(const struct v4l2_fh *fh,
+		      const struct v4l2_ctrl *ctrl, union v4l2_ctrl_ptr ptr);
 	int (*validate)(const struct v4l2_ctrl *ctrl, union v4l2_ctrl_ptr ptr);
 };
 
@@ -1637,6 +1640,18 @@ void v4l2_ctrl_type_op_init(const struct v4l2_ctrl *ctrl, u32 from_idx,
  */
 void v4l2_ctrl_type_op_log(const struct v4l2_ctrl *ctrl);
 
+/**
+ * v4l2_ctrl_type_op_trace - Default v4l2_ctrl_type_ops trace callback.
+ *
+ * @fh: The v4l2_fh of the current context.
+ * @ctrl: The v4l2_ctrl pointer.
+ * @ptr: The v4l2 control value.
+ *
+ * Return: void
+ */
+void v4l2_ctrl_type_op_trace(const struct v4l2_fh *fh,
+			     const struct v4l2_ctrl *ctrl, union v4l2_ctrl_ptr ptr);
+
 /**
  * v4l2_ctrl_type_op_validate - Default v4l2_ctrl_type_ops validate callback.
  *

-- 
2.56.1

