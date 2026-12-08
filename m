Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744936;
	b=Uu4AyNKD3J1mpP1QoC7dMBa3ittDQuIzlQOPjdIQ3bWIaMcrWCZJOFZ+oPyemqONwtZs
	 JvjpMkcgtm8Yt4HcRHT+occPH7wPlTGfu1s6y/KUVODs2SMYsyhcfDjTEcsUqMnZ6QZGz
	 N6Z9nvBKTJzhMKhrlMHMs+vXBG2fXxhVnOoMV3MPCEMdN1aR3/f/5R/2RS2mwepkob4vh
	 t1qiovJi08Coqy652h9YM6j9WaxThYu9Efuekm4w0Og6cqnX2WjfKlkpNvTbQPjX1dEwp
	 cwiQ+whAkwTh6bk00WMu3ZcFqDAhYhuHlRj91bv5w7ztgEYh6cnkmR+maGh4qCCXSZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744936;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+sqhGmj5MNN9Tcjz84QIE6whQSuZzlC5aLdRVDI+g7Q=;
	b=haREs6dXoHSAjnWaUNFAC8BquHOAl53GmvmBwYoNau4CbBjlFi3rlKC6+JJKhC5PdM4L
	 IkuFCKeXjoVsF9utVKoTvke82Cde1pnlTogGLS9P3yfYEs/9DQ08ymM23flVg6jY6VyOB
	 crjycIvtrPldE6Bj8eyu1UliAYJZ4em9Mx/rMYINnyP9ziUGgduTl6S4bxBg++J0bH7nu
	 i9EkmkN7Lx8dz2q6BAKBXpgJjQytAW1XHbqSmF3ffTOkSTSsKNxc2UAOmucNGJogNXYqO
	 ThDnQUpwBgbucoCMVZayb91+PAHLg0wu8CYQ37KKxiOSNH0DO4ePGtxKcmGjEUFa3xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lswAbPHD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE01A606A31D;
	Tue,  8 Dec 2026 15:48:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lswAbPHD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB8D71F0092B;
	Tue,  8 Dec 2026 15:48:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744936;
	bh=+sqhGmj5MNN9Tcjz84QIE6whQSuZzlC5aLdRVDI+g7Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lswAbPHDv7oI16ukw2oivnQwx+p9Kz+I4+AlnhH1g7/OjqIVkKqTZk8ZiVj64dHcV
	 yp4SBgE5WsCiYXk+Gspxu/cdB5aKjvAqCJuDHJkd4F6CPaJLczsOEc/tPz33u0jjfB
	 0rzsG87PY2NLyn9KlGTiJatdF4srx7X/ZLvPmq8pSpaxjzPnsUDiro2rFcn0x3lqV7
	 y/Yu1CLNItFv08h5tf350bqPNWx6nEnGTpsuYzr56/EFK258TWq2ZNwb6jf+lFxbtT
	 qmAc4odK67mixHkfLslJsxPSabGoQTTp04ra6oc3bjkCLdGJzj8JOGVx0bJSsm3ZIf
	 LScLe1JQTpmdA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Jiri Olsa <jolsa@kernel.org>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org, x86@kernel.org, Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Quentin Monnet <qmo@kernel.org>, Alan Maguire <almagui@kernel.org>
Subject: Re: [PATCH RFC bpf-next 02/31] kprobes: Make the kprobe hash table size configurable
Date: Wed, 09 Dec 2026 00:48:52 +0900
Message-ID: <undine-1796744932297589968-5d6707a40a1e2405@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261202123035.10335-3-jolsa@kernel.org>
References: <20261202123035.10335-1-jolsa@kernel.org> <20261202123035.10335-3-jolsa@kernel.org>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Wed,  2 Dec 2026 13:30:06 +0100, Jiri Olsa <jolsa@kernel.org> wrote:
> The kprobe hash table has 64 buckets, so with 20000 probes registered
> each get_kprobe() call walks a chain of more than 300 entries on
> average.
>
> On x86 the registration path calls get_kprobe() for each byte or
> decoded instruction it has to check around the new probe, and most of
> these lookups miss and walk the whole chain. It is also called on
> every probe hit.
>
> This matters for attaching to inlined functions, where a few functions
> specified by name can end up with thousands of kprobes.
>
> Add CONFIG_KPROBE_HASH_BITS with range 6-16. The default stays at 6
> and is raised to 10 (1024 buckets, 8KB on 64-bit) with
> CONFIG_DEBUG_INFO_BTF_INLINE.
>
> Time to register the probes with the kprobe_many_example sample
> module [1] in a KVM guest, mean of 5 runs:
>
>   bits   buckets   table memory   20000 probes   50000 probes
>      6        64          512 B         4.71 s        29.99 s
>      8       256           2 KB         2.05 s         9.90 s
>     10      1024           8 KB         1.39 s         4.63 s
>     12      4096          32 KB         1.30 s         3.64 s
>     14     16384         128 KB         1.28 s         3.41 s
>     16     65536         512 KB         1.28 s         3.38 s
>
> With 10 bits the registration is 3.4 times faster for 20000 probes
> and 6.5 times faster for 50000 probes. Bigger tables help only
> with very high numbers of probes.
>
> [1] https://lore.kernel.org/bpf/20261109195827.1091410-1-jolsa@kernel.org/
> Suggested-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
> Signed-off-by: Jiri Olsa <jolsa@kernel.org>

This patch looks good to me from kprobes viewpoint.
Acked-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>

Thanks,

> ---
>  arch/Kconfig     | 17 +++++++++++++++++
>  kernel/kprobes.c |  2 +-
>  2 files changed, 18 insertions(+), 1 deletion(-)
>
> diff --git a/arch/Kconfig b/arch/Kconfig
> index 1163736de1f9..350144df6863 100644
> --- a/arch/Kconfig
> +++ b/arch/Kconfig
> @@ -141,6 +141,23 @@ config KPROBES
>  	  for kernel debugging, non-intrusive instrumentation and testing.
>  	  If in doubt, say "N".
>  
> +config KPROBE_HASH_BITS
> +	int "Kprobe hash table size in bits" if EXPERT
> +	depends on KPROBES
> +	range 6 16
> +	default 10 if DEBUG_INFO_BTF_INLINE
> +	default 6
> +	help
> +	  Size of the kprobe hash table as a power of two. The default
> +	  of 6 (64 buckets) is enough for a small number of probes.
> +
> +	  Attaching to inlined functions can register thousands of
> +	  kprobes at once, so the default is raised to 10 (1024 buckets,
> +	  8KB on 64-bit) when the inline site information is available
> +	  (DEBUG_INFO_BTF_INLINE).
> +
> +	  If in doubt, keep the default.
> +
>  config JUMP_LABEL
>  	bool "Optimize very unlikely/likely branches"
>  	depends on HAVE_ARCH_JUMP_LABEL
> diff --git a/kernel/kprobes.c b/kernel/kprobes.c
> index f14f7ff45961..eba446e8ae37 100644
> --- a/kernel/kprobes.c
> +++ b/kernel/kprobes.c
> @@ -50,7 +50,7 @@
>  #include <asm/errno.h>
>  #include <linux/uaccess.h>
>  
> -#define KPROBE_HASH_BITS 6
> +#define KPROBE_HASH_BITS CONFIG_KPROBE_HASH_BITS
>  #define KPROBE_TABLE_SIZE (1 << KPROBE_HASH_BITS)
>  
>  #if !defined(CONFIG_OPTPROBES) || !defined(CONFIG_SYSCTL)
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

