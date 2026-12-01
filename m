Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.221.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796159189;
	b=I4+U2cxE50mIZtNMNRVR+CVR2mekImDog3Sm58xtZYIxyjQKvvM6b6BbAr/ICDU66P1n
	 J6hTIC5B5LIJLS036gtwk05P2e7nHP5wddq3l2pmKdgW+oHZLFB08I9sVonwFUOJTxQ5a
	 5oO4xMq9aZTJGBKSICXxDH1lscDoM28E6WZuLCYLpffpy1/ndnJPKMpFDjg6Ywdi1Jw8p
	 qhxwmcd9gw45W8camYdalsj65E6Gxm85OFsBVW9ZZSPh1L76sieElVCWhWMxXsUlTD8YE
	 36jKw1lOdm+WVL1WdVzJrYd3aevfBxuDkNCTlvdbdAjLzzdNkmwa83zpmZyo/1Qkffg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=B8HEJ1s/U9cTE0lvLyjILhGqvp/ERRRkYynoTiTN+Lc=;
	b=z/zN2WuVd49Mt+u89NZLYc4d/iVBJGRgQDJdNnmdetyDWbIXTwaTII+vSukCIRfMxPDl
	 wfUCY+r9n6dkSOp7u0ocinAC7Sea2ico+k0zp56lywb7dbCi4GBdybW3e1HW5FDQzjFZm
	 gqJGKL2YWkbTFfRALt8nm3qvTurMIilVUv3oZvsxFhNOiUHtNgzFAN4lM/7M4MV6ofuCM
	 zJD8pFJJQvfHqYPv3u6z5wXhBqHQNN0CMwONqqky/ZJ2BxIc3FtLtHe9V+1Qopr/w1M/s
	 Kt0CPsdpey6RrGWNqDhTlKP5HHx53fBusRyb2ouTXZjYx+cjEHU20CYkdp5ZDOhlwMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ijKYHMZS;
	arc=fail smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 252DF606A31A
	for <linux-trace-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 252DF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ijKYHMZS
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so7814900f8f.2
        for <linux-trace-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:06:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796159187; cv=none;
        d=google.com; s=arc-20260327;
        b=drjEtbn6yJa2WlJYg+2KjSJMUnStLkAITirAo41S7LHBeXa4rtcIjDw6cw6kCcIHdT
         vTWNPXsJIoVjw64RqcqseOJbrs/xL0xOaHC82+uFDHb+igV/j5TliYed09ioF43pSm9T
         5fALq7hxaGINxSVG3cdbrHziX65+Rt4QZh1JKOG2U4yIWxCeRfQApder6o6OxKEeMeMo
         x6wDVsH7cG+2Fon4xedKCw7uT8T8xLVSHgqkgWG1swgWpTqE1GSlWu/HhMuU8eW2CjDh
         xzhTjC3kHjTugczha0Jub/z//qYcHk3+KQG4OSPC3+oM7ropMEqvK2K4t6KNjF5jxupn
         o1eA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=B8HEJ1s/U9cTE0lvLyjILhGqvp/ERRRkYynoTiTN+Lc=;
        fh=h/G0U4XTQBx65saPXSEQam55iFxjFCuoOjkAP76vLxo=;
        b=h6xnw4zCWHT5f0jN+HwwYQno2liNl1j31moDlTvAIA8/6t4/zK4DZ8Z/p1xfCDg2Fe
         UlOLscPVtUEzwmxLMioN48boXrs6lXN55vf9s1A9RydYyrkvcxtNXyde/tMLfkDSfUge
         3WCIoB8aubJ/OCrHkcJuqlFMbpXfWd9r915w5vAuiPz971b2IIKedvuyGcSVCNINGwkS
         LSUQ79iQdzd0MEIviLyZH8nZFFZzdztNqaMiimxZ3O0AVL4R77S6vym5zWikUlLdcbhH
         eudZhdUsXQ9F47vEJhrFA24IpWTPhN1MSJyR3dM9W0xfebQx6GcRyCAfPzTmluW/MMRb
         ezRw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796159187; x=1796763987; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B8HEJ1s/U9cTE0lvLyjILhGqvp/ERRRkYynoTiTN+Lc=;
        b=ijKYHMZSKa2w3mr7VDokhI1f1C5G35cln35jXmacRyffp6NLWmGWUbZp6ehlLQh4Qf
         SxU/jaSVUCQRDi/uCNoOnyq2uk7rF1L+ZMkv7P6DU1zonJPhA+yQn7vj3u3krJCM4tOH
         mTGCVw3J/FqWtm+S64rL7a8CIVnBv615HxjlcOa9kI3aFRQQhysx2E5JbxW7XB8Io3/w
         idUQ+WuQ5m9CrLAbUZQjTX0WcGgL4P1wxFJS93p9DF2veVUDq8mkPWAjDt0ttf6LqyQV
         EcEACS8WkshGXvutRZVnQRvr+My34rA8wqDkMiyyd+0BV+TekqsKEARVaYYjTmBU3q8S
         npIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796159187; x=1796763987;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B8HEJ1s/U9cTE0lvLyjILhGqvp/ERRRkYynoTiTN+Lc=;
        b=e12gFSmYrzSZpKq37787YPVh3zcS8BqPq2Sjc8L0D0kSpCB0FeQib0DzXHfc4jqHvt
         1sNBFApC60bSoasLYLcip7jOv7WFD/Mi4eY6YSqta8O9KCCWjA2fY9heuCCCRsJpm5YE
         /D3g+TnXJB090CmozamQzXo2QD5c9GJR9grXFc/4getEaZHWnji+d4ZaDLDDyWQumLxX
         qRL92S7Jxksi7QWi/fflx67G77B+EP3Z0BJrGSgB5St8S1/mnS87h7+L7ZP2XqGf/Iy2
         weXHPgKbsTvVutwbGqBhnuR09uARAO786mCcKXHXXvaLYf63hU43rFufSXXveirhYd84
         tYRQ==
