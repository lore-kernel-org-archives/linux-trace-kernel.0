Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321473;
	b=yoy+zf9OCeZKU9QlCSICkuenzirbXzJqO6/tZpA2CNH5r7zQdOwIScxTrhyLaF0IoN/G
	 Uhq0vkDeG6x8kXGzZc6O3HQlHtqaJh4awE1r6w4RF3D7bFel5e5gLvCzWFuGgKJ9Aj8QB
	 oh5QXYpHzRtQK2bM+rkoZ9hnJqlhPxkVSowBmXIYHCN+9qF7v7R1HvGQjRaVJYJ3cZZ8r
	 wFOfGPy2vhQ84v43KTsZkuh3Hm00PLOXQMU8harPwuD+vJj3b1zwuIfhDffgQQxAnVWFk
	 Ez/rfkrlsRwC+daPDbt5/y1z5er+98dj7lHyzOlTGTdfbXlm4ST9CCqEBU2bGoATLQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321473;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Yroil5eqddz8kCqTZQ0teTYfsT5RlBKn3hoGqtlBjj4=;
	b=LwTQYbJi1In9LVU68a4YwCHEDgTo7MAiQ6P6fHQ+fq1XG0BTNtGUI9e+egorDxh8i+eV
	 qnaeaJ2TMbaPnVn6dDnLE2KcHZE2J7SYUtMZ+Bkk240rstWp9Xqhtvf8teGxBcBiTjYAC
	 fJJs4OAWbNbR9OEjL/vYckFjFE8DPAVSGmQ3g/fK8xJqfZVMVmq37FjzNzAB/2kg5SLO/
	 U9oGa9anHlxOd4iYEomsm/6d3kzUMw6BB68dXdzVzyKr30bq4fpOgsXkcY9gMQT+NtReM
	 jAjCdfBPlH5krIIKwXtKeA1AVeM7mlSub2FMTr/+l1/Fbg2057eoHcrWgkV82seFPWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HQ3WPicS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7467606A322
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:11:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HQ3WPicS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A46891F000C1;
	Thu,  3 Dec 2026 18:11:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796321473;
	bh=Yroil5eqddz8kCqTZQ0teTYfsT5RlBKn3hoGqtlBjj4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HQ3WPicSAeUMMrFLZhxq+oiIJ9310als7EtBFx+mPie8AwYNQeqJrPx879l81KV/0
	 zVTaVRC6oONw+oAfV3mRL1U1V9MjwfZ8Am3GeN7XWOCRqFv1kGpcuaEu5U1K7s6inv
	 Q0YCPjE5CSEX3w1ozDHBp46UggzyEPd+niHvdgar5Ikw0X2MiWrM3i6J/LUVRkOi6s
	 0mBi85Jb806OY1M82ENiEyedc/Pt8b7UnB+S1D7wFF5aZT4Ua0fLdN7YQqjwKV4YPp
	 Om2SLWc35SJK0kT2T7CkQl/fjEhuqSAe+vQElQchOM5pZYOKVRVYCbS1yyZ7/3DPDc
	 mYnDnzQ3ty8cg==
Message-ID: <sashiko-outbox-248352@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tracing: unwind trigger state when event enable fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyuwon Cho" <kyuwon.cho@skku.edu>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <179620737571.2194197.8563884881260690416@skku.edu>
References: <179620737571.2194197.8563884881260690416@skku.edu>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 18:11:13 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] tracing: double unwind underflows refs on hist_trigger_enable()
  failure
- [High] tracing: refcount underflow after enable_eprobe() ignores
  enable error
--

commit 3ca2342579b82be365f7dc89e7d3686ead104b2e
Author: Kyuwon Cho <kyuwon.cho@skku.edu>

tracing: unwind trigger state when event enable fails

This commit updates trace_event_trigger_enable_disable() to undo the soft
enable, clear the recorded and trigger-mode flags, and decrement tm_ref
when trace_event_enable_disable() fails.

> diff --git a/kernel/trace/trace_events_trigger.c b/kernel/trace/trace_eve=
nts_trigger.c
> index a2487ad7fef85..f6ad7e5caf308 100644
> --- a/kernel/trace/trace_events_trigger.c
> +++ b/kernel/trace/trace_events_trigger.c
> @@ -610,6 +610,13 @@ int trace_event_trigger_enable_disable(struct trace_=
event_file *file,
>  			return ret;
>  		set_bit(EVENT_FILE_FL_TRIGGER_MODE_BIT, &file->flags);
>  		ret =3D trace_event_enable_disable(file, 1, 1);
> +		if (ret) {
> +			trace_event_enable_disable(file, 0, 1);
> +			clear_bit(EVENT_FILE_FL_RECORDED_CMD_BIT, &file->flags);
> +			clear_bit(EVENT_FILE_FL_RECORDED_TGID_BIT, &file->flags);
> +			clear_bit(EVENT_FILE_FL_TRIGGER_MODE_BIT, &file->flags);
> +			atomic_dec(&file->tm_ref);
> +		}

[Severity: High]
Can this double-unwind file->tm_ref and file->sm_ref when installing a
histogram trigger fails?

On error, hist_trigger_enable() leaves trigger_data on file->triggers so
event_hist_trigger_parse() cleans it up via hist_unregister_trigger().
That calls trace_event_trigger_enable_disable(file, 0) a second time,
underflowing file->tm_ref and file->sm_ref to -1.

It also runs an unbalanced trace_buffered_event_disable().  With
file->sm_ref at -1, __ftrace_event_enable_disable() keeps soft_mode true,
so a later normal enable and instance removal skip unregistering the event
callback and cause a use-after-free on the freed trace_event_file.

[Severity: High]
Will enable_eprobe() also underflow file->tm_ref and file->sm_ref when
enabling the target event fails?

enable_eprobe() in kernel/trace/trace_eprobe.c ignores the return value of
trace_event_trigger_enable_disable(file, 1) and leaves trigger on
file->triggers.  Because this patch now unwinds the refs on error, later
cleanup in disable_eprobe() underflows file->tm_ref and file->sm_ref to -1.

That also runs an unbalanced trace_buffered_event_disable(), and leaving
file->sm_ref at -1 keeps soft_mode true in __ftrace_event_enable_disable()
so a later enable and instance removal can cause a use-after-free.
enable_eprobe() should check the return value and unlink and free trigger.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179620737571.219419=
7.8563884881260690416@skku.edu?part=3D1
