Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765222;
	b=d4l9550uyKOEAfIEHBTUUKAhKB9Xpg2n5AJlWbyxukgPvpxyhpUZDVQm9XxXmIB5lwin
	 HuEFMAz7eHRz3nleKGWAvZEMbCGt+9YNlZvfY9zzWt1t9z64G3+mh0KT8uIHq3VXzofBP
	 6IlUSops2y4jIbKZd/ZCCXMAIKsyZzJjNQ/et9MfHaFGyBQ6Lb7d828I04vvTsn7leL0T
	 bt0DSTLilAKrDSDp0P0yQXBWv95NjNxxOHwF0pYi+VlSUdikJNAievT4FcdGPdjWVbnmo
	 EwZmXdyQK+/g2gZ6KwU1zEA/DVO5W6prfnPGGcg9r6NiE5OzEpK0oUnSWcezeVNUQhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765222;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nfssHoHAfn6zesRHsLN9HvPFgfSMQqIGAOoKUM/KWd0=;
	b=yFT8f7xQEPayYgvNzei02uuSP51GD6aFZKnmYYiKkti3Sov/CLKuJ4QFrUwY1HMfmCMq
	 Nf/4+Pbs1/whTyu4J77iOows/RQ0VFbwMdaP+9tPSDugA94snTUf/EyUIcPQ44RVZK2d4
	 QvwJIcZ8S6h6OMcGqf+UhjpYlsQHMVy3rvZxyr2aDnoKIIAJ6Ei3CjdHMIoaxBM8db9jg
	 2ef1f+Ccezl/VB+vUDQdVWD4J6XBn69o9QU7LiSlP5T22N/hiL4kUhoB0B0LQhyFggRqe
	 jZgi++nx6qJuLVkIeWI0eaW6UdNwETxaUg0HNsbeDxmO/c1TajTHPqBmkH/ZIEzTeBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KwePZAgL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C9F606A31D
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KwePZAgL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 782841F0092B;
	Tue,  8 Dec 2026 21:27:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765221;
	bh=nfssHoHAfn6zesRHsLN9HvPFgfSMQqIGAOoKUM/KWd0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KwePZAgL9Q+RKbwvLDmCKT+NfP1F6gAEQ35smvy4Dpc6z/hFq1j4nj1ZP6PrKtTDc
	 dqtw9u15SVOsmqr/w2KebuKwDV3gRoFYMFgEdBC0Donjb8I90WBPer5SzvQe7UyUve
	 SqTnpUbGoE10BvXyOww7/nB9YAzLjyHHnFw4kINAifKc1mE2XNAHw+Tv/WlnNkbYPg
	 ZUx57oetC3uFs7sK8GbW0WtIZUnsF14F+OAraQ/BVAwK7pfqZHq/ukExwDsYnHKZ5f
	 wEuLlikSqkZ5K+E1jlpA42+Ef4EdwgEODbk0X4taAfNuN8mdz/0irpbKqK5/vpXUpT
	 BymwRI7oW0cJA==
Message-ID: <sashiko-outbox-257508@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/8] media: Move visl traces to v4l2-core
Reply-To: sashiko-reviews@lists.linux.dev
To: "Detlev Casanova" <detlev.casanova@collabora.com>
Cc: linux-trace-kernel@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261208-v4l2-add-ftrace-v5-1-4ae586a6635a@collabora.com>
References: <20261208-v4l2-add-ftrace-v5-0-4ae586a6635a@collabora.com>
 <20261208-v4l2-add-ftrace-v5-1-4ae586a6635a@collabora.com>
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
Date: Tue, 08 Dec 2026 21:26:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] media: define TRACE_SYSTEM outside include guard in
  v4l2_controls.h
- [Low] media: undisclosed trace flag/format changes make visl.rst
  output inaccurate
--

commit a27af5eb1d5605355a90e1d0800c9859d3b4418e
Author: Detlev Casanova <detlev.casanova@collabora.com>

media: Move visl traces to v4l2-core

