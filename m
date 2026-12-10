Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862778;
	b=HnVnTNqWiAUk+p2RR74ReJTlz04OAE0VzaqmJF24oW8TNp2eYGJM61NG9GTLWcfgCely
	 L/2/IwnQUSb40w7WROkjg1yV9AJEPFSfkS2070VtrIssmAUZ85ISNdSxaHb+rucfdSd+A
	 15vhdiyZpZvW/FOx5emH9wY1OVUUqu3QtIddguHDxKbHzATs2fr90HG7LY5jTbobj9WND
	 qsBi4Nch+skG/LnInwpX2XGf5uP2heKVvFF8xCFU1QuoExZuFlt2xYs6eOXcH0aLqGzxd
	 oJJtgnyMaYqLjxVFJhQlkRTlxZYPjuUwVXZ7ABHONPPNhuipVAOQrqRjT2N1YQJh73w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=ao+stzRqGpyzhzWbC27xJ3ajxZqrCdAtDLmxwrP+U4E=;
	b=Eyug2OwY+/aweGcC8W1f71+1u7KCP3y13WKPq/4xmIzNp4J6tVYpVW5uWJq0Tp5UdrGg
	 tWEIJAeqvCDQM2K3LQaQANEEoZqL1JJEYGjflIZJc7Bp4aVJj9s2A/OAFquNPSFKDOEzs
	 +/ees7iQrMZJQFDXwMff1UsaFfpqpfVXQS0JsBc7LUdFAMRD6XPXNEfAfn94kJ83+Nrmj
	 z25ss3MBomzmRiB6elNKLC8LzddHvVsPbko7XPWVOgVtE5EYNnD6HxAdXtvMDHiinUN5w
	 oxOktyEfH3+MNSkkvTpjveWqyJFGgjC86wyyVujZbnDOhjgOJydS+lwvkPims3DF7Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sBZTaW51;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C08E9606A681
	for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:32:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C08E9606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sBZTaW51
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b4d07494b0so5022117b3.0
        for <linux-trace-kernel@vger.kernel.org>; Wed, 09 Dec 2026 16:32:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796862777; x=1797467577; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ao+stzRqGpyzhzWbC27xJ3ajxZqrCdAtDLmxwrP+U4E=;
        b=sBZTaW51C/Fc2Qj2Er36jpHaYdS68epAN2XPvcp5eu9YR0oBreA5iaYMYedvnEZgUS
         Bt/m/j/+Mz/nfcSTJoSEbJr4xF7K/NYBb0Ru87JwITm4GiRz9A/4lDAmpVIlSXYuBCja
         YqRa1+cgeHeD0KXzRmf4Rju7Egtzc4HIP3MxQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862777; x=1797467577;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ao+stzRqGpyzhzWbC27xJ3ajxZqrCdAtDLmxwrP+U4E=;
        b=gjmDS7WtWGueIKLeGalxgkz/Q+C5IhMfO4N7mhoqg44TJ5jcnAK+1hr+syWCc2s3JH
         xcDKCRbjM8Zs66nhe2jd83+285kO9yjWpIuBb5G9t3D27a4lVC051n5xlz1nV7JlkmZL
         nFmKSMNFuBCmhTBJ/VgGEyeijz3xICDTHp0CSquziDVZ8VSlu+UqDepOIeySRfwUDqru
         DvNCkDbfmmhjjs9Xg/uuqI1Vq0ezewXFIh9VT9p01Vx5I3Gl9ssHI7wRaPhsgB6jYZ19
         bMqi6aZi8X/ewOtseUfLeV0g7DFD1Ax0EZL2XoRN5Vo8pu4ol4uErxw2JTANME6nt8pO
         Vb2g==
