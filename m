Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326695;
	b=Ap0bl5eDIfgHyy5ZeVfFkIbwugV1b/zaazwfO3D2MhiubKZbA1cGchlFowY+2rIFvvQk
	 WLm6fsAqkgTIN8lW7qr4bvKD34xWNqXj5v7TZtIFCK2mZc6MYyqjJ11NT1NbfpC1dM/hd
	 Re6J6cgUwYvKaNKo5DSgyMziRJiEM+3BlmqHJBBsO+N09KjI0LemjbwYlAZ9teeySqJBI
	 rRI3lzJW9hqAQa2czklTzA+QOGXvuKi6QhNc/TKhSumm3UUeP/Y3AT4lHo/UkQw8x33SK
	 ii4p4yHUBtp8FmgGirvXe+WXRH8KuZ74xNWWcozy6qQlwoCyxqFuVh6rHpT/JvX2VMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326695;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=sl3eFKBgsX1BgMjYUKej7kbRV/Mu8xysS6UNpvKt6yc=;
	b=D2WSpBNZGlswKmnhZgBZ/qDD3QKL6zkqQD8j4pBdEEQw4PZagAvQVYTP9w9DdrHaMUmK
	 +yrjyHFRbsmw71B3aDQ//hFQJA3MfepkMc/HtZPPkebCaEIRNSH38uC5spTx8k1Uc1EjP
	 969/bYIYfOh+C2+Y1hzLDQKmSsmfE6jxyVie/sKSEZfMDsxG1aJ82bolKaRWDGzRo6mgf
	 xULQtLbCPm6eFklBcHyYyi8pdykAJ5kz4qJ2Uw8UFCS/Ef+jo1serdrO7sUnOxEj+jVlK
	 ZGYlG04I9/ttDwZgCfm1BEHF+aOruje4rWT29GZk5rOv10cMW+dIEv4mnxeLmposmqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XUCf3cCN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD95A60A3808
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:38:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XUCf3cCN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 427C21F000C2;
	Thu,  3 Dec 2026 19:38:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796326695;
	bh=sl3eFKBgsX1BgMjYUKej7kbRV/Mu8xysS6UNpvKt6yc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=XUCf3cCNbtB/bqplNjW1nqlwFSaI7x1aMbAr5Fny5QtYv9afvQUEcGOvbVz9/AzqH
	 v24vo9Z4F+5XER78RBplgCr0BlmsaDgkzvDCmLoE3zyfgw6gEF7znyTdBToi3FSxTF
	 LAEk8wJFlPt11q4KPTep1nE9fjRLdT+twsb6HRSeC4vQCyZz810w8xyTKmbYosgZX1
	 HRJwhqUg2u2nHwPWvFJY+5U04+QIM0u3JU4jG5FLhrkL2E0kYHxxR3MSv8nURtwcp9
	 PTHhQBszYuW1+/2FKcdbERgdwz+cd5AMLWU8Fef7gZW8leu/i0G0LRz77+S+A+xbTq
	 +VpA4lRrurZkg==
Message-ID: <sashiko-outbox-248526@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 11/19] ring-buffer: Use panic-friendly locking in
 ring_buffer_iter interface
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vincent Donnefort" <vdonnefort@google.com>, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261203190007.2431041-12-vdonnefort@google.com>
References: <20261203190007.2431041-1-vdonnefort@google.com>
 <20261203190007.2431041-12-vdonnefort@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 19:38:14 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ring-buffer: rb_reader_lock() still deadlocks on non-NMI panics
- [Medium] ring-buffer: lockless rb_inc_iter() can dereference NULL or
  loop forever
--

commit b583ab4b894210054f1b1cf5e2a158a5ba95e6c9
Author: Vincent Donnefort <vdonnefort@google.com>

ring-buffer: Use panic-friendly locking in ring_buffer_iter interface

This commit switches ring_buffer_iter_reset(), ring_buffer_iter_peek(), and
ring_buffer_iter_advance() from raw_spin_lock_irqsave() to local_irq_save()
and rb_reader_lock() in preparation for dumping remote buffers on panic.

> diff --git a/kernel/trace/ring_buffer.c b/kernel/trace/ring_buffer.c
> index 554013a189b96..9b8b6133bce87 100644
> --- a/kernel/trace/ring_buffer.c
> +++ b/kernel/trace/ring_buffer.c

[ ... ]

