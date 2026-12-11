Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997162;
	b=JW8g3rivKtsXhd2DpwIS5hknkO14SR/5SimKz0EISs87b5kFPuDZlmM0mQJgjpMqeByN
	 VuMEXaw8dxHQIF278vY+2PYAXCucjDTwNHRMhUuqY32K8qME2zjOl1LbwtPdJM8zUrxjy
	 RfXF0LAaNmaw2d9TTavbrn9pm7vGomaSY9y+YS1Z9pGCJJHqZcIK2dmddAIXUx3t2AQPK
	 8NNTYc181yhIw127vE6YsymrjcZQiXskoe783hPZwQm+npaTak9LH6n1hfEsffTP48Pkn
	 C7eKTqcqzo5p2wAgEhfjKivsmTJxzCUjZNc/UknjR131/GExlHXVJ0x1cmaGcqNtXqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997162;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=TZDSSlfHG/Be4jvs2h67Nqf4iP/Axy9uU5yEuslPMmE=;
	b=ISx0ybi0ePh7kx+C1rKiPqvRUzqWeYivRnlenMWSekkbvpzQEhjfDSeq7foPbWHWk76u
	 OrLSsFVWwhIrswkXuem32TFnDlcwJ7+xzB8wR2ZcD9d81PSl+h8tHfkM0LyzAfFCfX9e7
	 EUBHn/UlwA5v5oym60xzqEMLRGM8wWZNvxa5gVMNGDNlulaycpzLeGQjwFzfje6d+CFxs
	 VQz0G8yk6qs1CQHJrDQATINM/jFmLZMul+bXhYEcaqNTq8qoip+Apu68RYDtVTVMkTo1h
	 TL4xSr6IOUrfBLh0a/6iaaq0GQdIk7ryJ8Q77FDQr7SZljYR++V9T4R7RItpLJJO++Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=GhxtPjne;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF49606A686;
	Fri, 11 Dec 2026 13:52:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADF49606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=GhxtPjne
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796997160;
	bh=180VwuKkT5BOHTUXDLXB/DdYHlprNzOvkB1tzpMgnBg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=GhxtPjneDw24LFDAa9p0U7j5GrSCf2v9noCpQQUavkxQ+nE+zr7wRhoGhNbEGARlT
	 QLZ+Agyzgcsy+cNE4SaLJSAZRK8hjAsRANpNLOruekYnE0zi9Nghm719brZ+NdxTMs
	 QPO4F4u29BgYBDzZ15osqgQPrX1mlZfDSur7tpRucwWhihC4CyqRnMOeO/2LZB3dvh
	 t0VxYXtzozAURS6Eo6pxmKg/hr+r3IITzYbmY+fGtaCRxfZZf1PT3sgIcnQ43UiSgp
	 g6sYxVGspExag/Tlzd71MvMN04dtdQNU3vVlmCfiY4oa2gNRmFEpyhpO6EtaTbINCX
	 /pnX5z1Q8Darw==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 0A47817E013F;
	Fri, 11 Dec 2026 14:52:37 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Date: Fri, 11 Dec 2026 08:52:24 -0500
Subject: [PATCH v6 4/8] media: Add missing types to v4l2_ctrl_ptr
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
Message-Id: <20261211-v4l2-add-ftrace-v6-4-6204ba8e0db8@collabora.com>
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

The v4l2_ctrl_ptr union contains pointers for all control types, but
v4l2_ctrl_hevc_decode_params, v4l2_ctrl_hevc_scaling_matrix,
v4l2_ctrl_hevc_ext_sps_st_rps and v4l2_ctrl_hevc_ext_sps_lt_rps are
missing.

Add them.

Reviewed-by: Nicolas Dufresne <nicolas.dufresne@collabora.com>
Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
 include/media/v4l2-ctrls.h | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/include/media/v4l2-ctrls.h b/include/media/v4l2-ctrls.h
index cec9217d97ac..54c60ecac753 100644
--- a/include/media/v4l2-ctrls.h
+++ b/include/media/v4l2-ctrls.h
@@ -49,6 +49,10 @@ struct video_device;
  * @p_hevc_sps:			Pointer to an HEVC sequence parameter set structure.
  * @p_hevc_pps:			Pointer to an HEVC picture parameter set structure.
  * @p_hevc_slice_params:	Pointer to an HEVC slice parameters structure.
+ * @p_hevc_decode_params:	Pointer to an HEVC decode parameters structure.
+ * @p_hevc_scaling_matrix:	Pointer to an HEVC scaling matrix structure.
+ * @p_hevc_ext_sps_st_rps:	Pointer to an HEVC short term RPS parameters structure.
+ * @p_hevc_ext_sps_lt_rps:	Pointer to an HEVC long term RPS parameters structure.
  * @p_hdr10_cll:		Pointer to an HDR10 Content Light Level structure.
  * @p_hdr10_mastering:		Pointer to an HDR10 Mastering Display structure.
  * @p_area:			Pointer to an area.
@@ -81,6 +85,10 @@ union v4l2_ctrl_ptr {
 	struct v4l2_ctrl_hevc_sps *p_hevc_sps;
 	struct v4l2_ctrl_hevc_pps *p_hevc_pps;
 	struct v4l2_ctrl_hevc_slice_params *p_hevc_slice_params;
+	struct v4l2_ctrl_hevc_decode_params *p_hevc_decode_params;
+	struct v4l2_ctrl_hevc_scaling_matrix *p_hevc_scaling_matrix;
+	struct v4l2_ctrl_hevc_ext_sps_st_rps *p_hevc_ext_sps_st_rps;
+	struct v4l2_ctrl_hevc_ext_sps_lt_rps *p_hevc_ext_sps_lt_rps;
 	struct v4l2_ctrl_vp9_compressed_hdr *p_vp9_compressed_hdr_probs;
 	struct v4l2_ctrl_vp9_frame *p_vp9_frame;
 	struct v4l2_ctrl_hdr10_cll_info *p_hdr10_cll;

-- 
2.56.1

