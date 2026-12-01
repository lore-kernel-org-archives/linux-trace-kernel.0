Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114171;
	b=sWLR6U/QaEZvNpAN+jP1tiXr5hSUmarQDQLxzM18CmIZSq8ruZ8ZcP48R8WlS6RLuzMN
	 P5V6HdgwB0kPFUaqs7rKLIf3dqyJEJaIv32CmjNDPln7Q3ZskcWNcPiN9gS6p5/iS6aY3
	 AI2Pyg5MZ0zK04ZeupIKl+fWSvH0vCpPm9InZc+nDYxDnK6UpBPbmfc20HYkNGmICyP0P
	 K/LUjOZ42kGiyI9LU+Iz42yGs8K8U/KuUOS38ZUhXYsWN8Imbl6b7IAOGICy2Lnn5voFy
	 s0wfXfR19wwimbvTjZxuoFYreYkANNv7YOxQUJ5yLOYJbV12y6B/5uiLHikcxeX6/bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114171;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=zwp9Wcy4/Zw+4E5p/c3IpdHI/1PtJ3tg02XvccDQrCM=;
	b=L6NX9VSdvMXJHHzvMWpnXDcyN4AihFPzRFol50pujfq9H465BBPZrDytM+RfcrJqPM6f
	 BBWsSq4iesP+DOv5sfkOWAbsyIfiON0vytRarewAowWuSgv4LbYaaq9+B90vbf/dgUe9e
	 iLCyS7aWbhYnwpCYYS9vqxa/fLTYQf0PfrQ3j/IHGjQL8f0/+zVtsXCPYoVkOafVkqQFS
	 hJKIpyVX3do/ZJQik6WrdA7PvdgM0j3/ASYVnPnxe9gogVRc8D2w5T6HNzYYQthcqYyOC
	 PJrVF9BOmlndcwq80tWayxBj3OLOFFOh7PTePf4dSwvAUCIuStkK2BC1kvFRz40gylQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wa8jtMis;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5CE0606A31A
	for <linux-trace-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:36:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wa8jtMis
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 158031F00899;
	Tue,  1 Dec 2026 08:36:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796114171;
	bh=zwp9Wcy4/Zw+4E5p/c3IpdHI/1PtJ3tg02XvccDQrCM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Wa8jtMisnFbwA58phnhwjTPIieiHN34sbN+veAzIe+iymTP5Hm2+PfHdiLZ25V7sE
	 M6vpRE6+1P54VfwbAIJH48X3lrGlo/gdaAYyWlD8RuOf2tIq9oAl27j1XHWraWUzSp
	 0eNH7r1666OU18QZYIoPKLvfXtRTN7XXaspi3ncFa4mP77rrcqMfQO9rTSlFpKWlPP
	 LgOA9bZ5gHn7zsqhhyJ6jmeKxzZW+7wJnA28elnZy6HtYKy+BlpC4oWjbbivsNHFEE
	 Ke4nbpTDEbLIl8jDZNraEOqozgaKpQdNj/rCq8WSK1JGbhfkddSEXdhb+sE3D2aZBh
	 C+OtH+4KazPCA==
Message-ID: <sashiko-outbox-242853@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v1 1/4] mm: introduce VM_VOLATILE and
 MADV_VOLATILE/MADV_NONVOLATILE VMA handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hirotaka Yamagata" <hiro@pisnp.net>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Liam R. Howlett" <liam@infradead.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "David
 Hildenbrand" <david@kernel.org>, "Chris Li" <chrisl@kernel.org>, "Kairui
 Song" <kasong@tencent.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Masami
 Hiramatsu" <mhiramat@kernel.org>, "Arnd Bergmann" <arnd@arndb.de>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org, "John
 Stultz" <jstultz@google.com>, "Minchan Kim" <minchan@kernel.org>, "Alexandre
 Marciano Gimenez" <raging@google.com>, "Tatsuyuki Ishi" <ishitatsuyuki@google.com>, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261130083407.2669584-2-hiro@pisnp.net>
References: <20261130083407.2669584-1-hiro@pisnp.net>
 <20261130083407.2669584-2-hiro@pisnp.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 08:36:09 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] mm: missing MADV_VOLATILE UAPI definitions on alpha, mips,
  parisc, xtensa
- [Low] mm: madvise_behavior_valid() accepts MADV_VOLATILE on
  !CONFIG_64BIT
--

commit ab93af5a4c34f06ecde808f11b3ce153dea7ddf6
Author: Hirotaka Yamagata <hiro@pisnp.net>

mm: introduce VM_VOLATILE and MADV_VOLATILE/MADV_NONVOLATILE VMA handling

This commit introduces the VM_VOLATILE VMA flag on 64-bit architectures and
adds VMA handling for the MADV_VOLATILE and MADV_NONVOLATILE madvise()
behaviors.

Link: https://lore.kernel.org/1398806483-19122-1-git-send-email-john.stultz=
@linaro.org

> diff --git a/include/uapi/asm-generic/mman-common.h b/include/uapi/asm-ge=
neric/mman-common.h
> index ef1c27fa3c570..cfaa94aea62af 100644
> --- a/include/uapi/asm-generic/mman-common.h
> +++ b/include/uapi/asm-generic/mman-common.h
> @@ -79,6 +79,9 @@
> =20
>  #define MADV_COLLAPSE	25		/* Synchronous hugepage collapse */
> =20
> +#define MADV_VOLATILE	26		/* Mark pages as volatile */
> +#define MADV_NONVOLATILE 27		/* Mark pages non-volatile, report if purge=
d */
> +
>  #define MADV_GUARD_INSTALL 102		/* fatal signal on access to range */
>  #define MADV_GUARD_REMOVE 103		/* unguard range */

[Severity: High]
Should MADV_VOLATILE and MADV_NONVOLATILE also be defined in the
arch-specific UAPI asm/mman.h headers for alpha, mips, parisc and xtensa?

Those four architectures define their MADV_* constants directly rather than
including asm-generic/mman-common.h, while mm/madvise.c and mm/mvolatile.c
reference MADV_VOLATILE and MADV_NONVOLATILE unconditionally, causing the
build to fail on alpha, mips, parisc and xtensa.

> diff --git a/mm/madvise.c b/mm/madvise.c
> index 96f2387b2f46d..d9d9d5a7221fa 100644
> --- a/mm/madvise.c
> +++ b/mm/madvise.c
[ ... ]
> @@ -1548,6 +1549,8 @@ madvise_behavior_valid(int behavior)
>  	case MADV_KEEPONFORK:
>  	case MADV_GUARD_INSTALL:
>  	case MADV_GUARD_REMOVE:
> +	case MADV_VOLATILE:
> +	case MADV_NONVOLATILE:
>  #ifdef CONFIG_MEMORY_FAILURE
>  	case MADV_SOFT_OFFLINE:
>  	case MADV_HWPOISON:

[Severity: Low]
Should MADV_VOLATILE and MADV_NONVOLATILE in madvise_behavior_valid() be
guarded by #ifdef CONFIG_64BIT?

On 32-bit kernels where volatile ranges are unsupported, do_madvise() checks
if (error || !len_in) return error; before reaching the !CONFIG_64BIT
madvise_volatile() stub, so a zero-length madvise(addr, 0, MADV_VOLATILE)
call returns 0 instead of -EINVAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130083407.2669=
584-1-hiro@pisnp.net?part=3D1
