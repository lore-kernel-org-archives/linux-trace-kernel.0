Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399507;
	b=Id4WCZHyJKruEp48LbOETcFWMklrANN0w2olG5ojo10Xdj09y6aCsbQhOOwKHi5SXE6D
	 2SncfbA4b2ucuENsPyGZJ7f9a/zQnpTFLQF4rwVP04nqHs1bBUdCV7G6eMfOhl9YXT/Zk
	 lSS3nClJe+xtdEKGrMWa47gLeGKXM0eVYbLnqoInEP/NN+SV2XweYwmzs6s8mtyiHXIrE
	 E0Jo034cQpO563Vh2OGAafsqKNIcwKj3fouFeqp7OCGW0eX8AzC0h/tJE961HL4DeqQbg
	 fA9KTgXxlg6YnNYstdZ2jvaJLsYJoqC7GSPArFYRGgPaFq+Y207hLbts623bQ4Y//cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sXUOA0qyB1Zo7PYKrgfh77cbqCaXZz2488xGtyAxRbw=;
	b=c7EuISgEPy0KiELQLEz0XbEKvlSV/2eWA/7BxhfHHRP8d9IZkDsUOAlXlxqPRTjzCFoA
	 WKYKwys8Q17di+0VLCV61NKAGkZg50CSIV707Dy8lqT0rGVrRAz4J7pWFMFg5LjLC3h/J
	 TcS2KrH0Uty9gfAlQqGhJ1TFq0DQgIomrRhLhoqluhs82ueao8NHTEESuG7gQlBBKvJaS
	 6pNKCCvD3pGdOecfMvZ7Cw5hX3kvVgiClLMY2zVEHf/oPyAEkvb5YGB+9B3m8cZOwMn3q
	 6ckvRzcpODatOg6rAd7N9llJUEjtHO8y0+RkRyUwDWSmD1lekKUdikuMsWztRm0KmpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="x/mB8Is0";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81111606A32C
	for <linux-trace-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:51:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81111606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x/mB8Is0
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so8976355e9.3
        for <linux-trace-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:51:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796399506; x=1797004306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sXUOA0qyB1Zo7PYKrgfh77cbqCaXZz2488xGtyAxRbw=;
        b=x/mB8Is0Qhtu4sbsIrM3hOw0Dva2EjAmraTcuEdrsmsrzI9T92l8ynTfFm3dApxJDK
         WBOhhrwtY3+IvA9xdPjRHWzNSMVLEN+qG5E343d4eGXTW3qHcl8gzkbjTo64bfZDPfuh
         RD4+/3zwIxf1C4SEEZk7hoIgGGYGhU4LJ2YDIl9EeLArjcYhXw/9VUJGtDph2OZFpJng
         loENhblFOpHTd6Uf+6S9OGAL4KmJgNQ6AZh9DlhzvZ/xSq97TrrBXs0NFy6KdbnMxuV0
         ak+tX8qfo6fP923CLQdBxA9zjxEfZz9ZdtoIqNwegiXOHxffQHg3JwlufEgdSxdpbrF8
         v9qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399506; x=1797004306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sXUOA0qyB1Zo7PYKrgfh77cbqCaXZz2488xGtyAxRbw=;
        b=eqGuIAfb1rvnAdtfZhNb+58t1DEMuZHrSPD48L2Xxkej8qlrZ8ZXPkVpFYCZioONlh
         gjRKoavOEAB412qmvIbJwxqHnKSvMLO6l6lOBdUXrmLVbyqVPvdkXuzO2AVA8W07rwDk
         eF9YFYjR2DW+n6670G3KU6OpgkyQOoe4+PJyaETMVquF3JyfZpORSjLV9zHlfvAejZHR
         X2DSBY9CPSUvbyjniA2yP/0niQel1DY4Rl3tx89jXcE0T1zTL7gynq7h4WyD9FIuCtSU
         YnMaS0GZa9tj1Chk2ECpviKb115P7huKG2rQzMwf1zUAYaPGONvYrmqd2GjHgYiQoZqZ
         IWJw==
X-Forwarded-Encrypted: i=1; AL+hErGELAQK7VCLd/+6Ix08Pv19KCX3bdQy9Kkv0WDn7yQvOFYQnMh8oQVTDhzdaLCWFEhWwuklJD65rK82bMzjauNYAGY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/itjO9Cag/V2GcsYNx0IbQDTSOMj+JE7OmAF5Uui6reRm7K2NU
	L3YbIeBU1zCBP1vsRUfV9ynVYCsSxRU0G+YMXJAqTDJMa31aSoLKq/JK
