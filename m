Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797537355;
	b=GLU7MqPmntzXy9auedwGGz+r4dYAX/D1eIRltXJxZwR4v2Df4hZRRDquR8emCbYHMFes
	 fRRVjbrX+Ty3PlY605YVmpGoq+WiKNaVlRvQM18pt9hGl7GGI3jyWPl3+FSVx1PeBjCbE
	 biTBQV9ClBb1e/NmdhLOt8f4mpjhw2S9qIYbj8D+cozCpSBcP612G/gkHRuXGlScbn4E1
	 mI9Su4W5IzOSgc/DWtSWhTnSZvdKYI76skzj11yqmCamZjrp++iH0HELxD7hD59gLK0Jh
	 rsYmTX/4wj73oxjSwbFuJekAKZZC2VEUtUvtGrlCAwkVEXczHkA4kwd9bQQ9w5oGINw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4gog31MshX1Jn4V2TxzrKhp/PBV/etFQqMtEgc8MM+Q=;
	b=VmJ8Snf2cbKmjtr/yiY1T7EPprGxSymwZ5yBn5vshjD8TrTpxCBuPx+FJuHXzTep58PW
	 amOLbHCOwJwiViqpuYXK69np24mgKu2BgWjUnkFLDYN3wVcntZqe/AdYdzOPmiSZa5iPP
	 wNRZwn6RJ2i9VR4T5FqdQlCnDVcfnW0A5QG+80oOxteVGbXLwI2N70IGEl1mYXirm+zXc
	 bPwdMIuUshK2Fu4ANyvBhz5vddwsB/45dP0nFrj3Vy3rm7Jqz+fCfHMg+uH4oqqgUzL9M
	 ZJJ+yv5ykZmQZPVokUkKPpqv0BF+ZBrt4JL7SluKTgvcHSHaUyaT7sBZzgtp0upfVyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="t8lQ/wOa";
	arc=fail smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D36F606A323
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:55:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D36F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t8lQ/wOa
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso8061235e9.2
        for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:55:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797537354; cv=none;
        d=google.com; s=arc-20260327;
        b=T7ienTmDb5dDZC7uGEbLgbw6GtEg902k2TFbVwiBRY1V5+RO7yPDfWv3poiNzClIz7
         08JJTeSYnFWA8+5EFOpdF2BuPJe9qBw+/qu75hDTWzWJ8qHZkLdrlxvVPny+/VrhISwK
         StYDiCEwVjMtXvS0Lp9NkayaYAbWLzu1wxmG277wXPihaFQR5VZlosQWySELoulWLctQ
         bGoRJLhb9B4LmE47maVmiHXhHZVWM7Yh4sQRUsSwXteFWRkeidvwxo074GBAroSF3dl/
         Be9DtFLr0JqPwHqpm8bLGK5kt9JRpNo9r7FLV4Gk2td8Y61D+W+H6EudNyxX+bfRgYKx
         QbaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4gog31MshX1Jn4V2TxzrKhp/PBV/etFQqMtEgc8MM+Q=;
        fh=m2OQ+HbQ+SPIUFM7Mzeqk0UqOLpDWTkL8WBHXpBDe6E=;
        b=iBXpbiPoYtZL5w+5yKD1jbvfRJEvfwILPP3EKvmUMwV+cwasvxO7puc5GkopKa14Mm
         P2r6rBIBothLsV9D0ytXLFtJa1DpOWwclNNKMkj/MjB0STqSW876yAQruL4rzFFkfHJO
         3GdoZ7cIw8V4t/0k/wbt4dZB4g8H3dK660+SJAYcFJqUccgXhbVQ619WowWRhd8Izye1
         f0n18hlebiHOEc/yoqqNpvHvbI7W91KMPU9McdqL61x2m7dPuB1+2DSd3Pv6nTPHss3Z
         +jYZv7wx8ozCs+R9BOixSbuhgKeV0s7rWgwePqba+AjBiiey5d7AXAxowO1UH6lo7RWw
         YNbg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797537354; x=1798142154; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4gog31MshX1Jn4V2TxzrKhp/PBV/etFQqMtEgc8MM+Q=;
        b=t8lQ/wOa6A3uRD1Uq1ef/PDm/e0rLK9TOGmt99DhNLK7EwOZqdfeyesNHi4+P0nKe8
         1+Bg/zxavthEcg8JT3FpFGXScJCU16I6da44ZX3/uvRq3t/uEX446r3iza1LoPydEfV6
         gPUuchSRLo7xUbbtH8bv4SpA0h/rGRAKXDme3qBV7Y+XWSZu4EyV6aDeBS3YTl4jBXBY
         7c7wJPiQWfSxb2yoERbno50VE7Wlbwu2fksEeXEOkn9YJw1x8x7o9q82w4ooaX7gD9j7
         IFtYih8lxdwmDERYCmE1QzOsmJOBkW/thzc8joIyvRdAAUba5gFaMprAXLDWu4znNbhK
         I0vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797537354; x=1798142154;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4gog31MshX1Jn4V2TxzrKhp/PBV/etFQqMtEgc8MM+Q=;
        b=ZRWUx9THC4UZntCML2ErVo71j5YuNAL6OGjI2pX739CPwBMnCogaalEJkRmph68F1h
         f8nEk/9XxiKD/JB3JbcGVxKYScnKtoI3clTiMEd1SsFH8eXXwkRh3ua6KuIMnKtVcE/R
         dq4sn/qlesLk7HoaqHOVxljHUU9TiUQ7AZ8jcCDxBe74QhXi6mqjdGIU0aEFfVmfXR10
         GRLNWXMusDxmY20DRjMbpqrmgLUIp4//xVQF2j+mXViz0zlPcz8UbV7H401/AxpHj3zR
         vFsAHCr3vUvkJxkJ26nlQvFSQsyTvqVhgMDMkNn3GPNNve/y+qsAuK+rJJxMM8jYoQFr
         VzUw==