This commit moves the visl stateless control tracepoint definitions into a
shared include/trace/events/v4l2_controls.h header under the v4l2_controls
trace system and exports them from v4l2-core.

> diff --git a/include/trace/events/v4l2_controls.h b/include/trace/events/=
v4l2_controls.h
> new file mode 100644
> index 0000000000000..003122152dba9
> --- /dev/null
> +++ b/include/trace/events/v4l2_controls.h
> @@ -0,0 +1,1656 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +#if !defined(_TRACE_V4L2_CONTROLS_H_) || defined(TRACE_HEADER_MULTI_READ)
> +#define _TRACE_V4L2_CONTROLS_H_
> +
> +#include <linux/tracepoint.h>
> +#include <linux/v4l2-controls.h>
> +
> +#undef TRACE_SYSTEM
> +#define TRACE_SYSTEM v4l2_controls

[Severity: Low]
Should TRACE_SYSTEM be defined outside the _TRACE_V4L2_CONTROLS_H_
include guard?

Without TRACE_INCLUDE_FILE, include/trace/define_trace.h re-includes the
header named by TRACE_SYSTEM.  If v4l2_controls.h is included transitively
before CREATE_TRACE_POINTS and v4l2.h in v4l2-trace.c, the guard skips
redefining TRACE_SYSTEM, leaving it set to v4l2.

define_trace.h then re-includes v4l2.h a second time instead of
v4l2_controls.h, causing duplicate definitions and missing v4l2_controls
tracepoints.  Moving #undef/#define TRACE_SYSTEM above the #if guard
matches include/trace/events/v4l2.h.

[ ... ]

> +		  __print_flags(__entry->s.flags, "|",
> +		  V4L2_FLAG(HEVC_SPS, SEPARATE_COLOUR_PLANE),
> +		  V4L2_FLAG(HEVC_SPS, SCALING_LIST_ENABLED),
> +		  V4L2_FLAG(HEVC_SPS, AMP_ENABLED),
> +		  V4L2_FLAG(HEVC_SPS, SAMPLE_ADAPTIVE_OFFSET),
> +		  V4L2_FLAG(HEVC_SPS, PCM_ENABLED),
> +		  V4L2_FLAG(HEVC_SPS, PCM_LOOP_FILTER_DISABLED),
> +		  V4L2_FLAG(HEVC_SPS, LONG_TERM_REF_PICS_PRESENT),
> +		  V4L2_FLAG(HEVC_SPS, SPS_TEMPORAL_MVP_ENABLED),
> +		  {V4L2_HEVC_SPS_FLAG_STRONG_INTRA_SMOOTHING_ENABLED,
> +		   "STRONG_INTRA_SMOOTHING_ENABLED"}
> +	))

[Severity: Low]
Are the changes to printed flag names and TP_printk layouts intentional?

Converting the flag tables to V4L2_FLAG() renames TEMPORAL_MVP_ENABLED to
SPS_TEMPORAL_MVP_ENABLED and V4L2_HEVC_SPS_FLAG_PCM_LOOP_FILTER_DISABLED
to PCM_LOOP_FILTER_DISABLED here.  The example in
Documentation/admin-guide/media/visl.rst still shows TEMPORAL_MVP_ENABLED.

Similarly, v4l2_ctrl_hevc_pps_tmpl renames DISABLE_DEBLOCKING_FILTER to
PPS_DISABLE_DEBLOCKING_FILTER, v4l2_ctrl_mpeg2_pic_tmpl changes INTA_VLC
to INTRA_VLC, and v4l2_ctrl_vp8_frame_tmpl drops the SEGMENT_ prefix from
its segment flags.

v4l2_ctrl_fwht_params_tmpl and v4l2_h264_dpb_entry_tmpl also change from
single-line to multi-line output.  If these output changes are intended,
should the commit message mention them and visl.rst be updated to match?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-v4l2-add-f=
trace-v5-0-4ae586a6635a@collabora.com?part=3D1
