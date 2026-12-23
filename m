Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023124;
	b=4iJS6q4gZDPMC8RIEjnB83nG3ToEn2Ra+2X/AHYF2YpF7GkgqydvJKAOF/2hJFJq6gFm
	 7Gc4bgtGommekjau3eV7dBnKG3aEBOGHhlEYKZAnU1s68lFw3FkdX6YXIIOiiu87HL9RN
	 5gkAuHZPALiSzXbCPbkPbPdXWp3jEP0bshxhq9UUAX+O7ZAjIrQ1OlWLMxoAIXaClXeTn
	 Xl/O4qk6KEoVwINimnB4NJs3KEY5XrKHGFuFb80nxHxBcuJgu6qLK4tThDeyc0BUetDCt
	 5OziNzXZtvk4qmIByrga4zJFwOKXe99mYwhEYpIzg4zFe3MLDqyl7HJMQpLkExt9ABA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=5shvrlwSGrSPyXX+oT4HekQmavtsoEeCOP1KGeUkMIY=;
	b=cT4R6nbYIdZpa2bks/EiTEK7Eloee0vTUTGCeIkHZnbqIuqe88e81GF6izpgtd1ds6ZJ
	 6ryaADyQlUMiWHuwogTikaBcnVHLLzfIGhBJGVcrbGbV53NKsdHI9GUnjvpnXp6pYbymk
	 6XkSwTk7fmDMrxUW0xdmbvPzEW09lnsGb0bzOz8xfW3RTqsTxnmWe9BPCpm8IYA3lgoH/
	 8aj6N6swR9jsDf+zT8xXxUX+ffaHvnM+BFBZUBFphK0BZLNionI80Pu0xBigwKb9whfNf
	 pasKazuTeSIaO79LD5+MwE0F1LOCwH/qu53dPuJjAjNKrN1wZnnfrYkGVGcc7ErBHUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hBaqNvCA;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5812B606A31A
	for <linux-trace-kernel@vger.kernel.org>; Wed, 23 Dec 2026 10:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5812B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hBaqNvCA
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so4609325e9.1
        for <linux-trace-kernel@vger.kernel.org>; Wed, 23 Dec 2026 02:52:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798023122; x=1798627922; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5shvrlwSGrSPyXX+oT4HekQmavtsoEeCOP1KGeUkMIY=;
        b=hBaqNvCAf8Yr87yXkRB5d5DYUsOT4FqsfnOsTZgkvw+jtU6CvtM9jLAOumuoxUUy45
         fZnX9xcayc3SuSuPXqB5k9/VjlcxjJ6Quu93V08ES+QtjFrOVgPGewTFMAoS3YXd+p4b
         nVoMAWTTjIwb5pefcrlHPpOmGGtDMun8yY9LbGAWTgAxokd9AcNvAERqallWJC1+WjWg
         NDcBq6HJbeLzbsV8l9ypOY8Y8QKnLnKKcyJ5kua01NSlEdIF7xBXvJHhjSCcDrRb00Lx
         sppAea1QlkRQ135wT+544nDwI/Lo9S3r4LPsTmX6ZqeOT/rA5ls0fFbL9aZDdeUDIQn8
         SyeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798023122; x=1798627922;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5shvrlwSGrSPyXX+oT4HekQmavtsoEeCOP1KGeUkMIY=;
        b=E3s0spQRdPwIVHfFzCyPP//CtAIxu3614FkJ8sWm3/nJALU8gVeRe9Dy98BmUNEgZM
         MtOjxhG+LZvUYho7zQRWIZ1ABmobYccx9H0oVRp6P5OPO7Guq69lYqxZPw5tUiA/WBdT
         EuQac/KVmKa285vTtZIHd+woX/wh5/D/vXltW0aOD7SD8oPkPgtBapho89WeEOuDcU+O
         Kh8Vbz+WzNga1WU2DRKk3IB+swf+IZyeDGRLIiPASlAey2I0PZDrDN0FLseNqRBONp5Y
         OVHkCpbigFJedRYlA96pLZYcH1dHaoibIqsERf1lU8OaODPOxUry+fbuJVsJDApv99+z
         DH+g==
X-Forwarded-Encrypted: i=1; AL+hErHfIq8zrnM2bNA4tShk0BLG4U5M6G3/RIHJt9XDyl86YmY3xaW7hsQ/CWEkKZd2LHzQAkYfZF/5VcDDWfuQeho+yHg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFy8W+QfzlbQ0eLGi+PG4+iYEZb2imSA+decBZFrYCFFY3Zi2TD
	0/TxyqiDDAhZUsFCdbeLa3OMvq055lKI61RLiWPcDFkxVr0fvPxQIkVx4D3YFbQV2w==
