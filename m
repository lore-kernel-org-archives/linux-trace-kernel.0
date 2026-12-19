Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687653;
	b=ITUoIf5+qMw+Zl6yt/sq34a2at7lbwZ535VJYWMABDfOlJi9lkMnCvIARqmE2QQpdEFU
	 aNJKsJyLmyMhOPMRBMtP3IxK38ONe7ugsW/fgltGc/WbmDn8ZdAbmovwQ5jRvUdP7rjYs
	 jUYIbaiejG71EtBcw0rW+iv//VmvPtWcVDBwVNWwUCzB0pFlqAuc81o1j8CdgbtsxNtw5
	 NZ6NBZTsJxfvXJrP1EvY4BEiwwkJSAxmC05DUVZxuOyJXiDD6Ap62f+xkPE8uPJa+LZoD
	 FlTdUjze2GAjwlgX6qrT5TQMbGE4bXwDa35qDb/ljZtH2nQoLtNbLM/PMmP0HojLXqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687653;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jEGVPFap+FVvDoUPactund8+ctqipAxmi6NKfqM05sc=;
	b=HYF+96Ca5My86LCXg7oUTs8hlbWgVHHaaRCrmUM8iI+9Cas+SJPQcT4UO9H90m+hUz2L
	 DHU6HzMLeHG6vpXN/Jd4oZx7s2dgGGJVuP9a41COI3VFP29Vv2t+NwVDOYdvXAptGi1xZ
	 YhOLsYSvO6jCtfS/tdk9b3T9C8svt5p+mwOKAaEL1XU/CzmHadX1ZHiYFn3PQsSnAtv9p
	 9KwYNk5xCnN1bm7MxORWtEyjhbnxY156lseebS7r3/TPWw5RBOD6+oawtd3btz2qPK7vS
	 W6IXaJLfq1IgdorIFUu3vCOkQ3n/qgyK5adEFw70mUqIvsTwf4vCT01BdGN4/Pq/Ghg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fFazR/Sm";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E156F606A32F
	for <linux-trace-kernel@vger.kernel.org>; Sat, 19 Dec 2026 13:40:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fFazR/Sm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BFA01F000DA;
	Sat, 19 Dec 2026 13:40:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797687652;
	bh=jEGVPFap+FVvDoUPactund8+ctqipAxmi6NKfqM05sc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fFazR/SmypMLiHv853FGC71xLTQjpE6IenaTPYigoMPJITZcCeC+EERrLe/Xmo6aU
	 76mAUEFbtIBFyvjom7s4AWqzjzwxctVK39CHwYilK4/7kVUE9ZFsG8H1NHseIGkG++
	 hJfMHLpgEYwNIQkR+xel/iaM2GWkXJYv4zUoiWhLksgw3QzBoMXoDanIr71bdEMK1U
	 M1V4mlAi/8kBnXKwHOKTon2b836tzLqIH1OFjlX6oFuM4uJgsVazS4SW0C9bdHfLg/
	 VBoLEpJcK+TRIvMZlpw2a7TMRX+XV0t4Hj/v74oPVN2+gzQnSV0GhT+2jgqOBDxBPz
	 zIRP4Z/CdN2AA==
Message-ID: <sashiko-outbox-279486@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tracing: Drop the buffered event ref when removing a
 filtered event file
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Carlier" <devnexen@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261219132907.132188-1-devnexen@gmail.com>
References: <20261219132907.132188-1-devnexen@gmail.com>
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
Date: Sat, 19 Dec 2026 13:40:51 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] tracing: trace_buffered_event_disable() under trace_event_sem
  stalls readers
- [Low] tracing: Duplicate filter_disable() logic in
  remove_event_file_dir()
--

commit 91d9b503a5b5713b4f5b36db5453cf9ba09ca74d
Author: David Carlier <devnexen@gmail.com>

tracing: Drop the buffered event ref when removing a filtered event file

This commit clears EVENT_FILE_FL_FILTERED_BIT and calls
trace_buffered_event_disable() in remove_event_file_dir() before freeing
the event filter.

> diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
> index b7246a0c6edd0..5a22e449173b5 100644
> --- a/kernel/trace/trace_events.c
> +++ b/kernel/trace/trace_events.c
> @@ -1364,6 +1364,8 @@ static void remove_event_file_dir(struct trace_even=
t_file *file)
>  	eventfs_remove_dir(file->ei);
>  	list_del(&file->list);
>  	remove_subsystem(file->system);
> +	if (test_and_clear_bit(EVENT_FILE_FL_FILTERED_BIT, &file->flags))
> +		trace_buffered_event_disable();
>  	free_event_filter(file->filter);

[Severity: Medium]
Can calling trace_buffered_event_disable() here stall concurrent trace and
trace_pipe readers across unrelated tracing instances?

remove_event_file_dir() is always called under down_write(&trace_event_sem)
(and trace_types_lock in trace_remove_event_call()).  When
trace_buffered_event_ref hits zero, trace_buffered_event_disable() runs two
synchronous on_each_cpu_mask() calls and two synchronize_rcu() waits.

Live consumers such as tracing_read_pipe() take trace_event_read_lock(), so
holding the write lock across those waits stalls readers globally and risks
ring-buffer overruns.

Since trace_buffered_event_disable() only requires event_mutex, this
reference could be dropped outside down_write(&trace_event_sem) and
trace_types_lock while event_mutex is still held.

[Severity: Low]
Should this reuse filter_disable() from kernel/trace/trace_events_filter.c
instead of open-coding it?

filter_disable() has the exact same body, and keeping it in
trace_events_filter.c avoids splitting EVENT_FILE_FL_FILTERED_BIT and
trace_buffered_event_ref management across files.  Exposing filter_disable()
in kernel/trace/trace.h would keep the filter lifecycle in one place.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219132907.1321=
88-1-devnexen@gmail.com?part=3D1
