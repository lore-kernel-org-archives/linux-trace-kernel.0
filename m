Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022635;
	b=0V3yQT0oHJLSIIPkBCZldJMehX8t9RJHImEoWzZDJV0MWDzXG2cWq6y3gcnNtIaTX52d
	 D/2vDjQNhVYXGU/tkUGpmGYgAWqT1nwTSFerQXW+DgRY08IlntN7Bz3WffDLRJKsTbL41
	 /uBDKA+DCMDNLNdBlzgPWhuX3VPswrN2GeZ55AS//O8tga3vd2Ax1B6fnRtkFikXeWoKV
	 MPtCXPqw01hojeWeyQybTEuyRwry9cPfyR83NQxahNlDHCos4ghZgjlgFCCGWImWox2lY
	 LfgGharrmedPkvvzM+Pl8RALVwuox3sHyxMDK3VRGINrK0KMbUc/RqbSsmXFUJQkCYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=k6h5Kp5Lle9S/pjHWUnM6nG8jOQZ+9tpnCuEQgu8P+E=;
	b=xRjoQg3+jog1StjrH12fTLXiiWN27y3UfF3by/lGVARqH91Uo9RkW/XKBTql46RaBIDb
	 d+pBGbGPqjK+xuS9QKo9U0ab/oyeDrtNPFLC5dWwpk20+PAkVwcSTu3hh4K/OTRyYrCjL
	 Y/YAtSzpQH43DUTtRBFudnwKzQmxKGzlWvtbea7yM4eNPIHq97B4QegixeBVi0VyNevbS
	 hwwjSHUw9RLAhMUrey4qj+hKUrloFraMQ0QwjVHw/6M4Zyaibpqoo+G1ODc+1NORL9ziC
	 91SbI7otJtRncBlVuknGm0GYCf0U5+Xm/1fOikWlBYss/ThjWmNsuHXtkhfx0vC5H6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lKKF6MOA;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B9B8606A333
	for <linux-trace-kernel@vger.kernel.org>; Wed, 23 Dec 2026 10:43:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B9B8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lKKF6MOA
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c566eb60272so283770966b.1
        for <linux-trace-kernel@vger.kernel.org>; Wed, 23 Dec 2026 02:43:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798022634; x=1798627434; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k6h5Kp5Lle9S/pjHWUnM6nG8jOQZ+9tpnCuEQgu8P+E=;
        b=lKKF6MOACJAOigbpLs2KNNUOFt6eUm8JkESm1r1w/4TKq/GtWFoAjpz1Tv7+LUil6C
         m5IIph8cC20n47a8tTRcce/KWYL+7i5CZV86sJdro2F7HRYcb2pVxwgNebNK/yN0vZKY
         LlddUaW3XjjHKH3JbyPAyyQsSNy6fx3/aT7SV4mJtXnoLwj/QrtgtbeaQYxk8urKQmJE
         nvwJRxWIMr84Eu1gtKL6GjcwPtWsvCwcBDquGHPfCF8EdPEuq3yoYWoS+tm1MNLcoXvY
         afNt7Okr6VDWViP1WJ67mhCe3TIeo1TpbiO+Hm/OHArannUmOxWS3hLO9DhrQIzKdA2e
         V1Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798022634; x=1798627434;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k6h5Kp5Lle9S/pjHWUnM6nG8jOQZ+9tpnCuEQgu8P+E=;
        b=iB6jUvmbEjg+thnUHVV8/nPcBj5/aTLOuffhpLoPdgKieU6wpZhoSDLFGDb2z0H9nc
         AGaw+5UldsDtBLwH12L795VNfia00A+/93cjemk/YtBGHI4lVinXzvuTjjF/tCn2JMHB
         1lUvEKwMm9Pt8ETth4NWHFNgwDc8PoXashcNji9SwWKXJ6ud4srzhsC6p9niX2xgjixe
         u/qxQCom6Y3DGAfsS/cWA353tYx2esg2DiYj1RrZBbjezsoMnuHJhu72uQyJ1LlLS/56
         hH+aq0F4PWA88NihvDzV5nwo/WBXkq/uP7cjup2K+fgQXTYaT2P9vqOMboadlgy6nWtt
         9M7Q==
