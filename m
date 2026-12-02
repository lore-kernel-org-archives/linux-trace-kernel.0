Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796232559;
	b=dyOi85jbfo8n75mx2HzqNKSTNsAR/i/ujAj4KUY95nTvqD6P1EFZCBuLCr99PU++hoNL
	 F5+SdTTRcKZXecme9gaCau3aBoYW2QtcF7b8sFxmt9BFOVALEcW0sLQk2RVXIaVwCTmuJ
	 hJEUVq/Dv4LC+Ie+/sY5gOuWuIPAksL2efewBf2FzYRS9Xav0ediP2/KkO1XCYEd/Sfl9
	 m8IQUo0Bwq6GQXyUadWJcde4akbToa7S7MbwdmQSUuFD05ESaruHu9uchi2AdsxpmfuS8
	 hbjqXItocIVh+UWapXPc72nItIZnZnqUYUOG+zkE+ZTzi0sXK0N2h9wBSDpS1vA5qiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lyio50k5/lQ0BMBOrsyU/5zv5pUgQX9/MIwkBN7u+5k=;
	b=jTTAF4DglDFYfxBp0hH6T724HoljhXM9gEJt4RVh3YTnFcZuzy7TfWiabkLDHlpkMyUR
	 4maAZLOIVbTkYIo8JrEPfOK3FY8Y4f3TfvQwj7UU8jiQpmzuXNk4yji/NW3dhbU4l132K
	 G+cmi2unY+zrBceMXmvoH/5urJHbTxyRLNK8vPr7PdayR0QzXVdnJVIHlxUuztHbM4ulA
	 sh6n8UuDobjQKxPsOPwmNEtZ6bgvaaka6zJSntqy348Mz8XsY4h6/L692aesw503xOILJ
	 a2tKbDASFIo9wBOZFIskMeK91XfMJcpzYY1Cn7d2ZuzwOCNTjBZU+U6ELjTnWdw68Fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0GpbUUtS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D3B5606A338
	for <linux-trace-kernel@vger.kernel.org>; Wed,  2 Dec 2026 17:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D3B5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0GpbUUtS
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so119712145e9.2
        for <linux-trace-kernel@vger.kernel.org>; Wed, 02 Dec 2026 09:29:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796232558; cv=none;
        d=google.com; s=arc-20260327;
        b=SpiJpRtASM+oBQ4yhHqiFTFAIjXcYDIWh4wNbb6X9m/RpODhYtmesngfziJHV6QNB0
         oX7XsvY1kMg9tKq+A6XmYTb+jxE1mHrndstsaUF4y9mwijTtFDG10CenGQw6d4hH2iKR
         BJNIoJakzFinHyh6OGkHBemUzr7ZWWqC9MtLeZWic5ez2wP63uYHFsih8gTjTS8IdHN1
         zpr2/eZ7RqmVD+IVBnpU0kc8hHVOt44TmN1tchgTcv4ya+kgAJ+dLIuxkPkoM+EEwW4j
         Gy8J1GmnV7uyEkKJIuAZat4m7UkVx3KTzKT3KM8gvcKpJC1HzKqmr/B+NE2oyn1Inl/s
         ywyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lyio50k5/lQ0BMBOrsyU/5zv5pUgQX9/MIwkBN7u+5k=;
        fh=iPuHCOCCucEE0+YfdAEPHf8qj1lkYibSrUlNafO70Xs=;
        b=J45EJT0hcZAor47g/E4VlieHAy9FslQ6wb13L0eGkxFTSEZ5P9yOTRJA9vdcr8Uovq
         ZtXieEjWWfOR9NqzOCCPCsyeOclLNoUmzBeBZ3WhItq2ZFkBAavixWwO2pOdOOuu3+PC
         QBlhdBa4jvzj10Vd1kleEkwBQdyAM/qwAwyHdvHhD/D/B4n6XI3sHqOp2yL1DXFKD2TH
         5Mzivse2qAwsHlY5bpVvztTP16ePKuuAMBwDAi9wVrV/s2ZcvqjEL8cdsLNBS3bGcbfb
         j3+lmNZWG17ZTaxa+6F8ti01ChJbgbJUwK2fyU+xja9vr00pEMnV3xTkAlDRcreXoeqc
         oLJw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796232558; x=1796837358; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lyio50k5/lQ0BMBOrsyU/5zv5pUgQX9/MIwkBN7u+5k=;
        b=0GpbUUtS0apjQGDSPBYrHzrhIC2J6OH3QLJx0wBg8eSGitmeC0qF4nDyedXedxRoA3
         0RylEyJXLsd053OOuM/rXVEg5Sgdud9xf5A+qysDp+yj4icX/63u280VoGUG4FU/5U3b
         ixD5scNlOQfj3ZFGv0jtyyCx96UVvggD8lnxlCoyOIBnQh+U+FXTv9ohBVwtNldsALxJ
         GUn1bMVgIA6asBthAevVs6IFIgBGZjAdYSzW82mOKTkJmyAV0zIcN0p+SAunn7Wlz/Ef
         icHnf/PMLanLrTEqmZO1lJLloL+zXWncL4CJs3ItME5wIjffHFZNnMko24j3DCSZcqZX
         enAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796232558; x=1796837358;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lyio50k5/lQ0BMBOrsyU/5zv5pUgQX9/MIwkBN7u+5k=;
        b=v9RBzBEX2xG7MRC2D9acm3cfgnL507AslxsyNawoDiVEBfnIUpalrjqlgh+TPb5Y9R
         UqfVNjTzJv0Cl7LJFerNIeCX4fy4E8AEYGtU4Mq9/tXjfxB1GY1Ff33wBnG7GrU5zvZZ
         eZz9CEFX2+zmdPkng1PvcFA+l1tM70RFgahl/JHzFQuDK0SWO1I4XCN77N8FKd+nwVI+
         BcOztgfxZqBhRTMHfr+n721cwY8geHdSJ3iNLqEyc5ZilxnIcVzfpXCDIuc4kmd6dPAw
         uQ7iePpjHWlw8wjtzo1KlTcSW1QT8Pmj6TkFDB39KNO+9EV+TSn2JnBIlqinDZFcwK0U
         e5Sw==
