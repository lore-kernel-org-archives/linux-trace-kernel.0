Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727910;
	b=Gz2feDz0dXRNPi+G/45rwb+NojN7sexEewd3BPakmqdWz7aWzWfJBGrVU4Se0W/xyEhS
	 mJhnGOn5JN69n94uyWjt6fP/oGrTCuCUQi/PHFyMAoLHjVJrph6CgmkSc8dl/FqBebsiW
	 TwBHnnZgRQUDFEEX1BQMAMP7Xgo+SeEpWUFsCINbOl8pYlhbgmlcS86nFVHeSEPyzvMsu
	 ss3syCX2tpnpu4mhho0lgWoZomw8ZDzNLxA1MP1TvfAtyGSQ6WIlH8Ml31BXqjrK2+twM
	 asOuL7yP1ObVFOQg53uO5csJyPjpI4tm3k9yqc+77/T3YyPtOCCEdLBEf7pFEGBBFSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LftT8tHqb+gjn8iQ6bryTLTF83Nb/J7pVRJ9/zjaXuc=;
	b=eEK6B0Jy9rOT+QVC1J1he5i/MZVSHxNuMcDVSOQQHTyQKB6Y6wPsdGL9UEG+Z5wt6UeH
	 2p18DbzRBrfAII9fR5l66mnG5oYZDgQHHP9B1i089iTx/KTs3mGfTyyQ77GQnxV2FnbnZ
	 DCiPKMWBfUJl+nKEQ/a9PMiRkP+JfGkL7siYCf5Li7cLZrOVOydFDENbzOPhT56xCCd3X
	 xA/GaARXcCIY0FJjrfX6fj9cDXHJ1Xn0sakGDb1KulYOjKVGUTvDDwLliDt2ps9NB2o9i
	 PpINWtd2IzVC0BIlzeuGeSYZMnv6ZpRzMVnuzb3ZFxFEdFkYaaEhngc+uu8ku5oh/lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XRKNBPgf;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09659606A31D
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09659606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XRKNBPgf
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so26871935e9.1
        for <linux-trace-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796727908; x=1797332708; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LftT8tHqb+gjn8iQ6bryTLTF83Nb/J7pVRJ9/zjaXuc=;
        b=XRKNBPgfVJLRVUORTSLNAbA8YUSRps+rpfDbwRhNmICFiCTicnZP8yUE5cP0P7n0+q
         OtwHl4O2ko41m24s5QWMoy3UlCcT8E31qRRlOh//oT8ogSfmWL0mjy0YS/QpSSHzwCQq
         MtEvAUcMc64yga6MAphQRHHSlB9zxALUvPGlQEMh+ZRGMqCTHZ5qDerndEVVkTXpn+vp
         +XNXxSr7jHYrpj0gqeI5S8hhy4e1MVGKY+gbUGceuVyu5u8tYhULjZx0PnnQyUd/3Izp
         hiVN8ya6d0c3xMjU+77HCZZw+p7BjAZVL6gaI2qdlsS6qzQHGb0hKUmwKm70Vw63vDmu
         +7jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727908; x=1797332708;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LftT8tHqb+gjn8iQ6bryTLTF83Nb/J7pVRJ9/zjaXuc=;
        b=nw0nv1AwV17HDw/lS7NOkmVJCIQbxPGSBLyCqMmz/QyWtAzst6hviZSBgGel75EHPW
         MmpleoMVC2mchZG1bwd7YyjZf3i4M17OC7JxOfCnXrLUKqoTaHzJl8RlhqxRPJitQP13
         JvSBQIRMe4nWf71E5/qlT5XHDtKtbF339skL/yHtCsGO7r5WErnR3EuEsak4TfZjEpKs
         igkWdiwRzNVpuIlHgchxnrwG11sK5kAH0ceptWQY0xamFtZsWAcra7esXSaZYLPmD7KY
         LEVdwGhu7CKBqTr6r1uFegsI0wHaNA3TssMsPXxafuNUg0Kjgjb8reunCXKP0bgcOSQY
         FIuQ==
