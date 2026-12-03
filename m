Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325552;
	b=YVtaib8Z5Cgl0lSlsBhuTlZKm6UJznvCIkA/UdL6G6wSJXHWVR0mel3/XlPunTWs3Jcx
	 6l8/42ahkVuolxh3NN9fe/A7E6eFb/u+g+V9NW6A4+ormVRgzMgV8VXe9iXhPf/Qoa43a
	 WHbw3HGYOXYbbu7rreDmeqj+pl/F503rxuduhkEqqlau7HLN8VFy/haU2JZvKRVYpp5qm
	 bgLkN+e2oWdpi1nyru/w5gwKY9ESuMRw4aId2bMk0KrvcSmrCADP5AI1V3aJuxN9t0zGa
	 cfh+hvJSDMpwK1y5ifFhBLtgfvOzXmF/MaLBb93rqJWYPFRzAzUlp97oaqhsFxYE2WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325552;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=/eNc+WAn0vj48UjiOhvhso1a+cWIYr4aP3NQBakoZTs=;
	b=fMYCQc7KQ6MStHHXbt3hOxbAMeSCv/tknVyCQ0qzIRmga0gkOLOEdWo+WSnS+kh4pSuH
	 CdIQAq5XCgvkgVPRY8s9TY2t2jrz6oEtqVLWCgttt9hJDlWpeSREXdGHUE0+zW2zrFTsq
	 aiE6LIdAXedVnfZ6aC2CAdDe4JbmC5PwS9UD6h7ihLXLMIxXHnrStm68SNcEU0BvhCZvY
	 gyTACi8gIow3XmXpFfS4TrevuCCid/zqAklR1Sx6PIfaYYzH6Rd569tqjud+28+Z81ion
	 4rcP+ztpweN9TYi/3253E4jsqgLLhRYNwlvzpMqI6i3ihpOHwePQ/BhP/xVf+QBAblQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mayJtWHt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10B45606A68A
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:19:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mayJtWHt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89D091F00934;
	Thu,  3 Dec 2026 19:19:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796325551;
	bh=/eNc+WAn0vj48UjiOhvhso1a+cWIYr4aP3NQBakoZTs=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=mayJtWHtbCrjYhIAmjw7JgUXPLUPswREdgWY5k/C3fElOcLxqEeNJcmzHV8jc6mUZ
	 NnIMmJ+3BqkL/IrtCKcVau22OKV3qpVTHKD5cMkzA9SqJ1O+G6HJIqRAjXfw9U9IsF
	 O17KV5YFOO8+Ec93BENZ72n3CtkizfjaoWqk9cwy/a3HQqL7ff4Is2+NALymvunsrI
	 CPQYOi4GblLQdwDwvGGIVmQcJadRs6Pdij56pZE5TAQqVfCVm1nfwzlgbsQujwByAE
	 aphXtk54ri3fMk9CJKqFUrZCba6PQ+FJBcHYernzALlaAaipI8Hpzo61JcSfXpId7c
	 4i7PWCmR/uXZQ==
Message-ID: <sashiko-outbox-248482@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 05/19] tracing/remotes: Annotate remote shared
 fields with READ_ONCE/WRITE_ONCE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vincent Donnefort" <vdonnefort@google.com>, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261203190007.2431041-6-vdonnefort@google.com>
References: <20261203190007.2431041-1-vdonnefort@google.com>
 <20261203190007.2431041-6-vdonnefort@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 19:19:11 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] tracing/remotes: lockless buffer_size_kb_show() allows torn
  size/loaded read
- [Low] tracing/remotes: missing Fixes trailers for KCSAN data-race fix
- [Low] tracing/remotes: commit message references non-existent cmdline
  functions
--

commit 6afbe9caaf6fa33968dcee9edeb2e0fa7ef30968
Author: Vincent Donnefort <vdonnefort@google.com>

> tracing/remotes: Annotate remote shared fields with READ_ONCE/WRITE_ONCE
>
> tracing_on_show(), remote_event_enable_show(), and buffer_size_kb_show()
> read remote->tracing_on, evt->enabled, remote->trace_buffer_size, and
> remote->trace_buffer without holding remote->lock, while the
> corresponding write, load/unload, and cmdline functions modify them
> under the lock.

[Severity: Low]
Are there any cmdline functions in kernel/trace/trace_remote.c at this
commit?  They are only introduced later in the series in commit
"tracing/remotes: Add trace_remote cmdline options", so mentioning them
here leaves a stale reference in git history.

> While this is unlikely to cause issues in practice, annotate these
> accesses with READ_ONCE() and WRITE_ONCE() to keep KCSAN happy.
>
> Signed-off-by: Vincent Donnefort <vdonnefort@google.com>

[Severity: Low]
Since this fixes KCSAN data races on the lockless tracefs show
callbacks, should it include:

  Fixes: 96e43537af54 ("tracing: Introduce trace remotes")
  Fixes: 072529158e60 ("tracing: Add events to trace remotes")

> diff --git a/kernel/trace/trace_remote.c b/kernel/trace/trace_remote.c
> index 6e514e78392f4..d85f00b6a60bc 100644
> --- a/kernel/trace/trace_remote.c
> +++ b/kernel/trace/trace_remote.c

[ ... ]

> @@ -290,7 +291,7 @@ static int buffer_size_kb_show(struct seq_file *s, vo=
id *unused)
>  {
>  	struct trace_remote *remote =3D s->private;
> =20
> -	seq_printf(s, "%lu (%s)\n", remote->trace_buffer_size >> 10,
> +	seq_printf(s, "%lu (%s)\n", READ_ONCE(remote->trace_buffer_size) >> 10,
>  		   trace_remote_loaded(remote) ? "loaded" : "unloaded");
> =20
>  	return 0;

[Severity: Low]
Can buffer_size_kb_show() still report a torn size and loaded state
here?

buffer_size_kb_write() only allows changing remote->trace_buffer_size
while the buffer is unloaded under remote->lock, but
buffer_size_kb_show() reads trace_buffer_size and trace_buffer with two
separate lockless READ_ONCE() calls:

CPU0                              CPU1
buffer_size_kb_show()
  READ_ONCE(trace_buffer_size)
  /* reads 7 KiB */
                                  buffer_size_kb_write()
                                    /* writes 64 KiB */
                                  tracing_on_write()
                                    trace_remote_load()
                                      /* loads 64 KiB buffer */
  trace_remote_loaded()
  /* prints "7 (loaded)" */  <-- torn snapshot

Taking guard(mutex)(&remote->lock) in tracing_on_show(),
buffer_size_kb_show(), and remote_event_enable_show() -- as
remote_events_dir_enable_read() already does -- would prevent the torn
snapshot and avoid scattering READ_ONCE()/WRITE_ONCE() across writers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203190007.2431=
041-1-vdonnefort@google.com?part=3D5
