Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796586359;
	b=rxVlGZbRAkN6akgLhVhkiwwdK1j601hYLyoIGnVuDPmJIiKGW5EgqYnhEfSqrm0/L1nU
	 xtRVbeOu/0C/sxP1su2MxphJN2h31R35Pl5nDs8xkzb/2JHFADF3lPT3LfLS9gYsoqnkW
	 aIpVmFERJxJ8XqfLhfz8psl+oxPU4kImzdB+1Kkwic8zceGfevTQjdUu6GSwLD4gBFiUx
	 MIoSWGWBaXPxEGG51X18cW7j9BZ9u6qjxRz5ry7ABa0DPkCiQxnziE8XYr/5phhamTd16
	 L4adEbZqpNGIFQG8EKx/RCO/v9ZX+tABqkR4nampRwWWe+Hi/ngjrD3CYZp5JZwVNdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586359;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Rj1OkkzXZKTSiQk8qjOAAH7TE0B63K307Kj4qPzTd8s=;
	b=OU7tTKiYnv0yVfTuzNVTVpxrsfLBSQHu39oxIRcLPnf2pRepUhaB63v9kL8sNjPG1l3o
	 2ONMdm9Ey1O8pnM21Xhcwrq/kAH3MUhYQc4t7Xt3Ruz5+84HlMR5FdaSR5LMug6jBSZPF
	 UxMgF39dQqYYxDXXqfoCiuoswhv8Ce/wJrHWAu/0ZOI7vnN7X81f9pEnpEIrG13C8j22D
	 j0LKoHwaeRtdgKb8uSkY80d1dOP97r6rZAjwxqii74k6O2Eljp0dPo482NGogM7mKbgzh
	 Qdok/Z0gm/TD7ensqMlwIup+aaB9XiE3YpIiJVxtEHPmzh9PbbuxDAc3L28isvi9Vwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=NuIoIkN3;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=HNtvvXHC;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8952E606A31F;
	Sun,  6 Dec 2026 19:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8952E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=NuIoIkN3;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=HNtvvXHC
From: Nam Cao <namcao@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796586356;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Rj1OkkzXZKTSiQk8qjOAAH7TE0B63K307Kj4qPzTd8s=;
	b=NuIoIkN3x75B9L9Xmzb7xT+9aBKAYb/W9/NZzsCh5ymxl6HyO/R8DgGEIWd//njKvnXvZ0
	L6vnI4wgLyOCZojdtoZ2Xz1SQWqPUDciwKbSMkAWSZ5RTnDxaCdcAYImOha1gLOVKxFFtJ
	rMijG3td4oS/ay+/bQb3rIthTrv/O3x8yvM8L36lMp35PdRCiY49FCoc/m0ZwymLafiNTo
	atllsBJIPbtu0VBEH9OIPm/usPqAwef/3NEI0+Q2a59PclrAEj4DWaYH3bX+L8JlC5ZvXe
	CaWupvIR8pUXGVQJD1oMaWizQ9tq5vk55YPKHIgUbL4QozAkOjIbTg6fQni/TQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796586356;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Rj1OkkzXZKTSiQk8qjOAAH7TE0B63K307Kj4qPzTd8s=;
	b=HNtvvXHCmrLkAvA8NBvMRz/46kui0HCYpEtA5MmO9pPe7vb4POImsRUbKO06UUMm7PAlSc
	yGrFTYMlai9/qDBg==
To: Gabriele Monaco <gmonaco@redhat.com>, Alexei Starovoitov
 <alexei.starovoitov@gmail.com>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org, Steven Rostedt
 <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>
Cc: Wen Yang <wen.yang@linux.dev>, Tobias
 Schaffner <tobias.schaffner@siemens.com>, Viktor Malik <vmalik@redhat.com>,
 Peter Zijlstra <peterz@infradead.org>, John Ogness
 <john.ogness@linutronix.de>
Subject: Re: [PATCH v3 05/18] rv: Add generic monitor event tracepoints and
 BPF kfuncs
In-Reply-To: <7d3ff99e29991dadc6630acfb2dfef867334c66d.camel@redhat.com>
References: <20261126130004.127155-1-gmonaco@redhat.com>
 <20261126130004.127155-6-gmonaco@redhat.com>
 <DN6DWMLNI044.39KJNBB9RWCQY@gmail.com>
 <091bc888a43c8b690df49bdc2292dbbd967bdd91.camel@redhat.com>
 <DN94VGIZQ06L.7HW6JYIMAWZF@gmail.com>
 <08aa4bd5bbe71cd546f17fa9240154d7de32966f.camel@redhat.com>
 <DN9PPGBRV63F.21DUTL1IQVKIV@gmail.com>
 <7d3ff99e29991dadc6630acfb2dfef867334c66d.camel@redhat.com>
Date: Sun, 06 Dec 2026 20:45:53 +0100
Message-ID: <875wx6yyz2.fsf@yellow.woof>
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
Content-Transfer-Encoding: quoted-printable

Gabriele Monaco <gmonaco@redhat.com> writes:
> On Tue, 2026-12-01 at 21:25 +0000, Alexei Starovoitov wrote:
>> Porbably no need for copies.
>> If your names are in rodata than __str suffix on kfunc args will do. Lik=
e:
>>=20
>> =C2=A0 void bpf_rv_da_event(const char *mon__str, const int *id__nullabl=
e,
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 const char *st=
ate__str, const char *event__str,
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 const char *ne=
xt_state__str);

This function signature works fine for DA monitor, and somewhat fits the
LTL monitors. But I fear it will be inadequate for future monitor types.

I am not sure how to write a kfunc, but perhaps something along the
lines of

void bpf_rv_da_event(const char *mon_type__str, const char *mon__str,
                     const int *id__nullable, union rv_data *data)

mon_type__str determines the data format in *data, and for DA monitors
*data has (state, event, next_state).

Nam
