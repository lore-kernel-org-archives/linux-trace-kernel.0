Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407816;
	b=EOsMSr+Sm5qDrDCbYgeD5TnDkc3DgL34+BEFxahIdTNAZQ5acb4q5wxuwVG55JykhJ5B
	 dL+lgX0PwB6wEj/axzY6XagV4sbazFohv0jIVQxJYpRaI+yxQ5JFmg7lGP3V29EWKIYWV
	 fseVO0b4LXHQCG2N2j+joK0D4II8Z3t0MZuZp/R9Xe46/SvZR1IkntdL7LQrIGq57y554
	 mVa+jq0WZZKdnhHiLiBolpfJlGrUS3OzFP2TPsr0801njxONdrXJesCbPPu3xluANA/Cu
	 fITCMCejcD0PoPfV//AVyF9wsgngFCgJlM2m62kb1rrERnNTnJgRJCA2ihEE/YaUABw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xCLtaTslrqw5ntrmp7LYaaaT+ZJKEh1oRk1s8vhOcLM=;
	b=J2FVdjN8vY8uWFCpAzqCGUggfPNavQJuT1TbwmKUXzdM7YVDfww+b6v0MuhXuecH9aGp
	 yyRiRMdKbOcTeiqUNVY5QmgY7ggz+nOjWhiGRvj8Jq/WaV6D19DI/8IkvpD23tb5+aCTJ
	 7ajitgL5FRJ9OOzp2ULoNtFxtbZyv4uKJgD8+t0Zhau+Jnx8mbsEE9B17jZHm5g2EVt0H
	 Ok8vqjT0uelLShloGhJk5XXgHKmVg6A80vkThCadKU+0pXFtGBdj6oH0Cf2+TiWHS1MOu
	 jrPBb0GbDFD3HPnMrQT22BhxSKH6qoFAw7DsbXIAW0JfPxfnO6baqx1cMGZfgASOCLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yOl4RkgZ;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12144606AE84
	for <linux-trace-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:10:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12144606AE84
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yOl4RkgZ
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so10195755e9.3
        for <linux-trace-kernel@vger.kernel.org>; Fri, 04 Dec 2026 10:10:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796407814; x=1797012614; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xCLtaTslrqw5ntrmp7LYaaaT+ZJKEh1oRk1s8vhOcLM=;
        b=yOl4RkgZnGYRhQG347w4fB1Lj8/gL+wKVBNyNZo1yRW0XHG4c/5EJNIuoRfXv+rn1v
         OhIq3XEHszvrP8p1SGc/tMr83+FtkxoMaAO4YUR/LMrFZPEowG0sWLVFNFoggPwAjAz0
         uM2KDDtc/5NrrVQ97+azq6d/BxBfefQA0AxhBqTue8uAlmps5oVghVABpPFMDnnvnqCn
         cvOeOenKoA1knrSEtJcBHdj1hFscEz2mKOcV/Wuqa9tt6TDamDU6gL4jN/DmiAQ+kYFR
         KFP9elEe/f+cHt+i2mnrB1SZhNTLLtutL2bVnJg0QuW9i/ZMWCTjhNB1NWA8c01v76xm
         DcLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796407814; x=1797012614;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xCLtaTslrqw5ntrmp7LYaaaT+ZJKEh1oRk1s8vhOcLM=;
        b=QAJcBYbMuO3/WaT8bah9U3MtO2dvvldFJEqWsi5H0Cuhg6NKzzkmW05a0dU3CJdS/d
         cJ4cJOCFQMbLIw7raEpwVF9q1ky45kV5v0xRh0fKGAq00clxV32ZGvvsic4MPnFazZ4I
         LFvCabr9ZymdzzdEtEO1vOpMz5Pbslrc4F89Zfq81BmCK2wa7YGSjIZ1fZSX1t4i6jlx
         eEDFIN3APSChbmbOM0IxpUBSrR9/NswodO15g+KMjxHhGbCIMs9Jz3IGu5SMhXqKqvz0
         DB/Dw4CC2kXauOsm3yrijeHOZn1iZvxVoYCHYoG0XAS2oCt3kkrcQ4se+qLbnbTcYgKD
         MoCw==
