Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229949;
	b=3c6vE8E2OmX8ri8OJCLTSSM29baALBasDRMdL5T7mWJngDHGgfjLX8qhuGfhPlw0KjUO
	 qiIV2WRqTZO8WMBFpOvnXBiuwZxSLED+PHyVBCMbpTjX8Cj0P9q0iIK1//aBPQmLOD4I+
	 J+wqYYSlqCcbIyGLgEaRjUqcYu+7/yeAlbrI1p1MoVBZl6DpEtCaTJ4e7KJnSPtB/H5Jl
	 FGAhdHSvkXZA9awt7Gxg0z1D+68yiehqBnqnQ7F7qTLVlZIgePwJRCeux2m7Z0qg9HwcV
	 DrbvUh0tGu9aoVhlyk4r72MoRqRB0YFScwOw7/NFmBEBJOt/ZfKa5TYRO0usWvM+opQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229949;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=h0vkmdG2LxNAgKiV/fz3vwX6PE9PV/qYVlDOE6vdExY=;
	b=FB0n1NjhWFvE21Fr6DMZSKJ0FoMwED6+e4clPbxFVRp7um7LB1+3L4+2sEf2Anf69FFr
	 udt7YVe54Z+QrFvHgoIyxM/U8lY0MvhELypXDdje32n/sQb0HJpiY9rrmmbDYFqu2fmNh
	 qqLK6Hy2F8x0xjf++djGP/JK6wnZYsTZSeyjq1N3u0Fb7UsD4xGQmNdvojDsvt3uQE07x
	 x+40C2Xid6OUNZGLJPmjF8Ulq8LONRBi1dJqKPl/qkDYQHJYScXDKbW2KFHwWfrKkicix
	 eqaWpESl657q0o+GQU0b5QVLtH3j0pcQE+b4taF7QA2GF/y75t9fWi+nZrnpyMRwBww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D16WkGnz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 968B5606A31A
	for <linux-trace-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:45:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D16WkGnz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E72CB1F00899;
	Wed,  2 Dec 2026 16:45:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796229949;
	bh=h0vkmdG2LxNAgKiV/fz3vwX6PE9PV/qYVlDOE6vdExY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D16WkGnzlaTQbJa2kx80TggBU1C5yozYd0SGh0sJTBnfdklCvlCuSscENo28WCQlI
	 /EO/cal3mkcgAYQEFIrHnTHDs26lzH8g/Cjk0+4hWnUvhCvISCXW4zvywYMs9E95dG
	 X8nxsc1Tb2mLwQSVHHWIwtA4vsDXcTmVOgb9lL5TEINI4nJma9CEIaDB7kUlP5EIi3
	 oE7aXTXLrb2YOFSQqgNZqQlDJD4IJA1NIkl+h7ww6ZUAeDM8zOax2ckS/Wh5P7jvSk
	 EVoFBwZD6uE9BR35g+coShYiy0/loVixdHuXL5a4K2g7Zv9kFi3IUMQ212XFMz/vQ5
	 YT1dOUGONqBIA==
Message-ID: <sashiko-outbox-246248@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] tracing/probes: fix race between probe execution and
 event file removal
Reply-To: sashiko-reviews@lists.linux.dev
To: "Antoine Tenart" <atenart@kernel.org>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261202162333.168965-1-atenart@kernel.org>
References: <20261202162333.168965-1-atenart@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 16:45:48 +0000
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
- [High] tracing/probes: UAF on file->filter and file->tr after
  free_link_rcu()
--

commit e46b0b6beaf53f9316361be522e07400739512b0
Author: Antoine Tenart <atenart@kernel.org>

tracing/probes: fix race between probe execution and event file removal

This commit takes an event_file_get() reference on link->file in
trace_probe_add_file() and releases it via call_rcu() in
trace_probe_remove_file() so link->file is not freed while a probe handler
is still running.

> diff --git a/kernel/trace/trace_probe.c b/kernel/trace/trace_probe.c
> index cff55dcae36f2..c249256dea80d 100644
> --- a/kernel/trace/trace_probe.c
> +++ b/kernel/trace/trace_probe.c
> @@ -2812,6 +2812,7 @@ int trace_probe_add_file(struct trace_probe *tp, st=
ruct trace_event_file *file)
>  		return -ENOMEM;
> =20
>  	link->file =3D file;
> +	event_file_get(file);
>  	INIT_LIST_HEAD(&link->list);
>  	list_add_tail_rcu(&link->list, &tp->event->files);
>  	trace_probe_set_flag(tp, TP_FLAG_TRACE);
> @@ -2831,6 +2832,14 @@ struct event_file_link *trace_probe_get_file_link(=
struct trace_probe *tp,
>  	return NULL;
>  }
> =20
> +static void free_link_rcu(struct rcu_head *rcu)
> +{
> +	struct event_file_link *link =3D container_of(rcu, struct event_file_li=
nk, rcu);
> +
> +	event_file_put(link->file);
> +	kvfree(link);
> +}
> +
>  int trace_probe_remove_file(struct trace_probe *tp,
>  			    struct trace_event_file *file)
>  {
> @@ -2841,7 +2850,7 @@ int trace_probe_remove_file(struct trace_probe *tp,
>  		return -ENOENT;
> =20
>  	list_del_rcu(&link->list);
> -	kvfree_rcu_mightsleep(link);
> +	call_rcu(&link->rcu, free_link_rcu);

[Severity: High]
Can an in-flight probe handler still hit a use-after-free on file->filter
or file->tr even with event_file_get() holding a reference on file?

event_file_get() only delays freeing the struct trace_event_file slab
object itself; it does not delay the teardown of sub-objects hanging off
file when trace_probe_remove_file() returns without waiting for an RCU
grace period.

CPU0                              CPU1
kretprobe_trace_func()
  file =3D link->file
                                  disable_trace_kprobe()
                                    trace_probe_remove_file()
                                      list_del_rcu(&link->list)
                                      call_rcu(&link->rcu, free_link_rcu)
                                  unregister_trace_kprobe()
                                    unregister_kprobe_event()
                                      ...
                                        remove_event_file_dir()
                                          free_event_filter(file->filter)
                                          file->flags |=3D EVENT_FILE_FL_FR=
EED
                                          event_file_put(file)
  __kretprobe_trace_func()
    trace_event_buffer_commit()
      __event_trigger_test_discard()
        filter_match_preds(file->filter, ...)
          <-- use-after-free on file->filter

remove_event_file_dir() frees file->filter synchronously before calling
event_file_put() and leaves EVENT_FILE_FL_FILTERED set in file->flags.

Similarly, during trace instance removal (__remove_instance() ->
event_trace_del_tracer()), tracepoint_synchronize_unregister() only waits
on tracepoint_srcu and rcu_tasks_trace rather than standard RCU, so
__remove_instance() can free tr->array_buffer.buffer and tr while an
in-flight probe handler is still accessing link->file->tr.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202162333.1689=
65-1-atenart@kernel.org?part=3D1
