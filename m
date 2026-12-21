Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857926;
	b=yPtucdDbFqWTliDgGVNwS6LfjZundqfMVZmNEvPGNi9Jm2eYLNE/s6C7OoK8gjC8rEyx
	 ZhAJgq67KisXJiOTezgpXUI+igQksM+DbAbrqzHfNhZ/fwMDkv+LYXf7UTUiA+686NsTu
	 YA34sdBF1BaBLj+sfprnb1Xh9IBkluz2ksND9ICKFvgH1JdBNFI169cDliqOM5dr3HcaD
	 8vTKWXbJP58R9t0kVBd7zBTswmAW/BDTOlQfCrqOCA+QIzsmUgAkn9oPWixMvMdxetV4q
	 kjX+WyLYX6DFYzM0qjYmX62FN8Fb3hMX0RS+dVNq9IHsUQs193i9Rccxb1AmkMnpJXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=fNK2A6Di+55AhaeWWArJ/xATT8tfW7FiIEe4N22xm6A=;
	b=fozX6d9s7rJoy+iUvtS61SHoHLoqFkgLRaeIEgB9vuRmNjOrPGZcAFf39BOyujlfiZkf
	 bh5xR7Zpzgd+cB0k+2Lpp8X41w4LxbueMSA9Jgfiz4n9H3zCuxFascVXNddCZWsbWX7j1
	 77l8LIThuo3Lr5fmAURD44QyKM7zEpgrb/OmZHO234m66eSddOOZTo921f1QC8c4LWygv
	 9oXpV9D9amtRam8AYS2uz3RBmeFqi4VjYpiGsBIxV3l6tSdJcwqWxr+IpnSCUzwf9tDyK
	 OPS60U/5p+juG0mZLTe7YRyffpd3KGYsyLEInKTCABpZwkyJGv+SZmfIsUhYbKqO8Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aa7XHZm1;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BF6D606A333
	for <linux-trace-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:58:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BF6D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aa7XHZm1
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ec860521d9so3567056f8f.3
        for <linux-trace-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:58:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797857924; x=1798462724; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fNK2A6Di+55AhaeWWArJ/xATT8tfW7FiIEe4N22xm6A=;
        b=aa7XHZm1pYAu51ka9cOLZU00IuFhajh1xYtt1OpAbHcZzRqN+RSW4T3uEXJhyAP9bs
         WKPhc4wg/tKeqcRsw5ApWifJibk1XUAu0SxuHcjPKLoPUPy7EIhbtPHmKwpWFxUVVBy+
         tLaUGWoZ+plquv4wrwI6ThYEGRikyoPPNdhdM2dCt/sr9j7X2U7ts1oZAlAbn2CE/3O5
         DvE8vhV82yIgHa/k761ZR8T8bLMNNvg3WXn80BXJ4jaqtAbYiQVl20SWa/ZpcF+IpPP0
         Kn5+9mBQMW2brKSWxqvAixCeXlVxL0XEaSyME50oJ2lxITib9FpGDbLYddxp+LQbP+X2
         tW4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797857924; x=1798462724;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fNK2A6Di+55AhaeWWArJ/xATT8tfW7FiIEe4N22xm6A=;
        b=vaJNh5SdzrH/WrH3GWqPwjW4ply0eaQT0+NqY5VSd3Bir5fuhGdX5QKIqC7f6EBs/e
         5rW2fecbN7yQNKqb/zCwaGgZpbjLeS0foTdxW7ve5FsLWF8ndDc8EUC7uiWLceqh60Bw
         FEYmpY1Ta8qCJ83npRnHqlKDsi0FC6XkjctjbZCqGE6q4JnSh39B2r4ZFqhKEetnawUi
         aUvKklAJtvAx+EJZe+feOSyhkOXAORvxOnFUoEU3JO/jV2N/+IL6Vgu9SF6u3OL2O/VN
         MTas1VAFvcHoPlg6PlZj04R9E6SDRoRDatdrCssaML5FhxHDGvOmyY2+prUpX1gTNjxq
         AfBg==
X-Forwarded-Encrypted: i=1; AL+hErGzagd1CrveEz+i8Bg/wHb1aOwMLaPNEYgNdpxAokcOfM5l2XW8xsG0eJXr30w2/6bvCd9bXVVG1OWFnIoKz0SY5yY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzq2jZJZhJHRDYaKCpjRWKvEyIZCpunutWasqqLjNE2YHyXiQ7
	ckONJ+EjHQ+B1DdnPNvKYUB6F0ZXqi7GpA8OQ8r/IQUK2P+vh9U41vH2LKTwbgWM33iH2jfHGPd
	TM2DuDA==