X-Forwarded-Encrypted: i=1; AL+hErEYfl6KAAXZ1UDEMWNU83mPI8ytmirEiGK4ImNX3ofveJMMuOI4VNWS+CQ/1vVrNzbNwxkCaFTSDGEhiZFoHcQPhvE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+YZhwTBBKvG672gZXOKERt3dw1TZbMvDjeEUMPx6VkXnAsoZs2
	wvE+4DtrpnmQgpPpBQhhUbynJaPK23KFoSQrZ9kS1B8QTlrcw0TjquAhsDSh/Q==
X-Gm-Gg: AZFdTZcF1xF8qR8+K3KiLewpVRvVzB3BA47MJSDb/fUkl6CyPDYilTVtWdfHisrQRvm
	5hT30u/ltCQ6mTf8LzRjfelyOOU7jY/TH9hEnB+0x8MXlfhvsjGX5G9wf6psGeR0RT+ARv1n3Tm
	WF0MttojgLZoVPpAUyamhwZ7y6qG0UYX0wzqdh9GivzUsV18KOUKUsZ9nCWgcCeHDS0U9cRofEq
	w9ofRU8kQD1/poynEB1NT6s8J/FgjX4zC8ljzPau3dEgbovf2lhAk2j5tEWeMDtUVpiJJafmsG6
	Fnc4s+e90y134QwBaCSORC5FRvsTrRYX/yLm3dKt9EHjVSHnxiCdbG1aacW358FUO0/AKw0oOQO
	rUoIJ4N82jozJuVHTSTkHWqsdoQUCTf2b9ViIs0YoGcpgcI1lXLlYKOR6qHjZ8CJWmUHA9SsofT
	1nLCNywjONkj4VLnV5HSAt5UnQ0WowT7CSCi3pAuHVjlT1W0ezJcjsNRB7gzbQOO5Lqh6aMg13n
	4Lgk6nO2CcPQIZmYm0boIUxiM3va+vTR0+CrPhAaSrDtrfgRro7ITazZNmDYQJE8ewAes141CcR
	xSI/ap4hwMA0LgSUrWwNSk1hFm4a2ppvjt+ETgGDa0nkCPKsh9vYkSPep4hCFpiXILWhULjXBYX
	Y5PSzGJPvkjyz8d/Dhl3KoozZBwE=
X-Received: by 2002:a05:600c:b93:b0:4a6:30c3:1114 with SMTP id 5b1f17b1804b1-4bbeb8d75b3mr291372085e9.12.1796727908139;
        Tue, 08 Dec 2026 03:05:08 -0800 (PST)
Received: from andreayoga.localdomain (ftto-lindb29.fastnet.it. [195.96.196.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c30215sm70186485e9.6.2026.12.08.03.05.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:05:07 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH 0/2] tracepoint: Fix stale probe data in system call tracepoints
Date: Tue,  8 Dec 2026 12:05:00 +0100
Message-ID: <20261208110502.166600-1-parri.andrea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207143031.313818a7@gandalf.local.home>
References: <20261204153452.17096-1-parri.andrea@gmail.com> <e9de6675-b1b6-438d-81ca-d4310380f80a@efficios.com> <20261204155131.24670-1-parri.andrea@gmail.com> <20261207143031.313818a7@gandalf.local.home>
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

On Mon, Dec 07, 2026 at 02:30:31PM -0500, Steven Rostedt wrote:
> On Fri,  4 Dec 2026 16:51:29 +0100
> Andrea Parri <parri.andrea@gmail.com> wrote:
>
> > Keeping the iterator for faultable tracepoints removes the need for
> > that wait, at the cost of an indirect call while the tracepoint has a
> > single probe.
>
> And that's a common case. Tracing system calls is something that can be
> done in production. I would like to see benchmarks on baremetal with the
> latest intel and arm processors with a distro config to see if it's in the
> noise.

I don't have access to bare-metal machines with recent Intel or arm64
processors, so I can't run those benchmarks.

On arm64, static calls are only used with CONFIG_CFI, which GCC does not
support yet, so the series doesn't change the reader path of GCC-built
distro kernels.

Alternatively, the static call can be kept for a single probe: it stays
on the iterator until a call_rcu_tasks_trace() callback queues a work
item that switches it to the probe, unless tp->funcs has changed
meanwhile.  This is close to Mathieu's suggestion, but nothing waits
for Tasks Trace under tracepoints_mutex.  I have a version that passes
the v1 tests; it adds about 70 lines to kernel/tracepoint.c.  Would
you prefer it over v1?

Thanks,
Andrea
