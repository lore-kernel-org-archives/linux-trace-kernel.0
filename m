Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862779;
	b=y8LZijIX2syluWFlazOjFeCv6WIN+Dp9to2enOOrFRN6tdYwZ+ktt3oVuUiZF4J5tMJb
	 dl9+RlxLywtHi4PuyG+5Bh8xHKe/xdCUnAhlcAzjl8W/b/mISpF+GwKN3y8T+gy0UXtuL
	 +BDVP5+3tMJIgTNBGNoJezwLNX+aPuDNv42YGEr1JFFELu/bwWrDC8hJodfNU6KgvxWYR
	 ZKzXan6lCa2p/Mdn+9B8CZfIAC3OgU2o7RTtoJbMzl2ExT0rGre74TtxdsUO/dPm4aojT
	 lTOBMESWXf5SWAPER800xaaXbIlQokmH9LOg9iDxolsu72gmU+lKoTFPYjUuHtSCpMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=YWwAAh06s0EEK4vKc8HxCvN5mpK8h9LcH36wmTGWxgI=;
	b=2mNh8gLYYAk+G/uAfZYrOf098EG0IJF2HQ7J4iwTvzTSkhCkFG8szXZpvLQ612ibyu/+
	 ywRHEkmSuuqgng4+pT+60AvjmQvRH8MlcJrTLg9yAS1p6jiknCeGcIOe6IKBEoKlBjPHD
	 lxyih9DNuPKHWCba4Z51qdm8ysrHevQZ8O0VuACCev+p4UMajQ1NZuN1YnCGMcLLKipjV
	 f8BXvaLXcxNhZ7wkZMdz+vdZQ/QVk9znOXzw5GBiBztMsMH/XxabaIIz6+LmDYChk53Jg
	 NMBBXEnjTmYeYZNeAAJAukaZthvUHzrJVZ5wwgcMH8IM00CWzVlUU/yNKGqeoM3wJRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=AQ2pfUl2;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EABA606A693
	for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EABA606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=AQ2pfUl2
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b4fb5d96b3so6046607b3.1
        for <linux-trace-kernel@vger.kernel.org>; Wed, 09 Dec 2026 16:32:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796862778; x=1797467578; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YWwAAh06s0EEK4vKc8HxCvN5mpK8h9LcH36wmTGWxgI=;
        b=AQ2pfUl2YAT7qWE37GmCy40jmltS0fBgMls43YNlyAPEykhPTlhtkhghi5FHuuyyVw
         NRe7bf97Uk51lFW5skQ/aHcqDN1DrdewYomF43ZcUOPZddDukr+ps2+IwbtAoQRz9H+N
         QKK9jznqwwqcx8jHmN/KF0O1rL5Te0qjDrHFQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862778; x=1797467578;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YWwAAh06s0EEK4vKc8HxCvN5mpK8h9LcH36wmTGWxgI=;
        b=1dujS/lPad+8vRXM8Fq9/XnBXzfvrA5TeHaPs7F31kbbUY/bBmdQXINDdhKjQjYkOp
         86aWPPhTA2ijX2kq86ZZRn2v6/lJOsDwWd9nikeClxBfSVzSh/YiZ7BpWVc9fxeywmQM
         EaZkDzERv5j4xULqD4RtAbANDCUImCYJQNtuogk3jgK5IKs3DKu2kNrwMf29DUUu/GIX
         JqKzez/o7FqmMJ5Of8sgdSC4C+kvN3dPk+ogsnPSxentfM86/vIl9G8v1lG/m00mYLC4
         Ru0fbwvnpP17sS2zeZ5VEFirc+4BatwYs6PmQpxn/MCnBQeOBu8wz09H+iSlbLyvU4iA
         aB3Q==
X-Forwarded-Encrypted: i=1; AL+hErEuOtufeP7RKhNk2VZmyzM0XzAmGf62c9KkGrTYevbTm5ZzjdR87xQo4QI+cbfhmNFlnt0CIlu2HWcVmw5kMAL4uE8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/THZU1SVhWviXp3IHR/5zaUKvygQibcFij8F0Nwp4jvV3ZRy5j
	QIxtHCO2eHRPL+iJVhmGEtIemr2Mm/nLUeQIcyQXwUD3ljVsE+1MGadHnpFXX3l3TUo=
X-Gm-Gg: AZFdTZcySf6U3101udkHcDXnrvTvPGlEpHLRFIzcViERYccKs1bHoaLd9S3C8ZSKroK
	zzE9fmwIeRrElaSzQUtUk70BZ1KO46y3iLup0yJiq8mKITg6XhLYXo/mdXW9PYTICRxSKlI2nm+
	Bct1vfapZ/09032NOXbMQHXYbfoYTiwAbrAWb4NWOc+DLQS307e+1/dFnC8bGutF4EgkLUj0+Y5
	g+jJa8nDTvwD2Hki/nvXFjSmWQiSbCDNl4QB6e+9+n7PFZsAUvquYmVorEtVhHn/Re53ocxOvpl
	hv63isyct8+LoQQUVSKRJBs+shNZP380+z2eBvofa+oT/CO3JBwcU2knsgKbeD0XOn25YX4KSrv
	KJNmtqjck4TgpSlTbkbUJHvfQcFQc6VY25hn2YKcQHdnhdMIMC6d26D7RNtS4r3I0UsCxD4Vz84
	ekphY7xe12IGQJepfNPH7bPg7u+ulDGPKJyK7O9WO6NGnA0rjiS3nSh368LR/pHb0eX+5EyJefC
	Noe7+UyRBTpKwHY9g5sLlqI4/1mVr4tdtyZP6O0RK3rAiHmoIj5DllisnYWBu9EGopBEXfqyLVS
	8+k9ql1+t1EWL/Xn9Z3RdibSlJmi8Vd5v7eAzk86Y6n435ki6ZCorPNfvf62m98ukCPOwpfqUIY
	vrW50j+Z9a8FQkrv0m83Ve5/0b9LeN7KuKIfccDhPlNiDTl+0X3keCTz8PIcmIlhRlCFaw89NMZ
	5IAEAVd2Vi7P7pdXGdoc/a2jtGQTOHZouDslQOdgyxjiDDMLTKFj1NQ2Imj8C1FBw6HJglPc5Wk
	sjJVMI8hSfTuWwgjeo=
X-Received: by 2002:a05:690c:6f8d:b0:8b5:4c82:4741 with SMTP id 00721157ae682-8b74866f1d2mr4958407b3.8.1796862778306;
        Wed, 09 Dec 2026 16:32:58 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7364e9da9sm17636197b3.2.2026.12.09.16.32.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:32:57 -0800 (PST)
Date: Wed, 09 Dec 2026 19:32:55 -0500
Message-ID: <3bcd461cc1ad7cf882aa639e601fa1aae878b154.1796862702.git.chris@chrisdown.name>
In-Reply-To: <cover.1796862702.git.chris@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 2/4] mm/mseal: seal system mappings in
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
    kernel-team@meta.com,
    sashiko-bot@kernel.org,
    Jiri Olsa <olsajiri@gmail.com>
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
index 0dacecb7ba27..5107c29e92e8 100644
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

