Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797144155;
	b=Jb7BqnSBSSU3Mi/GsFBYy2zNu6FAibxhaaRmyQvbfxJoNAmwQ4SGw6sX0myw9pagO4cE
	 /Y7xfUE/rkOOZICmD+kfHyN8+ZKvhpBtL75VnTFGepUutmYnioIUtuMNteqZIMPz9Bi92
	 eM439QN+NQP0ZFNKOuETMGIo8g1AWiBBcLuj28DaFgvDDwthLiGP2ATomQjze8HvhQ7wn
	 VdnIdqXFcK6416zFbtuqzmYsnIkzd8/53PTLo2lOxRgPO+fovRIh3Kvvu53/D5zyy4spu
	 jwZ7EQpkF7QcyZZRU7RYNqkAlr6FIxX2mkMUxt4eu7URZYTyYFdm6h6hKp+Ji139eYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797144155;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HsRpe7VnBzoLfeQlhIJ9HR/RT506mZoBJ/HRwesMzfU=;
	b=kJTyTBS7hw5X+8iE4OE9WdLDLtyCxzerd7/mCWHdU/emUFSMl6k3Q4Qa2cffLtmtnQTy
	 qejvsaPw8XVsPe5eILwmVF8l9WCCOS/lLlHOgU4Qwi4j7G/gyIdGAeRtgXeYKv5pIF4Zz
	 T9Sg2X4biHTxTRr/BHdmo9W6KNWAHagTxzY5C62xQvak0qqhDDCS2UYkaLliohRydIy0+
	 UZXnacgzf665r1CJun7FzwS3bCF3W2Lx9KVKhbqF5REPLt41jaaTW7r21uKJ8SUnobSoF
	 vAa4G1VVN9FCPPL+sjSO1hOkXQ1SI6Xebh7LU/7dmWiD6N/CNb5Zg07yNhoa9jk4yvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZaxTbqb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6869606A31D;
	Sun, 13 Dec 2026 06:42:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZaxTbqb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C6911F01562;
	Sun, 13 Dec 2026 06:42:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797144155;
	bh=HsRpe7VnBzoLfeQlhIJ9HR/RT506mZoBJ/HRwesMzfU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bZaxTbqbKosTPg/g9U6QVsAnRONbFD2FDfZx7XdKilWAbRn9TSOA7Mchm7yeOfZeL
	 E+wGePk5KXbo/iWhoM8hZwtyWmwDNSAB7ZBpK7OmBG3hQvXYwu4FVThIf//9/HUIqC
	 oCSPCWlG9FfKQbz7YtkIQ5HKQocn7nYoAXElP4NtErLjCn/7CDPYHg1gvCwpn5OI2X
	 ps6tcqt95505xalt0w9CverGZWwqIG0+UmhAn69jWlhl+cIXvD7HpsyK0kcG3UlTTh
	 uVMG/FZ8nU/nbOFGl2el1cRjmDoxCU+/VYVnHqYGpbOLIYXRoY8nWv9TRBmoTSviCB
	 YVwGsanVpCeiQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Chris Mason <mason@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, rostedt@goodmis.org, linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org
Subject: Re: [PATCH v3 1/2] fprobe: Use unique IDs to tell fprobes apart
Date: Sun, 13 Dec 2026 15:42:32 +0900
Message-ID: <undine-1797144152666110540-b676a25d8f4a73ab@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <1796848784.1.25931.0@kernel.org>
References: <20261208213303.15984-1-mason@kernel.org> <20261208213303.15984-2-mason@kernel.org> <sashiko-outbox-259578@kernel.org> <1796848784.1.25931.0@kernel.org>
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

On Wed, 09 Dec 2026 15:43:33 -0500, Chris Mason <mason@kernel.org> wrote:
> On Wed, Dec 9, 2026, at 3:02 PM, sashiko-bot@kernel.org wrote:
> > Can these u64 pointer casts perform unaligned 8-byte accesses on 32-bit
> > architectures?
> [ ... ]
> > On strict-alignment 32-bit builds, this triggers CONFIG_UBSAN_ALIGNMENT
> > warnings on fprobe entry and return and risks alignment faults.
> 
> It can't fault.  32-bit riscv, powerpc and loongarch access a u64 as two 32-bit
> words, and the shadow stack is aligned for that.
> 
> UBSAN does warn about it, for example on 32-bit riscv, and that's new in fprobe.
> But the function_graph tracer has the same warnings without this patch, because
> it also keeps u64s on the shadow stack.  It doesn't look worth a new version.

Yeah, maybe when we port it, we will use put_unaligned() and
get_unaligned() to avoid UBSAN warning.

Thank you,

> 
> -chris
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