X-Forwarded-Encrypted: i=1; AL+hErFSal38BluD0cEOWMoKNDM+kSyENGwndBU1YLAvQ2k0hiKWWHW+wmHduCCWVWgDixnP+w5yWGBcXJ+Hv3ZTw1Dy6oA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmlh9of8+QQ+V91ERVifO63RFgnTx/N+ukt/QvRJ10w01hLvM6
	d0R7Iz8K/YQJrRCsipji4u1O/sKsGmV3xigkMoVLTB7sDbKYkxvOsdM6d5RUc36OtIqANjXhhba
	LOEiI9w==
X-Gm-Gg: AZFdTZdmbeQjlesDISIHnia7mqCw4A6TEcXYYnBDqrlg9wF7Bq0YsJ7cE076aP4qjiB
	1FTKyTNv2X5mJgc7FSlOrHkb35G0LnM6h94gMG8ILMGDcr37MU8UxHDRPXkTBzVp4AKEJ8MX1Em
	IjqhQcH6zYr/CRTj21wrb77gh6EaNGvtNCSl+xQSNJAv/Yiv9pbf1dgjSRjFJEyuZW+0MDo+iGu
	+AzPHdLBlr6Gk/1ZAgXgcIGd3ZOi4TaTNkNzXfJ8IfbgIlM+sZdzQp4moScfVfGqPyEP4DP1SDk
	cmTIJGCeYEVel5wNGJ9yqIvEZOqCFmIaeh8W9WTIcSn1vlBJCQ9SFKt7LOhuzWzKy3CmaoAOTSt
	V+Xh+kBdcJQMU9gb/EksIgqD/8Qx9P/NGbsy2FOPY4/3K7es0sBv9hg0SzQCTKr9oOtSTlKgFRv
	VF/PgGiJBIWQ0wMrVt/ft6mxBjgB2LnvM+xi4/04baBb9Dhnl2jAzQ9tVt3j6tJQVCogjZNjIOi
	dhfG2Tlq63lGV/eoqbWq89jnt4Gp1WQ0nCjCOOo6rXAAfBPbPwuYE+RnmDVLqFWy4CE75bPUCzb
	ijfStrT/IyCuDNhjz0Zz8ePS+EZbJaHaJG9F/aMPjSEMtqRQZdborDJvzykunfc2dE3t6OC8FmY
	43l9gPqDfMXzfCKYhUG5moNixrzZudsCKayRN/W8o6LU=
X-Received: by 2002:a17:907:d1b:b0:c52:7560:ba91 with SMTP id a640c23a62f3a-c59ea82d8c0mr369152566b.44.1798022633368;
        Wed, 23 Dec 2026 02:43:53 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb191sm324449166b.30.2026.12.23.02.43.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:43:52 -0800 (PST)
Date: Wed, 23 Dec 2026 10:43:49 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] ring-buffer: Look up per-CPU buffers after the
 reset grace period
Message-ID: <ayul5RSOPwrWFbqq@google.com>
References: <20261222-feat-trace-reset-gp-v3-0-c9d213a6d8af@linux.dev>
 <20261222-feat-trace-reset-gp-v3-1-c9d213a6d8af@linux.dev>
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
In-Reply-To: <20261222-feat-trace-reset-gp-v3-1-c9d213a6d8af@linux.dev>

