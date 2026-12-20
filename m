Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787646;
	b=rAxC31vIfOWqPPJuHybSMJ8Sksh+kceHsM5nOb9D12b/eQw0JKXJd4jrwBLo30pMKl1h
	 D2xRyn0bUHi822465fsYRgzlgp1yolhviQ9gJzHHUkqUU1kspTZ21dOOTomi3MEn4LLBW
	 MnHfQJB6YkhCe3n4qN1qkyUNygIezDzbcpfR+dmKpEQF0bUFYSl2zbJSRe6t6FhIpPjVo
	 051NKr3a3P1EoYFeu1zLARbSuhoAH2rCgzwts8vS70R4UyPnzrnxJIOMLkRJpxTpJK+r7
	 SeshgAmfemnZ+uUsT0XGfcMIHkhXF6RDEIyJSOiZCr9h5Kr//bwMZeXTEVTFs26cUog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=LOD5H2VpYNr+hI2kUfNSWY81g8UvspZw/7+vZuLXYd4=;
	b=oxLziT8m0jnkizcIoyy5b6blZFS5FeyKL3o7t4A+B6jbu4weyoMoMviQ/k3gNf9shsRE
	 2+oMfdd5/Gjh8eUzLZSrF/LthTddrV15oRbFJCd3WYYGUC8H6qnypR3w2VUH+rixIC70M
	 oxEO1fHNSCt6nFdJaJG7nOPtC2WNLaZlzsTZEOzYmwEGS74vKo+5kZarrCuSKQfNwKLKG
	 dCkHXD+703ssArLG6AKjsmoTxs2kLUjj5T+y+Me7+ktnVDYKp83yElPsZoMCc9UMA0V4r
	 rmgwa2Dp5MxG+ktZDKXUdwBn+yMVerWKhZ0HgYFqNtYuWGreIcemmaFV77AQMabFwgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=HRixpeG5;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DBEE606A681
	for <linux-trace-kernel@vger.kernel.org>; Sun, 20 Dec 2026 17:27:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DBEE606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=HRixpeG5
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so3288795e9.0
        for <linux-trace-kernel@vger.kernel.org>; Sun, 20 Dec 2026 09:27:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797787643; x=1798392443; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LOD5H2VpYNr+hI2kUfNSWY81g8UvspZw/7+vZuLXYd4=;
        b=HRixpeG5ptoy4V9/5JHLPg5M3Hq9X9qF+CsuPmo6G7/94Pz5UXjUwFLRAHs+MPTdZb
         9T3TY5jmBTh3uaSkEc8Ttd7v+yaS8SNHKR3GFectAp0+PNirpw1ha1aFEiJ1Bfq7cz0I
         2HE5A5X/o2MPFPKcHLiD3jdWlB4pEgorzDXB4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787643; x=1798392443;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LOD5H2VpYNr+hI2kUfNSWY81g8UvspZw/7+vZuLXYd4=;
        b=ATVLqGHBffoCxkoyOMBWbBJ4vJgz5x/CAT7arWMFB76Fp8+ea5ZNYbVUWzhuGAGc0Q
         VxEuTO3OpyRVhIsBwGG2PtCyjZhizjaXZXyThYdPFuqQr4ldtHVKWtRPFBjRnXwvpWTu
         QmB9C5uzwnehOKGHGcRoxteVbc5BYudwCY9qPVPdOIvG/C/WzDt60wTwt9p6Y4lWepoz
         NsD32BuLE4b/OFGA5zqMRwiGN4j2QMHbaJYGsW/mFci2l9VidViWI1sbevCYIh3RwRv8
         CLwTDnLRF1LrVOcXDx/J7QSCqYiqNIWXBG7/y6nZ9mgaRqdrDj+UgiKW+WbdmEQe/Ysc
         TaPA==
X-Forwarded-Encrypted: i=1; AL+hErGpI2W7g5WRTLzXRId6UF/1ldlG8q3fmNqyDpA2oLefVidruproyg7S+ZK/sn7Q7EwX+4L7qBbng9gI/OPPVyQgqKk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG52woXHrjH0JNT+ayXYHTNiER3wke2r7/zbchAVsjLXOewO2Ba
	5TQ9bgsHv98vOTICuUBhLN5O+Kvr+q00Mj3yA8eRGLYlwBjeJ5fCLHmt+m2dYk5CpaA=
