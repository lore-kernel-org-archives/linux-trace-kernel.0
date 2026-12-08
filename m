Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764918;
	b=0qGI3gktAPb31fFuQV299xigrWne+yy2s4HZiTk+4f+0k53BNUc+1kMdBWkFyfJyn0kJ
	 GH8ovHYY/97nQhFNP4nokgiiU4sAVAlcXY0qq4DkeFrfRnOvVYJb2JptnM/9frAzYSZFj
	 j93nT6vL7Qkn2OmZoLxYfBKRyTTn3GA1CpdxOkEdlSUmHwTzivIa23ithj2ZmrtjE6JYo
	 QYZZgwiLLXjRrAce5ODyTA7EdweP4AVBjVaNv5VkJ8MzjYx7ci8axr4c7tGz6TVFLQhQ/
	 EHFeArqZ8YMZPHvgtlFPV4i9AU43cUj3EnYdKEJVIjub2dojLAHX2T9zEj5Z3Td1fHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764918;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MFBWL9JH0SSdzHC2bVUs81tj/r1in1ep/A4oJmvU34I=;
	b=Wy1ivbd+nUUC+zvxs/EbHgcZIm2Bg7K2g6/Cfydg9WBufxVjJ0FgW8X768m4kaKt4O/i
	 3DsoKJCUB662LrEjrp/l9I1Dlt+4tydceTADDuSE6cZqMdI2Hl7HfNoaQ84z38YxuUB3x
	 MqNALKYEzG8S0CeP47FjWTr8nrli+74fVJ6aDEr3PSHNdwCGCckeHvsiB/vI0B0A+2ow1
	 BPvgf2Mqbi8np0VZjiOlzBCTfGujekGprZFvKGr+Kjkxjta+5XUcgjLnaKkcWRhEokcI1
	 rsOafG5OiIeaYSWasAuUo3rMLYvqng5Bz4jmdL/Xmve7X1+4CCxWLlsgmkw+Xd4uHQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KWZQ0xGQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 517B8606A336
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:21:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KWZQ0xGQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF90A1F00A10;
	Tue,  8 Dec 2026 21:21:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764918;
	bh=MFBWL9JH0SSdzHC2bVUs81tj/r1in1ep/A4oJmvU34I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KWZQ0xGQeVF7Z9JhyMd5+NeUGL4Qf+T92zfGtMDhbAw6klJNBGg4GJuI2TtqcdwnP
	 kHk/okuRdV6gvu6zlSaxpu7w7S4s2aMyhdNAGkglJxXFCaKo9FBXOx6vuPL5U2q9bJ
	 CVEqZ1Zs69+xcf4Od14kvQQs4JiDIYNPEv7KOeMxA86Vs8m6rQPpdXyY4FLZdrJaf+
	 ZeCCoEImyCbELjBXc8luhFrRCSD6VF8D9WwXL6J1eF8MNz5C9XgsghxUacbsy6qpGF
	 7n0ouAOO+YdFMP3tjd8+L3GBxK+cx6phigky64/knQn+JbV/cds/1Dpjl1XxxOoKZb
	 X/SmeFkOjeb6Q==
Message-ID: <sashiko-outbox-257496@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 5/8] media: v4l2-ctrls: Trace stateless controls when
 they are set
Reply-To: sashiko-reviews@lists.linux.dev
To: "Detlev Casanova" <detlev.casanova@collabora.com>
Cc: linux-trace-kernel@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261208-v4l2-add-ftrace-v5-5-4ae586a6635a@collabora.com>
References: <20261208-v4l2-add-ftrace-v5-0-4ae586a6635a@collabora.com>
 <20261208-v4l2-add-ftrace-v5-5-4ae586a6635a@collabora.com>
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
Date: Tue, 08 Dec 2026 21:21:57 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] media: v4l2-ctrls: v4l2_ctrl_type_op_trace() omits dynamic
  array elements
- [Low] media: visl: dead control lookups and visl_run fields in
  visl_device_run()
- [Low] media: v4l2-ctrls: trace_ext_ctrl() skipped on new_to_user()
  failure
--

commit 0b03d079f4ec87c22ab50867b073620c2c11f6f6
Author: Detlev Casanova <detlev.casanova@collabora.com>

media: v4l2-ctrls: Trace stateless controls when they are set

This commit adds a trace callback to struct v4l2_ctrl_type_ops with a
default implementation for stateless codec controls, calls it from
try_set_ext_ctrls_common() when controls are set, and removes the
driver-specific control tracing from visl.

> diff --git a/drivers/media/test-drivers/visl/visl-dec.c b/drivers/media/t=
est-drivers/visl/visl-dec.c
> index 8c3fb397fef63..9517830fb3e8e 100644
> --- a/drivers/media/test-drivers/visl/visl-dec.c
> +++ b/drivers/media/test-drivers/visl/visl-dec.c