> @@ -5707,15 +5710,18 @@ void ring_buffer_iter_reset(struct ring_buffer_it=
er *iter)
>  {
>  	struct ring_buffer_per_cpu *cpu_buffer;
>  	unsigned long flags;
> +	bool dolock;
> =20
>  	if (!iter)
>  		return;
> =20
>  	cpu_buffer =3D iter->cpu_buffer;
> =20
> -	raw_spin_lock_irqsave(&cpu_buffer->reader_lock, flags);
> +	local_irq_save(flags);
> +	dolock =3D rb_reader_lock(cpu_buffer);
>  	rb_iter_reset(iter);
> -	raw_spin_unlock_irqrestore(&cpu_buffer->reader_lock, flags);
> +	rb_reader_unlock(cpu_buffer, dolock);
> +	local_irq_restore(flags);
>  }
>  EXPORT_SYMBOL_GPL(ring_buffer_iter_reset);

[Severity: High]
Can rb_reader_lock() still deadlock on cpu_buffer->reader_lock during
non-NMI panics?

rb_reader_lock() only uses raw_spin_trylock() when in_nmi() is true, and
otherwise calls blocking raw_spin_lock().  Because ring_buffer_poll_remote()
acquires cpu_buffer->reader_lock with IRQs enabled, a normal stop IPI from
panic_other_cpus_shutdown() can halt a CPU while it holds the lock:

CPU0                                CPU1
ring_buffer_poll_remote()
  lock(&cpu_buffer->reader_lock)
                                    vpanic()
                                      panic_other_cpus_shutdown()
  <stop IPI, halted>
                                      panic_notifier_list
                                        ...
                                          ring_buffer_iter_reset()
                                            rb_reader_lock()
                                              raw_spin_lock(...)
                                                <-- spins forever

The same deadlock also occurs in ring_buffer_iter_peek() and
ring_buffer_iter_advance(), or when an NMI stop fallback halts an
IRQ-disabled reader.  The panicking CPU then hangs inside the panic notifier
chain before console flush, kdump, or reboot can run.  Should
rb_reader_lock() also check panic_in_progress()?

[ ... ]

> @@ -6414,11 +6420,14 @@ ring_buffer_iter_peek(struct ring_buffer_iter *it=
er, u64 *ts)
>  	struct ring_buffer_per_cpu *cpu_buffer =3D iter->cpu_buffer;
>  	struct ring_buffer_event *event;
>  	unsigned long flags;
> +	bool dolock;
> =20
>   again:
> -	raw_spin_lock_irqsave(&cpu_buffer->reader_lock, flags);
> +	local_irq_save(flags);
> +	dolock =3D rb_reader_lock(cpu_buffer);
>  	event =3D rb_iter_peek(iter, ts);
> -	raw_spin_unlock_irqrestore(&cpu_buffer->reader_lock, flags);
> +	rb_reader_unlock(cpu_buffer, dolock);
> +	local_irq_restore(flags);
> =20
>  	if (event && event->type_len =3D=3D RINGBUF_TYPE_PADDING)
>  		goto again;

[Severity: Medium]
Can lockless rb_inc_iter() dereference a NULL iter->head_page when
rb_reader_lock() fails to acquire reader_lock?

When rb_reader_lock() returns false, rb_iter_peek() and rb_advance_iter()
run without cpu_buffer->reader_lock and call rb_inc_iter() when advancing
off cpu_buffer->reader_page:

kernel/trace/ring_buffer.c:rb_inc_iter() {
	...
	if (iter->head_page =3D=3D cpu_buffer->reader_page)
		iter->head_page =3D rb_set_head_page(cpu_buffer);
	else
		rb_inc_page(&iter->head_page);

	if (rb_page_commit(iter->head_page) & RB_MISSED_EVENTS)
		iter->missed_events =3D -1;

	iter->page_stamp =3D iter->read_stamp =3D iter->head_page->page->time_stam=
p;
}

If the interrupted reader_lock holder was between rb_list_head_clear() and
rb_set_list_to_head() (for example in rb_update_remote_head() or
__rb_get_reader_page_from_remote()), rb_set_head_page() returns NULL and
rb_inc_iter() crashes with a NULL pointer dereference, aborting the panic
dump.

If __rb_get_reader_page_from_remote() was interrupted while prev_head was
detached and RB_PAGE_HEAD was cleared, rb_set_head_page() can also loop
forever walking the ring without ever reaching the detached head.  In
addition, on remote buffers atomic_inc(&cpu_buffer->record_disabled) in
rb_reader_lock() does not stop the remote producer, while lockless
rb_iter_reset() -> rb_update_remote_head() still mutates shared
cpu_buffer->head_page, cpu_buffer->commit_page, and RB_PAGE_HEAD bits.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203190007.2431=
041-1-vdonnefort@google.com?part=3D11
