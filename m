Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701555;
	b=a8yaDSBNvKPneAJZtP8wHTBlDFzmVlhAZ6WwQgAtDH0KVCGg2yj3XymcnZe5+QPuaZr9
	 ANlZoYc6aQ87Yw88LOfNDBwlVQXk/joRbQno63tfInX3sjm1DljQ+O4SOz3MU2mChmPMf
	 BpqnMCota5tcXc8QNnJ6b0sFMrulSA3tusGiCIKGCh/eXaaY+WVtkN9r+cG6LKj21seFQ
	 IBCDrtwJUVQM36MECpkLH4Y2Jb80lF5g7ciojIMLMUxQkePWiGZHFpF0/PFD423vkO69C
	 3ep/SsmZRszA1LoX+3PxtzVUfKkKVhHDcUhS5JRc2W/87UTKgKrbU/FH4AlKrJlkwoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=ZdlYxkipn3PsPzl5aBRgnIQ2sTs+HW+CnNFP5FoVfS4=;
	b=v+9vzqdMtCrPYsQdCCEyHUXCiMSnKeQiJRE5cZncHHh+fK0PqenyxUV1o2XNk5/LDQLo
	 r9aBC2F8fHBVi9/R0sqSkZqYO7hdIqKs5GqjOVorpuI1YXHJZwDH0SHHl8clSmhd7q3lW
	 7VQOYtl52VzZOo3Ptd9XlML/EES+DlJ17lW0Tg+3p1mxnKxOKHsU4z8/AZwnsFx2DiggR
	 52dkbjnEa73HqSUvi8XX980AABqDOQBfapF+CTr/lFmj31kMTQFC8ZCLh36kpnsx0ZFns
	 iRZAChpbipIUTHixK8lPF5K+SalX+hhOQfaNC11Bj/yyLZ/tSbT/8C5tjUAbxwNSF9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Yv2VqFWp;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2133606A32D
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 03:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2133606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Yv2VqFWp
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso38486605e9.3
        for <linux-trace-kernel@vger.kernel.org>; Mon, 07 Dec 2026 19:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796701553; x=1797306353; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZdlYxkipn3PsPzl5aBRgnIQ2sTs+HW+CnNFP5FoVfS4=;
        b=Yv2VqFWpqOlpWmcQ2A0+1WRcbZDiy05VkNJSr8nSkj7HGRheBij0X1b6ea2SGJBPPo
         D1FZkFGPbgHh63nXUz9AfwB73j61XEtW2Jrqlw7qNZajYzxjcyK1YeY3Xzu9f38OrSuN
         06jM14EOLAIChgzcwsHmRb3nDSZ0KxKONCd88=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701553; x=1797306353;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZdlYxkipn3PsPzl5aBRgnIQ2sTs+HW+CnNFP5FoVfS4=;
        b=HW89YjPq+oKMrYyHDuSfhG6tM8Rd44MTBtjTtenV0qsQHNQZjEJWiZRt/w11t7/fi4
         YuGgF2BO/kZK6+HL7hkqfdD54zkZ19g7d9b4F/FaXmnDM3s6k6CBr+rBpjkzBuichuyD
         r4zpZtTfEMm5WYsQTbbQDf3A2YvEzECAa6bRjlJ+lu49374tjb1WRfmMEQuf3AKL+NMz
         2eiM1K3atSmGtzOQMhqJxkbTDe6BFpOmnmqMLgoBusy2Bonbw/jMhV0BsockZq2dSzqO
         OOruD6r8KV3t/ynOADrUD9xsIi9NKZBzt9vl7ZMBRcGwUysLUUKw+CwCoMTe4Ghd7Qyh
         cJTA==
X-Forwarded-Encrypted: i=1; AL+hErEGhB/UZWPt23pS0ueOoevMGXh7cNgJTnKtw98ISCNve8g+XE126D0B54zqyfC7Xd6AT85hmA4eLUHILuqL19rWKGs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8MER1YFyv24McmqazfMC6/O5siHadJtpKXKZ/oVguWx6GaWNYM
	IriM21dmXuYKFR1UwNm7hQCG3PP6+8rpvHiJf7/NIh6q8g1fUTrZrjHoKof+wkeTtSw=