[ ... ]

> @@ -633,7 +561,6 @@ void visl_device_run(void *priv)
>  		      run.dst->sequence, run.dst->vb2_buf.timestamp);
> =20
>  	visl_tpg_fill(ctx, &run);
> -	visl_trace_ctrls(ctx, &run);
> =20
>  	if (bitstream_trace_frame_start > -1 &&
>  	    run.dst->sequence >=3D bitstream_trace_frame_start &&

[Severity: Low]
Now that visl_trace_ctrls() is gone, can the unused visl_find_control_data()
lookups in visl_device_run() and their fields in struct visl_run (in
visl-dec.h) be removed as well?

Only 7 of the 24 control pointers populated in visl_device_run() are still
read (fwht.params, mpeg2.pic, vp8.frame, vp9.frame, h264.dpram, hevc.dpram,
and av1.frame).  The remaining 17 lookups still acquire ctx->hdl.lock via
v4l2_ctrl_find() on every frame only to fill write-only fields.

> diff --git a/drivers/media/v4l2-core/v4l2-ctrls-api.c b/drivers/media/v4l=
2-core/v4l2-ctrls-api.c
> index 93d8d4012d0f4..cdb6f87e129e8 100644
> --- a/drivers/media/v4l2-core/v4l2-ctrls-api.c
> +++ b/drivers/media/v4l2-core/v4l2-ctrls-api.c

[ ... ]

> @@ -711,6 +717,15 @@ int try_set_ext_ctrls_common(struct v4l2_fh *fh,
>  				idx =3D helpers[idx].next;
>  			} while (!ret && idx);
>  		}
> +
> +		if (!ret && set) {
> +			idx =3D i;
> +			do {
> +				trace_ext_ctrl(fh, helpers[idx].ref->ctrl);
> +				idx =3D helpers[idx].next;
> +			} while (idx);
> +		}
> +
>  		v4l2_ctrl_unlock(master);
>  	}

[Severity: Low]
Should this tracing loop run before new_to_user() rather than after it?

If userspace passes a read-only buffer in cs->controls[idx].ptr,
copy_from_user() succeeds and try_or_set_cluster() or new_to_req() commits
the new control values, but new_to_user() then fails with -EFAULT and causes
trace_ext_ctrl() to be skipped for the cluster.  Moving the loop right after
new_to_req() ensures every committed update is traced.

> diff --git a/drivers/media/v4l2-core/v4l2-ctrls-core.c b/drivers/media/v4=
l2-core/v4l2-ctrls-core.c
> index 6e751a043a210..2b5d4e19220b7 100644
> --- a/drivers/media/v4l2-core/v4l2-ctrls-core.c
> +++ b/drivers/media/v4l2-core/v4l2-ctrls-core.c

[ ... ]

> @@ -1546,12 +1549,152 @@ int v4l2_ctrl_type_op_validate(const struct v4l2=
_ctrl *ctrl,
>  }
>  EXPORT_SYMBOL(v4l2_ctrl_type_op_validate);
> =20
> +void v4l2_ctrl_type_op_trace(const struct v4l2_fh *fh,
> +			     const struct v4l2_ctrl *ctrl, union v4l2_ctrl_ptr ptr)
> +{
> +	int i;
> +
> +	switch ((u32)ctrl->type) {

[ ... ]

> +	case V4L2_CTRL_TYPE_HEVC_SLICE_PARAMS:
> +		trace_v4l2_ctrl_hevc_slice_params(fh->client_id, ptr.p_hevc_slice_para=
ms);
> +		trace_v4l2_hevc_pred_weight_table(fh->client_id,
> +						  &ptr.p_hevc_slice_params->pred_weight_table);
> +		break;

[ ... ]

> +	case V4L2_CTRL_TYPE_AV1_TILE_GROUP_ENTRY:
> +		trace_v4l2_ctrl_av1_tile_group_entry(fh->client_id, ptr.p_av1_tile_gro=
up_entry);
> +		break;

[Severity: Medium]
Do V4L2_CTRL_TYPE_HEVC_SLICE_PARAMS and V4L2_CTRL_TYPE_AV1_TILE_GROUP_ENTRY
need to iterate over ctrl->new_elems, like the HEVC RPS cases do?

Both controls are flagged with V4L2_CTRL_FLAG_DYNAMIC_ARRAY in
v4l2_ctrl_fill().  When userspace submits a multi-slice HEVC frame or a
multi-tile AV1 frame, only element 0 (and its pred_weight_table for HEVC) is
traced and the remaining entries are silently omitted.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-v4l2-add-f=
trace-v5-0-4ae586a6635a@collabora.com?part=3D5
