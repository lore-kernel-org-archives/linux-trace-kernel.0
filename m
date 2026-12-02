Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796230146;
	b=qNc6zI9teQvcgarvEcBVMheEvg46dH7oeVzJ3gVToGFj7y6UT5MgVxCgeR+WmuYta4Iv
	 UtbNjkuE5wQql+BZ49rPNuuHlYszB62qt9KqBnC0IYNypFIfjkT4Q05AUZkIN1dx4e3Ye
	 TBABS++UsBabk2Z5ZN0jDrBOKMdVMfJG8TCbu9jk1o1mpiAyhynUzRKKJtjSisQcSILXy
	 NBsxOTupbaz5KhCRmAXqvxedZLbdWIoL/O4q5LJQ6XLLwEYDDTG5nP7N1vZSL93DymCXq
	 qD18zmQYXplVu4E26/Xu+5An9H0X5qHVQfY+HNB96PZSqnIjrKINnilzjRoLrTPUpDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jI+Rs/TPfHGGpIlb9qbttRZditrVWDYuiqyqwFtww5o=;
	b=jQZDhiPNFXPAwRqXTgLmO49vRf+lL5T3caj+xFgwikQjycLglOYeznq0gK4PkJNUY+zD
	 B4M30Afuxd6d14UiltROWSgkYPnHgIO+Xa9rqgw1B8RyEccIH82yBEj83orynWinfoK4l
	 WhkteYvNU9nH82eAa/TWKiZcE112jDgHD08xjPlJkdRW9YAg+w9xQC55P6vbUL2bmMQ3I
	 Hax0aRQli6I5QVlndngwXF0GZ0NdthzXRjus1g5YqYhdXE2HF+VcOhfHo7/S6m77Okg0n
	 5mBM4rtqkPr+TbuNeqPtQlDtxh2xUaJFtB5pZurP72vIhV3Tb7asXbRpxuqAA3mEI+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nMR1Vfff;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C330606A31A
	for <linux-trace-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:49:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C330606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nMR1Vfff
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5127c7abd5so2035347266b.3
        for <linux-trace-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:49:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796230145; cv=none;
        d=google.com; s=arc-20260327;
        b=N3MXKHgt+1LNZUhnAhCszrNqjjAbrl9JDxrsw5CN5iMswr+T3C6PrPeg0oFOyAr28t
         7Gv5lVlA55gFAXvfwhzNItKln74OVDiQqrfYNgyS8uE5ZG1xOGwIkdMA50AEdSvMtPfe
         Vs7FRuLU3vHANV/50oPWyq31zDkF/6z33hgBGnk9NKr9y5qHfNtYP02Zc3lInKjmKWWo
         +7ANnitrtVWjUcLi0glbRloa5KixjkaFAKSGCm9qjy8S+ygeT4HW2XNDmDYP7sf6r30R
         7pPi8v3vT2nWAOO2jW+7+QAEdkYB/IsjPD5aLoRLKt7vhyvstZqN9jyiO3Ap/0dBGGc5
         yB5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jI+Rs/TPfHGGpIlb9qbttRZditrVWDYuiqyqwFtww5o=;
        fh=n7mc5CnBJ2FSC5+AVStj9HPbL1NpCywtOo1qc3wVByw=;
        b=KWnAIRiCp9rZteblRMOBSH/F7QZBgxXBODLdKwV+Wrf+OuvMxycyV48n5wcv+PoERl
         qCMEgTJ6SeztUUatPkrjO1XR81s4PNIE2GCnAgLOZ3fmP2d9VkH4U6hfrA5VBuFwQg1h
         92rRY3+Ewflq3oWFs+k0DdlmDN7EHgbamD1G08IQ1YFDwOrRTPhZ+fsdeAzE7E238Lli
         TIANy24I/pMmqlAZG9dya2TtVckcpEzlJt9p4wCnp5nROGMjls2UPNM1jfkZDag7Qzlr
         EL1TxA2hsfr2HoFuvYds217q3LP92GlkdrkRVhzGPE2Jkh6+j1K2SxdB1HH6S68VHyzX
         7IoA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796230145; x=1796834945; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jI+Rs/TPfHGGpIlb9qbttRZditrVWDYuiqyqwFtww5o=;
        b=nMR1Vfffe5Np5jIYB+QGcdKUwrO+CguGblTnixY3nbDyWHhH22Gm+0EyO1Tgk0sGoW
         bAq7ewGIPPODALuRXsqw1HDq5a2/5eGabNNYsMzupb+1El7pbx4l5e43kz3+kK/K9qs1
         HNUsv0PwfOGhTYEdIgF/IGx3cCuRIA/7jZN7YXi69y/Y80f+xQpSv1y9GYiCOi/wZaBZ
         CkpNMcxejIMeMMzi4r1bP50uJplif74IwzL/+l3shBHCtoQ4xPYNF6bPbg4AIENhkVwt
         XdluNfUjZyN3VkeEMcXC/kGge+EOwRWqNIILOdu77P3pgKQrGb4nomg26rW0ezPZklaf
         q08A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230145; x=1796834945;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jI+Rs/TPfHGGpIlb9qbttRZditrVWDYuiqyqwFtww5o=;
        b=YkDX8KwFo8arJ0NvjMjAcjpVDGpPt0RedHq9zLsQj3yOQ0/Hk3IFZ6Q3E0u/33PcvR
         2+RrbrFK4VMqTyH/J1eHutGG1wmnwjkZCPZEEvplDR3lKaFJCGqjl/DbprqO4FZ39l+b
         ygVGgHtgHsdfHWSEgD7Vj1QKp7JX8pzXwRIDdYRPZHTwRwcWEjh1tGkpwBjXYDKSEFBc
         WFVoWIyHjbx1qF3j8bDKBwMVTI4XTGHU+tMpV7uIkKAy/6jwplP0kRBdzB2KtLAnQAII
         V3pDLYb6rJB8+nt3EIhafeanmBQhPnPost9Nf1qBB2KioHwquetySbqEj6qwWoO9Y1OI
         640Q==
