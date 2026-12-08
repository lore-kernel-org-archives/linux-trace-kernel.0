Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701544;
	b=Pa5vLRf/mZIBuUXPBDuIDaoJLnEtsTwKeVkfxlIxnLy7h/iNUuaDZt+D/8V+P1s/ZHNo
	 e0lScmj0+Cq2evPmwHAN7C1/KE8oZyiQ6qkxKMqjTzymTzZrHb9U2cNLDVFJdyJQsZvaj
	 jQCJT4BYsLFVdekUSc2PTXP8JY0bweBMvrlsjUZ+9Ch8wHvQdr+tv3AMSbO4WPYO0mFs+
	 CkQxHwweVx6Q7ZfrbuoEwCnc9aZ+7lUZi9zug/Roy5Z+47WWiRnJfNVKtHwpPm3vPuooS
	 oOdN6lS/+pAupWouCG0GeR6Z5mObZ2GexHANOnM8KA7juvg4/6Telkpm9CAeCjrqBzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=TCJ2XlNlDplYQ0pr4FvrJB1pecdDiIyZ6FGDY1MbXRo=;
	b=eFfOGkCy8hz59YPMHkJQuM95/5gkzLwwvXf3wRRugBC1IYGHd8Djk9cdb6IZNhqthlAG
	 cTaLSCU2GLleV+Zi+ed277DBXwE6lkTixXvCSnk9GsaevQXESfJiBW5G7rZXxL8QkJ3cA
	 Q0Hvbfzmb8LZnbH3XssUSOl27zfxe0Cjo51I9Wr+4zayfAq+kr5pLQJPbi3Kve4hDLOTT
	 2I48KpFcnGMAD54HROcaviVBJB0fu0Deen7F0CuoViAkk8QJ32GQIOxHmQTkjrJrDQuMo
	 B/4kw0FhLnHh8CcfwX3agS+nYPndB22lAiQ94kBlIhQllu9bKt0spLAxmHkDzOrHLNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=eA6+vGFe;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42912606A333
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 03:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42912606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=eA6+vGFe
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso25888305e9.2
        for <linux-trace-kernel@vger.kernel.org>; Mon, 07 Dec 2026 19:45:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796701542; x=1797306342; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TCJ2XlNlDplYQ0pr4FvrJB1pecdDiIyZ6FGDY1MbXRo=;
        b=eA6+vGFeDYm/RA9XNtBTctcALyXSb25MJ+LamKHD0BGymT+TRdYlFczNWz0BqhaeqT
         oLdxLLKQvnx7LqTlBUXl9dGfAUG+2rpd7iI4+0m5DLgkkRhDdQx325M89lqSpTvIRmMw
         6Jr2lgxeWPFzdEuiTYYf533bp9QQATvQacLVo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701542; x=1797306342;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TCJ2XlNlDplYQ0pr4FvrJB1pecdDiIyZ6FGDY1MbXRo=;
        b=k8X00jw69mAsmcQM6vhZ4OjqoLM9D00fHiE3/pPFrnFqlYCC1ct/hwNPzcUV1qry6e
         m/nVY1LQkkfn8P10/T6qGviYRhMEdsx5NC/gZyubfTWOxjKt0slyuPCOzNOXhuMlg/kn
         nRmVqOK0U5Hq4PBTX5bMsHZolzmXNgCg9SS4z/0wwn5H3v5pN6SSKKeU6ixZ/aYPXrQ/
         wmENTOOZvlzkTxl+6wVFbnr4GNcehQYJ1CmOGUVlVPhDVubWTVa7nV1Acv7hfid3EoIK
         iLZIWjf7j5zpQm68BgwZY01mwfWbA1PXMN4aOn8mg6x5hzcH3RzrjRb1p8gXVfJggrMZ
         HDLQ==
X-Forwarded-Encrypted: i=1; AL+hErHOqjfuno/johaeCfNLs4e1Z3JxV1B/WGmOOw+jSqEUad/+9s2xmxA83Z0m/F6onrWfPgIQ419e9usuhP2IsHuX+y8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+wkR9bOZZ90h0711It7rytDV3V1SSjcjyOv/e4RZeYicAbva0S
	LlU7f4eVn/Sjgor6iGTtGoY3t9+ofan9hOCHxLTwkMXByRYmcbaI0o1Q+phSPLrXeX0=
X-Gm-Gg: AZFdTZfv97+KJp6eM23wHpoKMBd79D8VuCe76uyiskRJ4OTMINU6/m7zKEHqviokSA/
	CrODLbkFOKDbWUZfQrGgoFgZxD5zeTBJFelXV5JUWBhud2iYAFxz//y1BDJvr4FqRKbfqBQM0OR
	zlMgkHa74FY/D32SqDQteinyp9qrkKRn2A1ViJb3ZTmEuIEX+ghoSjT5T/6B6iKVwJb8UmmIQnC
	i1mPBt4j7QKXhzz279pOeDPvdx76YMwb3vTMwxYQ0xTwmzvQlkQcO71KJR6gaJi/f75uD9z7Wg5
	sTcDqz4I6OJktKaoAeuboMUGJ6xAijU+wHELqRM7cZ2hd34N0S6iNnN63FyCHd+PVMznrHFn+Ju
	CHacP0Go3Hk2WpNclYxyFFXAsgIMHjHQbapRltmq3umkdeG+u+GYPo4jKlpuxbrifqLma04ZCRv
	dFxbWVnatyVRsnQlZC176MPBTFHH5LkEO8XbptRrofBOcmOjs6bBjChlzG7XmdLzlYcOyoLQD+O
	zZrQCIYg7qx7leOfFD7mXFgMrANQtF/kLEDz2Ee9EviJdXNBt5pmTyssAbinMXBlj4SYEI3ECZR
	+1mBJW0nmFQ/TArb0q/Wn2Lv4KayPIdI2stESS1T3dhZb/fZEy4QwSiMwOPcMs8HE4sLBY68oyY
	NV8aZxBLjx1V6Q5NqTtwkZEdrowU4IsPSMt7BYOGEfa/2CW860q6BUtIFeBbTzoUrZziUSTwOcp
	2KwdS6yx3vyq1DujHsDxm5QziNn0bdXF0QUziDfEQX/X6orUt7ZbRS6EAjWR2glOwCvtcUgRG25
	eFsZDXhMg==