X-Gm-Gg: AZFdTZeoS4lOp/zcTGl9YnasnywiD4iSjnqTo0KBge3B5YscX/SH5n+aQzvph64tG3x
	T8Kf+PBtcjtpTtbsi6vAYsfN6gec9McNzDcmMMYZMdJfE4wXu6l7mlw6hLMnfsns+KrQ4L98vXZ
	lICzX/pnFR+hFlyHdUdenIkYIhEskMBjeMfTZLowGHH3vmwa9+pJsJ9aDsFDN142mPeLGnZONsw
	hMBG5mnsVhh1AJDV66DI8P2UQ8k8XV9pqmY94b/yTK/udvmPwqJk1PdKfUeAn7JpXwVwDje/gHp
	WDLRz84XHIoI6CNAAFxcXv9AiWORbBLuMG2/JTpo17q10K3IT2f2406QWRf/lTZE+eRHDi1y41Q
	uFuRLot/ECdulEyS8XZOz1/PwilKkEzAPPUuhHWJYrhM2tS57UUXzVXC6p2+WlTc+tWxHDrIlWT
	8sTqU6EvEXIIhEh6lerRitdlp8U88JXDg+ugmsQCwviBQfSBXYcMzaLPbF5mczrYpzjL4AZJK0S
	vJCutUV1WqrSXHpL8tVDQ35WvxanlVM3rYsdWH5j0hgZf2szlNHUQroGUWI/r3/DpgYF5SSbvD1
	nyWA/uruol1MjvZTJxKEkW34Sq7ROMmnrZz6DtSo1iAteqYrIDkK+CFOAbiaveWobxPSCjzBTSg
	j5YsEbX/m0VJr7bPj3GwzyYu7gJuojusvgEwvJBK/tM5Q
X-Received: by 2002:a05:6000:2c0e:b0:4ee:6878:e2ea with SMTP id ffacd0b85a97d-4eee1cc0c1cmr12427018f8f.31.1797857923303;
        Mon, 21 Dec 2026 04:58:43 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419895sm15898855f8f.22.2026.12.21.04.58.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:58:42 -0800 (PST)
Date: Mon, 21 Dec 2026 12:58:38 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH] tracing: Drop the grace period before resetting a ring
 buffer
Message-ID: <aykifpek-RwLlnNI@google.com>
References: <20261220-feat-trace-reset-gp-v1-1-5b784e7137c2@linux.dev>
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
In-Reply-To: <20261220-feat-trace-reset-gp-v1-1-5b784e7137c2@linux.dev>

On Sun, Dec 20, 2026 at 09:35:15PM -0500, Qiliang Yuan wrote:
> tracing_reset_cpu(), tracing_reset_online_cpus() and
> tracing_reset_all_cpus() disable recording on the buffer and call
> synchronize_rcu() before handing it to the ring buffer reset helpers.
> Those helpers disable recording on each per-CPU buffer they reset and
> call synchronize_rcu() themselves, so that in-flight commits finish
> before the pages are reset.
> 
> Every reset therefore waits for two grace periods back to back. An
> off-CPU profile of tracefs operations showed the time in both of
> them, and clearing the trace file, switching trace_clock, changing
> the tracer or removing a dynamic event that has been enabled all go
> through these resets, some of them once for the main buffer and once
> for the snapshot buffer.
> 
> Drop the outer synchronize_rcu(). The grace period in the ring buffer
> helper comes after recording is disabled on every per-CPU buffer
> being reset, so it already covers the writers the outer one waited
> for.
> 
> On a 32-vCPU guest, tracefs writes take (median of three boots of
> twenty runs each, range of the boot medians in parentheses; trace_clock
> x2 switches the clock twice, the kprobe event cycle adds, enables,
> disables and removes one event):
> 
>   operation                     before (ms)           after (ms)  change
>   clear trace           16.92 (16.82-17.91)    9.93 (9.15-10.25)  -41.3%
>   clear instance trace  16.94 (16.48-19.57)    9.98 (8.79-10.23)  -41.1%
>   trace_clock x2        47.35 (47.02-47.62)  31.21 (30.47-31.37)  -34.1%
>   kprobe event cycle    58.65 (53.78-60.76)  49.16 (48.94-50.14)  -16.2%

Resetting the CPU is just slow path. Does saving a few ms really matter here?

> 
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
> ---
>  kernel/trace/trace.c | 9 ---------
>  1 file changed, 9 deletions(-)
> 
> diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
> index f3d603b80a6e2..c7906943d382d 100644
> --- a/kernel/trace/trace.c
> +++ b/kernel/trace/trace.c
> @@ -1553,9 +1553,6 @@ void tracing_reset_cpu(struct array_buffer *buf, int cpu)
>  		return;
>  
>  	ring_buffer_record_disable(buffer);
> -
> -	/* Make sure all commits have finished */
> -	synchronize_rcu();
>  	ring_buffer_reset_cpu(buffer, cpu);
>  
>  	ring_buffer_record_enable(buffer);
> @@ -1570,9 +1567,6 @@ void tracing_reset_online_cpus(struct array_buffer *buf)
>  
>  	ring_buffer_record_disable(buffer);
>  
> -	/* Make sure all commits have finished */
> -	synchronize_rcu();
> -
>  	buf->time_start = buffer_ftrace_now(buf, buf->cpu);

As pointed-out by Sashiko, we must make sure all commits are written before we
sample time_start.

-- 
Vincent

>  
>  	ring_buffer_reset_online_cpus(buffer);
> @@ -1589,9 +1583,6 @@ static void tracing_reset_all_cpus(struct array_buffer *buf)
>  
>  	ring_buffer_record_disable(buffer);
>  
> -	/* Make sure all commits have finished */
> -	synchronize_rcu();
> -
>  	buf->time_start = buffer_ftrace_now(buf, buf->cpu);
>  
>  	ring_buffer_reset(buffer);
> 
> ---
> base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
> change-id: 20261220-feat-trace-reset-gp-9fce43750b6d
> 
> Best regards,
> -- 
> Qiliang Yuan <qiliang.yuan@linux.dev>
> 
> 
