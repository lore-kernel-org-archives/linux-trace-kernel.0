Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170740;
	b=29iQ6Tv3O+Dc1VBX8XrAOf/nYJMS+KNfiNHTJkqnz4Wjx6ox0i6s9xJmIXiVSaWaQhue
	 WPquWHGXIsjUIWFP0C+BeCW9JpngYZWFfNIafmVmf+tq9bplea8Wr5Fl0NeKDNbgT53Zb
	 TuWPiPz39te/ke6RchLPxVCHvLV5H5OfZXwtvvOC8W/yrBDsNIUPj4tdEr/aewFSGEpWv
	 I8bpUORd/xe/1CHynd3xe2JxYC2X5f5T8Lq+g47nSipar8OQcZUWLzNodNmrsrcOwddgi
	 vwu7WhmcoAz5oW8dHog8zgXKMfwj6WiRBWcW7XQNXGgtd4SvEiQdcxFpCD0P0PAiDRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7bOkrj0Sb2XtjVLjv++X4TYgssspWZuw3ZbOJC8/EXY=;
	b=QvMjyWIPvw8o+c8VF9Fchlt4uenuEc5HTZpvRVMuL9vdNr++UuImHMQcwa2gjBnELtUP
	 XoFcUtJeen0mQ8ZezQgnJdOMaeUfSmDQF/kk7sn2GN1gc/481FdZ3tu75DqbqLnFXhoEo
	 hebO7NhCUz/SLQRiuZnl3hQIcmm7mW1gWizL61UswuYfwai5mqYgGjslXed3sF/yA8+PV
	 hWoMw2Xt8hdBeJvDkdKAFHH6tc844+vcGbvTWuVo2BxVHG8UiS5vS7Ra1jc0kgkBWOXg+
	 /U9mHqGOIuBUIAZgSTvS+45wtQXYFYjKifjq9KlhsFhaS73cuZlBkAgQfDcLTujQMNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aJ8wXngQ;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E92D2606A320
	for <linux-trace-kernel@vger.kernel.org>; Wed,  2 Dec 2026 00:18:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E92D2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aJ8wXngQ
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-9496473b511so1464783685a.0
        for <linux-trace-kernel@vger.kernel.org>; Tue, 01 Dec 2026 16:18:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796170739; x=1796775539; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7bOkrj0Sb2XtjVLjv++X4TYgssspWZuw3ZbOJC8/EXY=;
        b=aJ8wXngQzUfsxyGiRYuRnV2RZPEbTQ8Saa1TJGD3NXWtFW5UnTcWTDcL6qfaM+3WCa
         lHekoT3y/IL9HMUo4+p8PiAR/2FpnzGsDrZocpLuWbhySn9NE/HEj5vr2rmFkCAiO9gx
         E5v5C2P+WhtAuTEFXT56FUBfiaHu3Ino9wBPklmOWA5Md7BPZyRmfrc8c0QFvEFKML29
         KypZeSk4SXZHJPC27n+975NfseWSQ5CdDa40UcFhlkoqBqhoR5NwxZYAJwiCkykWElta
         hO7fLeW6e0hRq/RQ7xeu0mFqUr/ZOuBp+un15PcFkksxRuQq8ZoLDWU9oKIN85AaR0yH
         f2HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170739; x=1796775539;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7bOkrj0Sb2XtjVLjv++X4TYgssspWZuw3ZbOJC8/EXY=;
        b=WIfMmscHkKW9e4tfrAFiVZ0MJtTSSMEfXYY+XVS6lBS3sfWColDB+sGmPWbYpBIgDw
         n1FdIiOI8BcBcrueXZ6r1fiedHCALvamY6YxKu/dFqzhYAJTa4yBNcFTAugAd7D/g03y
         XR5srQ1Or8fuZyrKTAACqFkrVQJUviWj2oAddUd1w+tQc+KEUl4ZuJCoLg+CFo2+2wJB
         3S/D2wDiLucWNFZyTCzIw0IM94bso5JoqgD4JI90a4m5n30BWfyxkT05DmKFJ/LH2qr0
         Sa6gVBecp5wEKsda7t2kHt1SFlWnTE9Dh8CZhW+n0I/PGB10PVfQsfr75DmqexGbEexL
         M1Gw==
X-Forwarded-Encrypted: i=1; AL+hErGCbZJLEl7yVuD0iXJWzMG8K7De5G0OLIaqojkxZPLY7XptgFp3Xv15mog8FOrzOd4CHC+CKdNyYcGlOcGPE/d34CE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3ukQWoPI/BZ7MnNdUWPmteq/y5XuLurEATShEcIgbmztS+uMN
	X4aB6MRBViwvowjugb/KgPJgvJiU27BQaChN3sYEMRpJKdZe0w8SfdOK
