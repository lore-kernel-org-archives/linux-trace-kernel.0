Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787648;
	b=QbGAkf7Hwp9dzQiAMo1de/FW8wBw2fHeiHL61PORLcFQJaGPhpbSRt9nYI2W5ZhgGwxk
	 1DLD6rYMCbjD+spCzLDdgdW8PQz9htxiH7kNQt7pzO6fztF5nl/T9sRQgpKaXnmtUIbqf
	 YqRB1wNgrhEwNF9bMNnPbh/oBJ5ynaOEDwbsom+l4YoSfHUykdbmLa2jLtLnm4CglCUTK
	 p5Vj6HcdmgUN1/jLrDHyUtgEvl4fkE03eRCLX5BTCgGo5utZHg86Xgwzmzh25g9ym9K7e
	 bkmAZcmmJd1nLswjC8GItWz+WUOVs/n+4WdhRMQ5fvqa9XnpXUhHYiwqrYNUgX/ejaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=VWdlb4328dEkcIlNu7azdYKAcaC/TH+DNuXkQ2njj48=;
	b=4nZWZPzjAjuXzFXr6vMg9z8zWZZK/9JwcUzPvN+XjeLdMH1eaQ1LlHplUAAMLAVGZ/UB
	 wsuvBV8sE1O7tZEZolXH468lBhNRDlSeBRJjdsS7psnrRgTgH3mgwlYnG08FpKIdHtD3d
	 GZ65PydA+mbgZSsolgrURpM8bJc9MjyazoDgt35+84YmKs9UETM+nqw2OTReg5Pn0mSTh
	 q5K30UPjc3In8x9hjlDRH5cUI90Uxq/xrjGgwjsoF/lEkOTLXXC7jmR4Q69kyXHMk4zN0
	 hRPfmjhDS5a2NUuhC7sDfcGXCtUf3HzO4AxZB35eTKBWNkeM0eFwDAOjSi7LsKPCIog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ryO6GnJT;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0029606A68A
	for <linux-trace-kernel@vger.kernel.org>; Sun, 20 Dec 2026 17:27:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0029606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ryO6GnJT
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso677713f8f.0
        for <linux-trace-kernel@vger.kernel.org>; Sun, 20 Dec 2026 09:27:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797787646; x=1798392446; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VWdlb4328dEkcIlNu7azdYKAcaC/TH+DNuXkQ2njj48=;
        b=ryO6GnJTyfmnpG895fDKGbfohvZQGw6GtjNXW3TWKrh4vaNqlq5lQ+ciPdT89gGej8
         VXb1gBAlb0HvvsL3VWPtScnUfwoV1XGjoz3CxycVXfHV6I/rmsiZhSWTHHCIJPbzcBb+
         g6pkP9fCDduIi+HKIhOCuxnHVb2Drg5fpwaCs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787646; x=1798392446;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VWdlb4328dEkcIlNu7azdYKAcaC/TH+DNuXkQ2njj48=;
        b=aKpQZcvX6wNx8oNMi6TQ10YpOMpzmtf/t2y6lXB+Q53JYdf9M0W3AdKE7r56fQLIWr
         eluOflojcMuOXsNo5lqlpk0TMTDMRIfQcKfy4/sA+UN5xqmuEQntx0WhvdLbbMoDiKrs
         RGNL9G8OUd4KShuAFc10CNYHmFh61XtdDzIwWuHF4NMnyrUkPFREUO1TBqjCLDRTL3gG
         +mjh0AiSbF8LNmA84PbOqwVFMpFMYwle7OJT/WYEepgtPDXbsju2gzdO3sliQvx4UlCb
         1bIPPmxSJ0wZpZpxPk1QNgnYJpryx7t02POiUnQ71SoBnj6FvCL95OZShQICUajebOGg
         Lh5A==
