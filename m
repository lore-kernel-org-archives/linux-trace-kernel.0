Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116106;
	b=tWw0o/SZ9LOHGbJZK73ARyNP/v+bq5Dut+x1wWckPlKum4OVyWvNLVqMvvMINB33cBfO
	 oqe0yLmUzcDVXoTqafAlJg1RHAcmlI6cv5NzY18omylw85XHIoz9/MWs+SBb4AT5to1Ke
	 OkdWczE/GPQVCBd+zgSFXYHpmepSGzle4dlm6uV+GN8vibSOlLjL+8f1fUQcmHh1cLB8u
	 l54K7Z76vYHKCX6qp40GA+z5lQG9vBpVlEFHeF3GJiDgQ++4jiDwiimr+cbQCrf+2XXhO
	 YuI/xzQhFFfULJHHwutqtawJ0FY8iDXuIrLAysWh9YnbdrS2T8uovNtUNYIJ9Jje1uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116106;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Q9WPd0/9ASJMzB6WJI5stAx2MgAdQYm4K6lY/Pnuwo0=;
	b=QpTDuQ74yeGwibG6f0WjM/0eH9FdKhNncp/blbwxUsHha6qQOIX8/HapRn+uzbzv/YPO
	 pEmy9fKa3aGQpK47j32LX/2D9gcxLhJITDN1Yh8/zAcEP1he+wGJQ04P+kXFZS9MlxvY1
	 DAJl/RvujAWXqioFCVq/JsBkugNICXDvOCaC6aHSnnP6//HGdYM+n1HKulGf9Pz8Ds/Vq
	 lhYWC7kV93/OE7yAkndhAG81PVyfuO4JRcpSgYxC0RyD60MQhQn1hiXfkUq/g1gE1RVDw
	 LNSwA+4Z6fEW7IaqwhWDJ2zgM9aj4EnXgy0DlA0wltjfjnjTh+W1NtITNkWfAcLLpPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XYoAChwv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAE91606A31A;
	Thu, 24 Dec 2026 12:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XYoAChwv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D56511F000D9;
	Thu, 24 Dec 2026 12:41:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798116106;
	bh=Q9WPd0/9ASJMzB6WJI5stAx2MgAdQYm4K6lY/Pnuwo0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XYoAChwvQpW8Bbh8ryhMEiyGhPEiM81eOrxrnEwVaH+OZgtAkST8HqKoQWFvpvJhf
	 SuvisIgqGN6h9OidJbs2mZMmvmpFA24XW8/j9DdRCTJmc4DHJ33OpJGGfvyfQr3lLS
	 e3ffvdt5b6+jyhqCcJjRrlorZiyJGRKXBvWq/GdrLAlHn7EkAiJaUGSP43AFRlzDk7
	 9IL+EYhDPDQpgVGU4NuD7cvqyk3qiRv0TODCt35tH3E3GKW9+fXZYLWFgUEHCkSxj6
	 rr/ZNvA8kcqXjxUIHNlgvvN7a25ImduQL1ljiRTidC0ZovNobpUJOEFNkGc67hkDrX
	 OdQQphfExF6WA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
Cc: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] tracing: fix non-RMW atomic barrier usage on nr_records
Date: Thu, 24 Dec 2026 21:41:44 +0900
Message-ID: <undine-1798116104020213786-5755de28f054dd30@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <179790806012.1290947.2771561486721334254@otcaix.iscas.ac.cn>
References: <179782992659.3852368.12015866900263678465@otcaix.iscas.ac.cn> <179790806012.1290947.2771561486721334254@otcaix.iscas.ac.cn>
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

On Tue, 22 Dec 2026 02:54:20 +0000, Yang Wang <wangyang25@otcaix.iscas.ac.cn> wrote:
> trace_recursion_record.c pairs smp_mb__after_atomic() with non-RMW
> atomic_read() and atomic_set() on nr_records. Those barriers do not
> order non-RMW operations on weakly ordered architectures.
> 
> Use atomic_read_acquire() on entry to ftrace_record_recursion(), add
> smp_mb() before re-reading nr_records after updating parent_ip, use
> smp_mb() after setting nr_records to -1 when clearing, and use
> atomic_set_release() when re-enabling recording after memset().
> 
> Found by static analysis and manual code review. Not triggered at
> runtime and not tested on weakly ordered hardware.
> 
> Fixes: 773c16705058 ("ftrace: Add recording of functions that caused recursion")
> Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>

Looks good to me.

Acked-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>

Thanks,

> ---
> Changes in v2:
> - Cover both ftrace_record_recursion() and recursed_function_open().
> - Add Fixes tag and thread under v1.
> 
> diff --git a/kernel/trace/trace_recursion_record.c b/kernel/trace/trace_recursion_record.c
> index 0452c9c4c..dbf2a3253 100644
> --- a/kernel/trace/trace_recursion_record.c
> +++ b/kernel/trace/trace_recursion_record.c
> @@ -33,9 +33,8 @@ void ftrace_record_recursion(unsigned long ip, unsigned long parent_ip)
>  	if (ip == cached_function)
>  		return;
>  
> -	i = atomic_read(&nr_records);
> -	/* nr_records is -1 when clearing records */
> -	smp_mb__after_atomic();
> +	/* Pair with the release that re-enables recording after a clear. */
> +	i = atomic_read_acquire(&nr_records);
>  	if (i < 0)
>  		return;
>  
> @@ -107,8 +106,9 @@ void ftrace_record_recursion(unsigned long ip, unsigned long parent_ip)
>  	 * the recursed_functions array, and it's likely that "func" will
>  	 * be recorded again.
>  	 */
> +	/* Order the parent_ip store before checking for a concurrent clear. */
> +	smp_mb();
>  	i = atomic_read(&nr_records);
> -	smp_mb__after_atomic();
>  	if (i < 0)
>  		cmpxchg(&recursed_functions[index].ip, ip, 0);
>  	else if (i <= index)
> @@ -187,11 +187,11 @@ static int recursed_function_open(struct inode *inode, struct file *file)
>  	if ((file->f_mode & FMODE_WRITE) && (file->f_flags & O_TRUNC)) {
>  		/* disable updating records */
>  		atomic_set(&nr_records, -1);
> -		smp_mb__after_atomic();
> +		/* Publish the disabled state before clearing the slots. */
> +		smp_mb();
>  		memset(recursed_functions, 0, sizeof(recursed_functions));
> -		smp_wmb();
> -		/* enable them again */
> -		atomic_set(&nr_records, 0);
> +		/* Publish the cleared slots before re-enabling recording. */
> +		atomic_set_release(&nr_records, 0);
>  	}
>  	if (file->f_mode & FMODE_READ)
>  		return seq_open(file, &recursed_function_seq_ops);
> 
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