X-Gm-Gg: AZFdTZc7i2TWQzFZg6HTJsVxpBlJEtjQB3lnwQx0g/yySoVoNtOTe7iMGZ/dCZEUWvc
	uqr/2TuVJ+mDjo6XMCBB5fHBnuExRA53DSUswzmVsGN4WMv50cehAt7O9NgNkH5s5t4Umg0mUQV
	FQCqc3ZsOBaXSINNNMYcRPgRBMM3xicLZ2d+uKOMbUBwZojR6WRBxcCpsRVraW+O3SLR+3RxQhI
	XV50wd3iHdDU7j0UIAPYbzUicD1BvlUX7tNeQ3ENhovsjl4DdBdlGNMugrGILXDRlC4YgWaZOuQ
	1RNbC/DgUSM+L+W/O0W0Fa51IIAOiNPGPb4IMiZMDSr2N1wdAS9BJ/ThQsl7NhcRnCsbRBvaOVq
	CpIc4ME0CCaxJuEZ9atscGiIUF60rZY3spR0MpTScWpsJPDy53MaNxz6PA6ygsUPAU96JF1H6po
	VRciHAwERmMpkQ5fnkZfQRzCDeBqFFHTlxxqpXiG3QVPK89p8kbzcAygDX4zfjHtEztXl8Moi6g
	tJ+RBJYBzmsRB0p/PzPGKj3EkgrpcOPhxXbJHEedmo9ZgSUMwQeYKc0Fb05QCB692vWhyRHXQ39
	KuSaycLeNrgvtlraq+3JDzjt0+Do5qMu65yHKkGP4ddlDIGGh9VGxSy2CAtk82mRoNlBIXCCyNj
	A6Uzr+lF6fhqAIB5C25oft3TBS7q28diy4Qb07hv4otERH5Mb0G2Gu5RsecaT3/JThUQsIvjBOk
	eyitQW3Dm2uxiGlgUD0kOykmtBYTHmfhgzhJnQkdoB9opkyLR3kPxhwaToNQ3E
X-Received: by 2002:a05:600c:848d:b0:4bb:694e:496c with SMTP id 5b1f17b1804b1-4bbeb8ae760mr226794265e9.22.1796701552691;
        Mon, 07 Dec 2026 19:45:52 -0800 (PST)
