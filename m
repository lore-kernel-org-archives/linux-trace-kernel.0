Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123290;
	b=iY0vX6epW1XjeQUohSydLEzuzDe1RH/eGtbn6rG88hmNNyoxPxwfOabn0UYI3s5mbpB0
	 o5qkfrn7zKLoZXMI8dwUUHY4/ixEwW5zJVB63DkDNf1zdOC+02zOhg33p2dn2qOTqH/Bc
	 M9S/YISdMeQeUre8noNybF7u1HsWtCP3T8aCCX851+0x+r89EJBw5h243i8jeAaUmBqK/
	 N8CTyICWBpdCxaUt+SI7D+MlqS2K7kgw+ctAQO3Q27TgvvNo6o3f1wtlxuzODqEWj8fI+
	 Ew2CwC/+W7Pe3SIiNJ+y/LtgDKpPZm44YoIoxhXT1bltuz986lM9i0CcYd7a6s4UPHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123290;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=xa+BzdYbayDqrrbhSVIqhi1A1ZvjkosXHoGLdTmtAH4=;
	b=YUMxYUphym9KuIoBCTrKA1We/OqiDjapwF/wqgYAAO54+K6+ORUbGnJv+64+JokA8tmn
	 50WGbnOtstO5MzIGdj/zDsgHkjl41e1UDLP+YomDQWXDOe/uyVQGjSLeUIziKBVE9y7GQ
	 G/br103lNyZsLH8yrMAGPZFK+tP+siovyV6Ey/47PxUCwKXPvr69RmQwZHzSq1lEibBdj
	 2k8Zor3/nyTLh31aBHWJ/cnhGanrdY2QhyPYnZRAkD33euXd1gTMeiKYsgdTMUQMH8sMy
	 gf1ZtJ9oU+7BoRGBp8Fv2jiuBKdDozMklq6EUn5qMltbe425ToYPu4wFIlRrhpdGrLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aXcO50Jo;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56EBB606A320
	for <linux-trace-kernel@vger.kernel.org>; Tue,  1 Dec 2026 11:08:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56EBB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aXcO50Jo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796123288;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xa+BzdYbayDqrrbhSVIqhi1A1ZvjkosXHoGLdTmtAH4=;
	b=aXcO50Jo9H1pj4Vjs3h8gCT/jCCOM0HzeLVMX0kmpj/U7O8AErHl/ZtpxqTHhNLazYE/8Z
	aFiQ1MwWKxeZdtUnPZgqJjrOwIKbDSi0kRpBRTneYF5isyxy5IAOxzRcd09YAN/YKth6wX
	fhFgA6nwlrkmCMn8JBLK7zgv84E2BjM=
