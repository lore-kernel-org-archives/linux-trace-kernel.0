Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765181;
	b=209UjTZf9MKiIWRsyOHFVCP1w94rItwzPZNUh+Mj8hJA9LmRdCaxfamPrlLSrZFxgoot
	 QTd7JAe+BNI/JH7uE6m8iVFruezuwNVjprXXBf1y1lb+IHZJbsvf7li+ZwJif8f4Zufa/
	 CL0l1gnwOdjl7+GpfKtdNMU+372kInG2VDUI2uCVusFmN7zfum0KXtuLnIsHVxOAdwOWK
	 0ujoH+yuIAzk8VYIrOCoAfSmfvRq0CtnJTgDUC1lH0XdRaqKmwJagRdOOUo8D1fix+wsO
	 8GkA9Pnda7s9T2lFWBr1NKmfG2LQIERPCp68q3fJzYvlvU6amXSjzbp2X3mrRUoQcnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765181;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=m15cszUJWZtt9+kUugDHz/ea42JVP+yCvf4FavxP1fA=;
	b=I0pskdOnyzK6427pTZTUMSodr+Ochs3qkg5vO0d3+Z5+PZTMVubo0CJS+O1Irub0YWe7
	 fZRX+HtAinwHsncvYrOwjmSx58EuXfrtDEpt02l7hhVd9BKE1PEQpjX5RfVy9ewoutcoW
	 9L4WVu1IhEMiMnKRSYGytpDVUazb6bsGzNXkZT6zcq+svZx2ogcRAn9Hg9vKHAKb7VYkE
	 7Ftt/e5yxG4d8fxd6dFeNDJeNG+Vo4tXFRG5YqnoR0nD7jnAxJ4+c8cFBYTxNtJqpjVma
	 CAhsNGyUmB0RiJXmROTYFV5YYXWiYbCk412aTJfBboQJmZE5gj+2rIY/zITxa/DFY2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NMneic/r";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 794AF606A31D
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:26:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NMneic/r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 895DE1F0092B;
	Tue,  8 Dec 2026 21:26:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765180;
	bh=m15cszUJWZtt9+kUugDHz/ea42JVP+yCvf4FavxP1fA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NMneic/rd9Z0m+5f0zpzzuKCuisxKaws/youSopWCuBIiCNgxqkmLFG+FQvIwBGcf
	 ksaNUA9zul1o2Y+Ek9LscHjxwDuCaHUUJ0oBq4dvBTAnRiCIE3w95JVW5zXrCpLJNc
	 p0mcmxXvfsY+Nz5Sae1sPf4zujvULefecuOgcS4YnpAppC6GFzTHcvdbD0DQgIncp2
	 4270MWuhsU7dX1W2TqLOG0JaE6kSn3r+o3JkfJsQGvdLtxcF4+WCxIA33VoEBVeTO+
	 fM01GncuSA3535ALq1rnRV0fPFoH+yVT5bMvXJrPjfIolZAUNLzEfMsi9ZfZ5rPFzw
	 jRznrc/WEzavQ==
Message-ID: <sashiko-outbox-257507@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 6/8] media: Add stream on/off traces and run them in
 the ioctl
Reply-To: sashiko-reviews@lists.linux.dev
To: "Detlev Casanova" <detlev.casanova@collabora.com>
Cc: linux-trace-kernel@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261208-v4l2-add-ftrace-v5-6-4ae586a6635a@collabora.com>
References: <20261208-v4l2-add-ftrace-v5-0-4ae586a6635a@collabora.com>
 <20261208-v4l2-add-ftrace-v5-6-4ae586a6635a@collabora.com>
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
Date: Tue, 08 Dec 2026 21:26:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] media: ioctl-only stream tracing misses close() stop and logs
  no-op ioctls
--

commit 305304ec7e87e4f4217a28f5e92659a59c827620
Author: Detlev Casanova <detlev.casanova@collabora.com>

media: Add stream on/off traces and run them in the ioctl

This commit adds the v4l2_streamon and v4l2_streamoff tracepoints and
invokes them from v4l_streamon() and v4l_streamoff() when the underlying
ioctl succeeds.

> diff --git a/drivers/media/v4l2-core/v4l2-ioctl.c b/drivers/media/v4l2-co=
re/v4l2-ioctl.c
> index 17ba1ae707355..371f252ee9eae 100644
> --- a/drivers/media/v4l2-core/v4l2-ioctl.c
> +++ b/drivers/media/v4l2-core/v4l2-ioctl.c
> @@ -1964,13 +1964,31 @@ static int v4l_try_fmt(const struct v4l2_ioctl_op=
s *ops, struct file *file,
>  static int v4l_streamon(const struct v4l2_ioctl_ops *ops, struct file *f=
ile,
>  			void *arg)
>  {
> -	return ops->vidioc_streamon(file, NULL, *(unsigned int *)arg);
> +	struct v4l2_fh *fh =3D file_to_v4l2_fh(file);
> +	unsigned int type =3D *(unsigned int *)arg;
> +	int err;
> +
> +	err =3D ops->vidioc_streamon(file, NULL, type);
> +
> +	if (!err)
> +		trace_v4l2_streamon(fh->client_id, type);
> +
> +	return err;
>  }
> =20
>  static int v4l_streamoff(const struct v4l2_ioctl_ops *ops, struct file *=
file,
>  			 void *arg)
>  {
> -	return ops->vidioc_streamoff(file, NULL, *(unsigned int *)arg);
> +	struct v4l2_fh *fh =3D file_to_v4l2_fh(file);
> +	unsigned int type =3D *(unsigned int *)arg;
> +	int err;
> +
> +	err =3D ops->vidioc_streamoff(file, NULL, type);
> +
> +	if (!err)
> +		trace_v4l2_streamoff(fh->client_id, type);
> +
> +	return err;
>  }

[Severity: Medium]
Does tracing only in v4l_streamon() and v4l_streamoff() miss streams stopped
on file close?

When userspace closes the fd or exits without calling streamoff,
v4l2_release() stops active queues via vb2_core_queue_release() ->
__vb2_queue_cancel() without calling v4l_streamoff().  No v4l2_streamoff
event is emitted, leaving tracers tracking active streams out of sync.

Repeated or idle ioctls also emit duplicate v4l2_streamon or unpaired
v4l2_streamoff events because vb2_core_streamon() and vb2_core_streamoff()
return 0 when the queue is already in that state.  In addition,
read()/write() streaming calls them directly via __vb2_init_fileio() and
__vb2_cleanup_fileio(), bypassing these ioctl wrappers.

Emitting the events on actual streaming state transitions would keep tracers
in sync.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-v4l2-add-f=
trace-v5-0-4ae586a6635a@collabora.com?part=3D6