X-Forwarded-Encrypted: i=1; AL+hErH2P4yqqsXXtRLoX9u2lvkNX7vte6fgBZiXkdLLPs1QEMB9WsniosNiNNR1VOvBsS3M9Hfdc+r85cuzfu3jiv0wImA=@vger.kernel.org
X-Gm-Message-State: APuU4Z95/FzO0JAyFy/K17if0yzmlFYVYswdHGI6BGlJebtl0k6RgzDs
	RLruKGmyZymfVepKIXDxWUv8AEeXtnAmsf4dXa2ZeFcttT8vggRWWsLuXNJOlHZGiVzDxiww+os
	LllCKcQs5JHYb2LON46tMEWA3KO9mtCA=
X-Gm-Gg: AZFdTZcuBMgqQWOePObbdItGhSyaxgP9veTR5v2o3u25sMNMZbG10KJLF10fYUwtpwA
	mOg4iEvu6i5uYXrAO6TKC3cbdve6xJRXYFbUlJfS6s2j6ohj8PmaDaMe17a6w9zOQDp/iuzVrGP
	4OH3ajwfkWM9MvAbkzGVwhv4NL/KKWpNsO2O9LUQHk/1YKX+/Q9ROkLPpgjnHwq3CCpqHfQFoiK
	zPV/DwglBb1Ha2Ki5iZiMAY5kTJvdTaMTJStceJvdT5BnHjoRJhA2maN3r6cHFNonnENTKeJc4e
	X2+GoUoqymrQAM/+JpL+3VC1JZpNBMrQjltljYAgc4nKZKCmzEgMWMbnZ5xdQ+lEFGjryEPXpV3
	6MYxUg9ew/oxyQpMXmsJhcaKKJKiVMPklcx9/T/J3z9nff+9UM0mntcmA3JlA1s59JtBmf58rpZ
	UxXUMEtVGgjBpv6CQI0J7ELH2kIEKFT68taA==
X-Received: by 2002:a05:600c:1911:b0:4a1:7c56:d4e2 with SMTP id
 5b1f17b1804b1-4bb8880cf84mr829346725e9.16.1796232557457; Wed, 02 Dec 2026
 09:29:17 -0800 (PST)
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
 <DN3X5OIRXSWR.2Y70DWFMPDXQF@gmail.com>