X-Forwarded-Encrypted: i=1; AL+hErFps6keyKrVLAFKWxWp/mhf4fMO5lp8d99pLnM1kNF95a/81ZboT6lqaeQVcWZKuAnMsZ6Blo3vpc+qbfcESClk8ew=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hlVXvSSRiyc2LwnjSOcq800k6drblU++WoubN8pES5QnBqzCB
	h2AqZIrGW4gFdMpH4vDYkJZsSgWYZRQrvfRbN7Eti5UvMCDZKBnLomY5RSj+QARzNgzFJrWbCo9
	Uyq1uzsM9donibjlbMzURBgPr+Wr8B+k=
X-Gm-Gg: AZFdTZdG/o64Os3M70SVJSYnl6FWRJAFe5yrem7riDiFAuNzhhcaBImXIckoviRda54
	IDUMpKqZY1idMuyKI/mLWrnuflySMu9Yv8j1w7IB7aEUAJoMZrptoJDXHe12uq0Npx8lngBmy37
	3JOin98xVPD4LKvnram36SO8L9GehHKI+eHy9KOG6kLtp+BRDa/es0FDNSvhdmZrBA5Daxx1+Kv
	gK8FkYvUdJCc70qGYPr/f0xvwZNo7BwrF3+jliAw6LvleE4hxmLxr/I0+IL5Jn/eBkxBB2fapoZ
	Gfwm5IQiaEn7in/ilULF+K5K387xKaxmZIwDHlEXHidej40Gx2CUFmkqdHylV+xkRQygL+FskH+
	EPcDpUB5qxlMlixd/+qdKd/IJ3yCRI10z7piWmfMD/WVh2VNu4HNxeVdTb+/XuHpn6h9Rzkj6vf
	1zID00OMEFfEH3a1tEbxNDseckooQPZJD6ew==
X-Received: by 2002:a05:600c:64c7:b0:4bb:872a:f500 with SMTP id
 5b1f17b1804b1-4bb887c2697mr749969355e9.3.1796159187356; Tue, 01 Dec 2026
 13:06:27 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117-bpf-preempt-v2-r2-v3-0-586376ec3672@sentinelone.com>
 <DN38312WXPDJ.2KLUTCWSDFL3P@gmail.com> <CAEf4BzavErcSOZhGobqEo68d+2bCnJ8vFxxT_vqb+oQw1j1d7g@mail.gmail.com>
 <DN3X5OIRXSWR.2Y70DWFMPDXQF@gmail.com> <CAEf4BzYxBM3R1s6XDSpN5htzMho4Jp2uBsx9ZBKTPNBvmEffxw@mail.gmail.com>
 <DN4TOVIA1HK7.HEPNDE8WF6HZ@gmail.com>