X-Received: by 2002:a05:600c:4505:b0:4af:83ad:8f70 with SMTP id 5b1f17b1804b1-4bbeb8f8339mr250521535e9.35.1796701542423;
        Mon, 07 Dec 2026 19:45:42 -0800 (PST)
Received: from [172.18.0.2] ([37.120.207.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07bf4971sm19432125e9.1.2026.12.07.19.45.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:45:41 -0800 (PST)
Date: Mon, 07 Dec 2026 19:45:30 -0800
Message-ID: <8b06a1f7db311994acb1e3836b5bee066bfa8db0.1796692823.git.chris@chrisdown.name>
In-Reply-To: <cover.1796692823.git.chris@chrisdown.name>
References: <cover.1796692823.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 1/4] uprobes/x86: Leave sealed trampolines in place on
 optimisation failure
To: Andrew Morton <akpm@linux-foundation.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Lorenzo Stoakes <ljs@kernel.org>
Cc: Jeff Xu <jeffxu@google.com>,
    David Hildenbrand <david@kernel.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Jann Horn <jannh@google.com>,
    Pedro Falcato <pfalcato@suse.de>,
    Mike Rapoport <rppt@kernel.org>,
    Suren Baghdasaryan <surenb@google.com>,
    Michal Hocko <mhocko@suse.com>,
    Kees Cook <kees@kernel.org>,
    Andrey Vagin <avagin@gmail.com>,
    Alexander Mikhalitsyn <alexander@mihalicyn.com>,
    Shuah Khan <shuah@kernel.org>,
    Oleg Nesterov <oleg@redhat.com>,
    Masami Hiramatsu <mhiramat@kernel.org>,
    Peter Zijlstra <peterz@infradead.org>,
    Jiri Olsa <jolsa@kernel.org>,
    Thomas Gleixner <tglx@kernel.org>,
    Ingo Molnar <mingo@redhat.com>,
    Borislav Petkov <bp@alien8.de>,
    Dave Hansen <dave.hansen@linux.intel.com>,
    "H. Peter Anvin" <hpa@zytor.com>,
    Andy Lutomirski <luto@kernel.org>,
    Catalin Marinas <catalin.marinas@arm.com>,
    Will Deacon <will@kernel.org>,
    Mark Rutland <mark.rutland@arm.com>,
    Huacai Chen <chenhuacai@kernel.org>,
    WANG Xuerui <kernel@xen0n.name>,
    Paul Walmsley <pjw@kernel.org>,
    Palmer Dabbelt <palmer@dabbelt.com>,
    Albert Ou <aou@eecs.berkeley.edu>,
    Alexandre Ghiti <alex@ghiti.fr>,
    Heiko Carstens <hca@linux.ibm.com>,
    Vasily Gorbik <gor@linux.ibm.com>,
    Alexander Gordeev <agordeev@linux.ibm.com>,
    Christian Borntraeger <borntraeger@linux.ibm.com>,
    Sven Schnelle <svens@linux.ibm.com>,
    Vincenzo Frascino <vincenzo.frascino@arm.com>,
    Paul Moore <paul@paul-moore.com>,
    James Morris <jmorris@namei.org>,
    "Serge E. Hallyn" <serge@hallyn.com>,
    Jonathan Corbet <corbet@lwn.net>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-mm@kvack.org,
    linux-hardening@vger.kernel.org,
    linux-kselftest@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-security-module@vger.kernel.org,
    linux-trace-kernel@vger.kernel.org,
    x86@kernel.org,
    linux-arm-kernel@lists.infradead.org,
    loongarch@lists.linux.dev,
    linux-riscv@lists.infradead.org,
    linux-s390@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

If swbp_optimize() fails, __arch_uprobe_optimize() unmaps the
trampoline it has just created. The next patch seals all special
mappings when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled, which includes
uprobe trampolines, and then this do_munmap() would fail with -EPERM
and warn a second time.

Nothing is really leaked if we leave the trampoline mapped in that
case, since get_uprobe_trampoline() reuses any existing trampoline
which is in reach of the probe. So let's just leave it in place when
it's sealed.

Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 arch/x86/kernel/uprobes.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
index fc07bcd0f462..5427cc37c72c 100644
--- a/arch/x86/kernel/uprobes.c
+++ b/arch/x86/kernel/uprobes.c
@@ -1183,7 +1183,7 @@ static int __arch_uprobe_optimize(struct arch_uprobe *auprobe, struct mm_struct
 	if (IS_ERR(tramp))
 		return PTR_ERR(tramp);
 	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
-	if (WARN_ON_ONCE(ret) && new_mapping)
+	if (WARN_ON_ONCE(ret) && new_mapping && !vma_test(tramp, VMA_SEALED_BIT))
 		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
 	return ret;
 }
-- 
2.56.1

