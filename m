Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798266603;
	b=gVjCUZrCwfFQvy6inFU846vA66GaoyZsaEi9KUzTB/9ZqJ4J/YAlsekb+H13itcHxi63
	 AKoUYlkH2ARkDdC0JrkV0dGkuRsFW6tcBPU/kUlUV2mDxmv1320t60DzyyBTWoWbJMtkw
	 JDYJlWU+vGqFeS6KxVWN+k/TAwJKaF5AEU3SahpVIE+jfrDT4T3XuIYRZ+GLp5QKgrLBg
	 kGUjPUDLNTPDVHd8PEMIynBE+f6dhysWOJCY11pEt0XtSHt4tMsIjLjwoEpG6Z1XwvVvu
	 Qhk6T9yLwMP3xEvcmB+8QNBk5EMjFwYPTF8JMPlLhHl9aeZAxYG7bGlGgdUWkKixR/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798266603;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5Ss+X+yjDGMoAK4Vfp5bkYdx51okjxwI5xJyBiOZWc4=;
	b=IvFvBwCYLXnWM8YYbXWS089KbJLf7zy28+ghlU/jKhHuq7HD4D4rTL6wl8FTgoMRuNUI
	 R3kQo/80zwIZJ0SUudxMgacPF60MoywPKe5EYzx/WU4ezMrzThXbkp799AF0Xhuzuarkt
	 jSnqs/4hjpra/G8PmaWRjkPGPMv/LbU2zEMUjRclYp/R3sj364E+6nLIvqDP/3zGmt5Bn
	 NdmtGBbFCVL8NixCwGCR6IMoTtZiKiIOrwjRyLa0tvuTMs+4DHsvPbPwdnhSIvFlDoiQx
	 fnaLIWWzEMc5NXNqdlRYEQ2oZUJ4dr5G3S8KL/hggen7C14NLewhGrQ1eCEWgJBGijg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n4Le+N4B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A708606A31A;
	Sat, 26 Dec 2026 06:30:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n4Le+N4B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 681D01F000D9;
	Sat, 26 Dec 2026 06:30:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798266602;
	bh=5Ss+X+yjDGMoAK4Vfp5bkYdx51okjxwI5xJyBiOZWc4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n4Le+N4B0gcyoueNg0aB9uQGSysjsMX5ob/fUlmjknQk3GIWRFDOFwIzfcK/no4EI
	 CWnfGfjzjWXUx+42eg/qnsqDK93pXiDW1VhqMhyM+D9fgUtbRHVap8vaBVPza6RD+h
	 dhRdRODUqYhV6Jb9H9fVME0GivqfI8Fw+S+xbKiRRRbVrjlO2P6FKTy/TShysVa0q0
	 k6H7vkPpxPsxrrzBxviq8XCNjmtphJ7g7ibKsWDsiN4gT4NoiajQUW8oolvP6FurA9
	 Y6vJok9RzL5JuNssGKthS1jpkWuJUM+V4XEDAXNviomcHPrhJTyMkap5XdxhEvfmpT
	 ZD8enQvh1j5bA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Cong Nguyen <congnt264@gmail.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Shuah Khan <shuah@kernel.org>, linux-trace-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] tracing/kprobe: Remove stale TODO about module init functions
Date: Sat, 26 Dec 2026 15:29:59 +0900
Message-ID: <undine-1798266599173085093-e0e14c55cea8f07f@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261225072610.243810-2-congnt264@gmail.com>
References: <20261225072610.243810-1-congnt264@gmail.com> <20261225072610.243810-2-congnt264@gmail.com>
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

On Fri, 25 Dec 2026 14:26:10 +0700, Cong Nguyen <congnt264@gmail.com> wrote:
> A kprobe event on a module __init function already works. The module
> notifier registers the probe at MODULE_STATE_COMING, when
> check_kprobe_address_safe() still accepts the init text. The previous
> patch extends kprobe_module.tc to test it. Remove the TODO.
> 

Good catch :) Let me pick this series.

Thanks,

> Signed-off-by: Cong Nguyen <congnt264@gmail.com>
> ---
>  kernel/trace/trace_kprobe.c | 1 -
>  1 file changed, 1 deletion(-)
> 
> diff --git a/kernel/trace/trace_kprobe.c b/kernel/trace/trace_kprobe.c
> index da80ccd0182a..708082050b15 100644
> --- a/kernel/trace/trace_kprobe.c
> +++ b/kernel/trace/trace_kprobe.c
> @@ -972,7 +972,6 @@ static int trace_kprobe_create_internal(int argc, const char *argv[],
>  			}
>  		}
>  
> -		/* TODO: support .init module functions */
>  		ret = traceprobe_split_symbol_offset(symbol, &offset);
>  		if (ret || offset < 0 || offset > UINT_MAX) {
>  			trace_probe_log_err(0, BAD_PROBE_ADDR);
> -- 
> 2.25.1
> 
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