On Tue, Dec 22, 2026 at 09:35:44PM -0500, Qiliang Yuan wrote:
> The ring buffer reset helpers disable recording on each per-CPU buffer,
> wait for a grace period so that in-flight commits finish, and reset the
> buffers. ring_buffer_swap_cpu() exchanges buffer->buffers[cpu] between
> two buffers with interrupts disabled and without buffer->mutex. It only
> backs off if it finds recording disabled when it starts.
> 
> The helpers look up buffer->buffers[cpu] before the grace period. A swap
> that has already passed its checks can still replace the pointer
> afterwards. ring_buffer_reset_cpu() then resets a buffer that now belongs
> to the other trace_buffer. ring_buffer_reset_online_cpus() finds a buffer
> without RESET_BIT in the second loop and skips it, and leaves recording
> and resizing disabled on the one that was swapped out. Only the
> synchronize_rcu() that the callers in trace.c issue beforehand prevents
> this. Without it, and with a 200 us delay added before the swap, running
> per-CPU snapshots against resets for 20 seconds left 3 of 8 CPUs unable
> to swap and made writes to buffer_size_kb fail with -EBUSY.
> 
> Disable recording on the whole trace_buffer, which stops both writers and
> new swaps, and look up the per-CPU buffers after the grace period. The
> per-CPU disable counts and RESET_BIT are then not needed: recording stays
> disabled for CPUs that come online in the meantime, and resizing is
> excluded by buffer->mutex.

None of this states the motivation for the commit.

> 
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
> ---
>  kernel/trace/ring_buffer.c | 104 ++++++++++++++-------------------------------
>  1 file changed, 32 insertions(+), 72 deletions(-)
> 
> diff --git a/kernel/trace/ring_buffer.c b/kernel/trace/ring_buffer.c
> index cbf507b457d76..67adce1d37e2b 100644
> --- a/kernel/trace/ring_buffer.c
> +++ b/kernel/trace/ring_buffer.c
> @@ -6786,7 +6786,7 @@ rb_reset_cpu(struct ring_buffer_per_cpu *cpu_buffer)
>  	}
>  }
>  
> -/* Must have disabled the cpu buffer then done a synchronize_rcu */
> +/* Call between rb_reset_begin() and rb_reset_end() */
>  static void reset_disabled_cpu_buffer(struct ring_buffer_per_cpu *cpu_buffer)
>  {
>  	guard(raw_spinlock_irqsave)(&cpu_buffer->reader_lock);
> @@ -6801,6 +6801,26 @@ static void reset_disabled_cpu_buffer(struct ring_buffer_per_cpu *cpu_buffer)
>  	arch_spin_unlock(&cpu_buffer->lock);
>  }
>  
> +static void rb_reset_begin(struct trace_buffer *buffer)
> +{
> +	/* prevent another thread from changing buffer sizes */
> +	mutex_lock(&buffer->mutex);
> +
> +	atomic_inc(&buffer->record_disabled);
> +
> +	/*
> +	 * Make sure all commits have finished, and that no
> +	 * ring_buffer_swap_cpu() can change buffer->buffers[] anymore.
> +	 */
> +	synchronize_rcu();
> +}
> +
> +static void rb_reset_end(struct trace_buffer *buffer)
> +{
> +	atomic_dec(&buffer->record_disabled);
> +	mutex_unlock(&buffer->mutex);
> +}

Remove those helpers. They are just a few lines and returning with a mutex held
is an anti-pattern.

You can use guard(mutex) to make it one line smaller.

