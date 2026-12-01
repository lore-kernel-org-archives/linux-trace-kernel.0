Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120776;
	b=Wo8ibLbB+drFgF5WXBU9bUUhCQYi4IrI6IZgZXR/5lnPo4nW1gXJcIVvplSSEmOElGx8
	 OegzfWyczNXAegCbTw4vNEV0Mtun/tZGt1NztvFUBUiG7qhd8CfYAi9vxfza/wlLACm9I
	 EVZ4BseSSONs/ZTwXL6e1Gc9n3O48T5lWdFp8XvUyUl8ZjaNePXQGngx33LNu0+Bg3DG+
	 D3FnXOiw51BMUeg/+uFpLetm0B/B0FkSOXs2jHMx46XAbC30fRB/BDDLefG5ZoZTzH3IE
	 6dRyHLuTu/QztXMMmIHkFDRWAkNglURWJJr517vtbUZUEJyPi8WUIwvfNCy+C6MIZIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120776;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=mWbNxFqPeapjGgJVMF07CG23aGlzA3mBep2F8cClKag=;
	b=WnatdSnY15XFCgq0svtUWqpuyoyJKZNxJILbMvz1BK2Q1knIX/WKw0TDjNtcHwI85jHS
	 4vgtURopxHLgBcQo7dDTWJv8r0pvfyD/jV95i0yGi33DMhrz/2eLD50W95bYOO43RJ7gI
	 7SSbtf3rZx0sAEdBtddaMyTVAts9RYlAA7Czf0EUK6UsruhS02qhAUeFINSn5rSKqlS1h
	 lPjdourMb+5XfWJGiU6uGRUFT/Cl6sxvNDrEOArJuhS9KIzF1SsFZGrEi436hgLyBV/SZ
	 w0G4GDvQxvUECZeGyc6WOy77fuFUIKfTKifxCDVHvTeWlz8pHvG2YKPZYKHfaefYibg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="27nitV/R";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=GTBbjeJb;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9909606A31A;
	Tue,  1 Dec 2026 10:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9909606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=27nitV/R;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=GTBbjeJb
From: John Ogness <john.ogness@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796120773;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=mWbNxFqPeapjGgJVMF07CG23aGlzA3mBep2F8cClKag=;
	b=27nitV/RV5k+bIB7KjX+0rj2DZSgC5jpfETR+7IipapTrZf4Eu9qPNmmEXP34Y6aspsFsQ
	81cKhnaeAoO9YbfEkjHQTokKy7rP96MIZeQOAAv5C8uq2/a7VkFx6HtkYa6Rh+8CJ8qoij
	/TKAEmYhFkV+alllpk2pfEoSy94ioD49snR7chV33Eo8BPqNFNmZ3yJjRco2VZypVkZA6V
	IY2D1zCE26kakTAG2SdSCbLysfQchWITy0Y4ph57X6IuMWg9CWjAw5vlfbfi6ZAkSnF5x4
	mAY5pHdZ5qXiMs3NDFP5R9mg+yI4g8DNcNW/0polhdi4fmI7TgJxaMMw3FxX0w==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796120773;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=mWbNxFqPeapjGgJVMF07CG23aGlzA3mBep2F8cClKag=;
	b=GTBbjeJbQ77q2/LPjYENk3jr9zAjnj+1/WhdH6FH0iLdtVcMh3FXQhFnP3XMXFYPKCMbaV
	c8e0d3OY0LkaCBAw==
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Gabriele Monaco
 <gmonaco@redhat.com>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org, Steven
 Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>
Cc: Nam Cao <namcao@linutronix.de>, Wen Yang <wen.yang@linux.dev>, Tobias
 Schaffner <tobias.schaffner@siemens.com>, Viktor Malik
 <vmalik@redhat.com>, Peter Zijlstra <peterz@infradead.org>
Subject: Re: [PATCH v3 05/18] rv: Add generic monitor event tracepoints and
 BPF kfuncs
In-Reply-To: <DN94VGIZQ06L.7HW6JYIMAWZF@gmail.com>
References: <20261126130004.127155-1-gmonaco@redhat.com>
 <20261126130004.127155-6-gmonaco@redhat.com>
 <DN6DWMLNI044.39KJNBB9RWCQY@gmail.com>
 <091bc888a43c8b690df49bdc2292dbbd967bdd91.camel@redhat.com>
 <DN94VGIZQ06L.7HW6JYIMAWZF@gmail.com>
Date: Tue, 01 Dec 2026 11:32:13 +0106
Message-ID: <87o6b570vu.fsf@jogness.linutronix.de>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On 2026-12-01, "Alexei Starovoitov" <alexei.starovoitov@gmail.com> wrote:
> bpf_printk is based on ftrace/tracing/ring_buffer and it's definitely flood-proof.
> Last time I checked it worked from NMI and from page fault handlers where
> normal printk isn't an option.

When there is no legacy console registered, I would be very interested
if you can point out any location in the kernel where a printk() will
not work.

John Ogness