X-MC-Rep: binary re single
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com
 [209.85.210.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-584-EQ5mYLkOMomxhFBRzqSbTA-1; Tue, 1 Dec 2026 11:08:06 +0000
X-MC-Unique: EQ5mYLkOMomxhFBRzqSbTA-1
X-Mimecast-MFC-AGG-ID: EQ5mYLkOMomxhFBRzqSbTA_1796123286
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b203b0c139so8168690b3a.2
        for <linux-trace-kernel@vger.kernel.org>; Tue, 01 Dec 2026 03:08:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123286; x=1796728086;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xa+BzdYbayDqrrbhSVIqhi1A1ZvjkosXHoGLdTmtAH4=;
        b=O0fVQFWNxtR6bf+f36r9EssrDxZwj/hOs49mRPRmSn/tlSny+kobz5gQYYjJvOLo1k
         xYDCiuKZsgCSiFt/aRlMauJaZ5IIN164JSbMpp5rZi7aMui7gHNlpBPLCASAM+m39hr/
         i7YPKZiwWB7oQtKFSfu/qEgsGtwpTk3hEEWJVc4UcgwwfqP9O0zEOpNDxDPXUH3DFuBd
         Ki0mxw2jNr0hWOiidpcAgJZRfMeQxzpTGb5ioc8UDA78M0kfD1wNB6uyvLEGpAY3yOgF
         miBMlTcURtltupnMLM3ZJcGebo1gAIjII7Z2lQCS0uufFjD91S0vzMJNszx/+OoCismN
         0C2A==
X-Forwarded-Encrypted: i=1; AL+hErGfbqiE+qgpX0FqLlmQQjbNVcGooCcy3MdjEtF3wP/uqmmQuV/oj20XxxbGXZV3Pwq2+VMW85kzdGZVRDf/7ac86zc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3kj95i2mDOiDcfDn7krPYZLyYXshNoSWi6IXN/R0vR8ov6EnJ
	j6pzuiMOQsTQQpGZGOSRX/UGQrQGI0pnKoScTNHEJjDH1Wv+hSB2khRrlaGfos2tpeugJ0fHZQ2
	yKg9EPo2RLl1Pfv0x4ssnRa8N4xXFtZZ0lbQIw1RboY0C2g54KUB1goE9yed1AArWfMq6ucK9LU
	OWYj40A2shSIej+PG+py4mpVng5EdJKI33BCk0MS8Ptq6S8PD+
X-Gm-Gg: AZFdTZdkst9/0ENRrSwwtVvoZ7nGDyWF+wR8+z4Dus590/NqOp8jKBPtL3bpR23WLLq
	m4kN77+U4kbv/4xH6iCi9IYmWY4pqcMuVdIxCBpv0/Sycs04MZ6dOOlnJQGNIgsC1uc0xPRis/D
	5agO5lL9F+NNusvLsysIFeJgPKNzJ3iJnX5gOr+uw2gBEyGnMFAgj8+XPD
X-Received: by 2002:a05:6a00:600a:b0:8b6:594d:7031 with SMTP id d2e1a72fcca58-8c87d51edf1mr36696881b3a.59.1796123285720;
        Tue, 01 Dec 2026 03:08:05 -0800 (PST)
X-Received: by 2002:a05:6a00:600a:b0:8b6:594d:7031 with SMTP id
 d2e1a72fcca58-8c87d51edf1mr36696853b3a.59.1796123285221; Tue, 01 Dec 2026
 03:08:05 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126130004.127155-1-gmonaco@redhat.com> <20261126130004.127155-6-gmonaco@redhat.com>
 <DN6DWMLNI044.39KJNBB9RWCQY@gmail.com> <091bc888a43c8b690df49bdc2292dbbd967bdd91.camel@redhat.com>
 <DN94VGIZQ06L.7HW6JYIMAWZF@gmail.com>
In-Reply-To: <DN94VGIZQ06L.7HW6JYIMAWZF@gmail.com>
From: Tomas Glozar <tglozar@redhat.com>
Date: Tue, 1 Dec 2026 12:07:54 +0100
X-Gm-Features: Aa3M54rh_LP3bQ7v8d3l2W2bC5u4yOVEnNxzzzBqyNS1M-_hSyIFYPXmA6sBaJM
Message-ID: <CAP4=nvRWBc+YfzEPDYAvcTkyRq5nLbNGfs1dkq0e=UfiDDdwFA@mail.gmail.com>
Subject: Re: [PATCH v3 05/18] rv: Add generic monitor event tracepoints and
 BPF kfuncs
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Gabriele Monaco <gmonaco@redhat.com>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Nam Cao <namcao@linutronix.de>, Wen Yang <wen.yang@linux.dev>, 
	Tobias Schaffner <tobias.schaffner@siemens.com>, Viktor Malik <vmalik@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, John Ogness <john.ogness@linutronix.de>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: fC0gNW8athUFCduISAPSXMn94JzxZOS0-WrPWRiD8a8_1796123286
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 6:06=E2=80=AFAM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Mon, Nov 30, 2026 at 02:56 AM Gabriele Monaco <gmonaco@redhat.com> wro=
te:
> > Especially the events channel has the potential to flood other bpf_prin=
tk
> > readers, I'm not sure whether that's acceptable.
> >
> > We can apply filters for rv, but then any other user interested in bpf_=
printk
> > would need to filter rv out.
>
> Well, yes, but one filter drops them for all trace_pipe readers:
>
>   cd /sys/kernel/tracing/events/bpf_trace/bpf_trace_printk
>   echo '!(bpf_string ~ "rv: *")' > filter
>
> trivial thing, so I really don't get the idea of introducing extra kfuncs
> to behave like printk-s.
>

ftrace filters are instance-local, non-global instances are unaffected by t=
hat:

    [root@cs9 tracing]# echo 'pid > 1000' > events/sched/sched_wakeup/filte=
r
    [root@cs9 tracing]# echo 1 > events/sched/sched_wakeup/enable;
sleep 5; echo 0 > events/sched/sched_wakeup/enable; head -n20 trace
                htop-54386   [000] d.L.4.. 358269.229286:
sched_wakeup: comm=3Dkworker/u16:2 pid=3D54396 prio=3D120 target_cpu=3D000
    kworker/u16:2-54396   [000] d...311 358269.229291: sched_wakeup:
comm=3Dsshd-session pid=3D5653 prio=3D120 target_cpu=3D000
                htop-54386   [000] d.L.4.. 358269.229304:
sched_wakeup: comm=3Dsshd-session pid=3D5653 prio=3D120 target_cpu=3D000
                htop-54386   [000] d.L.4.. 358269.229340:
sched_wakeup: comm=3Dkworker/u16:2 pid=3D54396 prio=3D120 target_cpu=3D000
    kworker/u16:2-54396   [000] d...311 358269.229341: sched_wakeup:
comm=3Dsshd-session pid=3D5653 prio=3D120 target_cpu=3D000
                htop-54386   [000] d.L.4.. 358269.229344:
sched_wakeup: comm=3Dsshd-session pid=3D5653 prio=3D120 target_cpu=3D000
    [root@cs9 tracing]# mkdir instances/new
    [root@cs9 tracing]# echo 1 >
instances/new/events/sched/sched_wakeup/enable; sleep 5; echo 0 >
instances/new/events/sched/sched_wakeup/enable; head -n20
instances/new/trace
   ...
                bash-54314   [000] dn.h6.. 358299.447640:
sched_wakeup: comm=3Dirq_work/0 pid=3D24 prio=3D98 target_cpu=3D000
        irq_work/0-24      [000] d...311 358299.447646: sched_wakeup:
comm=3Dtuned pid=3D1447 prio=3D120 target_cpu=3D000
                sudo-54311   [000] d.L.4.. 358299.447699:
sched_wakeup: comm=3Dkworker/u16:0 pid=3D54147 prio=3D120 target_cpu=3D000
    kworker/u16:0-54147   [000] d...311 358299.447700: sched_wakeup:
comm=3Dsshd-session pid=3D5726 prio=3D120 target_cpu=3D000
            sleep-54433   [000] dn.h3.. 358299.447932: sched_wakeup:
comm=3Dirq/54-virtio1- pid=3D474 prio=3D49 target_cpu=3D000
            sleep-54433   [000] dn.h6.. 358299.448000: sched_wakeup:
comm=3Dirq_work/0 pid=3D24 prio=3D98 target_cpu=3D000

So this works only for trace_pipe readers on the same instance; if we
want to filter bpf_trace_printk globally, rv has to set the filter in
all instances, including watching newly created ones during the
monitoring, as instances do not inherit filters from the global
instance. I don't think that would be practically feasible: it would
be racy, and the user of the instance might want its own
bpf_trace_printk filter, conflicting with the one needed to filter out
rv.

> [cut]


Tomas
