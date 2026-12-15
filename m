Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352177;
	b=OHPsMpeFGuNG1PMNglxwH55DzZhN5ClHpMMPMZ99LkTQtS47EVQWCEyuDmitJq3wWH+r
	 HH/CZgrdQ/59ndgVZBVVqr5Er8NSe33pKPJU4s0yGMqU1gKR1DkbalWGDYJWfhK8Q6kKu
	 5x3qdWwIxlceEvhrHeYNg/OWE1r3aWDdgG68q5Iznkcl4eB7Y2hWt6WPQouhGxkt1Ywq2
	 GNqLspPLQTrTzsSuuoVtRCXZi/Vy4r4f3IXuJkrB0uskRRquo0LMrDf0J/uSIRqgQzMRb
	 EL4eGaAG6LIwZgRhYFXmJrRR7dxkO39MVTSnFOOCNdQnOMq9nAVmggkVuvvW67XUqnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=FZFWeZWWff4f2i9dy27LsZ1wP1jG9WSJCLTlkOdwI28=;
	b=3+geJyiasqlyA5IPqbgzx3winzmEsnvDcDawOw98q2kVbG4G+8M9rHJ4NIe+cOFlv5kQ
	 TDWt46g3CoVX93gM11CrHKW3P6rFBOUyR/jgEXIBGciH1zF6NDBcuuXz7MBsV1pdic3g7
	 BSIcpiBr9Ws/xp6ZWofrPKHU6XIKWQgVqiSOZTBUksKEAQmhoDfU2yUyYTg+epwYYy0pL
	 Gl3VOa0nd/+JBpWjXn9kQUHnNcNL69GmJQ/IvwXKKQ0+y6N/4fr2sneRf/HZBDTN2x/8c
	 XjKPej18SaLskgIEUae3cB8cVtL+Z6oap+q75NYSdpcVfEumTclUYXeP3Hh8yIWMY6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EnQJcuNV;
	arc=none smtp.remote-ip=209.85.222.53
