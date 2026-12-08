Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764608;
	b=ZsRjirGbvC79yNCfoA6UY1+qPskxDzc87bamcxVWXgfixjjPVs9WHZByFFUrKPHMYhZA
	 HldFCcOCF9IqTEjjahBYpH5+Ak68S3zfQGbY1+DJZIB/hB+NAgzyzMBa7+J/qhfOOLxuq
	 WeAjQfaJY/lVl6wxmQgUueqrCGIS/BW/lYxDjOiObwZUhCB5POeSAXO8aHTw1EFHGPABu
	 nF/iDJQCNX04K0juEhxK+GS2pns+sVzQ1XYCSUKASf1Im+xp5PP+E9zFpbRTyB5gkS6YH
	 OGly8QTr8rUc4T04W1r6D0hxO+KFDmr1//ubUuAEUQvv22blZhIvmiTF5elxLR+NsWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764608;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YYvE2PBjhvrwzzoIZG5Ms71kDAfS+hSUXT15AhddwZM=;
	b=0+JSscDlDg8Q93gNwLZLZIdJtzapyi0+/Nho/MqSASidmiRYMtGUZsqn5TCfT4qrEFTF
	 n/IdAh1zPLZZR7aGJJw7gKrXuuYt4zMsdNl6MbsiD2IMLmDlzATEa+JjWMRLPdqCYP3/A
	 Lwts45Xl5aeRiektxqDOTzaUGq/gPi+mxedAie5IGgLJa6Iz07qNdKvxbbtggx3zvX8cZ
	 4swYvAV2cCY1Y8XMEJ3NhQhJeDk5O1m5lyEexLkYmNBRwKqSIwDrX5qGvQDOBjnCvh3vy
	 gYIbIlMZvfunBa7klNPyRdUsSbWbxfQLY9FaK0/ZM9hqNv+736hnV7Kl9LsbodH6THw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NAnYTZpU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B84CB606A330
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NAnYTZpU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77C371F0092B;
	Tue,  8 Dec 2026 21:16:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764608;
	bh=YYvE2PBjhvrwzzoIZG5Ms71kDAfS+hSUXT15AhddwZM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NAnYTZpUa3g1Sj8oLklg+zL11Ou7AmUCH7RZ6iwMgtNT/y45jBFAhljPE0jmGgdaT
	 iYZERfAaz2vZS2tcC7rt1B8NO+YG/PC0/ypaPGYSFbj1TW4b/7DuZlPQQ/hV+RY8O5
	 CYcTS3cOW1CqZBtdpeo9W2dy0WVs57khz+WCwgxfx/xphDi10MRv71EwcliuJrT+WS
	 4LQZoYyvjAxPvCTSeYL7MTePw+AoAqLo8893uubqYfMQXcxBeaFxoYTeuIp7uCxs20
	 pk7m8ai6QNZdcVNDZEw/ScVGA/CYhTWaAdFxAvqy7kovPtMdcovEybOelzRLKFS4fE
	 azaVsB5/m4/lw==
Message-ID: <sashiko-outbox-257491@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 4/8] media: Add missing types to v4l2_ctrl_ptr
Reply-To: sashiko-reviews@lists.linux.dev
To: "Detlev Casanova" <detlev.casanova@collabora.com>
Cc: linux-trace-kernel@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261208-v4l2-add-ftrace-v5-4-4ae586a6635a@collabora.com>
References: <20261208-v4l2-add-ftrace-v5-0-4ae586a6635a@collabora.com>
 <20261208-v4l2-add-ftrace-v5-4-4ae586a6635a@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 21:16:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] media: v4l2_ctrl_ptr still omits HEVC ext SPS ST/LT RPS control
  types
--

commit 89f1046eb31e18ea58aeb34c4dd03c32c6e92659
Author: Detlev Casanova <detlev.casanova@collabora.com>

media: Add missing types to v4l2_ctrl_ptr

This commit adds p_hevc_decode_params and p_hevc_scaling_matrix pointers
to union v4l2_ctrl_ptr along with their kernel-doc comments.

> diff --git a/include/media/v4l2-ctrls.h b/include/media/v4l2-ctrls.h
> index cec9217d97ac6..6e363262c8686 100644
> --- a/include/media/v4l2-ctrls.h
> +++ b/include/media/v4l2-ctrls.h

[ ... ]

> @@ -81,6 +83,8 @@ union v4l2_ctrl_ptr {
>  	struct v4l2_ctrl_hevc_sps *p_hevc_sps;
>  	struct v4l2_ctrl_hevc_pps *p_hevc_pps;
>  	struct v4l2_ctrl_hevc_slice_params *p_hevc_slice_params;
> +	struct v4l2_ctrl_hevc_decode_params *p_hevc_decode_params;
> +	struct v4l2_ctrl_hevc_scaling_matrix *p_hevc_scaling_matrix;
>  	struct v4l2_ctrl_vp9_compressed_hdr *p_vp9_compressed_hdr_probs;
>  	struct v4l2_ctrl_vp9_frame *p_vp9_frame;
>  	struct v4l2_ctrl_hdr10_cll_info *p_hdr10_cll;

[Severity: Low]
Should union v4l2_ctrl_ptr also include struct v4l2_ctrl_hevc_ext_sps_st_rps
and struct v4l2_ctrl_hevc_ext_sps_lt_rps (and their kernel-doc entries)?

The commit message says union v4l2_ctrl_ptr covers all control types once
these two are added, but V4L2_CTRL_TYPE_HEVC_EXT_SPS_ST_RPS and
V4L2_CTRL_TYPE_HEVC_EXT_SPS_LT_RPS are still missing, even though other
dynamic-array controls like p_hevc_slice_params have typed union members.

Without them, commit "media: v4l2-ctrls: Trace stateless controls when they
are set" has to fall back to ptr.p_const in v4l2_ctrl_type_op_trace() for
these two controls while using typed pointers for the rest.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-v4l2-add-f=
trace-v5-0-4ae586a6635a@collabora.com?part=3D4
