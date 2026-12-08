Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765494;
	b=XwydAePhxLCM9TmIuCGq3cGULR0IGI3pQBnlSQrskWgiKK4dJEk1wrMmjtCZse1iWfn8
	 86V092ki22FpNWLnvYhkILr1vlmMFwe22gy0ak1K5DpyfZQgNoqpwIndLI/UVOzepH+3f
	 8qkUo1OlcfmcM5fS6eG+fCzQljNLWArKA1lbMXyLbn7Ye1259UEyp0u0j2G8bktD3qL96
	 ol8ktc8pgLhhiLU6kXwcRIVjosFlIrPjGoV0ry9dZ8iD72wxrtUuOWeyaC0KZlkZ3H+S6
	 Jjv/LGOBSh7Z6vMf1DFZ1ZCyUJ4MZvzlAevSo1BDIR0+h3VLgyAfYdGBzZckD0oTnLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765494;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Na/JRavxRToR8yUJaO3VjiC3t/51lK1F2XLLh4lNplg=;
	b=qaznoL6MX3RSstK021DltMBdeg00GqvRvEwaPSzatimvSUHXR2wmHcKanWhQNsWHHBsC
	 SFU7jIMsDRHAQcp2EB6/gXRz1x2Z4enJONclF/1iUhQvFZPJq2jKLuA1CN7Y1murfDTvB
	 odOZ7hp/AsmbhchhL9sPsw0hze3Rr4WELl4xujwLdii0KIxWDppsg8544mlhYus6xayEc
	 02ywaWhGs3tEM9Qx7nnxZtBzZ5R1hQlSKuyg1LqMTSrMzsbkptkaxhjGsVVRbTRTAWpWd
	 PfKHzTVqbRWXtXv6FHbMp3kTqZrcFJa8NS6Xq83x+/7Amrr6XCGlA6MXyN+RNl7E8XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WoP/rvsW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 626FB606A31D
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:31:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WoP/rvsW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FC7C1F0092B;
	Tue,  8 Dec 2026 21:31:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765494;
	bh=Na/JRavxRToR8yUJaO3VjiC3t/51lK1F2XLLh4lNplg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WoP/rvsWUY8/nHqu2zjgYz+vk8Aak7l+gS51DnDZJX8WUlw8nlrIVUpox2oCjD3oJ
	 Mf23N5RItIpQofRAFc1PYEU6tS6Ys4v4nYnjsJJ8bZijXuCaCvVjcBXEaUnQkCQoh8
	 r1iSUHGjyYb9FSYZRQ+JR4/bdPd0dSMhKo21Qv5RNJNs3jAKUf63OwtVPpQVI0+BZg
	 kYQLaOZendK6x1VPm6izwjbzqmKWNNJ2DzerAh3mtXhT+AEy5xE0tHDqqIF7YQnxiI
	 fziSV6jN9bv++S0PyHUiKxWS/JeiPGa4xqz7Jk+eb6JnqayJoSABErEWM6maTEaobl
	 wAoL8eh106sLQ==
Message-ID: <sashiko-outbox-257511@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/8] media: Map each struct field to its own trace
 field
Reply-To: sashiko-reviews@lists.linux.dev
To: "Detlev Casanova" <detlev.casanova@collabora.com>
Cc: linux-trace-kernel@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261208-v4l2-add-ftrace-v5-2-4ae586a6635a@collabora.com>
References: <20261208-v4l2-add-ftrace-v5-0-4ae586a6635a@collabora.com>
 <20261208-v4l2-add-ftrace-v5-2-4ae586a6635a@collabora.com>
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
Date: Tue, 08 Dec 2026 21:31:33 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] media: missing TRACE_DEFINE_ENUM() for AV1 enums in
  v4l2_ctrl_av1_frame_tmpl
- [Medium] media: ARRAY_SIZE() and sizeof() in v4l2_controls TP_printk()
  break print_fmt
- [Low] media: commit message misdescribes prior traces and omits
  signature changes
- [Low] media: v4l2_controls: missing TRACE_DEFINE_ENUM() for AV1 enums
--

commit 70edd581ffb4826174c8b88296de48dcdcd0e375
Author: Detlev Casanova <detlev.casanova@collabora.com>

> media: Map each struct field to its own trace field
>
> The trace events, moved from the visl driver, are simply using the
> passed struct pointer to print the event in the trace.
>
> This approach doesn't allow userspace to filter on fields, but also only
> exposes the value of the pointer when using libtraceevent, which can't
> be used to retrieve the control fields, forcing userspace to parse the
> trace output.
>
> To avoid that, list all fields from each passed struct in the trace.
>
> Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>

[Severity: Low]
Is this commit message accurate about the previous trace events and the full
scope of the change?

The removed code used __field_struct() with __entry->s =3D *s to copy each
control struct by value into the ring buffer as a single opaque struct fiel=
d,
rather than storing and exposing a pointer value.  The commit also omits th=
at
it changes the prototype of the exported v4l2_hevc_dpb_entry tracepoint to
add an index argument (updating visl_trace_ctrls()), adds previously untrac=
ed
fields and flags, and fixes several formatting issues such as switching VP9
ref_frame_sign_bias from __print_symbolic() to __print_flags().

[ ... ]

> diff --git a/include/trace/events/v4l2_controls.h b/include/trace/events/=
v4l2_controls.h
> index 003122152dba9..5065a4536c5a9 100644
> --- a/include/trace/events/v4l2_controls.h
> +++ b/include/trace/events/v4l2_controls.h

[ ... ]

