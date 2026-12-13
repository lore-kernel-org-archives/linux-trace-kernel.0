Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157400;
	b=jMjcCP/8uTQ+u+vRSLo0lsgEa10Nlr5L9xavCsS9Mx3AF4zGwQkOTD+T9mmJB8u8GZgL
	 7vg7RcjezZOu+S0UmdPiEtkFzWnA61QHuWTvFzOmiM5JCT7f4fvUvlkMiTr6BLelQG8+C
	 9RLvQL9cuBsG1guByvPGvHJS44SwE0gj7SCv6pT6KOuAezj5VC6v/UVoWU8mDk0SVk7MH
	 gRIovVNAYQE6ClyB/R/3cWJceSXAudYFQPDZdGWgISuIVTWmqYMedmoRVqncfotaE5rcx
	 nLSliq3b9EYenPaAwNfmljxucMqdplsI+EvxcSupEAfh68RmbUkbZY7FGl0eiM8PQCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/mVcAe+1Wrqtvm51nINUOaip6Dldv+T4lpC0ILvOt2w=;
	b=G47cZm8DAYj6ieDwcenI4hm5o7bH4NWnQDD2FBRXLXVEPZf1FYwxbHIp7J/cThZuK4cc
	 z30PNYkFdH3NJzG0CAzBhnlzXY4f4dtEmuienDazWPo95ZzHQSagps2w8+h9HNDAlj0Ty
	 AMgkCXUsCsWyUCO/nN1pUSrWtWyqXWC82MPWQiDoxSX7I+gLMZOzUn8QCFOEmHd6su/gi
	 nFh22bYXxqntK2i83aapnSmMzVpZtiMkFO2/rHU5qx16fRWGTSw+JBdP1JUyN6LDauMfs
	 uPDSeGciBGghPaXcEl8lhKGUfAar4vZA2RCOv31aKX8O4rR2Q0SdRirpHH7bVb+GNCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="cTbqX+/S";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E19E606A686
	for <linux-trace-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:23:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E19E606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cTbqX+/S
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1637279f8f.1
        for <linux-trace-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:23:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797157397; x=1797762197; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/mVcAe+1Wrqtvm51nINUOaip6Dldv+T4lpC0ILvOt2w=;
        b=cTbqX+/SpmGd2LOsbeY3hf/JhA1PpPJuyHfpQybuaSdQcxHS5mxBK8eD8gXb720dfO
         /zIoem0Hbu5XKXoQVrX7+Of27hqMJC9w2oTNg86UZ1nlFg35yOLiAqQETjANff+2ajFg
         PXf/z4jIpuX0goQhjaIhXWl8E4kOHOgX3MYXDT0PWlnmwgSH7vECeCKU94DVSKa0p+Gb
         7os/AAZqRjopWiNpkZeivwqDYPF8ZOa81ix2L4/2+dr8xPz8bukoElMcaRuRRqZsI+6D
         QgHirX6JGznuVUR4fkB/nFBfn5VpdCWnc05rZfeXqGyY3v4SsUPsWxbKptFXZh0vAhF/
         UUOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797157397; x=1797762197;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/mVcAe+1Wrqtvm51nINUOaip6Dldv+T4lpC0ILvOt2w=;
        b=jaGMhxIS4lIqe0Lf9gUoLu4AGshaPHhZz2w5g7K1x0ATxaThkk1zKsycNG2wxDKYD8
         JxTnKvl244hh/SaIYdccxRYIM88Q+vbGsHLIk1bqjm7qpsN5q9oD/T1sGwy+xTfX6+t6
         6TAJh82eSWD/nu6lnbBclbppIPGSGxBPhLW7a4h8aoxZ57OFVkGhxJllSbf/5aD6XNOI
         6VItgEiLRs394XhNjzg1uklgAtToz9t4f+desrcB2EWp37D7OfCcy4G9PPBx7lLloJFd
         S91taLKySOaAXi11WD4oW+85QuO7vYrvAuof0WT0eSoBL/5DgJXki8rcyQdlqecmtuQx
         lnUA==
X-Forwarded-Encrypted: i=1; AL+hErHi3yoSax7NHYE2rhnZhwS4/+urlpBvnUkJM2ACFoMsfhkbsntnYrWc8saoiJs2kQY16YOrpV+O4DlkGplrIm0rmoE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvCaU+TGWIeYUPBO58d9vhGh0F9gFKfI6bCh+lhlE66R38wue7
	7iJM1uG3BZEizCajMJMH6a8e/SyGMEW4W/6+JnagFVX8udTH9EOycGxT
X-Gm-Gg: AZFdTZcSP9by8/D3YU8x0xYxxNLt1Jyfx4t21mD/NVlYW3jYY56ssYpq22pN98V+W0Z
	Kpwt0Vk5p8DrI+1ZEXfksF7ZetF1MFj4lhs5W4/cW15JRUrNcvuk/iy/pgVKVIAIEUXYEPSbLf8
	4Mu6YfaFb0r3yrtYr1h7QQGiLAda1ujkcu941+8WYiAy/eVOWtyEe+lJwN6CKd4bDlwgAxg0NSO
	Bctn90CiQ28fcnu9Ix5IYlPJoTNlL4/c6xAeI/lizr5gvuLzD1KLTfu/E8vUK/BUUbWtdn2PYWY
	G2ZsTeBRuqA3SrXIW1OyVmumZOZmtKE3YFO7wdJ2LCO6NlZkR8mZJCtZmu/LJZBzOki2YI+ln57
	L1Y6lOL1dotG7WzRrge1MzgKSJUc9hbPzTgkg0dYxdD9CVXV0n00Rj7ORZbcAyb+FSRmA+MotZu
	TsA6UBK1/tAVYjhWC1g8HaiwxDzPHUGm1gW3aYaUvkPEQIBtNbWEiQVwB6DTUw5gRG2kEkTBBfU
	HUNEjynuq3s+YKQ0+utwKMv2tqeo8LLGm2tJ4iFo9t4YlzNCmsDTIfQdlSlCf33IZJTXTkT3QKN
	FEwqNZO7MWmYWqRKW60MWO1sUbGf0kAxH2jnnhoA+broDWE20m5PHqOgkVgs60+XDjCzNENTsRT
	kVTXWgyfRiiA=
