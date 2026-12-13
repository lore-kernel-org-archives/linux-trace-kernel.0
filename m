Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177346;
	b=opN/sHajvS57/6TtmIu91xw/NDns5RAIffTDGWpog2MfZ/GhoKkQvcn/cA6fXhzQEJuS
	 qt9ixfZ+UAK9kODFs3tfolQaAIW8jswbqQcPoiGKCWwqKSEFqj6/xZ3KAY4YO5Gt0jsZ6
	 yZdXzOg1N83ArUjInBDl2am5nFHWjucSvSuBW9ADPIj6zTN6RWKpOzIG1a5yQHd9aSF07
	 6Vy9bVzlCXtgr8Ik+l2WvxekbTpDCu8QyYjJAR2kuJLv25N9Hgxv1lcLCyhm6mi0AMAuc
	 60epl7JyXqcs9+HSwKXGiz1GWultu0OQHM0bqIdjTplY8MM0hj+FucdRDCHeIb+gSzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177346;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0VLkfz646cgE+5sfNMs2TYiOw0BArgyz9xr4znK2UIg=;
	b=s4PTJD13mtbW1jMab+IFL8xSK4NVlldYN75veP/CMuyaImA7jBFQ5P87DLlK69tzk+c7
	 SRmQDK7dFB6gbpvGllA4FqODxfvYqhqXrBc6WdYF+ijxjR/QcmUufh5vJWVb5l6invu28
	 cKqsiBIKa9AHUmw8PpitGeumSycvGYbSmUa4E4qW2xgoNdCHGN9vQHxBRMMKrR7XP9BeV
	 iPYoqg+NoAaCBsx3Hlx4DPHEkCUIksXHAtO6a0MOhYyRUAhfLGhxlzXpjKe6dKiMqY6yK
	 odZ2FbYJYUNdZhZwTXFYBfZ8x1vj6F8jW/oJ73iM9SZWukcxRL28DCid8tbHRVPh1fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o04gCAjM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BAD2606A31D;
	Sun, 13 Dec 2026 15:55:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o04gCAjM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 313BC1F00936;
	Sun, 13 Dec 2026 15:55:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797177346;
	bh=0VLkfz646cgE+5sfNMs2TYiOw0BArgyz9xr4znK2UIg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=o04gCAjMhbPCZAoF90/Q1rt/yjIFO+9EXSX0BFxmPVMCTriumwb+cSgGkla0oX29a
	 4+lFtx2NpT7uzXLKVWCrHKC2+/CFLtlJzQJmBScDOmBLZAbUIrx5jjsCSWjTNLEg04
	 3iu9wBFUjjCFnHWahbl2T7p3Jpzd9rfg/drln+v7J/L7P7uS12XXYsJ2/gM9iMaHow
	 hQoDw4IZPmTn2a6kptENbAkyyO2JYHdzB6luvpKd5hYL9yhAmaf+JqmyqFtTK74Ylj
	 rIozVnOTfWYR9Wg9nPbp9irLtaIXCjbYo2lYKcBLl6z5nfesuYMBSMdSJ2dsfa3MW0
	 km1LXXyR4Ikww==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
Cc: anoo@us.ibm.com, rostedt@goodmis.org, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] tools/bootconfig: Makefile: Create destination directory
Date: Mon, 14 Dec 2026 00:55:43 +0900
Message-ID: <undine-1797177343543040444-82ab518504df2302@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <59a5d7371b55a65e09b53273c283c51327d4cd5c.1796744114.git.edumucelli@gmail.com>
References: <1584373766-3509-1-git-send-email-anoo@linux.ibm.com> <59a5d7371b55a65e09b53273c283c51327d4cd5c.1796744114.git.edumucelli@gmail.com>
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

On Tue,  8 Dec 2026 16:35:14 +0100, Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com> wrote:
> From: Adriana Kobylak <anoo@us.ibm.com>
>
> The DESTDIR path may not be available to the caller, such as
> when compiling the bootconfig tool from a Yocto native recipe. If
> the parent directory exists but bindir does not, install instead
> creates an executable file named after the directory.
>
> Create the destination directory before installing bootconfig.
>
> Fixes: 950313ebf79c ("tools: bootconfig: Add bootconfig command")
> Link: https://lore.kernel.org/lkml/1584373766-3509-1-git-send-email-anoo@linux.ibm.com/
> Signed-off-by: Adriana Kobylak <anoo@us.ibm.com>
> Acked-by: Masami Hiramatsu <mhiramat@kernel.org>
> Signed-off-by: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
> ---
> Hi Masami,
>
> I noticed this install issue while testing bootconfig/fixes and found
> Adriana's 2020 patch when I looked through the mailing list archive.
> Thanks for reviewing it back then. The issue still reproduces, so I
> rebased her patch onto the current Makefile.
>
> I tested the install with a fresh staging directory, with only usr/
> present, with usr/bin/ already present, and with a custom bindir. The
> bootconfig CLI suite also passed.

Thanks for finding it :)

OK, let me pick it.

>
> Thanks,
> Eduardo
>
>  tools/bootconfig/Makefile | 1 +
>  1 file changed, 1 insertion(+)
>
>
> base-commit: 56bb11fe6aacc7666938e8e6765b44aa0cf1fcdd
>
> diff --git a/tools/bootconfig/Makefile b/tools/bootconfig/Makefile
> index 3cb8066d5141bb..c147ec6bbcb55b 100644
> --- a/tools/bootconfig/Makefile
> +++ b/tools/bootconfig/Makefile
> @@ -24,6 +24,7 @@ test: $(ALL_PROGRAMS) test-bootconfig.sh
>  	./test-bootconfig.sh $(OUTPUT)
>  
>  install: $(ALL_PROGRAMS)
> +	install -d $(DESTDIR)$(bindir)
>  	install $(OUTPUT)bootconfig $(DESTDIR)$(bindir)
>  
>  clean:
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