X-Forwarded-Encrypted: i=1; AL+hErGHaXchztbKjJiW3iawUK2R/76VP2MXIJZYE5/vyoFPV9JO2glRvejJ5K2pFGS4UneFYx6uZUfaLodoZ8/ILZXb7t8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8qdjXhNahuOlhYjhaCydgdkE5j28BDdeCXTPcz8JdZQ/bK+g34
	tWLBWjPdOD0sax9xwddW17zHcf5QsJKPuUx0cJCpSRA3UCZ/oMQIIcJwK7erhR+slbgOxuVKMPW
	BHMsGusX+RvrBX29Ep/J23TJpCpursm0=
X-Gm-Gg: AZFdTZdTpwPgMPBLS3lRJB/JK8xh9vlnQ7wvV4mfqTC4DYZ0Zv29KnIlCNzTs60GEo8
	vOfzKVEBKPHjOhFKfHYJ/Y6zM5dh/at9q/wCtLh4Nww0uRDTCGuPwZKWjeLDOTMfw7JYqB+b5MF
	WRAatwQ72rqwuXd4WMWN3DvXcczqvdvVaQ/k8o41R63umVVHIkhrahOh1S388zwEDJ+FzyCtHTR
	wVWj0J/Bgdvg6x8LIxS3oVPp2GVXIR+iBNF06AuFiZVstwxIJu//6o6AQjgus/JYqmr3pMM+dPS
	KVUPvaFF8HKTCYXwkoEyOvnef+Q/S0TsD5VHy56WidG0MdRG0oU7exYY06mt9JlshDLh/uuyOKd
	jfZiizqimrMxt2P/E/MjJB8+02G9sfHjQZYP10P6Fxi2CFxFOrMAXia+uWD2UuP7O5HVsaGQd+e
	IKtyfW0BRFsycbyiw=
X-Received: by 2002:a17:907:2d91:b0:c51:982e:28bf with SMTP id
 a640c23a62f3a-c51982e29d1mr2064271166b.40.1796230144456; Wed, 02 Dec 2026
 08:49:04 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201042523.444837-2-bestswngs@gmail.com> <20261201163652.61db0e63@gandalf.local.home>
In-Reply-To: <20261201163652.61db0e63@gandalf.local.home>
From: Weiming Shi <bestswngs@gmail.com>
Date: Wed, 2 Dec 2026 08:48:28 -0800
X-Gm-Features: Aa3M54oukJXHy7AuALqvvz07X5Hn6AZIhTny-HjHBzefgL_TgVqVV836nLJ_P0c
Message-ID: <CANgPUi3n5KwTaR58aTZhSdGrVLVAUKGN1ovF51_W59fcYGQKYQ@mail.gmail.com>
Subject: Re: [PATCH v3] ftrace: Finish removing subops after a hash update failure
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, co+bba0c6b49150bef3@bugs.sh, 
	Xiang Mei <xmei5@asu.edu>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Steven Rostedt <rostedt@goodmis.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=881=E6=