> +
>  /**
>   * ring_buffer_reset_cpu - reset a ring buffer per CPU buffer
>   * @buffer: The ring buffer to reset a per cpu buffer of
> @@ -6808,71 +6828,29 @@ static void reset_disabled_cpu_buffer(struct ring_buffer_per_cpu *cpu_buffer)
>   */
>  void ring_buffer_reset_cpu(struct trace_buffer *buffer, int cpu)
>  {
> -	struct ring_buffer_per_cpu *cpu_buffer = buffer->buffers[cpu];
> -
>  	if (!cpumask_test_cpu(cpu, buffer->cpumask))
>  		return;
>  
> -	/* prevent another thread from changing buffer sizes */
> -	mutex_lock(&buffer->mutex);
> -
> -	atomic_inc(&cpu_buffer->resize_disabled);
> -	atomic_inc(&cpu_buffer->record_disabled);
> -
> -	/* Make sure all commits have finished */
> -	synchronize_rcu();
> -
> -	reset_disabled_cpu_buffer(cpu_buffer);
> -
> -	atomic_dec(&cpu_buffer->record_disabled);
> -	atomic_dec(&cpu_buffer->resize_disabled);
> -
> -	mutex_unlock(&buffer->mutex);
> +	rb_reset_begin(buffer);
> +	reset_disabled_cpu_buffer(buffer->buffers[cpu]);
> +	rb_reset_end(buffer);
>  }
>  EXPORT_SYMBOL_GPL(ring_buffer_reset_cpu);
>  
> -/* Flag to ensure proper resetting of atomic variables */
> -#define RESET_BIT	(1 << 30)
> -
>  /**
>   * ring_buffer_reset_online_cpus - reset a ring buffer per CPU buffer
>   * @buffer: The ring buffer to reset a per cpu buffer of
>   */
>  void ring_buffer_reset_online_cpus(struct trace_buffer *buffer)
>  {
> -	struct ring_buffer_per_cpu *cpu_buffer;
>  	int cpu;
>  
> -	/* prevent another thread from changing buffer sizes */
> -	mutex_lock(&buffer->mutex);
> +	rb_reset_begin(buffer);
>  
> -	for_each_online_buffer_cpu(buffer, cpu) {
> -		cpu_buffer = buffer->buffers[cpu];
> +	for_each_online_buffer_cpu(buffer, cpu)
> +		reset_disabled_cpu_buffer(buffer->buffers[cpu]);
>  
> -		atomic_add(RESET_BIT, &cpu_buffer->resize_disabled);
> -		atomic_inc(&cpu_buffer->record_disabled);
> -	}
> -
> -	/* Make sure all commits have finished */
> -	synchronize_rcu();
> -
> -	for_each_buffer_cpu(buffer, cpu) {
> -		cpu_buffer = buffer->buffers[cpu];
> -
> -		/*
> -		 * If a CPU came online during the synchronize_rcu(), then
> -		 * ignore it.
> -		 */
> -		if (!(atomic_read(&cpu_buffer->resize_disabled) & RESET_BIT))
> -			continue;
> -
> -		reset_disabled_cpu_buffer(cpu_buffer);
> -
> -		atomic_dec(&cpu_buffer->record_disabled);
> -		atomic_sub(RESET_BIT, &cpu_buffer->resize_disabled);
> -	}
> -
> -	mutex_unlock(&buffer->mutex);
> +	rb_reset_end(buffer);
>  }
>  
>  /**
> @@ -6881,32 +6859,14 @@ void ring_buffer_reset_online_cpus(struct trace_buffer *buffer)
>   */
>  void ring_buffer_reset(struct trace_buffer *buffer)
>  {
> -	struct ring_buffer_per_cpu *cpu_buffer;
>  	int cpu;
>  
> -	/* prevent another thread from changing buffer sizes */
> -	mutex_lock(&buffer->mutex);
> +	rb_reset_begin(buffer);
>  
> -	for_each_buffer_cpu(buffer, cpu) {
> -		cpu_buffer = buffer->buffers[cpu];
> -
> -		atomic_inc(&cpu_buffer->resize_disabled);
> -		atomic_inc(&cpu_buffer->record_disabled);
> -	}
> -
> -	/* Make sure all commits have finished */
> -	synchronize_rcu();
> -
> -	for_each_buffer_cpu(buffer, cpu) {
> -		cpu_buffer = buffer->buffers[cpu];
> -
> -		reset_disabled_cpu_buffer(cpu_buffer);
> -
> -		atomic_dec(&cpu_buffer->record_disabled);
> -		atomic_dec(&cpu_buffer->resize_disabled);
> -	}
> +	for_each_buffer_cpu(buffer, cpu)
> +		reset_disabled_cpu_buffer(buffer->buffers[cpu]);
>  
> -	mutex_unlock(&buffer->mutex);
> +	rb_reset_end(buffer);
>  }
>  EXPORT_SYMBOL_GPL(ring_buffer_reset);
>  
> 
> -- 
> 2.43.0
> 

-- 
Vincent