X-Received: by 2002:a05:6000:1a86:b0:4a6:9f2f:4153 with SMTP id ffacd0b85a97d-4e4e23bf784mr6033916f8f.1.1797157397285;
        Sun, 13 Dec 2026 02:23:17 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261738sm3016075f8f.52.2026.12.13.02.23.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:23:16 -0800 (PST)
Date: Sun, 13 Dec 2026 10:23:15 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Zhengyi Zhang via B4 Relay
 <devnull+zhang.zhengyi.b1.s.mail.nagoya-u.ac.jp@kernel.org>
Cc: zhang.zhengyi.b1@s.mail.nagoya-u.ac.jp, Masami Hiramatsu
 <mhiramat@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Peter Zijlstra
 <peterz@infradead.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar
 <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
 <dave.hansen@linux.intel.com>, x86@kernel.org, "H. Peter Anvin"
 <hpa@zytor.com>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard
 Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Emil
 Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>,
 Shuah Khan <shuah@kernel.org>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org,
 linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 0/2] uprobes/x86: Emulate ENDBR as NOP
Message-ID: <20261213102315.73cf36b3@pumpkin>
In-Reply-To: <20261213-uprobe-endbr-v1-0-fc7927b91c41@s.mail.nagoya-u.ac.jp>
References: <20261213-uprobe-endbr-v1-0-fc7927b91c41@s.mail.nagoya-u.ac.jp>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 13 Dec 2026 08:02:18 +0900
Zhengyi Zhang via B4 Relay <devnull+zhang.zhengyi.b1.s.mail.nagoya-u.ac.jp@kernel.org> wrote:

> On distributions that build user space with -fcf-protection (Fedora,
> Ubuntu), almost every function starts with ENDBR64, so a uprobe on a
> function entry single-steps ENDBR64 out of line on every hit. Commit
> e7ed9d9bd037 ("uprobes/x86: Emulate push insns for uprobe on x86")
> emulated push because it was the typical first instruction of a
> function; with ENDBR64 in front, that emulation no longer applies at
> function entries. The uprobe trigger benchmarks do not show the cost,
> because their targets are built with __nocf_check since commit
> af8d27bf15c8 ("selftests/bpf: Mark uprobe trigger functions with
> nocf_check attribute").

Did you consider detecting the ENDBR when adding the uprobe itself?
If there put the actual trap on the following instruction.
That ought to be a lot simpler and will work if/when the kernel supports
user space IBT.

I guess Fedora wants anything it builds to still work if/when the kernel
supports userspace IBT.

David

> 
> Patch 1 emulates ENDBR64 and ENDBR32 like a NOP. This is valid as long
> as the kernel does not support indirect branch tracking for user space;
> the comment in the patch says what has to change if it ever does.
> 
> Patch 2 adds uprobe-endbr and uretprobe-endbr to the trigger benchmarks.
> Patch 1 does not depend on it and can be applied on its own.
> 
> In a KVM guest on an i5-1240P host, uprobe-endbr goes from 0.38 to
> 3.15 M/s and uretprobe-endbr from 0.34 to 2.03 M/s, the same as the
> -nop targets; patch 1 has the table and a bare-metal comparison.
> 
> Other testing, in the same guest:
> - The uprobe-related BPF selftests (attach_probe, uprobe,
>   uprobe_autoattach, uprobe_multi_test, uprobe_syscall, uretprobe_stack,
>   usdt) pass on a lockdep kernel; uretprobe_shadow_stack is skipped
>   because the guest has no CET.
> - A tracefs uprobe on a function starting with ENDBR32 in a 32-bit task,
>   and on one starting with ENDBR64 in a 64-bit task: 2.9-4.6 and
>   2.7-4.5 us per probed call before, 0.42-0.64 and 0.38-0.40 us after.
>   Every hit is counted, and every call, direct or through a function
>   pointer, returns the right value.
> Not tested: the patched kernel on bare metal.
> 
> Of the FUNC symbols in the Ubuntu 24.04 and Fedora 42 base images, 100%
> and 98.6% start with ENDBR64.
> 
> An AI assistant (Claude Opus 5.5) drafted the patches and changelogs and
> ran the tests; I reviewed and revised everything.
> 
> Based on tip/perf/core (9ab83cacdf).
> 
> ---
> Zhengyi Zhang (2):
>       uprobes/x86: Emulate ENDBR as NOP
>       selftests/bpf: Add uprobe trigger benchmarks on ENDBR64
> 
>  arch/x86/kernel/uprobes.c                          | 30 +++++++++++++++++++++-
>  tools/testing/selftests/bpf/bench.c                |  4 +++
>  tools/testing/selftests/bpf/benchs/bench_trigger.c | 30 ++++++++++++++++++++++
>  .../selftests/bpf/benchs/run_bench_uprobes.sh      |  3 ++-
>  4 files changed, 65 insertions(+), 2 deletions(-)
> ---
> base-commit: 9ab83cacdf4ce4e00c2240dd2e748166f6132b89
> change-id: 20261213-uprobe-endbr-6232f24e0596
> 
> Best regards,