X-Gm-Gg: AZFdTZeXNQXJBCSvoEG+Sjo8zwFaVDtnNMlvJj8S1s6QRMm8DetzrAzGIvC4O0AAwew
	swb35roafWX+wuRtkOVwqEFdJ3+Xtnx08n/cRauFe14SVUE3Nr1i00zP160beysdedERgS3AAas
	Hjb56XVmgQ0EPPWEeC7c6vtozx5PHBikOku2mqfY5NxOp9lXhK6Tw/QV9oLxXwI6RG+T6hBUI3p
	oeI99Bzg3kHyI3yqCI8da9nAhi58eQI3FUwrr26DXN5cwY7YD7k2+RR1FElxpFNMk4IxleLAq1J
	4fULUwnq96srOKDpgJ2UPxyd/FmtRZSvgjhPLy2NTIYHV5jchsLgkOluGJyyicRa91YP3oGXgv+
	Yq4zyuu/gtLzOsJODpYW730W7q0IcvhoUeQetFnMAGTrhwrBr9OEq3yck3aAu5F9d2NjL33ivHh
	+E/FLWG6cyzQKlvhwFbachLkIJU6rk6tD7B9ONWWTsLnIa4FNwcraMyW402ZLd6E/UXEmO3vjmx
	WnOSQHohkQeD5ZOY+MiSs372ijsJXiif8becslG+oqf3paCH2JFJJMJvY2C8T9dRZU0bK3x0xK/
	UnR9lFwF9iyQUD5TxsS6pXz3Jnmx/ikNTdSyHTLWrcfC6Ng6AZZVD4qOLvj1/hOQDIvv9286EGu
	qfa9408cslYIA+5vxAzz4A0ygTdpWIe8+Ig9g3RW9M2W5o3V8DqUiTlghxIe6rMePM4obWk6ZLL
	KqoG7eAtXq6OllTrUL9jXq9gMQiIyEohzIlItllAKKzEhCjN8akw+VgfkgQ1NscFwu9umn3Glwb
	brULEhB/tfpJsNyrXYKgAbv0gIFrvh+UHTAetelZqA=
X-Received: by 2002:a05:600d:2:b0:4bd:bc2e:8bcd with SMTP id 5b1f17b1804b1-4bdbc3dd15dmr26898835e9.11.1797787643438;
        Sun, 20 Dec 2026 09:27:23 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm64234695e9.1.2026.12.20.09.27.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:27:22 -0800 (PST)
Date: Sun, 20 Dec 2026 09:27:20 -0800
From: Chris Down <chris@chrisdown.name>
To: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>
Cc: Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH v5 1/5] mm/mseal: move MSEAL_SYSTEM_MAPPINGS to mm/Kconfig
Message-ID: <bf54fdd073a21193179849c7d952830960c993dc.1797787473.git.chris@chrisdown.name>
References: <cover.1797787473.git.chris@chrisdown.name>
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
In-Reply-To: <cover.1797787473.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

MSEAL_SYSTEM_MAPPINGS is in security/Kconfig, but it's an mm feature,
it's implemented in mm, and changes to it need to go past mm.

Let's move it to mm/Kconfig, next to the other VMA features. No
functional change.

Suggested-by: Lorenzo Stoakes <ljs@kernel.org>
Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/Kconfig       | 21 +++++++++++++++++++++
 security/Kconfig | 21 ---------------------
 2 files changed, 21 insertions(+), 21 deletions(-)

diff --git a/mm/Kconfig b/mm/Kconfig
index b0b8bbf8d9b6..ceee5d051882 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -1346,6 +1346,27 @@ config ANON_VMA_NAME
 	  area from being merged with adjacent virtual memory areas due to the
 	  difference in their name.
 
+config MSEAL_SYSTEM_MAPPINGS
+	bool "mseal system mappings"
+	depends on 64BIT
+	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
+	depends on !CHECKPOINT_RESTORE
+	help
+	  Apply mseal on system mappings.
+	  The system mappings includes vdso, vvar, vvar_vclock,
+	  vectors (arm compat-mode), sigpage (arm compat-mode), uprobes.
+
+	  A 64-bit kernel is required for the memory sealing feature.
+	  No specific hardware features from the CPU are needed.
+
+	  WARNING: This feature breaks programs which rely on relocating
+	  or unmapping system mappings. Known broken software at the time
+	  of writing includes CHECKPOINT_RESTORE, UML, gVisor, rr. Therefore
+	  this config can't be enabled universally.
+
+	  For complete descriptions of memory sealing, please see
+	  Documentation/userspace-api/mseal.rst
+
 config HAVE_ARCH_USERFAULTFD_WP
 	bool
 	depends on 64BIT
diff --git a/security/Kconfig b/security/Kconfig
index f7bf6cdc6229..1679e8d009c3 100644
--- a/security/Kconfig
+++ b/security/Kconfig
@@ -49,27 +49,6 @@ config PROC_MEM_NO_FORCE
 
 endchoice
 
-config MSEAL_SYSTEM_MAPPINGS
-	bool "mseal system mappings"
-	depends on 64BIT
-	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
-	depends on !CHECKPOINT_RESTORE
-	help
-	  Apply mseal on system mappings.
-	  The system mappings includes vdso, vvar, vvar_vclock,
-	  vectors (arm compat-mode), sigpage (arm compat-mode), uprobes.
-
-	  A 64-bit kernel is required for the memory sealing feature.
-	  No specific hardware features from the CPU are needed.
-
-	  WARNING: This feature breaks programs which rely on relocating
-	  or unmapping system mappings. Known broken software at the time
-	  of writing includes CHECKPOINT_RESTORE, UML, gVisor, rr. Therefore
-	  this config can't be enabled universally.
-
-	  For complete descriptions of memory sealing, please see
-	  Documentation/userspace-api/mseal.rst
-
 config SECURITY
 	bool "Enable different security models"
 	depends on SYSFS
-- 
2.56.1

