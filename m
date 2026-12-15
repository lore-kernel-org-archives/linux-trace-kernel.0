Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343582;
	b=Vn+hEqx34iFiTLRuyZFOTB0escb4RUm6BQ/wfpMdh1fGLUUqL6Ca1ZYpk0FEmpwNnVHI
	 JIy9Kb1diEuj2cRYbka6g8C+BaE0nKikxJQtuPIoj3rCbaL53hTWlNpxY/ExlwK8Gkswq
	 LfnekrSGPIxx82VGGyi9UUzkh4Uod0N3YOTVayxVH1mHpADGVXpH/OtLkQxBfyU8kC7jZ
	 WHj95UikT5xhaCkIKDjWLhaYXG54nCQmBxB6q1x8srRVAw8VcQgG7lZaok3qocYANReVN
	 nhvTW1L97sg6JKSZWvB5AQNCpZB2mwGlmJgX2DNLvdgm4LpBimOgR3v4h6f4naj05WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343582;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gXiYv6P5U91NZuYBk3ziw1/wplnlU05HwFgl0UWvcw4=;
	b=wO7np/fSoUs5ZsdvoYPMC9hh+Bj3ZTuaEGrqKS6oTGO9iTThhD2ql9Zmrz1gdONXs6Pd
	 DuYYcIHXLYhcVXzSnhmjt3mm57U0XeK+gaHMuQwLSs0jAJSgv0Aw1pYoQzFgo9esQqLqP
	 Zl5mlW7gw0Va5Y+9mfMNltIXwlcYYmEQoQbaivsqO50QAsRwMx9/sJN/EJdotPnNhzOCz
	 pHtk5Ds+iDWpCuKvDWHvXEBD6lvo3p7WCCsicDJWrpBj/I9gTJGit8KahtYxOTei4OARY
	 NpkGG6pT09Qil4/oPg+41vu2XYhm0aD9B9H9L56/VN0NMkrYvW9r5KXhFtQOWXSrn0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LD2/474p";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC77606A31D;
	Tue, 15 Dec 2026 14:06:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LD2/474p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E52D21F00936;
	Tue, 15 Dec 2026 14:06:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343582;
	bh=gXiYv6P5U91NZuYBk3ziw1/wplnlU05HwFgl0UWvcw4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LD2/474pSZv3pz21DlbIH57WK92ZEKiJUNgoxTARtb5mujPZLczqrYNyGX1RT0svF
	 ewZ5j7uUG427l/Rg4o8vR9VT5hWwyXJwuHK2+/3gaauRWITdRnPUKfUGIJ1mcqjejc
	 qOXdD/U4H9Vx2DTKOMof9mRoAjuuuQcSN4USwgQAEq725wSCvjytPuv53vlD2IC2hy
	 u58iMn8PYq61vmjwtNiPJTPxHasWJ4ucG5oQ/OxaqIyCPJou7BEK0UmnatCF8s7vfd
	 uZpsIHlDhcX1GJM+LxCR3lQA8vzVYt0CSwsFwawl9ApUuYQOifcO2mvEcgX+qVHax8
	 73NxCWM6b9Beg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: lite luna <NicoleBarnes6102@outlook.com>
Cc: "rostedt@goodmis.org" <rostedt@goodmis.org>, "mathieu.desnoyers@efficios.com" <mathieu.desnoyers@efficios.com>, "mason@kernel.org" <mason@kernel.org>, "linux-trace-kernel@vger.kernel.org" <linux-trace-kernel@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] tracing: fprobe: Skip coming modules in filter_match_callback()
Date: Tue, 15 Dec 2026 23:06:19 +0900
Message-ID: <undine-1797343579215282664-5b539b20b9be49e7@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <DM5PR20MB2134B8AEEE45985FB0CF8FB9D2512@DM5PR20MB2134.namprd20.prod.outlook.com>
References: <DM5PR20MB2134B8AEEE45985FB0CF8FB9D2512@DM5PR20MB2134.namprd20.prod.outlook.com>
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

Hi Lite,

On Sun, 13 Dec 2026 04:47:53 +0000, lite luna <NicoleBarnes6102@outlook.com> wrote:
> From: luna lite <nicolebarnes6102@outlook.com>
>
> filter_match_callback() calls try_module_get() on modules matched by
> __module_text_address(). try_module_get() only rejects MODULE_STATE_GOING,
> so it succeeds on a module in MODULE_STATE_COMING.
>
> If that module's init callback fails, do_init_module() transitions it to
> MODULE_STATE_GOING, runs synchronize_rcu() and module notifiers, and calls
> free_module() without checking module reference counts. register_fprobe()
> then calls register_fprobe_ips() and module_put() on freed module memory.
>
> Skip modules in MODULE_STATE_COMING with module_is_coming() before calling
> try_module_get().

The code itself looks good to me.

----
>
> The Dec 7 review of related trace-event and module-core proposals flagged
> filter_match_callback() among unfixed callers. Mainline does not include
> the proposed try_module_get_live() helper yet, so this patch fixes the
> fprobe path directly.
>
> Assisted by Antigravity and Gemini for root-cause analysis, patch drafting,
> and QEMU KASAN testing.
----

BTW, please do not add these paragraphs to the patch description, this is
not directly related to the code. It should be placed below the "---" line.

Can you update the patch?

>
> Fixes: d24fa977eec5 ("tracing: fprobe: Fix to lock module while registering fprobe")
> Link: https://lore.kernel.org/r/sashiko-outbox-253075@kernel.org
> Signed-off-by: luna lite <nicolebarnes6102@outlook.com>
> ---
> If Chris Mason's proposed try_module_get_live() helper lands first, this
> check can switch to try_module_get_live(mod). Verified on RISC-V QEMU
> with KASAN and PROVE_LOCKING across 3 failing-module race iterations plus
> pre-stress and post-stress live-module fprobe traces.

Also, in the v3 (latest) patch [1], the API name is
strong_try_module_get(). (please add this link for reference after "---"
comment too, so that we can easily find the thread.)

[1] https://lore.kernel.org/all/20261208005001.15208-1-mason@kernel.org/

Thanks,

>
>  kernel/trace/fprobe.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
> index 47d565a1e2..d07c5922ee 100644
> --- a/kernel/trace/fprobe.c
> +++ b/kernel/trace/fprobe.c
> @@ -852,7 +852,7 @@ static int filter_match_callback(void *data, const char *name, unsigned long add
>  	if (match->addrs) {
>  		struct module *mod = __module_text_address(addr);
>  
> -		if (mod && !try_module_get(mod))
> +		if (mod && (module_is_coming(mod) || !try_module_get(mod)))
>  			return 0;
>  
>  		match->mods[match->index] = mod;
>
> base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