In-Reply-To: <DN3X5OIRXSWR.2Y70DWFMPDXQF@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Wed, 2 Dec 2026 10:29:06 -0700
X-Gm-Features: Aa3M54oB36u53Vz_MV6p8bT9gcNgoqx3tSSGcMf65Y73pPWsb-z62ZlOR4E_Q4k
Message-ID: <CAEf4Bza2on4t-L8KnbK0hr5HjRgTJOZxnBY-roD+DMWJHzxOyw@mail.gmail.com>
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

On Tue, Nov 24, 2026 at 7:00=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Tue, Nov 24, 2026 at 01:47 PM Andrii Nakryiko <andrii.nakryiko@gmail.c=
om> wrote:
> >> +       for (ctx =3D old_ctx; ctx; ctx =3D ctx->saved_run_ctx) {
> >
> > do you mind checking if unlikely() around ctx improves performance?
>
> Mike,
> pls try it on respin.
>
> > So basically to opt out from this behavior BPF program would need to
> > stop using any per-CPU maps and just implement its own poor man's
> > per-CPU storage?
>
> poor mans's per-cpu with bpf_get_smp_processor_id() shouldn't work
> as an opt-out. See section 6.
>
> > And even using SEC(".percpu") would still be detected
> > as per-CPU usage, right?
>
> This one is pretty much brand new, so there is no data to make
> a decision. I can see arguments both ways.
>
> > Should we give a way to opt-out of this protection explicitly while
> > still using per-CPU maps?
>
> After looking at the data, I think we shouldn't allow it.
>
> An opt-out is for a prog that protects its per-cpu data on its own.
> In the v1 thread your example was stack_trace_scratch in wprof.
> It doesn't work. wprof is broken today, without this series.
> An event gets args or a stack of another task. wprof 8dd41e18 on
> bpf-next, corrupt events / all events:
>
>   -U                             what's wrong  lazy      full
>   -----------------------------  ------------  --------  ---------
>   u:func (arg:0, arg:1:str)      args          1928/16M  9111/17M
>   u:func (..., stack)            stack         683/15M   3419/15M
>   raw_tp:sys_enter (arg:id) and  args          3491/48M  16673/44M
>   tp:syscalls:sys_enter_openat
>
> utrace_scratch has no protection.

now it is with the work I mention below

> stack_trace_cur handles nesting, but not preemption:
>
>   task A                task B                task C
>   idx 0, st_cnt =3D 1
>   preempted
>                         idx 1, st_cnt =3D 2
>                         preempted
>   put, st_cnt =3D 1
>                                               idx 1    <- slot of B
>

Took a bit longer with holidays and travel to finalize and polish, but
I've switched this to the bitset-based approach, see
https://github.com/anakryiko/wprof/pull/170/ if you are curious.

The was one bit of interesting "regression" in terms of verification
complexity (from [1]):

  slot =3D (old & 1) ? scratch_slot_get_slow(mask, old, depth) : zero;
  if (slot < 0)
    return NULL;

  hdr =3D bpf_map_lookup_elem(map, &slot);

If I change "zero" above to actual "0", it causes 3x more verification
instructions (which for the task switch handler gets me over 1mln),
because verifier starts tracking zero const value as special branch
everywhere, with eliding NULL check after map lookup, etc. zero global
var mitigates that.

If you get a chance, ask your AI to check if there are still holes in
that logic, thanks!

  [1] https://github.com/anakryiko/wprof/pull/170/changes#diff-8b068f1af394=
25e57cf43ea5f26b4dd320f0ccd1e93990c13cdb9513cfa986b3R592

> With -S offcpu task C is wprof_task_switch. Then the utrace event has
> a record of kind ST_OFFCPU.
> uprobes have no protection. That's what an opt-out gives to raw_tp, tp
> and fentry progs:
>
>   -U, lazy                 today     preempt off  opt-out
>   -----------------------  --------  -----------  --------
>   raw_tp only, args        0         0            2849/45M
>   raw_tp only, stack       0         0            4081/27M
>   raw_tp and tp, args      3491/48M  0            3166/54M
>
> The series doesn't touch uprobes, so wprof needs its own fix for them.
> The default mode of wprof, without -U, is fine.
>

[...]