Received: from mail-ua1-f53.google.com (mail-ua1-f53.google.com [209.85.222.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3839A606A31D
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:29:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3839A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EnQJcuNV
Received: by mail-ua1-f53.google.com with SMTP id a1e0cc1a2514c-97ca72f2cd9so422718241.2
        for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:29:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797352176; x=1797956976; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FZFWeZWWff4f2i9dy27LsZ1wP1jG9WSJCLTlkOdwI28=;
        b=EnQJcuNVfG6hbwjzY5ER1PnS1d+Kvhkft7G+I8mET0Q0+1dHoe/5bO302excJwYlcG
         GjTarwt+C5mKqNcVmY90nJPP+BHj4PgkSePFpbEXl5LuZe7Gmai5dVjc3GGUJDFOatOo
         EUw/9LzH0uMoSE11703shCPu4mOdaS/vrZGY72DGFrFrVLz3QI11a/nH8m8ZCgVf8O+J
         XkhKRJ+bwQo1QHeIJ+GB7rZoUd6J6sYVdTxU36QuAj4QaV+KRNtyfyUAYQM2cJjOnitk
         kDGThr8ACTPMzTckrsnX//BK+CrVWcz0BW7hNsJiZGjSNng7PzXTkG1SEEM1fUuNd47d
         N1Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797352176; x=1797956976;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FZFWeZWWff4f2i9dy27LsZ1wP1jG9WSJCLTlkOdwI28=;
        b=eP646I9vED765whlbfdm5rHXMhlbb5s9uufqOCzaMJx0Ji9aKfTnQZuMevJ1F7ssgE
         bzjOo6JhXnXIsdZ6Pw5mjSSajCNUXRUjoU2udjIpOFxsRcPkiEgMZDEXLypIO5IqMrYn
         phoyUyX6QKQd0UjIc0eVGvtMtKIXj0nl7OrZI82Q1+fDyc0581cAshIPXEDkI+m9HJ6g
         DPSD2MdB2003EfdjgmNbolAP2gnIWtTR0P8Pa9gvGiGtI/zKLEQeDJLS1WFJFKls3NdX
         /1vdivGxaxKatqtp4k/iMlwL6KLGKVMcrzcjjpOqxFRyOz1A3unBsQQJFrHp2Bdf1bDH
         DDMQ==
X-Forwarded-Encrypted: i=1; AL+hErFd+TC+6jcHjny8Lk+0JHHI7hEY9ZWpyDGJm0r4vwjLN6IqELhoMPgpqvuOUJ0oq7FLqmfBzpX22EVT+U4ARnoOxHs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZMDKy+a8wLA++YZBj2uZfNQmMJK0yyFWFHLOhpAvuanui9kMh
	7e3iOJh1wJhviOcWwICbfU4nDG42yVsXf2HrN4ERN7IxADJzyPCQn2A9
X-Gm-Gg: AZFdTZe5yOPByuCAxV9O6d9FsWD1pHOyVExHzr36/YhsJxrJvt8RRc9chEbNu+ykX7e
	MTg+CXIMoguVjPYwDU0zJ1TJfRtw8FIN6yUeec1UNVKrFTjY8ARjj66pxFifcvs8vy1RhmeL4ue
	84pmX+3NgvZF0+jCbTwsDWRk6tdYb8c7BQqouyjVpoydLg20YIFh6GWIg2oFl9IJ8Lp1jLfFrdX
	ps6njOq3E9YJrGe+YJ8BGRKax54jhYYNyDGRbJU2PBZja/U4A9I0waxBzzwYtLIcbfnGnwsIJnv
	qyVKrsiXTLoojRE8zBW/nus0b3cJqSxBfhAjj2S2kcWrXzqP9FLD6CZKa2YnCxD+Q75dCtanQ8b
	210CrSK/WHWCTuH3lqUiM184QXBBTd5ZPSCcPlIMAeGjdIghXMt5QJIruF3drzpT25f5NWhsi3w
	UrO3Dz4dZCWXNKpUTVLj8C7QYjXw1AkEm98aF33Pg/I5h7w53/zoKST8EBlwxyztU9329UAhEPA
	XWJkvvoB+109jofUPljFa2OifDxJDP9ftT9Q/EJzBmKI5xtYDY7q1yiKooV7Bcp2c5pfVQyugBt
	jEz8mGTuywEH1rwbwoBh1Btni8If/Wzz4FFAksX1loGUGouMLX3ulgwLm0x0S8W0h4yvZDyuTy/
	p4niMsS/oMbslrnoioVHFIIq0V7FM1P8sTW2Fq65Q5LMXyDf2JRh5xyY=
X-Received: by 2002:a05:6102:149d:b0:7cb:bda3:27ab with SMTP id ada2fe7eead31-7dbbf2efcc8mr1366977137.13.1797352175828;
        Tue, 15 Dec 2026 08:29:35 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc075fd2bsm801842137.3.2026.12.15.08.29.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:29:35 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 08:29:33 -0800
Message-Id: <DNLG65RTCVO5.297LIF1FAY5CI@gmail.com>
Cc: "Song Liu" <song@kernel.org>, "Jiri Olsa" <jolsa@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>,
 "Masami Hiramatsu" <mhiramat@kernel.org>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Mathieu Desnoyers"
 <mathieu.desnoyers@efficios.com>, "Jann Horn" <jannh@google.com>, "Oleg
 Nesterov" <oleg@redhat.com>, <bpf@vger.kernel.org>,
 <linux-trace-kernel@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v2 2/3] tracing/perf: Wait for a normal RCU
 grace period on kprobe unregister
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Steven Rostedt" <rostedt@goodmis.org>, "Qiliang Yuan"
 <qiliang.yuan@linux.dev>
In-Reply-To: <20261215111402.7fa17921@gandalf.local.home>
References: <20261214-wip-bpf-detach-kprobe-gp-bn-v2-0-b14fc1b976d5@linux.dev> <20261214-wip-bpf-detach-kprobe-gp-bn-v2-2-b14fc1b976d5@linux.dev> <20261215111402.7fa17921@gandalf.local.home>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 15, 2026 at 11:14 AM Steven Rostedt <rostedt@goodmis.org> wrote:
> I wonder if a better solution is to allow batching of freeing perf events?

exactly.
kprobe_multi and uprobe_multi links do the batching already.

Qiliang,
sounds like bpftrace is still using old links?
Teach it to use _multi.

we don't need these patches.

pw-bot: cr
