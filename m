Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796629897;
	b=o/AVAUD2O2s8tjmLphlQE4SpJudNBY8nN4l+IjUTZ8Uly42IOfxzQrEjW95bhHFzV28n
	 EOjGrQdOreDsQWxVCRTv4wDLnxI3dS8icUyB256ZQUvFERDiODRF67BD5oFg3QL3xqTyJ
	 NcY163uGKuKasvHheIq6a75NTwJokO7Xg/2bxaqpNn6hQG2nzKW8lUq1bO2d8S+y0FK+9
	 qVTY0MwHdw8e7NVaFsH2J9o5WlabypFRgHpWMVVsYaN2p5dJiZWvLSb7t8kq3COC6s5S/
	 c7SURcp83OhEglx/kw+eiXDa1qX4kN8LPrpR5yZSe0VgS/6QAq6CyAW3JZmdjVPC0zQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629897;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jLaf9/FF3wmYNvjZ6377bXpL+zt/nBmODEltT2eXMJc=;
	b=WD9auaLMcGmRJL6K73pd5XjvnD1QAO9cZkdu7Jr4kqwzfsbnd07JPnBRh72Jrgb3fK3K
	 hJX81++ZeQ+g+l21X3lrfB+qHtiy5l13beznh/oQfNoua5Qr8jSmjvlNdP9N8Qt3cyiCg
	 DkkohtwMf1pHMA4mw7QriJUna8/XDVoFzxCnEgRVB1mjr6XxIBHOtvucn52HtNHHOqNy9
	 Xf4bewwRv0ofXg590Ribg6qgH5I8X6UGPCbK6Oy+7UStI2vJKYliPopU6wBIw1sBGLEiL
	 r/FOHoZTQCupzw+l4SSBXSVTt7LENDbLx+d8DWMiiGa7BcvSJJNgd++kzSFJ4lpUqFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SBN2SIfm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7684606A335;
	Mon,  7 Dec 2026 07:51:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SBN2SIfm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796629897;
	b=x5Lr9faQ7rTKKA12CYB2G6xNbB07fsu7oZtd/w1RJI1VPrE1RtPMLGfCZ++Sq3dTs616
	 ay9QrKwlACe8dOm2H9EHaW8Ilq+uZocPXmqyJhYHNP2UKDS2sbKHr3eU4yIjvsJNga1Qn
	 N3WEQG8m34HeRLdPU86Ebv6LFzuXSxtDiKzYi0/3p0Jcc0joPx76vnag9+P7yFjAlQFlT
	 RYKxmiB83WBbJwo1PmMb3J2fsJtjdAnSP3DxcgFj23bWijn4PsvNDFK+k26yP3F9xzBz/
	 w7CObrkSt18fotk6dpl1OxIj4MGSVJZWhzIQr5UO6zB4zoIYKZMed+bX1TRBcdl8MBg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796629897;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jLaf9/FF3wmYNvjZ6377bXpL+zt/nBmODEltT2eXMJc=;
	b=BiwjqJLaJWOv3xLL4jvKghrDPFGvsLoe1DeX7BUxpfXBnhPAxXn5pGgRgO+GcflJZ8L3
	 i38xHyGYNraewRIraDQcRxKOZ443a1G3XM3AFq9qoc42qWPbrsT8lqSp5vFmzSxi8YIVm
	 Mk7aO+CPyOoOcd1ZAMz3IdswcE604xlpvdyiYPWTmtwCazNsD0HIG7/OXg48Sdu2O6nbF
	 iVtxMDqYdwdIGv0Pw3crXDYQKiB1kFQa8c9tof+dpAIfs4Abu2YU09tfE/wT6r8md3X/I
	 Ln0dacWiqmjq7bdIC9b+U8w1b9FapRtRk/rer+gYfYUEVJFhq+J6CshW6EQw8C4TLbA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DC9791F00936;
	Mon,  7 Dec 2026 07:51:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796629897;
	bh=jLaf9/FF3wmYNvjZ6377bXpL+zt/nBmODEltT2eXMJc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SBN2SIfmgkUeZN4y7r8OuGJiPtNpHSVZ28otUpw50CA115v4DuXqGNGOYhmcpn/SW
	 HX0dj4HlXSvoc0hooOFOBQ+zcFC3L4WX4h4MJNvOpPxSLy1Utx2gGVgarS40v8lehT
	 APFwAcOdxBY193wH+ARcYj1MwxvizNH6nEBtWkc+vd7i6nGtjGzd9tKkyy70qn9jsd
	 O+ONpdi3nQsX40UxX6d83CrkrFMFXn3yqpwcVgQpD0tX7DZQj8l3HARs39l7g/8idX
	 XsOLcXyHPN4C6xNv0+nJkcdpzKDfZNS/HvEkg6AWh1E57b7iMB/As8BLVeUiFOTRaD
	 NXYXuRJPMZ3dg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6FDBB50B8B;
	Mon,  7 Dec 2026 07:51:36 +0000 (UTC)