X-Forwarded-Encrypted: i=1; AL+hErG8no08Og2ifMGp2BmW3E43dhYWdP5OZxjGEj7ZyYrfE40ZH6CYBXoAyJfPbaz8Pt8Af3tiJdeTfmzqqYFTVfQAQGk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHirqcAtIfWy1sr0H5FEQnPBDzp37Q4jUzxpX04IzH1YbaREmx/
	tnVJbBZRBim0a1ZjRS6bwFRqZujFEgfMVjr5L8PtVDCStBHFn/JMEOpzuMKFAvGg7WG1ODDT45Y
	fF9qUCysYfUhHLWZu2KaUjTEJ3Mw0AUk=
X-Gm-Gg: AZFdTZfymnSxPIp/DVaxi5NpBCEJl7Sq56ePFyEnTJ7zw6lqE4fV1P//IuLPwGCi/To
	HSlvnOcdb61sOOCZiM7SYNNJi/EWLHiQiGKy2M9ayzKfls81EaeBY/k4e0UnpC1yul3m7IPr2/M
	O97AtoR9uFCC3Gdh90VeQ2fHDtr4IzSp4WuhUb3k/I2U013SudE8fp6dwMp0XXJ67WgNSAtWi5X
	R18JXaI4jAXu9XkwDp7cC2FLMJ2qq0kJPlK4jet2OtHSYxVgu5OkxNl0BNZQhgaOPGaCdV9EwP0
	Xe9dYJ6JKFtOcWQE+lbXfjbE8WNCfc4+Wu/I2ZS0wFzZKqZ1mTooX720OvHZSaxtJmoS2DGIGfo
	DwP7XYm9ldjKe6CvGAFssvd5CJ+E3GxzspLr+PqEgPw6pPyhcDPNeuSDV/BCbI9Bj8T8bm//Rne
	ekxWO6oePyhZhdkdvngPVL/KggNiN0K3B3+Q8hqlQ=
X-Received: by 2002:a05:600c:384f:b0:4bb:6814:7391 with SMTP id
 5b1f17b1804b1-4bd9e116e16mr54811875e9.25.1797537353657; Thu, 17 Dec 2026
 11:55:53 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215221644.79-1-ndokutovich@gmail.com>
In-Reply-To: <20261215221644.79-1-ndokutovich@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Thu, 17 Dec 2026 11:55:42 -0800
X-Gm-Features: Aa3M54r5yBS3X85RRJkf6I-0-2Zw0IwQIYHxfaIed3v0QX8A-VIEb789nvpN9ks
Message-ID: <CAEf4BzZ+Nf-p_5rJnU0zTFh6WwpWao-yG9pghiHE5yVX=2NfHw@mail.gmail.com>
Subject: Re: [PATCH] uprobes: Fix 32-bit offset truncation in find_active_uprobe_speculative()
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Andrii Nakryiko <andrii@kernel.org>, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 2:16=E2=80=AFPM Nikolai Dokutovich
<ndokutovich@gmail.com> wrote:
>
> find_active_uprobe_speculative() computes the probed file offset as:
>
>     offset =3D (loff_t)(vma_start_pgoff(vma) << PAGE_SHIFT) +
>              (bp_vaddr - vma->vm_start);
>
> The shift is performed in unsigned long before the cast to loff_t.  On
> 32-bit kernels pgoff_t is 32 bits, so mapping offsets at or above 4 GiB
> lose their upper bits.  The speculative lookup then searches for a uprobe
> at the truncated offset: if a uprobe exists there in the same inode,
> handle_swbp() treats the trap as a hit for that uprobe, runs the wrong
> consumer, and emulates or single-steps the wrong saved instruction from
> uprobe->arch instead of delivering SIGTRAP (or handling a real high-offse=
t
> uprobe).  If no uprobe exists at the truncated offset, a real high-offset
> uprobe misses the speculative path and falls back to mmap_read_lock().
>
> Use vaddr_to_offset(), which casts the page offset to loff_t before
> shifting and matches find_active_uprobe_rcu().
>
> Reproduced on a 32-bit i386 kernel with CONFIG_UPROBE_EVENTS=3Dy: a uprob=
e
> is registered at file offset 0 (on a nop instruction), the file is mapped
> at offset 0 and at 4 GiB, and an int3 is executed in the 4 GiB mapping.
> Before the fix the offset-0 trace event fires and the int3 is skipped
> (child exits 42); after the fix no event fires and the child is killed by
> SIGTRAP.
>
> Fixes: e0925f2dc4de ("uprobes: add speculative lockless VMA-to-inode-to-u=
probe resolution")
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> Cc: stable@vger.kernel.org
> ---
>  kernel/events/uprobes.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
>

LGTM, I assume it will go through Ingo's tree?

Acked-by: Andrii Nakryiko <andrii@kernel.org>


> diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
> index 747c680b1f6e..5c089c3fc660 100644
> --- a/kernel/events/uprobes.c
> +++ b/kernel/events/uprobes.c
> @@ -2484,8 +2484,7 @@ static struct uprobe *find_active_uprobe_speculativ=
e(unsigned long bp_vaddr)
>         if (!vm_file)
>                 return NULL;
>
> -       offset =3D (loff_t)(vma_start_pgoff(vma) << PAGE_SHIFT) +
> -               (bp_vaddr - vma->vm_start);
> +       offset =3D vaddr_to_offset(vma, bp_vaddr);
>         uprobe =3D find_uprobe_rcu(vm_file->f_inode, offset);
>         if (!uprobe)
>                 return NULL;
> --
> 2.43.0
>
>