X-Forwarded-Encrypted: i=1; AL+hErGbg5wfzMUQnMCmU3k8Ce4h3Ey1SuHQ/c+qS8uJ6yEWl6X3cIdZQC8rEW95ovawgDxett0y1DsxMKGs+WAMNF6hNVo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Hga81+M9zUTN3rW/5xneS5re8sdXnBpZRv6ntqxTunNzdzh+1
	zKKUg0WIIi3RdEFCktovZhrkgdrw+p43+LKOMSU5oswmCUZSd5wFwuBhUCixTJLPNlo=
X-Gm-Gg: AZFdTZeOterT8M2qXR+BFOt9LAbgetR2vysRySVyBiVac8aneIl+PqeRfpPF8VvZS/0
	RRlCZ2mnVpzeguz3Inzs296raz0TNyJ9hOMM3KI0S2Yitw5VDeA2GLYALXMDoDwxaJmmab02gQs
	MIgwdVP328eFOOj6XpO00E0eFpIP6qZlN/LbwxgPbiiUA5jJJppJHypfvJhHcN2uXhCfKef7x+S
	JhlJKzM0lKWwPbL98+HoBoHq7jzIAUtIVvTkGhiqZi0WltII0yxM2F6FMPohmpbPEVtZeLxxnds
	whj7jGgo4/wOUnsCXIVcgLsnEOzxwtKtpAUUPlIHsciuvMki98oS6dDrE+XPk3OqUJXfOqsb6ru
	0y75QL2wnQ/3qipWFYay6VENseOC6qy54pIbwGEuCJ3YfwbHFHCDOGEgdHkj0dEFzLPASThfe0x
	ZmWT6O8+mXMJxgXYWNBHgdG4qi2W174KFI7iKEkqSgnmeDKLenzSXNrzXTdAah2qC2DXpeMJIQ+
	BnkPeuPAWwI5rnxt2ehdxHLekJltBA3Hh+v+R4KHIRhJ9YOVBbLGt6i37lkMEhhHS0Pi9/Wv1Tp
	VKvVkh6hoi8zfQbAX3sqbj/936fdgHdJAQSxFH4VtY5F+1CzyVThCVspUQHIRMyNA8wkd1E3cAX
	pe3+v5IxuaoabydyLup1t0NA+wAUd1HcxDJaqsrDkSs7p7qPRfGtOQQ9Al2NAYRBkZ58YS9tYcW
	w9yAyC8KTelnfeIN1S+aT6s/ShORE4aKEJLF9m6EeV6Qrzmp5II7gbHI0ldNR/lnCAXxXDeWLgF
	vE84TuOXDaygISVeLQ=
X-Received: by 2002:a05:690c:689:b0:8b5:9d75:1856 with SMTP id 00721157ae682-8b74866f24bmr6112767b3.11.1796862776725;
        Wed, 09 Dec 2026 16:32:56 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736676f86sm17652797b3.19.2026.12.09.16.32.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:32:56 -0800 (PST)
Date: Wed, 09 Dec 2026 19:32:54 -0500
Message-ID: <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
In-Reply-To: <cover.1796862702.git.chris@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 1/4] uprobes/x86: Don't warn if the new trampoline can't be
 unmapped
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

If swbp_optimize() fails, __arch_uprobe_optimize() unmaps the
trampoline it has just created. The next patch seals all special
mappings when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled, which includes
uprobe trampolines, and then this do_munmap() would fail with -EPERM
and warn a second time.

Nothing is really leaked if the trampoline stays mapped, since
get_uprobe_trampoline() reuses any existing trampoline which is in
reach of the probe. The failed optimisation has already warned as
well, so let's just drop the warning on do_munmap().

Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 arch/x86/kernel/uprobes.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
index fc07bcd0f462..f3e99ec2c635 100644
--- a/arch/x86/kernel/uprobes.c
+++ b/arch/x86/kernel/uprobes.c
@@ -1184,7 +1184,7 @@ static int __arch_uprobe_optimize(struct arch_uprobe *auprobe, struct mm_struct
 		return PTR_ERR(tramp);
 	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
 	if (WARN_ON_ONCE(ret) && new_mapping)
-		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
+		do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL);
 	return ret;
 }
 
-- 
2.56.1

