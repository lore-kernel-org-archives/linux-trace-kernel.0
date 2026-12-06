Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796560817;
	b=Lx2F4abPlRNRJfn+woDcBqLNHv26Ow42kB9GwKdITjr3ONlpV7RDPG2T08PvM3uOoo8j
	 IekM6DB4kqBdGl1EEjnO0nVkLZcNi8OWZyiQziY3YHIg7rkA0v+exsJB6nhRk6CdnT9S9
	 evy8NoZnhsmqXXF0//UuzHTqT+K6o8Eg6XmeN2z+rAY5OEzKrlo6mOyDou9evNTh2IeAZ
	 m4tXnrw0dx03pZpwu6n3Pu9Kw5aQt8lpHjD3LQEo9ZyVri3rdu92PSF5/UUDNhNNQF/DE
	 qVi0WO3V1WNeRwoY3I263GXTXMUgcEyHCSNm9uuKK75yf84DruMBEez9TFGKKHbQn4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796560817;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=TZZKrZ9cPmk+Dr1c3AWq81JZZGCn4CwKEtaVOlltBnU=;
	b=FVrQEq//Cn0cHdeFQkC2EalTsHubzdcyXLYGVe2uyjsGysUoDQ8cakSdyph+Ai4nrtLI
	 dsM3aqfPJEk1xSqA6esqIi5YI32Sz8jaTd7NqRd2ia5rEWmWbex7xHvkZs+3/TV1x37qs
	 lzSRa53JgcCI9eziVXVwAKqx7xtRtRTFlmRL9d+mPFp7fYKTSR2Yn+ypCQu22nBvxVaEY
	 haJuUswaKkIuAr4hhaeA/RHFpAtnZIjv82htIegfeLHYN2R72tzXeQc3+UCSsidQiecGu
	 t5t8AahGT3b0W6xFXIvsinvpMHh2kqgWx5UTM3SjOuviCvdeU7wCWVtOJmD4+LSHLYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUYrbnqR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A39DF606A31F
	for <linux-trace-kernel@vger.kernel.org>; Sun,  6 Dec 2026 12:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUYrbnqR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 409EB1F0092B;
	Sun,  6 Dec 2026 12:40:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796560817;
	bh=TZZKrZ9cPmk+Dr1c3AWq81JZZGCn4CwKEtaVOlltBnU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=oUYrbnqRTU6eSIVHfdvYuFI/bmXEXeSaCYedjUEhgRabKId2dICCRp3D/uV5Cbghe
	 G8oQVCuY78III6117ojefzGZ9LFb86qcir1jgx+P1YZya1J7H4M+wh3Tqe27V9RxuF
	 7l7WkqhaUS6RNa4N1omvDjR3whwV40Zx32Akt4CiN57sT62WPhPoo+qKhD7xuhueNr
	 DQYUFbITnbQBqo4nD+7cc2ZmiBGvZlGwLJwVOUkL3NUb5qRdYibHLetpzyOSqBm6rz
	 CAkH31+ZZQNk+ndMR4rnsSkLgpWR4Vkxd9VUeRQ0kLP1Qhmk77pwbWgyAY7DS+I3iQ
	 WDGwCgneOY0sg==
Message-ID: <sashiko-outbox-252418@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] tracing/eprobe: Handle
 trace_event_trigger_enable_disable() failure in enable_eprobe()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261206115150.61594-3-mhiramat@kernel.org>
References: <20261206115150.61594-1-mhiramat@kernel.org>
 <20261206115150.61594-3-mhiramat@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 12:40:16 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] tracing/eprobe: enable_eprobe() leaks trigger refs before
  rollback patch
--

commit 44a771e8b7821d8a28db42549bdfb945cfc5efb2
Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>

tracing/eprobe: Handle trace_event_trigger_enable_disable() failure in enab=
le_eprobe()

This commit checks the return value of trace_event_trigger_enable_disable()
in enable_eprobe() and unlinks and frees the trigger on failure.

> diff --git a/kernel/trace/trace_eprobe.c b/kernel/trace/trace_eprobe.c
> index f65393fb1c102..88ea0ca3083df 100644
> --- a/kernel/trace/trace_eprobe.c
> +++ b/kernel/trace/trace_eprobe.c

[ ... ]

> @@ -591,7 +592,18 @@ static int enable_eprobe(struct trace_eprobe *ep,
> =20
>  	list_add_tail_rcu(&trigger->list, &file->triggers);
> =20
> -	trace_event_trigger_enable_disable(file, 1);
> +	ret =3D trace_event_trigger_enable_disable(file, 1);
> +	if (ret < 0) {
> +		struct event_filter *filter =3D rcu_access_pointer(trigger->filter);
> +
> +		list_del_rcu(&trigger->list);
> +		tracepoint_synchronize_unregister();
> +		if (filter)
> +			free_event_filter(filter);
> +		kfree(trigger->private_data);
> +		kfree(trigger);
> +		return ret;
> +	}

[Severity: Medium]
Does unlinking the trigger here leak file->tm_ref, file->sm_ref, and
trace_buffered_event_ref at this commit?

At this point in the series, trace_event_trigger_enable_disable() and
__ftrace_event_enable_disable() do not yet roll back those counts or the
mode flags on registration failure.  With the trigger removed, later
eprobe or trigger enables hit atomic_inc_return(&file->tm_ref) > 1 and
return 0 without registering the target event.

If the target event is later enabled directly and the instance is removed,
event_trace_del_tracer() sees empty file->triggers with sm_ref non-zero,
skips TRACE_REG_UNREGISTER, and frees trace_event_file while it is still
registered on the tracepoint, causing a use-after-free.

Although commit "tracing: Roll back soft-mode and trigger-mode refs on
register failure" fixes the leak later in the series, this breaks
bisectability and creates a stable-backport hazard because this commit
carries Cc: stable@vger.kernel.org independently.

The Expected output in the commit message (tp=3D0) is also inaccurate at
this commit because event_enable_read() appends "*" while sm_ref !=3D 0.

To keep this commit self-contained, either call
trace_event_trigger_enable_disable(file, 0) in this error path and remove
it in commit "tracing: Roll back soft-mode and trigger-mode refs on
register failure", or fold this change into that commit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206115150.6159=
4-1-mhiramat@kernel.org?part=3D2
