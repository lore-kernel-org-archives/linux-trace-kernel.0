Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669528;
	b=vkbYP7VS9UdYPN+FjMH2j+KlvE3kn7KKnFk+3Qw0Gj5U1Q4dCY7NfVyg8ZmUwvbkzLOV
	 tQloAwGdl5TGVF2TknxYOkdwHqlGd6xLRNVYVYoD7JFQuMbXL7bQqHNam1P1hVAYYUql/
	 desEMYZfLeWD8i1MghYzb9fwzVIpZstwnSrTZ45tMpGnDiNibNPFxODtSYOmgX+9u4M+g
	 s52YUFWR+vR7rMEuz5igWvx5CFs/RkcXhhS1SEFvL4wo/mNosehZKh5EXWw5MEYgXpiJW
	 jntW2zaSEcELAgfBW+y6Y2B03EMdt0IdRJpWYY5C7Z3gb2F2wRH7sj9CrdmMYbIM/iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669528;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=10RCsE8GN9Z0KGwz5DuAEKlm3V8b559FOvdSWqEExzU=;
	b=UajWu8ZPpVjU6/ICmuLtuRxyQHlItG2yIpINsseWHTlxfmxjcz5Ujr4UoUrN/sHxIdt7
	 xKWcqjgtzjiLYN/owpUn6dXdok/TQgUoOwsYnyaI7VZH2w2lQX2aGc4QNOSC6vXiRI7eB
	 zkf1WlG1Ni6cy9c41JOb3WlFgww1sB3x7QV+yZG4UGiD0UQ6QBbU58KivBZ6rAzxvj+jz
	 WcU7HZxyffDBQpOLasvbaNO7sFNuSFJFK+id8UD/a9AzhrZLDDB3/gAwxPUrCRgSxRJ9h
	 jKjabZDEH2JdaQT6Of8wl6RIqoLePbUIfucNH96SC3TQUzKatIGo9K4JczA7ojyW0Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="K/ZiEBdo";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B8D2606A32D
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:52:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K/ZiEBdo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B64301F00936;
	Mon,  7 Dec 2026 18:52:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669527;
	bh=10RCsE8GN9Z0KGwz5DuAEKlm3V8b559FOvdSWqEExzU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K/ZiEBdohN5By4lfGs8mx4/vUR5jE5P4scHaGeLcJCO90QJmjBLPNdqOHGWt4U+Tl
	 0H6hKNyIPUq65An9XZ2oHEcP5BKhO8AaiC8SYJIrHIfz0vjMXZ64hmBhYaKvKTAfw8
	 MiLfmFlUBjRtzwgeF09tIgJVCv93p9u6fKnD1yB+PzbGMxbZFG1/9/jP4ueUuDyQ47
	 lVcKPHYQ+krCvZAlSLJrMxOCibJu04AXkJKSxbmEN5PfTNcv72Gb4UTbMnOd7MrrkW
	 3gRn2HNku6nFnAAHOaYLtGrHD0K1M2KabOXJBwgbB1HKn6MhG0o30LtfBIGg8ZFHV4
	 Qb3XGc7oQsD+w==
Message-ID: <sashiko-outbox-254787@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/40] hrtimer: Move the clock base offset storage to
 hrtimer_cpu_base
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFdlacOfc2NodWggKFNjaG5laWRlciBFbGVjdHJpYyk=?= <thomas.weissschuh@linutronix.de>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261207-auxclock-nanosleep-v1-9-0cd360894879@linutronix.de>
References: <20261207-auxclock-nanosleep-v1-0-0cd360894879@linutronix.de>
 <20261207-auxclock-nanosleep-v1-9-0cd360894879@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:52:07 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] hrtimer: commit message misnames
  hrtimer_clock_base_setup_offset()
--

commit f51620d08ba694c777b4214c851bbf6b1c6894d3
Author: Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@linut=
ronix.de>

hrtimer: Move the clock base offset storage to hrtimer_cpu_base

This commit moves clock base offset storage from struct hrtimer_clock_base
into struct hrtimer_cpu_base using struct tk_clock_offsets and a constant
zero offset for CLOCK_MONOTONIC.

> Use if-else over a switch block in hrtimer_clock_base_offset(),
> as that will reduce churn when support for auxiliary clocks is going
> to be added.

[Severity: Low]
The helper added in kernel/time/hrtimer.c is named
hrtimer_clock_base_setup_offset(), not hrtimer_clock_base_offset().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-auxclock-n=
anosleep-v1-0-0cd360894879@linutronix.de?part=3D9