X-Gm-Gg: AZFdTZdER6KdpEgzL3QR2+yvgDxzjqouvGnNmMzRo94wSFsVaGxNeolG5MbLWVnezWJ
	a3HER6S3++2htkVhl0EKNSZ0x9XyxL/lh3nhg8NOqPfrgqcJka7jKRDV9rzvRfgRiSgZV3XzYoy
	wNfZEfYswHaLbnBTNcAnNvtRFNO99YGqbsYw9TzTaQkjErgooeT6tdUIae8T2a7nfi27TGNBbJX
	HehmQ9A+Q8Z7pW6Jsa1ygNaGp9UWq89sk8F9El9RASMahU+y8j2CdySi0oOqKUIAeh1Jur35rFB
	0ML1UOEUE9NtorgvtlTfwX9jnOVHpbYzJ+zLAhO9hsg0Hq/+e+90bbKjimcmX7v5jmeMjbe+TfH
	Q9x6yfagIsx/ak6IGtSIoXKCg4ZSkuVVDsDBrxdxY6guhdJHmpk+FQob2ObgiSYkavBworu1N3j
	741ByjgmH8ABRjbwZJKD/cdULTP90AIZdiVh99EkQejdCarnENI5zPYtGvxZX+2dsRyu27bKBkX
	IDc6i/1SMVS0R8SZWCyU31MhDt4ZcnVz2Y7Xlbii2hZ7sJDzn84k9mVojQtLiz0hAqsuO3iBruL
	zmI4562T0ZfRGOTBylgNgz02yHTx78sqTtiDPv1JLZsGCYvvWFInOGP+AvW+wRH2PRKM8daFVAa
	JemKsBKrYdgORlniHmzYnvV4Q0Rogpx132L5kT2ZXD2Q=
X-Received: by 2002:a05:600c:8b74:b0:4bd:c248:797a with SMTP id 5b1f17b1804b1-4bdcf88f629mr91427245e9.5.1798023121251;
        Wed, 23 Dec 2026 02:52:01 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm354431185e9.5.2026.12.23.02.52.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:52:00 -0800 (PST)
Date: Wed, 23 Dec 2026 10:51:57 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] tracing: Drop the grace period before resetting a
 ring buffer
Message-ID: <ayunzQOYMgWKXtzu@google.com>
References: <20261222-feat-trace-reset-gp-v3-0-c9d213a6d8af@linux.dev>
 <20261222-feat-trace-reset-gp-v3-2-c9d213a6d8af@linux.dev>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222-feat-trace-reset-gp-v3-2-c9d213a6d8af@linux.dev>

On Tue, Dec 22, 2026 at 09:35:45PM -0500, Qiliang Yuan wrote:
> tracing_reset_cpu(), tracing_reset_online_cpus() and
> tracing_reset_all_cpus() disable recording on the buffer and call
> synchronize_rcu() before handing it to the ring buffer reset helpers.
> Those helpers disable recording on the buffer as well and call
> synchronize_rcu() themselves, so that in-flight commits and per-CPU
> buffer swaps finish before the pages are reset.
> 
> Every reset therefore waits for two grace periods back to back. An
> off-CPU profile of tracefs operations showed the time in both of
> them, and clearing the trace file, switching trace_clock, changing
> the tracer or removing a dynamic event that has been enabled all go
> through these resets, some of them once for the main buffer and once
> for the snapshot buffer. Tracing tools go through them on every
> session: Perfetto and atrace truncate the trace file when a session
> starts and again when it ends, and trace-cmd record clears the trace
> file of every instance it uses.
> 
> Drop the outer synchronize_rcu(). Read time_start after the reset
> instead of before it, so that an event committed during the remaining
> grace period on a CPU that went offline, and thus was not reset, still
> predates it.
> 
> On a 32-vCPU guest, tracefs writes take (median of three boots of
> twenty runs each, range of the boot medians in parentheses; trace_clock
> x2 switches the clock twice, the kprobe event cycle adds, enables,
> disables and removes one event):
> 
>   operation                     before (ms)           after (ms)  change
>   clear trace           14.42 (14.20-16.03)  10.22 (10.22-10.55)  -29.1%
>   clear instance trace  14.93 (14.49-16.64)   10.30 (9.74-10.57)  -31.0%
>   trace_clock x2        47.02 (46.26-47.46)  30.36 (30.28-30.44)  -35.4%
>   kprobe event cycle    52.03 (51.16-56.46)  45.55 (42.90-45.97)  -12.5%
> 
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
> ---
>  kernel/trace/trace.c | 13 ++-----------
>  1 file changed, 2 insertions(+), 11 deletions(-)
> 
> diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
> index f3d603b80a6e2..cb66edbe3d2f8 100644
> --- a/kernel/trace/trace.c
> +++ b/kernel/trace/trace.c
> @@ -1553,9 +1553,6 @@ void tracing_reset_cpu(struct array_buffer *buf, int cpu)
>  		return;
>  
>  	ring_buffer_record_disable(buffer);

Since atomic_inc(&buffer->record_disabled) is now called in
ring_buffer_reset_cpu(). Do we still need this line?

-- 
Vincent

> -
> -	/* Make sure all commits have finished */
> -	synchronize_rcu();
>  	ring_buffer_reset_cpu(buffer, cpu);
>  
>  	ring_buffer_record_enable(buffer);
> @@ -1570,13 +1567,10 @@ void tracing_reset_online_cpus(struct array_buffer *buf)
>  
>  	ring_buffer_record_disable(buffer);
>  
> -	/* Make sure all commits have finished */
> -	synchronize_rcu();
> +	ring_buffer_reset_online_cpus(buffer);
>  
>  	buf->time_start = buffer_ftrace_now(buf, buf->cpu);
>  
> -	ring_buffer_reset_online_cpus(buffer);
> -
>  	ring_buffer_record_enable(buffer);
>  }
>  
> @@ -1589,13 +1583,10 @@ static void tracing_reset_all_cpus(struct array_buffer *buf)
>  
>  	ring_buffer_record_disable(buffer);
>  
> -	/* Make sure all commits have finished */
> -	synchronize_rcu();
> +	ring_buffer_reset(buffer);
>  
>  	buf->time_start = buffer_ftrace_now(buf, buf->cpu);
>  
> -	ring_buffer_reset(buffer);
> -
>  	ring_buffer_record_enable(buffer);
>  }
>  
> 
> -- 
> 2.43.0
> 
