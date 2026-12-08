Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764145;
	b=DUaTAk4uY98/0fuzwAkOqbZBpD3Q2H+EMG+plr405+hko+8aphkirNAPCsHdg8qrwP72
	 tF9Efstg+5meABOc5RZXThkvbUOlinxse8O0n9UiDf2F8Gp/8pSu87m8p2ddPruzVw4L5
	 9I3iac+NOgQpkVzDYoPNWT00O+84XH4dZSEBQjWZA+tymSxK1CXP1h/dkvO8gOXJAcZYT
	 CRZQQmI5uZFCacmELJeTGaM090U3C7kI84DcHOPuaTxK/fsbiTfyO4pABqE+TKy/LbWAr
	 Z3nzSDq2EUpIveAHp1yGXxRYbCKVr+mTr5tzJNKl5MeZfS73GceditJNeKVZ5griOaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764145;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=6TexNp2ZDl+3hX+Vq6c0lera+2kj3Ba5hH/oMxLRynY=;
	b=X+USorfjRn+Jse+WMOE6q/W6QFJh6VCVGw6/oDkw5PC40WvN3Sfd1VqbW4Q5XQlc5Lvz
	 6xRIQjbuEVm2GHqdOXtLhbIOzx0MWGbadUXjevueE76jjAog3Ylylc00nTd/TyNRpFy8Z
	 WM2E4s5bzteRoOTAaCVxGehMv10lKIhRglkF+hSKvcREHX8auUpIA6OTliYqDdlF5h7fl
	 I4bbUG7dwyi6pekpWoNJ2iC0YrIJ/gOhT0nb/nhgbNlG2+gzIkQKceRK87wKK0qdSTcIC
	 axtaTHyfsMTbIWr69wlqVTK4y5InUPefG6R/P8H0c44LkgZbRh3uqZ4qxcvHwxKgBdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=eJTSfPCd;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9624606A68F;
	Tue,  8 Dec 2026 21:09:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9624606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=eJTSfPCd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796764143;
	bh=Ojr4CPkhMmvonRIHNhgph/1SQ75Ajo/2PT1nLoJMfng=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=eJTSfPCdTaaahoHSOQb/E/8kCebAJ1dvPhi+9O8mBfysOmOdWpQPBv4bpZcEAY1lf
	 vP2XuSth5+GDLVl8vSJbS707hf/9EaEh6NOWVlmSz2dx0ZFt+rZhX70qno0BissFRk
	 VWYTdA1JWC4xBB4QctOcvPhTBxnK4DJLyTs4m+9MTczjJFzCMiCMHcXy0h4MoFyiBI
	 BbhogC1R9b9v84hWvMZXDZZ2CgfLw6ZdFgDhqGfGFSBh5tJFvctVEduvyS3GWq1BIY
	 wGmBFOh9b0YMPUZluKGf9Tg0qSBAYnHK7IUUlb0+5fcvN/p+/wVU8AHVRMpBlsdZYy
	 mkruTmDqi6zlw==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 6088617E03C7;
	Tue, 08 Dec 2026 22:09:01 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Date: Tue, 08 Dec 2026 16:08:36 -0500
Subject: [PATCH v5 4/8] media: Add missing types to v4l2_ctrl_ptr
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
Message-Id: <20261208-v4l2-add-ftrace-v5-4-4ae586a6635a@collabora.com>
References: <20261208-v4l2-add-ftrace-v5-0-4ae586a6635a@collabora.com>
In-Reply-To: <20261208-v4l2-add-ftrace-v5-0-4ae586a6635a@collabora.com>
To: Daniel Almeida <daniel.almeida@collabora.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Heiko Stuebner <heiko@sntech.de>
Cc: Detlev Casanova <detlev.casanova@collabora.com>, kernel@collabora.com, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linux-trace-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.15.2

The v4l2_ctrl_ptr union contains pointers for all control types, but
v4l2_ctrl_hevc_decode_params and v4l2_ctrl_hevc_scaling_matrix are missing.

Add them.

Reviewed-by: Nicolas Dufresne <nicolas.dufresne@collabora.com>
Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
 include/media/v4l2-ctrls.h | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/include/media/v4l2-ctrls.h b/include/media/v4l2-ctrls.h
index cec9217d97ac..6e363262c868 100644
--- a/include/media/v4l2-ctrls.h
+++ b/include/media/v4l2-ctrls.h
@@ -49,6 +49,8 @@ struct video_device;
  * @p_hevc_sps:			Pointer to an HEVC sequence parameter set structure.
  * @p_hevc_pps:			Pointer to an HEVC picture parameter set structure.
  * @p_hevc_slice_params:	Pointer to an HEVC slice parameters structure.
+ * @p_hevc_decode_params:	Pointer to an HEVC decode parameters structure.
+ * @p_hevc_scaling_matrix:	Pointer to an HEVC scaling matrix structure.
  * @p_hdr10_cll:		Pointer to an HDR10 Content Light Level structure.
  * @p_hdr10_mastering:		Pointer to an HDR10 Mastering Display structure.
  * @p_area:			Pointer to an area.
@@ -81,6 +83,8 @@ union v4l2_ctrl_ptr {
 	struct v4l2_ctrl_hevc_sps *p_hevc_sps;
 	struct v4l2_ctrl_hevc_pps *p_hevc_pps;
 	struct v4l2_ctrl_hevc_slice_params *p_hevc_slice_params;
+	struct v4l2_ctrl_hevc_decode_params *p_hevc_decode_params;
+	struct v4l2_ctrl_hevc_scaling_matrix *p_hevc_scaling_matrix;
 	struct v4l2_ctrl_vp9_compressed_hdr *p_vp9_compressed_hdr_probs;
 	struct v4l2_ctrl_vp9_frame *p_vp9_frame;
 	struct v4l2_ctrl_hdr10_cll_info *p_hdr10_cll;

-- 
2.56.1