X-Forwarded-Encrypted: i=1; AL+hErEK3td4ymxKn/D4Z2jF5eexgBws+r6+0c1ih9hIP8dN8IBBjrm+WuVxR0jR7ULIia5F9Hmgmh2ghp9vXk7JyLioSQ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEt2JC72cNb31WHC/v/HUBLwlXtEZjojkLEtSBm0eWhjDzNzubd
	MNbwhfEgTY7teduUwX+zQadBz6hUUw4i88PsDMBhN0OQ5ZwE7jxjLK8n8c1toqMTbTs=
X-Gm-Gg: AZFdTZdnAjtMzj6HK+3r4APVdCKNbYu8exiBLxMJjnTJ1JxG8gqxC0791Z8FWmnRedq
	J7EJONrhXTqJ8yE2LI6RaV3ddqlcxxGOA2GvvqcQfz7nwoPNZikh6lAyMV9XJXtyj23G9Yz36aM
	JG8PQqAHIWqp1jd6slK4m/BRPtVUXQHYN3GAHGf5x+YCO971Om8ZA2Z0NbeL2FvRRmJjVbMqaSg
	7O7h4/Wjm+xXkTbUOPhwo9n6PJJEvYZXpno0DpUiWh9zjY9mN99GKsZU/OuuGZdYSZeZKf5jLvd
	mGyPHgrcPEhuOfSWYtRbJz0YK2r7jkjQ9uqEbfD9XQwEKk5mtD1xY2Nf9NNBKZxuLi+Dswjrf2i
	d67gnGVIbAC/oZSdu6zOrpeIabYSGmGRmy3Z+egyjXw/+3RQkxt4bYarkYHxokIQ/YzK08UBiLa
	9mTOG5QWHjGZk3FUBtx3WXovIAr+Uqww5bA0FIc5HEFBk31MM4oSRWn2ctqev+bY/p37Um+jKXH
	HlvKbhr7e28f9ssRrzu62GsxWpMoQTulIUoKHcw9TK2wcYBUN5Tb8GgX9NNuw46w+safMEOnKWz
	WRaGqhpzKX5Olxjayk6kJ7cnoxsQvu620A2m7FJa1xHr08pJxCtIyhkBlOES8BhlPc1EpRxUwxV
	BmccjgY4VU3NszUOSBsFmbrCPZfq5vemliy0p+ZenotzskhMfCGnkSfUKd8C4mImd7kmU9p7Muh
	yGozC3be8p+9rl/AKerBlmCxXAnZi/QI7ag/zMoOFvHLkbbjKPjay9OWjJbrZSDaha/uztw0m7z
	/AP0EFWNR4VamkqUE7XkkVhZ1M8VRli4IbQfaQr4hc=
X-Received: by 2002:a05:6000:178a:b0:4e2:b959:d45 with SMTP id ffacd0b85a97d-4eee3c8d27amr8443178f8f.29.1797787646205;
        Sun, 20 Dec 2026 09:27:26 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419f78sm11749159f8f.31.2026.12.20.09.27.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:27:25 -0800 (PST)
Date: Sun, 20 Dec 2026 09:27:23 -0800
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
Subject: [PATCH v5 2/5] mm/mseal: make MSEAL_SYSTEM_MAPPINGS depend on
 !COMPILE_TEST
Message-ID: <f928c05b51f1398bb9160b55aeef4388482847f7.1797787473.git.chris@chrisdown.name>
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

allmodconfig and allyesconfig turn on everything they can, and a kernel
which seals system mappings breaks software which moves or unmaps them.
Those configs can't select MSEAL_SYSTEM_MAPPINGS today, but only because
they also set CHECKPOINT_RESTORE.

Let's make that explicit with a dependency on !COMPILE_TEST, instead of
relying on what else those configs happen to set.

Suggested-by: Lorenzo Stoakes <ljs@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/Kconfig b/mm/Kconfig
index ceee5d051882..09b0c26a05eb 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -1351,6 +1351,7 @@ config MSEAL_SYSTEM_MAPPINGS
 	depends on 64BIT
 	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
 	depends on !CHECKPOINT_RESTORE
+	depends on !COMPILE_TEST
 	help
 	  Apply mseal on system mappings.
 	  The system mappings includes vdso, vvar, vvar_vclock,
-- 
2.56.1

