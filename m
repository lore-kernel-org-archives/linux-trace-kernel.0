Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002029;
	b=Y/J4Mg2rus2vhN8kAd+ta8DqsJHh3ZVeAbC5HNqRPmXq7i4L0ApSMc/cYOKXEG69F8nj
	 hJvh7uBpt82EAd5yrwBhrXgL4Aa0jeHtuocDAAVh8XYRVofdQx83vZlc5oQzrJMzBY1JC
	 Zmqb2mJr3Z/HkJ6j6UUepPESFC4CUv9kkJxFzgHlwYl5gm+vCrgvVNbsKEq0MXiOvHjR2
	 J9sXMCrXf9+vlLwNFwSDAdEx1vdCUmZhChqk42hCeYcUNPGK5eFzqcztYQqemTA0O2hLJ
	 W+IRSngNBVQerCjq9+SXeEKsn2SC+Nv+/sDcvTW1pTVxo+7bkT+SyxL9eMnvA+C0Yxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002029;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CbzMhZySgKQ0uec7X81hHua51jpuADcxbBLfDT35lzU=;
	b=jZeazPrIoqH4MO7MA6i4KHWc1ug0VKkUTm/XDzwi5xZCYAiTvKDhIlg0SNhSrA8SPxMn
	 CxHUUIbMBhREBN4j7nKh2txIDCs9vN2dcPPhiuCNgko0IVFZl5yA4i1liIU9xm99nSfq5
	 T7bCy9aQpADLbup0BvlFfuEIGKQ4IaIsQfugD+IpXHdkFzy2NYGq81UwiDi3mHyBOGnaU
	 8a796mejsm85JAjNXkZUROBcuO67BwGm3GFD6Wz1Ghv+ecf+fdSL6EW5xzZnqXBEt4IMj
	 oSOuSODQshqkAEdpjoXfXxybdC6FAItX3AnEOwshkwKX+m4vAgCUCPoaNaMY1a5+X8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nHEsj30D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52AA7606A31A
	for <linux-trace-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:13:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nHEsj30D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9F7D1F01562;
	Fri, 11 Dec 2026 15:13:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797002028;
	bh=CbzMhZySgKQ0uec7X81hHua51jpuADcxbBLfDT35lzU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nHEsj30DlavB79IG9j+Wn2Yzi+kaM5ZWZmtHB5CLN76q7YSskCueJbpjVcsRVUskD
	 DRORqjY6NPkT+CA3pRh00kpUjEbMCp7nWgrEN60cL/Nft3407LjsFnZD6WOMnOXRwW
	 Ky02gYqSTm7V/R6HbbSr3oi0lEWUV0XNBrkdR9O6LxRCJKf9kTTX8aNPO9FqcR26c7
	 FyH0pTdZMTD5EknLdqzymPSkFD7YroHbhBVdga5ubxbDX6iJ6qJPpHxSEyg+5/ysYp
	 Gb4FW+HTqPODcO1rFM/ReguD1e0M3+Tvsrm++ta2g0/Bejedu7S4ymK2gZjcjhoaJB
	 w6IkyoCH2B9nA==
Message-ID: <sashiko-outbox-263796@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 6/8] media: Trace stream on/off when vb2 queues start
 and stop streaming
Reply-To: sashiko-reviews@lists.linux.dev
To: "Detlev Casanova" <detlev.casanova@collabora.com>
Cc: linux-trace-kernel@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261211-v4l2-add-ftrace-v6-6-6204ba8e0db8@collabora.com>
References: <20261211-v4l2-add-ftrace-v6-0-6204ba8e0db8@collabora.com>
 <20261211-v4l2-add-ftrace-v6-6-6204ba8e0db8@collabora.com>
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
Date: Fri, 11 Dec 2026 15:13:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] media: vb2: missed v4l2_streamon and unpaired streamoff on
  write() and poll()
--

commit ddd997bf36fe0aefca2fa351bbde2c3d7c6b54f2
Author: Detlev Casanova <detlev.casanova@collabora.com>

media: Trace stream on/off when vb2 queues start and stop streaming

This commit adds trace_streamon and trace_streamoff callbacks to
struct vb2_buf_ops and implements them in videobuf2-v4l2 to emit
v4l2_streamon and v4l2_streamoff trace events when a vb2 queue starts or
stops streaming.

> diff --git a/drivers/media/common/videobuf2/videobuf2-v4l2.c b/drivers/me=
dia/common/videobuf2/videobuf2-v4l2.c
> index 5a1ee5eb9c0f9..fd6a0c7c1a711 100644
> --- a/drivers/media/common/videobuf2/videobuf2-v4l2.c
> +++ b/drivers/media/common/videobuf2/videobuf2-v4l2.c

[ ... ]

> @@ -604,12 +606,34 @@ static int __fill_vb2_buffer(struct vb2_buffer *vb,=
 struct vb2_plane *planes)
>  	return 0;
>  }
> =20
> +/*
> + * q->owner is the struct v4l2_fh that allocated the buffers or started =
the
> + * file I/O emulator. Queues without an owner are not traced.
> + */
> +static void __trace_streamon(struct vb2_queue *q)
> +{
> +	struct v4l2_fh *fh =3D q->owner;
> +
> +	if (fh)
> +		trace_v4l2_streamon(fh->client_id, q->type);
> +}

[Severity: Medium]
Can this miss v4l2_streamon and emit an unpaired v4l2_streamoff when file
I/O emulation starts through write() or poll()?

Unlike vb2_fop_read(), vb2_fop_write() sets q->owner only after
vb2_write() returns:

drivers/media/common/videobuf2/videobuf2-v4l2.c:vb2_fop_write() {
	...
	err =3D vb2_write(vdev->queue, buf, count, ppos,
		       file->f_flags & O_NONBLOCK);
	if (vdev->queue->fileio)
		vdev->queue->owner =3D file->private_data;
	...
}

vb2_write() -> __vb2_perform_fileio() -> __vb2_init_fileio() calls
vb2_core_streamon() while q->owner is still NULL, so __trace_streamon()
drops the v4l2_streamon event.  vb2_fop_poll() has the same ordering
when vb2_poll() starts fileio before setting q->owner.

When the file handle is later closed, q->owner is already set, so
__trace_streamoff() emits an unpaired v4l2_streamoff event.  Setting
q->owner before vb2_write() and vb2_poll() (and restoring it if fileio
did not start, without clearing an existing owner) would keep the events
paired.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-v4l2-add-f=
trace-v6-0-6204ba8e0db8@collabora.com?part=3D6