X-Gm-Gg: AZFdTZc+O0kqc65IaZH3xtkHjnyr1VD4VE838obZg6xcrDrEBDHQwp0AEkNCj7Cdnb5
	sAv1zXTQHGwj2T/wJw+r/0f8dnMic79OA0NHbICMlvWHUvXZjmvFVl5yj33EK21xizyLESk4+l3
	LCcWPyi6e5dd/phSCAmqRkjsB+fvwIDHKXZomTpjaBTZhtw7/IWbj0M2oV/wYsR3sG4OOjiYwBR
	SvG0Z4KNJsEIG6h2LCLN4xJtt6zy38UqM6EGweM2OzLVgt6UEixEm60tbVvaPORoyrhtuxRvZm5
	HtNhnDQD5cTH//wOgtEzAYgo++SpUa5RZIr3uLxCO+BiC4W274IbU55DDB1l7cQgANp0dfl8kdO
	vT+OvfJuIzsg450M3W6dG80Q0XxzVQRUqO0wZ65Mgg278n204XRTKkSL4aPf+gMcjC5NuDeZXXE
	41E/QZBoK5/XFX3ax5DfvYeYFUrsn1SAb8XLB3ijnxPryzbpLi0fe9TA6ANUHSwLjsqy6n7QTU0
	PlNV2aN1jrKbnq12lCK/nndZjN7WLFMm00xtCKFQjtaWwbPu4wQwtMpo5dXJGFdwgFXi+nxdSw8
	q/OfIfJqj6bsZT4sbRpVd8ff1GRoe9+//TGrMnRfncDtG9Htjpnb4xy6TXJ1gQnewSEUo3mq9sf
	icZZ74ZkecTWzlqFTz8p5w+jIhrPv0DmgrHwffA==
X-Received: by 2002:a05:620a:84c8:b0:949:6c43:5381 with SMTP id af79cd13be357-949ba8193cemr6293541585a.1.1796170738714;
        Tue, 01 Dec 2026 16:18:58 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949ca98d9d6sm2750985885a.18.2026.12.01.16.18.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 16:18:58 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Josh Poimboeuf <jpoimboe@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>
Cc: Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH v2] x86/unwind: Recover the fgraph return address behind a rethook
Date: Tue,  1 Dec 2026 16:18:52 -0800
Message-Id: <20261202001852.71375-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

unwind_recover_ret_addr() asks ftrace_graph_ret_addr() and then
unwind_recover_rethook() for the original return address. That works
when the function graph tracer hooks the return of a function after a
kretprobe did: the stack has return_to_handler(), the shadow stack of
fgraph has arch_rethook_trampoline() and the rethook node has the
original address.

When the kretprobe hooks the return last, the stack has
arch_rethook_trampoline() and the rethook node has return_to_handler().
Nothing translates that address, so the stack trace ends there:

  => rw_verify_area
  => vfs_read
  => return_to_handler

This happens when the kretprobe is registered before the function_graph
tracer or an fprobe exit handler is enabled for the same function. It
also happens in the other order when the function is reached by a tail
call from a traced function, like ksys_read(): the rethook node then
has the return_to_handler() of the caller.

Translate the address found in the rethook node with
ftrace_graph_ret_addr(), and repeat, at most 10 times, while that
gives the rethook trampoline again. Do it in unwind_recover_rethook(),
so that the unwinding from pt_regs gets it, too.

Fixes: 19138af1bd88 ("x86/unwind: Recover kretprobe trampoline entry")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
v2: the loop stops after 10 rounds, as asked by Steven Rostedt.
v1: https://lore.kernel.org/r/20261125210905.33319-1-evanfengff@gmail.com

QEMU: function_graph, fprobe exit and kretprobes on vfs_read()/ksys_read() in 6 orders, stacktrace trigger in rw_verify_area(): complete in 0 of 6 before, 6 of 6 after. kprobes kunit and ftrace selftests (kprobe, dynevent, ftrace) give the same results.
Found and written with the help of an AI coding assistant.

 arch/x86/include/asm/unwind.h | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/arch/x86/include/asm/unwind.h b/arch/x86/include/asm/unwind.h
index 7cede4dc21f0..b12e1556085c 100644
--- a/arch/x86/include/asm/unwind.h
+++ b/arch/x86/include/asm/unwind.h
@@ -108,9 +108,17 @@ unsigned long unwind_recover_rethook(struct unwind_state *state,
 				     unsigned long addr, unsigned long *addr_p)
 {
 #ifdef CONFIG_RETHOOK
-	if (is_rethook_trampoline(addr))
-		return rethook_find_ret_addr(state->task, (unsigned long)addr_p,
+	/*
+	 * The rethook and the hook of ftrace_graph can sit on top of each
+	 * other in any order, and more than once after a tail call. Stop
+	 * after 10 rounds in case a lookup keeps giving the trampoline.
+	 */
+	for (int i = 0; i < 10 && is_rethook_trampoline(addr); i++) {
+		addr = rethook_find_ret_addr(state->task, (unsigned long)addr_p,
 					     &state->kr_cur);
+		addr = ftrace_graph_ret_addr(state->task, &state->graph_idx,
+					     addr, addr_p);
+	}
 #endif
 	return addr;
 }

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.39.3 (Apple Git-146)

