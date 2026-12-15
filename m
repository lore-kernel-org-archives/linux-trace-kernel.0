Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360263;
	b=rYsxcgrKOtoGnE34ZpIgTWyAG/LBZM1K8WFRAy4+t9HY2wsqF8GPuQL/YpY7gxxJrSvE
	 Kg3Ov0AmrdAqnRwSANsj7A4pYIbTDyTU1M4Vv3l7C53bnL3zOuBliqqgOh5M33XDv6YDc
	 zxR8NbXxkYAoyT8+eMxRPFq5N6sqiAaTyfW7/5sQ9FxXPAvbx1GLId1/Q91jrBgq9Exgw
	 OzSRK0iPRHHS1LMG2pB4zIL4fgRxUgMGsiAMctEKinKdIRm5xyb7mGUFSXDtsA2v2vcSL
	 fTozsD0UydfZb0AGnF1dW+aWzGKaDTLPDqk/K8O9c6rIRYTu4oloBoVe1ZNDlKV4DsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360263;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/iHMupVgvSL7rSB4oIL4M0fR+7gzJQW1L/vpV9zRFdY=;
	b=0ksUTCTC8Aqjf28cNHdMId23c9risFyk+G3bUjCZALURdslU0yXdXdl/gq5zjW6G2W4m
	 cYbiajyAnNTQ2dgeRWKH/xBqifABOxP1466PxiWWdTSfHnnTaj8uiIBd4ZMiUnKN6MxvL
	 1U0MToNle5cCgMIfGIxfBNp/gCoJjFydLaCjxsXt5bl/Ut9oRgIGj0wdtJjW24N+DTWnS
	 Lkbu8+bHE2YIDwszhn2hZXpI1AMo+l07Vq9YNIqjonMRq/VR7UMbLMtZNodA525dEg0x4
	 1Kk8OnL3f16VRFTyR2dl0LDvJ7DQVGwOwIsLHhK/0TBmBOFRehWAItTJtAL2rtT+Gsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=meqbJkiD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2077606A31D
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:44:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=meqbJkiD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D6CA1F00936;
	Tue, 15 Dec 2026 18:44:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360262;
	bh=/iHMupVgvSL7rSB4oIL4M0fR+7gzJQW1L/vpV9zRFdY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=meqbJkiDWkz/TS0iH7lmCWmi8Nbj6t4uBxrN+bjOFn16CBwOmPmUJZ6b95Am96cW/
	 PzPRDutcVmCG6xQKbJA3aRuztVzn2tEJKQ+ORG21VGG8f5VU26XyNE9UMzwfb3LAuB
	 8HRNx0t1xl4ViFS15UsnIjGlzcvYwqvxCH/uwYIJJ6CKFGNkbssRwG85fCHQx2UDG4
	 Jjok8HRbjJidXNz+2pcXv+H2aq9ckmodssN/TwwAkuTWMMQX8QUByVUit7wCTMHQKd
	 /mUwIplX4Mw6LeKCOMBaVSUw2qmrdYwQad5PypePxrVEAvgxTx7OJfm0zRXDx66HBu
	 Mu+pcob37Br4A==
Message-ID: <sashiko-outbox-271249@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 5/6] tracing: Batch tracepoint updates in
 ftrace_clear_events()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jim Cromie" <jim.cromie@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261215-tracepoint-batch-v2-5-16398b5669ca@gmail.com>
References: <20261215-tracepoint-batch-v2-0-16398b5669ca@gmail.com>
 <20261215-tracepoint-batch-v2-5-16398b5669ca@gmail.com>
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
Date: Tue, 15 Dec 2026 18:44:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] tracing: unmarked file->flags read in ftrace_event_batch_add()
--

commit 296cb1685c9b3d1ce5327b1479d37a1f92796932
Author: Jim Cromie <jim.cromie@gmail.com>

tracing: Batch tracepoint updates in ftrace_clear_events()

This commit extracts the batch queueing and flushing logic from
__ftrace_set_clr_event_nolock() into a shared ftrace_event_batch_add()
helper and uses it to batch tracepoint updates in ftrace_clear_events().

> diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
> index 9ef7f3a392fde..e9b172f716d7b 100644
> --- a/kernel/trace/trace_events.c
> +++ b/kernel/trace/trace_events.c
> @@ -1065,6 +1065,42 @@ static int ftrace_event_enable_disable_batch(struc=
t trace_array *tr,
>  	return ret;
>  }
> =20
> +static int ftrace_event_batch_add(struct trace_array *tr,
> +				  struct trace_event_file **batch,
> +				  unsigned int *nr_batch,
> +				  struct trace_event_file *file, int set)
> +{
> +	struct trace_event_call *call =3D file->event_call;
> +
> +	if (!batch || !call->class || call->class->reg !=3D trace_event_reg)
> +		return ftrace_event_enable_disable(file, set);
> +
> +	if (!set) {
> +		bool soft_mode =3D atomic_read(&file->sm_ref) !=3D 0;
> +
> +		if (soft_mode) {
> +			set_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT, &file->flags);
> +			return 0;
> +		}
> +		clear_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT, &file->flags);
> +		if (!(file->flags & EVENT_FILE_FL_ENABLED))
> +			return 0;
> +	} else {
> +		clear_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT, &file->flags);
> +		if (file->flags & EVENT_FILE_FL_ENABLED)
> +			return 0;
> +	}

[Severity: Low]
Can the unmarked reads of file->flags here race with lockless bitops
under KCSAN?

When an event is in soft mode, event_enable_trigger() on another CPU can
toggle EVENT_FILE_FL_SOFT_DISABLED_BIT in file->flags via
set_bit()/clear_bit() without holding event_mutex.  Plainly reading the
same word in both branches can trigger a KCSAN data-race report.

Using test_bit(EVENT_FILE_FL_ENABLED_BIT, &file->flags) or
READ_ONCE(file->flags) avoids the unmarked concurrent read.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-tracepoint=
-batch-v2-0-16398b5669ca@gmail.com?part=3D5