X-Gm-Gg: AZFdTZd2e+bkOz0nEbaG4D5vfIy9IpI6yyrudf73+Poc9hUuZpieTSdvFi7nn+HPZ2d
	hYEivlscjWan6FqLwj9Qw/DVhKykyHcnpuJLimB9QRG7lVvFZiyX/3QaNwiIZtJqyRp4L4Fej/T
	6s1xyjgXtPNCrpIrVEfBKUlzszqd34KYBILYj2IXoVICQD6zcMS60LLEZ73BuJiBcvW0qVeOWPX
	hjVeWJggTQXh8N64mKvyKMed/Wg5oT1//8Ttbjo0Ynabvqlx2deN4kxsXQIP7CGDLEqkZYOqf3r
	SlJq4uAtW8Vxz8+SENHMp7FQ7wV2szmHFf6vqYYnJ69fY9q2L7Bpe3Ni/147OC2PIcHh6aB/c1N
	bG9weDnFaNHUPC+8GYj50JuerKJ/2MTXSgRaDkipyBmE8/jQEr2AUHSXu2wTQ3HE3qAiCcDDmn5
	93YYOduZ2yUVLurOn+omLlWCrgzppH4bWQ7DARyyT3SHeqgUv06YYLkRqd72xqauODWWOhYCWsw
	eClU1blmX99YRXDmUMXFsGIbE896rqL24DSIGQHqnaz9ZnQ5FdwIysvAzB+n5v+JpqOSEKf+nD6
	5myur217K7aWwu7E/CPU7pfPunpaE+t3LLOEgcQJQ0TMQq/rHU8gifCQYl3lAuQrBCLJ3n+CVap
	m
X-Received: by 2002:a05:600c:1d0d:b0:4bb:5c97:f4b1 with SMTP id 5b1f17b1804b1-4bbeb8e0cb7mr52511615e9.24.1796399505833;
        Fri, 04 Dec 2026 07:51:45 -0800 (PST)
Received: from andreayoga.wind3.hub ([31.189.39.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6fb7casm39406875e9.4.2026.12.04.07.51.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:51:45 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH 0/2] tracepoint: Fix stale probe data in system call tracepoints
Date: Fri,  4 Dec 2026 16:51:29 +0100
Message-ID: <20261204155131.24670-1-parri.andrea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <e9de6675-b1b6-438d-81ca-d4310380f80a@efficios.com>
References: <20261204153452.17096-1-parri.andrea@gmail.com> <e9de6675-b1b6-438d-81ca-d4310380f80a@efficios.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, Dec 04, 2026 at 10:41:13AM -0500, Mathieu Desnoyers wrote:
> Why not just fix tp_rcu_cond_sync() to handle the rcu tasks trace
> sychronization which seems to be missing ?

That was my first version: tp_rcu_get_state() also took a polled
snapshot of rcu_tasks_trace_srcu_struct for faultable tracepoints, and
tp_rcu_cond_sync() waited for it if it had not elapsed yet.  It closes
the race, but the wait runs under tracepoints_mutex, and the read-side
sections of the system call tracepoints are not bounded: their probes
can fault in user memory, and sleepable BPF programs can attach there
too.  How long a fault takes is up to whoever backs the memory, a
userfaultfd handler for example.

With a sys_enter_write probe parked in a userfaultfd fault, I disabled
that event and then attached a BPF raw tracepoint to sched_switch.  The
attach blocked until the fault was resolved (it was still blocked after
3 s, on v7.4-rc4):

  __synchronize_srcu+0x92/0xd0
  tracepoint_add_func+0x2b5/0x480
  tracepoint_probe_register_prio_may_exist+0x6d/0xa0
  bpf_raw_tp_link_attach+0x1c2/0x2a0

The snapshots are shared by all tracepoints, so the wait also hits
registrations on unrelated tracepoints such as sched_switch.  Keeping
the Tasks Trace snapshot per tracepoint would avoid that, but a
sys_enter or sys_exit registration could still sleep on the fault with
tracepoints_mutex held, and every other probe registration and
unregistration would queue behind it.

Keeping the iterator for faultable tracepoints removes the need for
that wait, at the cost of an indirect call while the tracepoint has a
single probe.

Thanks,
Andrea