X-Forwarded-Encrypted: i=1; AL+hErFpyW5kyI0QvHp7EUaw/PJQemBzuiNjTVqOeBFMrjbFbL7mbDmc1+cr3yfs99W/pMKiLvoCaOQkIrHDe5Cy/UfTLSc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3Pdfhkwsh7nrag+KrhsNn0RShyIuBvot64oiDBPfzjCpOJoCz
	IGz+U6dAmqEMPiO4we8KKcGsqe39CKSGV9dEnRbVOiuKTIIxi5ZOhfd9
X-Gm-Gg: AZFdTZeYwHzzpIzL6PVqtsjEdm9vrnG3NW6Lfuu5eqbKm/uBBCbVCtCKA13Dl4MKwqo
	BZX3DIYzYRtkOSRTJeYvMu9YQJgrUOrERkjYe+9P0jDWZZQzVHQe62wW1P7a7QKR+hQq92FSEaE
	dfFgqsbPase1q5lpV84e6lVHfj7FxKyvEONKEMkJDVngFNQbOzjRZqSUBxIGYOk93I7AKM0IWA/
	t4ZjGduZdWPJDYmBTmrFG5GnOIU9QwJtKoAe9UUs1Y8U8fyn4UCCiCqb2KrmSo/27jpmWoZjJa3
	HXCEcA14B4m67LNueR/Ixqp2b9RD3vr7WjlLEGqanI+1cP4bhfTRc/LYiqvApx/Sqta+jRYEVG3
	dJqHAbSdtM+a1AUrARDyFQVUDhePWn+2VDzcs1VLU3PPYMrYuF6RVWWSq5B1hrDg8Yit9mXvkaj
	K8yj8jU3DfSHJPx9aSn/In3UDFulNkXayzDSwqw0o6QdhZvVuEr2PcQgWBKzlQ7l2jz/RvZMBR+
	Zzsu/QIxwN6ByR20H1iOOnlUOmo1UdJbkk08cnjdt7pcW7vKScx6IrVwOWCP8xlAUdNvqIiLVEB
	L4XszmUZd7MPBEYnzT3f4gs7UQ9r7YSdPniF/ij4X9J2CvJIyPXE25VSzdpTQUPK3v7jYGtxZM8
	2LY36A1BO6q0UP3VdyOMhmg==
X-Received: by 2002:a05:600c:800e:b0:4bb:6118:4f57 with SMTP id 5b1f17b1804b1-4bbeb8cb1f3mr52967305e9.18.1796407814292;
        Fri, 04 Dec 2026 10:10:14 -0800 (PST)
Received: from andreayoga.wind3.hub ([31.189.39.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea29f8casm73670705e9.9.2026.12.04.10.10.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:10:13 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: Vincent Donnefort <vdonnefort@google.com>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	kvmarm@lists.linux.dev
Subject: Re: [PATCH] tracing: Fix simple_ring_buffer writer moving onto the reader page
Date: Fri,  4 Dec 2026 19:10:01 +0100
Message-ID: <20261204181002.139529-1-parri.andrea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axL-tr9eWxTJAV_0@google.com>
References: <20261204164610.37936-1-parri.andrea@gmail.com> <axL-tr9eWxTJAV_0@google.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, Dec 04, 2026 at 05:56:06PM +0000, Vincent Donnefort wrote:
> On Fri, Dec 04, 2026 at 05:46:08PM +0100, Andrea Parri wrote:
> > simple_rb_move_tail() loads the page after the tail and, if it is the
> > head, moves the HEAD flag past it with a cmpxchg() on tail->link.next.

[...]

> Could you replace this with a concise, human-readable commit message without all
> the unnecessary churn, so this is actually reviewable?

Sure, I'll send a v2 with a short changelog.

> > C simple-rb-move-tail-reload-once
>
> Why do we need this if remote_test is enough to reproduce the issue?

We don't.  It only modelled why the READ_ONCE() reload needs no extra
barrier; I'll drop it from v2.

Thanks,
Andrea