=97=A5=E5=91=A8=E4=BA=8C 13:36=E5=86=99=E9=81=93=EF=BC=9A
>
> On Mon, 30 Nov 2026 20:25:24 -0800
> Weiming Shi <bestswngs@gmail.com> wrote:
>
> > When other graph operations remain, ftrace_shutdown_subops() removes a
> > subop from the manager list before rebuilding the manager hashes. This
> > non-final hash update only fails on an allocation failure (-ENOMEM) in
> > rebuild_hashes() or ftrace_update_ops(). If rebuild_hashes() fails, the
> > subop remains off the list with FTRACE_OPS_FL_ENABLED and
> > FTRACE_OPS_FL_SUBOP still set. If ftrace_update_ops() fails, it adds
> > the subop back to the list without clearing those flags.
> >
> > unregister_ftrace_graph() has already removed the operation from
> > fgraph_array[] in both cases. In the fprobe path, ftrace_free_filter()
> > then warns and returns because FTRACE_OPS_FL_ENABLED is still set, whil=
e
> > __fprobe_graph_unregister() clears fprobe_graph_registered. A later
> > registration follows the stale FTRACE_OPS_FL_SUBOP state into an empty
> > manager list. rebuild_hashes() leaves its output pointers uninitialized
> > for an empty list, so ops_equal() dereferences one of them and crashes.
>
> I'm assuming the above is directly from AI output. AI sucks at making
> readable change logs. Can you please reword this to be readable by humans=
?
> Feel free to write it somewhere in your native language and have AI
> translate that. I'm sure that would be much easier to read than the above
> text.
>
> >
> > The reproducer hits this by enabling function_graph with a filter on
> > tcp_v4_connect and a return fprobe on udp_sendmsg, then using failslab
> > fault injection to force -ENOMEM in ftrace_shutdown_subops() while
> > disabling the fprobe. Updating the remaining tracer filter to
> > udp_sendmsg, trying to re-enable the fprobe (failing with -EBUSY),
> > disabling function_graph, and enabling the fprobe again crashes in
> > ops_equal().
>
> The above should show the actual commands used. Not a run-on sentence of =
a
> description. Again, that's very hard to read.
> >
> > Finish non-final subop removal on both -ENOMEM paths by clearing the
> > ENABLED and SUBOP flags and managed pointer, and initialize the
> > rebuild_hashes() outputs to EMPTY_HASH so an empty list is safe. Since
> > the old manager hashes may still include functions needed only by the
> > removed subop, keep direct graph calls disabled on an update failure so
> > each remaining subop filter is checked; restore direct calls after a
> > successful reduction to one graph operation or on a new first
> > registration.
> >
> > Completing removal also lets callers free the subop filter even after a
> > hash update failure, while graph callbacks that entered before removal
> > may still use the operation or its filter with preemption disabled. Spl=
it
> > unregister_ftrace_graph() into removal and synchronize_rcu() wait
> > helpers, and clear saved_func only after that grace period. Keep the
> > public API synchronous, and in fprobe remove the graph operation
> > synchronously while deferring the wait and filter free to a worker that
> > is flushed before reuse.
>
> The above also needs to be reworked to something that humans can read and
> not directly from an AI (unless its a translation of something you wrote)=
.
>
> Thanks,
>
> -- Steve
>
> >
> > Oops: general protection fault, probably for non-canonical address
> > 0xdffffc0000000802: 0000 [#1] SMP KASAN NOPTI KASAN: probably
> > user-memory-access in range [0x0000000000004010-0x0000000000004017] RIP=
:
> > 0010:ops_equal (kernel/trace/trace.h:1011 kernel/trace/ftrace.c:3416)
> > Call Trace: ftrace_update_ops (kernel/trace/ftrace.c:3464)
> >  ftrace_hash_move_and_update_subops.isra.0 (kernel/trace/ftrace.c:3795)
> >  ftrace_hash_move_and_update_ops (kernel/trace/ftrace.c:5096)
> >  ftrace_set_hash (kernel/trace/ftrace.c:6007)
> >  ftrace_set_filter_ips (kernel/trace/ftrace.c:6021
> > kernel/trace/ftrace.c:6770) register_fprobe_ips
> > (kernel/trace/fprobe.c:290 kernel/trace/fprobe.c:1020) register_fprobe
> > (kernel/trace/fprobe.c:979) __register_trace_fprobe.part.0
> > (kernel/trace/trace_fprobe.c:838) enable_trace_fprobe
> > (kernel/trace/trace_fprobe.c:823 kernel/trace/trace_fprobe.c:1483)
> > fprobe_register (kernel/trace/trace_fprobe.c:1553)
> > __ftrace_event_enable_disable (kernel/trace/trace_events.c:913)
> > event_enable_write (kernel/trace/trace_events.c:943
> > kernel/trace/trace_events.c:1995) vfs_write (fs/read_write.c:665)
> > ksys_write (fs/read_write.c:719) do_syscall_64
> > (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
> > entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121) Kernel
> > panic - not syncing: Fatal exception
> >
> > Fixes: 0ae6b8ce200d ("ftrace: Fix accounting of subop hashes")
> > Reported-by: <co+bba0c6b49150bef3@bugs.sh>
> > Assisted-by: LLM
> > Signed-off-by: Weiming Shi <bestswngs@gmail.com>
> > ---
Hi ,

Thanks for your review. I will rewrite the commit message in v4.

Best regards,
Weiming