> @@ -85,100 +271,117 @@ DECLARE_EVENT_CLASS(v4l2_ctrl_av1_frame_tmpl,
>  		  V4L2_FLAG(AV1_SEGMENTATION, UPDATE_DATA),
>  		  V4L2_FLAG(AV1_SEGMENTATION, SEG_ID_PRE_SKIP)),
> -		  __entry->f.segmentation.last_active_seg_id,
> -		  __print_array(__entry->f.segmentation.feature_enabled,
> -				ARRAY_SIZE(__entry->f.segmentation.feature_enabled),
> -				sizeof(__entry->f.segmentation.feature_enabled[0])),
> -		  __print_flags(__entry->f.loop_filter.flags, "|",
> +		  __entry->segmentation_last_active_seg_id,
> +		  __print_array(__entry->segmentation_feature_enabled,
> +				ARRAY_SIZE(__entry->segmentation_feature_enabled),
> +				sizeof(__entry->segmentation_feature_enabled[0])),
> +		  __print_array(__entry->segmentation_feature_data,
> +				ARRAY_SIZE(__entry->segmentation_feature_data),
> +				sizeof(__entry->segmentation_feature_data[0])),

[Severity: Medium]
Can passing ARRAY_SIZE() and sizeof() inside TP_printk() break libtraceevent
format parsing?

Stage 7 trace event generation macro-expands and stringifies TP_printk()
arguments into call->print_fmt.  Because ARRAY_SIZE() expands
__must_be_array() into C11 _Static_assert, anonymous struct, typeof, and
__builtin_types_compatible_p constructs alongside unevaluated sizeof(REC->.=
..)
expressions, libtraceevent cannot parse the resulting format files, and the
expansion adds roughly 16 KB of .rodata across the __print_array() calls in
this header.

The __print_hex_dump() calls in TP_printk() similarly embed unevaluated
sizeof(REC->...) expressions and the unregistered DUMP_PREFIX_NONE enum.
Passing plain integer constants or macros for the element count and size
would avoid this.

[ ... ]

> @@ -200,34 +403,108 @@ DECLARE_EVENT_CLASS(v4l2_ctrl_av1_frame_tmpl,
>  		  V4L2_FLAG(AV1_FRAME, FRAME_SIZE_OVERRIDE),
>  		  V4L2_FLAG(AV1_FRAME, BUFFER_REMOVAL_TIME_PRESENT),
>  		  V4L2_FLAG(AV1_FRAME, FRAME_REFS_SHORT_SIGNALING)),
> +		  __print_symbolic(__entry->frame_type,
> +		  {V4L2_AV1_KEY_FRAME, "KEY_FRAME"},
> +		  {V4L2_AV1_INTER_FRAME, "INTER_FRAME"},
> +		  {V4L2_AV1_INTRA_ONLY_FRAME, "INTRA_ONLY_FRAME"},
> +		  {V4L2_AV1_SWITCH_FRAME, "SWITCH_FRAME"}),

[Severity: Medium]
Are these AV1 enum constants missing TRACE_DEFINE_ENUM() declarations?

V4L2_AV1_KEY_FRAME through V4L2_AV1_SWITCH_FRAME (as well as the
V4L2_AV1_INTERPOLATION_FILTER_* and V4L2_AV1_TX_MODE_* values below) are C
enums in include/uapi/linux/v4l2-controls.h rather than preprocessor macros,
so TP_printk() stringifies their literal identifier names into print_fmt.
Without TRACE_DEFINE_ENUM(), update_event_printk() will not substitute their
numeric values, breaking libtraceevent parsing of the v4l2_ctrl_av1_frame
format file.

> +		  __entry->order_hint,
> +		  __entry->upscaled_width,
> +		  __print_symbolic(__entry->interpolation_filter,
> +		  {V4L2_AV1_INTERPOLATION_FILTER_EIGHTTAP, "INTERPOLATION_FILTER_EIGHT=
TAP"},
> +		  {V4L2_AV1_INTERPOLATION_FILTER_EIGHTTAP_SMOOTH,
> +		   "INTERPOLATION_FILTER_EIGHTTAP_SMOOTH"},
> +		  {V4L2_AV1_INTERPOLATION_FILTER_EIGHTTAP_SHARP,
> +		   "INTERPOLATION_FILTER_EIGHTTAP_SHARP"},
> +		  {V4L2_AV1_INTERPOLATION_FILTER_BILINEAR, "INTERPOLATION_FILTER_BILIN=
EAR"},
> +		  {V4L2_AV1_INTERPOLATION_FILTER_SWITCHABLE, "INTERPOLATION_FILTER_SWI=
TCHABLE"}),
> +		  __print_symbolic(__entry->tx_mode,
> +		  {V4L2_AV1_TX_MODE_ONLY_4X4, "TX_MODE_ONLY_4X4"},
> +		  {V4L2_AV1_TX_MODE_LARGEST, "TX_MODE_LARGEST"},
> +		  {V4L2_AV1_TX_MODE_SELECT, "TX_MODE_SELECT"}),

[Severity: Low]
Do enum v4l2_av1_interpolation_filter and enum v4l2_av1_tx_mode also need
TRACE_DEFINE_ENUM() entries as used in include/trace/events/v4l2.h?

Leaving these unexported C enum identifiers in print_fmt prevents userspace
tools such as libtraceevent, trace-cmd, and perf from decoding
interpolation_filter and tx_mode from the tracefs format file.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-v4l2-add-f=
trace-v5-0-4ae586a6635a@collabora.com?part=3D2