Received: from [172.18.0.2] ([37.120.207.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c126fcsm32232635e9.4.2026.12.07.19.45.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:45:52 -0800 (PST)
Date: Mon, 07 Dec 2026 19:45:41 -0800
Message-ID: <2541b1f4ed333c38072c7f25823e039bb3de9ea6.1796692823.git.chris@chrisdown.name>
In-Reply-To: <cover.1796692823.git.chris@chrisdown.name>
References: <cover.1796692823.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 2/4] mm/mseal: seal system mappings in
 __install_special_mapping()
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

VM_SEALED_SYSMAP isn't really a VMA flag, it's an alias for VM_SEALED or
VM_NONE depending on CONFIG_MSEAL_SYSTEM_MAPPINGS. Every caller of
_install_special_mapping() on an architecture which supports sealing
system mappings has to remember to pass it, and it keeps those callers
on the legacy vm_flags_t API.

Let's instead have __install_special_mapping() seal the mapping itself
when mseal_system_mappings() says so. The callers still pass
VM_SEALED_SYSMAP, which no longer changes anything, so the next patch
removes it.

The only special mapping on these architectures which didn't already
pass VM_SEALED_SYSMAP is the x86 uprobe trampoline, which is now sealed
as well. The previous patch makes sure that's safe.

Since this seals all special mappings, the architecture opt-in now
requires that none of them are moved or unmapped.

Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/userspace-api/mseal.rst | 3 ++-
 init/Kconfig                          | 5 ++---
 mm/vma.c                              | 2 ++
 mm/vma.h                              | 5 +++++
 security/Kconfig                      | 3 ++-
 5 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/Documentation/userspace-api/mseal.rst b/Documentation/userspace-api/mseal.rst
index c039d782f9f5..060c9829306b 100644
--- a/Documentation/userspace-api/mseal.rst
+++ b/Documentation/userspace-api/mseal.rst
@@ -133,7 +133,8 @@ Use cases
 
 - System mappings:
   The system mappings are created by the kernel and include vdso, vvar,
-  vvar_vclock, vectors (arm compat-mode), sigpage (arm compat-mode), uprobes.
+  vvar_vclock, vectors (arm compat-mode), sigpage (arm compat-mode), uprobes,
+  uprobe trampolines (x86).
 
   Those system mappings are readonly only or execute only, memory sealing can
   protect them from ever changing to writable or unmapped/remapped as different
diff --git a/init/Kconfig b/init/Kconfig
index c8a7cfa60a6e..833b7f6c44ee 100644
--- a/init/Kconfig
+++ b/init/Kconfig
@@ -1956,9 +1956,8 @@ config ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
 	  A 64-bit kernel is required for the memory sealing feature.
 	  No specific hardware features from the CPU are needed.
 
-	  To enable this feature, the architecture needs to update their
-	  special mappings calls to include the sealing flag and confirm
-	  that it doesn't unmap/remap system mappings during the life
+	  To enable this feature, the architecture needs to confirm that it
+	  doesn't unmap/remap any of its special mappings during the life
 	  time of the process. The existence of this flag for an architecture
 	  implies that it does not require the remapping of the system
 	  mappings during process lifetime, so sealing these mappings is safe
diff --git a/mm/vma.c b/mm/vma.c
index da7f3b077007..c72567c5d087 100644
--- a/mm/vma.c
+++ b/mm/vma.c
@@ -3718,6 +3718,8 @@ struct vm_area_struct *__install_special_mapping(
 
 	vma_flags_set_mask(&vma_flags, mm->def_vma_flags);
 	vma_flags_set(&vma_flags, VMA_DONTEXPAND_BIT);
+	if (mseal_system_mappings())
+		vma_flags_set(&vma_flags, VMA_SEALED_BIT);
 	if (pgtable_supports_soft_dirty())
 		vma_flags_set(&vma_flags, VMA_SOFTDIRTY_BIT);
 	vma_flags_clear_mask(&vma_flags, VMA_LOCKED_MASK);
diff --git a/mm/vma.h b/mm/vma.h
index a74143bd2274..f519d13e119b 100644
--- a/mm/vma.h
+++ b/mm/vma.h
@@ -799,6 +799,11 @@ static inline bool vma_is_sealed(struct vm_area_struct *vma)
 }
 #endif
 
+static inline bool mseal_system_mappings(void)
+{
+	return IS_ENABLED(CONFIG_MSEAL_SYSTEM_MAPPINGS);
+}
+
 #if defined(CONFIG_STACK_GROWSUP)
 int expand_upwards(struct vm_area_struct *vma, unsigned long address);
 #endif
diff --git a/security/Kconfig b/security/Kconfig
index f7bf6cdc6229..a773985726a3 100644
--- a/security/Kconfig
+++ b/security/Kconfig
@@ -57,7 +57,8 @@ config MSEAL_SYSTEM_MAPPINGS
 	help
 	  Apply mseal on system mappings.
 	  The system mappings includes vdso, vvar, vvar_vclock,
-	  vectors (arm compat-mode), sigpage (arm compat-mode), uprobes.
+	  vectors (arm compat-mode), sigpage (arm compat-mode), uprobes,
+	  uprobe trampolines (x86).
 
 	  A 64-bit kernel is required for the memory sealing feature.
 	  No specific hardware features from the CPU are needed.
-- 
2.56.1