From: Lawrence Lin via B4 Relay <devnull+deduce.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 01:51:35 -0600
Subject: [PATCH RFC 1/2] kprobes: skip suffix blacklist lookup when module
 has no blacklist
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261207-kprobes-mod-kallsyms-poc-v1-1-0964708222f3@gmail.com>
References: <20261207-kprobes-mod-kallsyms-poc-v1-0-0964708222f3@gmail.com>
In-Reply-To: <20261207-kprobes-mod-kallsyms-poc-v1-0-0964708222f3@gmail.com>
To: Naveen N Rao <naveen@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
 Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
 Aaron Tomlin <atomlin@atomlin.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 linux-modules@vger.kernel.org, Lawrence Lin <deduce@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796629894; l=1381;
 i=deduce@gmail.com; s=default; h=from:subject:message-id;
 bh=MCgaLh9nYWIXh9OHv7DJWPGE15z5rFEXSUg0RGU6h0A=;
 b=/aTmAronk6BSprtk3S81r/4vtlWbW4rfbTOsN8hePosfJ7wpZGD0jkWl/AJ99J93IU3cUxhEl
 tZivBNbaKRMCk2wPol8jB1YEDWqFU0kfxxhkpfVMRFOpbrs224AK4DT
X-Developer-Key: i=deduce@gmail.com; a=ed25519;
 pk=Ws6hmG/zoco3lMoykbeaYjo9S7a6sDddQY8EALjp9cM=
X-Endpoint-Received: by B4 Relay for deduce@gmail.com/default with
 auth_id=1106
X-Original-From: Lawrence Lin <deduce@gmail.com>
Reply-To: deduce@gmail.com
Content-Transfer-Encoding: 7bit

From: Lawrence Lin <deduce@gmail.com>

When __within_kprobe_blacklist(addr) returns false,
within_kprobe_blacklist() resolves @addr via lookup_symbol_name(),
strips any '.' suffix, and re-checks the base symbol.

If @addr belongs to a module with no kprobe blacklist entries
(num_kprobe_blacklist, kprobes_text_size, and noinstr_text_size are all
zero), the base symbol cannot be blacklisted by that module. Return
false right away and avoid the symbol lookup.

Signed-off-by: Lawrence Lin <deduce@gmail.com>
---
 kernel/kprobes.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/kernel/kprobes.c b/kernel/kprobes.c
index f14f7ff45961..a62dc9c3c8a4 100644
--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -1767,6 +1767,20 @@ bool within_kprobe_blacklist(unsigned long addr)
 	if (__within_kprobe_blacklist(addr))
 		return true;
 
+#ifdef CONFIG_MODULES
+	/*
+	 * A suffixed symbol inside a module cannot have a blacklisted base
+	 * symbol if the module contributed no kprobe blacklist entries at all.
+	 */
+	scoped_guard(rcu) {
+		struct module *mod = __module_text_address(addr);
+
+		if (mod && !mod->num_kprobe_blacklist &&
+		    !mod->kprobes_text_size && !mod->noinstr_text_size)
+			return false;
+	}
+#endif
+
 	/* Check if the address is on a suffixed-symbol */
 	if (!lookup_symbol_name(addr, symname)) {
 		p = strchr(symname, '.');

-- 
2.56.0