In-Reply-To: <DN4TOVIA1HK7.HEPNDE8WF6HZ@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Tue, 1 Dec 2026 14:06:14 -0700
X-Gm-Features: Aa3M54rkU81Pk01WqqMoHQbmIQ0ijAp_EzACRrhvcc-_xjXUq0iQpwUE16Mwpso
Message-ID: <CAEf4BzYyX4WVgGtQ6x7rKj2q1SB1exOj3T=TQem24oX+10wwwA@mail.gmail.com>
Subject: Re: [PATCH bpf-next v3 0/4] bpf: Check recursion per task for
 preemptible programs
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: mikeba@sentinelone.com, bpf@vger.kernel.org, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	JP Kobryn <jp.kobryn@linux.dev>, linux-trace-kernel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 8:29=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Wed Nov 25, 2026 at 5:35 AM UTC, Andrii Nakryiko wrote:
> > On Tue, Nov 24, 2026 at 6:00=E2=80=AFPM Alexei Starovoitov
> > <alexei.starovoitov@gmail.com> wrote:
> >>
> >> On Tue, Nov 24, 2026 at 01:47 PM Andrii Nakryiko <andrii.nakryiko@gmai=
l.com> wrote:
> >> >> +       for (ctx =3D old_ctx; ctx; ctx =3D ctx->saved_run_ctx) {
> >> >
> >> > do you mind checking if unlikely() around ctx improves performance?
> >>
> >> Mike,
> >> pls try it on respin.
> >>
> >> > So basically to opt out from this behavior BPF program would need to
> >> > stop using any per-CPU maps and just implement its own poor man's
> >> > per-CPU storage?
> >>
> >> poor mans's per-cpu with bpf_get_smp_processor_id() shouldn't work
> >> as an opt-out. See section 6.
> >
> > it's hard to weed through that verbiage in section 6, are you
> > proposing to mark "needs per-cpu protection" if BPF program is calling
> > bpf_get_smp_processor_id()?
>
> yes, because it fixes real prog (falco).

I see, just wanted to confirm, as bpf_get_smp_processor_id() call
doesn't necessarily mean BPF program implements its own per-CPU
storage.

>
> >>
> >> > And even using SEC(".percpu") would still be detected
> >> > as per-CPU usage, right?
> >>
> >> This one is pretty much brand new, so there is no data to make
> >> a decision. I can see arguments both ways.
> >
> > .percpu is backed by PERCPU_ARRAY, so we don't need any data to say
> > that it will trigger the protection, do we?
>
> I think it's slightly different vs normal percpu-array.
> .percpu is pseudo_map_value
> map is pseudo_map_fd.
> So we can distinguish if we want to.
> What I was trying to say is that .percpu is likely only in Leon's tool.
> So this one is easy to fix is we do _not_ want 'needs_percpu_prot' on it.
> I'm fine whichever way.

both are just variations of using PERCPU ARRAY map, so IMO keeping the
behavior the same would minimize surprises

>
> > Still, choosing between handling all events and having bugs (fixable)
> > of handling per-CPU data in my BPF program, I'll choose the former.
>
> but with the diff I proposed you get both:
> per-cpu maps work and there are no missed events.
>

ok, my bad, I didn't understand that what you propose is to inject
implicit preempt disable/enable instead of per-cpu-based "recursion
protection". Given this is non-sleepable BPF program, preemption
disable is probably not a big deal, agreed.

> > Even if we don't want to make that a default, that's fine, but please
> > at least give me a way to opt out from the kernel's
> > over-protectiveness :) and not using per-cpu maps is not a way to opt
>
> I don't follow what opt-out you're asking about.
> Out of implicit preempt disable when you're using per-cpu array?
> Why? How does it hurt your prog?

see above, I thought you still want to keep per-cpu-based recursion
protection for those cases, not just disable/enable preemption. In
that case yep, I don't think opt-out is warranted

>
> > out, it has its valid uses even with preemption. Think about simple
> > per-CPU stats/counters updated with atomic operations and aggregated
>
> wait what? per-cpu _with_ atomic? who does that?

you have userspace that can at any random time collect data across all
CPUs with no synchronization, so why not atomic? Also, uncontended
atomic isn't expensive and there is no cache line bouncing (most of
the time).

> bpf gained _local_ atomic just weeks ago.
> per-cpu with full strong atomic is odd. Why would anyone use that?
> The only case I can think of is nmi-safe-counters.

this as well, think about generic tool like bpftrace/wprof/whatnot
which can run arbitrary kprobe/tracepoint, you can't ever be sure if
it will run in NMI context. but anyways, I think my ask for opt-out
was based on not understanding that you just want to disable
preemption, so ignore me

> When we introduced per-cpu maps 10+ years ago the use case was
> packet bytes and count, so that bpf prog can do
> map_val->pkt_cnt++; map_val->pkt_bytes++;
> and that's what everyone was doing since then.
> combination of migrate_disable and preempt=3Dlazy broke that accounting
> pattern, so implicit preempt_disable unbreaks them.
>

yep
