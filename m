Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997172;
	b=sHQ1Hnbda3h+rxO+oMIBthm9BHsxMunvEAiP19yqrylXubnawmJr7w5ouNCjys1nBBq9
	 ikU7DwdSSjMAAKE1VxDGyyExHHxP0KzH3ob84wzh36poS0KJF8rspwjT9hRMfyRgjIl6B
	 +sp+j/bGrKFarMcg1CkJM+LjCuyDJWIUCORTzuMB0UFCO6995LucEsM8eQUYd396OeCJ3
	 yxDNVIxsTqnnk2D4GqU4nujaSMB779OwDJItxZiu+MObYKmof8WAxPtAF6d14cXRjwMo+
	 O7COWL+iwdgHwiqsiAEItyCkJqGfPqoHi9eT+XnJoEd9eqCxAIcHXDns6t8bLZmCwxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997172;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=QeW6pmcSGRZY6q/YVMTs9sdzIUFXUfqHyAB/DXgcgBM=;
	b=rlg2l9ZfV7k5VWITcUCsGgwIDcMnEYbsMu8IbbP39n8v7BubpKtzVLnCDfYURkCXzTgs
	 TTosSJlua8jv3Wkt0e6q16KjxxCjV6dofDJHyYniBXfxx/bAmlxzr09ElvTCYYTDRTcfk
	 eXAp4WXdJwcHhYiY//JSJ4BEmYYfRO5lnH3r9Yb/qfKueZ3yuehifMwb/3l+uIFdkdYaJ
	 kREwn48WBtjxrL+pu15pWFxkqDSw7Ect3v42drE/JLOSl/w0/XyHTazrMtpB6vI2fTuFu
	 5yJsxB3HrclvNOGjwu0bar2IzfWXpMt9jFAjWGCvUtm6KzODQNB8ar5xmvUSDZTL5/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ck8QHb6G;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A358E606A68D;
	Fri, 11 Dec 2026 13:52:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A358E606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ck8QHb6G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796997170;
	bh=Uq517K2gz0Xg5Q39T4SXRLybcYUrUqZhLcXyAaCOqj0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=ck8QHb6G6yZi47m5MveR+OLQmY9aqwuEyStHxBXrLEltspqTH42TUr2ld826Pmpje
	 xRe7ly+pyt8E8gtjgZ2AooFvIHPWBz817T+KRUrWN8emLcNvh9pF1n4VDDLnLPoMdC
	 8HlfDuo1axffxjSRfIF2oeGFqFzaellxoB4mjNBRZfn3KfVCCkZ7C58BstNQ4J4f8P
	 Xe1Nms3CdE3uM5H1EPtzo/FdS0eB6kn119frPDa0YKgxq77wdOs4EIqpd8bfffhE6B
	 5IjtVznouTk8SMp5hlLqlAVppUMsutuQGDoxw1TZkyHEL3S3O9P6jxLy+AYx9olEEe
	 EJ5w8SRu1Ggbw==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id E97C517E061F;
	Fri, 11 Dec 2026 14:52:47 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Date: Fri, 11 Dec 2026 08:52:28 -0500
Subject: [PATCH v6 8/8] media: hantro: Add v4l2_hw run/done traces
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
Message-Id: <20261211-v4l2-add-ftrace-v6-8-6204ba8e0db8@collabora.com>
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

Add the trace calls using the retrieved cycle count in the IRQ.

In case of watchdog timeout, skip the cycle count.

If the VP9 decoder fails to prepare a run, hw_run has already been
traced by hantro_end_prepare_run(), so also trace hw_done, without a
cycle count, to keep the events paired.

Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
 drivers/media/platform/verisilicon/hantro_drv.c        | 8 ++++++++
 drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c | 4 ++++
 2 files changed, 12 insertions(+)

diff --git a/drivers/media/platform/verisilicon/hantro_drv.c b/drivers/media/platform/verisilicon/hantro_drv.c
index 652a7c1dddba..18990a761ec1 100644
--- a/drivers/media/platform/verisilicon/hantro_drv.c
+++ b/drivers/media/platform/verisilicon/hantro_drv.c
@@ -26,6 +26,8 @@
 #include <media/videobuf2-core.h>
 #include <media/videobuf2-vmalloc.h>
 
+#include <trace/events/v4l2.h>
+
 #include "hantro_v4l2.h"
 #include "hantro.h"
 #include "hantro_hw.h"
@@ -118,6 +120,7 @@ void hantro_irq_done_cycles(struct hantro_dev *vpu,
 		if (cycles)
 			v4l2_metrics_update_hw_cycles(&ctx->fh.metrics,
 						      cycles, 0);
+		trace_v4l2_hw_done(ctx->fh.client_id, cycles);
 		if (result == VB2_BUF_STATE_DONE && ctx->codec_ops->done)
 			ctx->codec_ops->done(ctx);
 		hantro_job_finish(ctx, result);
@@ -141,6 +144,9 @@ void hantro_watchdog(struct work_struct *work)
 	if (ctx) {
 		hantro_update_hw_time(ctx);
 		vpu_err("frame processing timed out!\n");
+
+		trace_v4l2_hw_done(ctx->fh.client_id, 0);
+
 		if (ctx->codec_ops->reset)
 			ctx->codec_ops->reset(ctx);
 		hantro_job_finish(ctx, VB2_BUF_STATE_ERROR);
@@ -178,6 +184,8 @@ void hantro_end_prepare_run(struct hantro_ctx *ctx)
 	v4l2_ctrl_request_complete(src_buf->vb2_buf.req_obj.req,
 				   &ctx->ctrl_handler);
 
+	trace_v4l2_hw_run(ctx->fh.client_id);
+
 	/* Kick the watchdog. */
 	schedule_delayed_work(&ctx->dev->watchdog_work,
 			      msecs_to_jiffies(2000));
diff --git a/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c b/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c
index 56c79e339030..c2cf7670f506 100644
--- a/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c
+++ b/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c
@@ -12,6 +12,8 @@
 #include <media/v4l2-mem2mem.h>
 #include <media/v4l2-vp9.h>
 
+#include <trace/events/v4l2.h>
+
 #include "hantro.h"
 #include "hantro_vp9.h"
 #include "hantro_g2_regs.h"
@@ -896,6 +898,8 @@ int hantro_g2_vp9_dec_run(struct hantro_ctx *ctx)
 	ret = start_prepare_run(ctx, &decode_params);
 	if (ret) {
 		hantro_end_prepare_run(ctx);
+		/* Nothing was run, but keep the hw_run/hw_done events paired. */
+		trace_v4l2_hw_done(ctx->fh.client_id, 0);
 		return ret;
 	}
 

-- 
2.56.1

