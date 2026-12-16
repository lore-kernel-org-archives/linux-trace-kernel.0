Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455373;
	b=bocLtNUYJ6MnlONJPIxnzc30TRNPrwmNMxiQ/PUo7easZiBcod/lCiKBN1rj/mRfIh4A
	 mTppjlNaJoLHmeLkqT4LKDMzoZl72F29YzSySsVA67FvPWyrZy+rcrZhOet/n5KiKS5Z5
	 82k4JGQHe35D2gmf8hEch1FKoNQfhOqIM/4SaBw3Ca+MsEwtwhJwy+1Ghvppt0lGn67+G
	 NbB7O9tpNSqxHwQEZOFmDEJbkAyIKtssW3+uf40bdnRMmeU4q1P0ZYAsTbTh4OvqHXxyj
	 q0owF6yHvo8h8/zv1KNzI4J2W3p6ji+7gU8L1E9tW4k3NoumevGaXT+V95aNA5LQ84A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455373;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TXTWhvmrPD++n/3XjdtzySiHFnFVsxHYR/hbF1/wfNs=;
	b=aLmpnUuHUyJF8V3GGeSGZLyYZzcMXmjaBZ5vt9Z35U1S59KeOfZuaSnHN37CEgcDO1EG
	 aaW33R+5Ow+cLjTtZNvA55+jgOrZ8aTOHUZZPSSjnxbl2EPtrFrIkCGrQhigxA5R9aILM
	 zzHVGWryKPyT6dzp9FZROuPhsNBuNb7Khf9wjE7ZfLxXXBlrL2OpwSEw5C1fxIiwjdSGn
	 QmQlGl8h+pyuO/6z5uzDP1sl3UDdTPXcbDWHHFOsy7JFCzrRD8mq5iNEvFa4LjXxKoBAV
	 cl3nXqL3WkGT1aq1h1WpwAMenxJxWOmF4wvN2ZLaOjbqQxmLNlO14Fzvlq8BMWj4QUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O/qBTfal";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D63606B114
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:09:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O/qBTfal
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFF181F01562;
	Wed, 16 Dec 2026 21:09:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455372;
	bh=TXTWhvmrPD++n/3XjdtzySiHFnFVsxHYR/hbF1/wfNs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O/qBTfalw4reqiD/slGbgbj2EQIQB8Q5d4yQJDjxdHRIbkyTLO5C+jy+y1RXsrO4W
	 9I8TP+fU7BA5dCBNJV9BOMoHBJodbCIzjA0nH0DV+5z9UVYj/Yp1dAyaR1ybMdqF6C
	 bbp7Yku1desHQf9pkA2Hm2ynRi/7F0ffov7a4q7Kcx5u+5MIiYoKETlRFi/QeOchMp
	 vj8QyYik6WBL6iNmHTOjeDhqkE25H58f/kmMqaoWKwmBtTGPyIm5riHfbv7OwvoO04
	 q0Bw+zFgmYg9uc4wVlATvGuoJbHMSNLukuqudzJpEi5i48DdCOwD7NNBZTDUt7JzoY
	 RBbPRK+9qzOvA==
Message-ID: <sashiko-outbox-273901@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v3 4/6] tracing: Batch tracepoint updates across
 mass event enable/disable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jim Cromie" <jim.cromie@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261216-tracepoint-batch-v3-4-ec68132b0a41@gmail.com>
References: <20261216-tracepoint-batch-v3-0-ec68132b0a41@gmail.com>
 <20261216-tracepoint-batch-v3-4-ec68132b0a41@gmail.com>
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
Date: Wed, 16 Dec 2026 21:09:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] tracing: batch rollback in
  ftrace_event_enable_disable_batch() underflows ref
- [Low] tracing: tracing_sched_register() mixes guard(tracepoint_batch)
  with goto
--

commit 1e86dff5196a76624a44ea2f918fc63acb870578
Author: Jim Cromie <jim.cromie@gmail.com>

tracing: Batch tracepoint updates across mass event enable/disable

This commit batches tracepoint updates in __ftrace_set_clr_event_nolock() in
256-entry chunks and wraps tracing_sched_register() and
tracing_sched_unregister() in guard(tracepoint_batch)().

> diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
> index 394d7cde1a703..9ef7f3a392fde 100644
> --- a/kernel/trace/trace_events.c
> +++ b/kernel/trace/trace_events.c
> @@ -943,6 +943,128 @@ static int ftrace_event_enable_disable(struct trace=
_event_file *file,
>  	return __ftrace_event_enable_disable(file, enable, 0);
>  }
> =20
> +#define EVENT_TP_BATCH_SIZE 256
> +
> +static int ftrace_event_enable_disable_batch(struct trace_array *tr,
> +					     struct trace_event_file **files,
> +					     unsigned int nr, int enable)
> +{

[ ... ]

> +		for (i =3D 0; i < nr_todo; i++) {
> +			struct trace_event_file *file =3D files[i];
> +
> +			if (tr->trace_flags & TRACE_ITER(RECORD_CMD)) {
> +				tracing_start_cmdline_record();
> +				set_bit(EVENT_FILE_FL_RECORDED_CMD_BIT, &file->flags);
> +			}
> +			if (tr->trace_flags & TRACE_ITER(RECORD_TGID)) {
> +				tracing_start_tgid_record();
> +				set_bit(EVENT_FILE_FL_RECORDED_TGID_BIT, &file->flags);
> +			}
> +		}
> +
> +		scoped_guard(tracepoint_batch) {
> +			for (i =3D 0; i < nr_todo; i++) {
> +				struct trace_event_file *file =3D files[i];
> +				struct trace_event_call *call =3D file->event_call;
> +
> +				ret =3D call->class->reg(call, TRACE_REG_REGISTER, file);
> +				if (ret) {
> +					pr_info("event trace: Could not enable event %s\n",
> +						trace_event_name(call));
> +					if (!eret)
> +						eret =3D ret;
> +					continue;
> +				}
> +				set_bit(EVENT_FILE_FL_ENABLED_BIT, &file->flags);
> +				set_bit(EVENT_FILE_FL_WAS_ENABLED_BIT, &file->flags);
> +			}
> +		}
> +
> +		if (eret) {
> +			for (i =3D 0; i < nr_todo; i++) {
> +				struct trace_event_file *file =3D files[i];
> +
> +				if (file->flags & EVENT_FILE_FL_ENABLED)
> +					continue;
> +				if (file->flags & EVENT_FILE_FL_RECORDED_CMD) {
> +					tracing_stop_cmdline_record();
> +					clear_bit(EVENT_FILE_FL_RECORDED_CMD_BIT, &file->flags);
> +				}
> +				if (file->flags & EVENT_FILE_FL_RECORDED_TGID) {
> +					tracing_stop_tgid_record();
> +					clear_bit(EVENT_FILE_FL_RECORDED_TGID_BIT, &file->flags);
> +				}
> +			}
> +			ret =3D eret;
> +		} else {
> +			ret =3D 0;
> +		}

[Severity: Medium]
Can this rollback underflow sched_cmdline_ref or sched_tgid_ref when an eve=
nt
carries a stale EVENT_FILE_FL_RECORDED_CMD or EVENT_FILE_FL_RECORDED_TGID b=
it?

When a single-event enable fails in __ftrace_event_enable_disable(), it cal=
ls
tracing_stop_cmdline_record() and tracing_stop_tgid_record() but leaves tho=
se
bits set on file->flags.  If record-cmd is then turned off,
trace_event_enable_cmd_record() skips disabled files so the stale bit remai=
ns.

On a later mass enable with record-cmd off, this batch skips starting
recording, fails call->class->reg() again, and sees the stale bit here to c=
all
tracing_stop_cmdline_record() unmatched.  That either unregisters the
scheduler tracepoints early or underflows sched_cmdline_ref below zero.

Checking local booleans captured from tr->trace_flags, as
__ftrace_event_enable_disable() does, would avoid matching stale flag bits.

[ ... ]

> diff --git a/kernel/trace/trace_sched_switch.c b/kernel/trace/trace_sched=
_switch.c
> index 1bd351c1fbfb5..c1ca71797dd95 100644
> --- a/kernel/trace/trace_sched_switch.c
> +++ b/kernel/trace/trace_sched_switch.c
> @@ -53,6 +53,8 @@ static int tracing_sched_register(void)
>  {
>  	int ret;
> =20
> +	guard(tracepoint_batch)();
> +
>  	ret =3D register_trace_sched_wakeup(probe_sched_wakeup, NULL);
>  	if (ret) {
>  		pr_info("wakeup trace: Couldn't activate tracepoint"

[Severity: Low]
This isn't a bug, but tracing_sched_register() mixes guard(tracepoint_batch=
)()
with its existing goto fail_deprobe / fail_deprobe_wake_new error unwinding.
Cleanup API conventions prefer either using explicit tracepoint_batch_begin=
()
and tracepoint_batch_end() calls or converting the goto unwinding.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-tracepoint=
-batch-v3-0-ec68132b0a41@gmail.com?part=3D4
