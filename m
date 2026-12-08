Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796769530;
	b=4az/6L2IVKRxUq2sowprt9VM7HwXwFOpHZycSTFK7IjZvT870C422HATlrGYkwAlNbtV
	 JGqDQfWOHdNdMmsoy2tChjkICqwjTlhupJMIvL6ywN3Mg9jqoAdYVhoa+LMNEGFJ9XfHm
	 bXzCCbdKeDl+NsdGm3EbfWRNJdRk8vSwNqT7mSIERJ2PUaKcHh2wnrdoGiAeMUnpdoJ18
	 Fov9aj75NozR3SbnVpxfvfFVTKi8S7d1sbAXcRb8C6P+kLHAs7KT6aoL+ZSweHRG52QDE
	 AAxDTDNg9wUj2s0K5aEt+f+0a03SuW/Rsyfb8X8iL/B8jIbZWfTnFR0S7NafRaGT/ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796769530;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=syKNJ5tHTh48cAKxEUtP8UTOUTNTFkWzuyYZ//tiRr8=;
	b=I6XzI9oixKTntGTDozbD4lClz+aVCQqK5iT8LNRxKKd0Umoqu3ONEWwpQwsEwZQUZdwB
	 0n9IWkrutvt60N1+yOxGNz1eWebno0Ou3YDu7QW6Jg7qqWeLrh8kxwpr+AGe2ayuWl5bI
	 uIPNm4gqvnZbIbjaV4tFosqLpjNtfdBoVdQjrfih+FZbSFe3ujKuKw3COM5Dmcwem2V7T
	 UgjTcdjDC/FjClIm2ztUgi1W3kBucm6c8dT9OdBCgn45hfGqbpGmLIF/kixF18Kv8oYoE
	 ZaAsvQH2j4fkDCW7G9KA5WFJANDcX7Wj3BhH7PQ6qMzw3wqSeOJARPnJUpYU3L/sI3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fZrlJmCt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F38FB606A31D;
	Tue,  8 Dec 2026 22:38:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fZrlJmCt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65AC71F0092B;
	Tue,  8 Dec 2026 22:38:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796769529;
	bh=syKNJ5tHTh48cAKxEUtP8UTOUTNTFkWzuyYZ//tiRr8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fZrlJmCt+bQLvhKwv+W40ONL/kVOhjShS0xFZmI0tJaNoRogsj8w2W5mT+BuXiycO
	 evD4xia0iukgC1qCfVGqocce1ugNrMdMe8vuaxubIhAlC74V/uP9Cr8hSxEWzqjB03
	 2PeSDvcDRKqOQi25iA1Ry4Bi04o+rjxhSOTMBwgBhHd8NLFSRN/1GigwcLZFnvEmvk
	 DK2b9LxcBnwHUpN133W+9UAbTBasrH/BjpZ+4ICJ0sGNs3oS30H7eM0Rp5amejM5Es
	 /J5gLD4OPYDT2DrNW2rWnfQrIqb/5s+NoDtXbuG7v7+hVYRkV9ErUMJSmeAQMVg5DG
	 r55Bbhf6Lb/xw==
Message-ID: <sashiko-outbox-257624@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH bpf-next 5/5] selftests/bpf: Refuse SIMD register
 reads from kernel probes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek Parker" <deparker@redhat.com>, bpf@vger.kernel.org
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261208213000.2441599-6-deparker@redhat.com>
References: <20261208213000.2441599-1-deparker@redhat.com>
 <20261208213000.2441599-6-deparker@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 22:38:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: standalone user_simd_context test instead of
  subtest
--

commit c9e4d011cf0b6da381f95698c64236de0b407286
Author: Derek Parker <deparker@redhat.com>

selftests/bpf: Refuse SIMD register reads from kernel probes

This commit adds a standalone BPF selftest that attaches a kprobe to
sys_getpgid and checks that bpf_get_user_simd_reg() returns -EAGAIN
without modifying the destination buffer.

> diff --git a/tools/testing/selftests/bpf/prog_tests/user_simd_context.c b=
/tools/testing/selftests/bpf/prog_tests/user_simd_context.c
> new file mode 100644
> index 0000000000000..9e020f2c100d2
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/user_simd_context.c
> @@ -0,0 +1,24 @@
> +// SPDX-License-Identifier: GPL-2.0
> +#include <errno.h>
> +#include <sys/syscall.h>
> +#include <test_progs.h>
> +#include "user_simd_context.skel.h"
> +
> +void test_user_simd_context(void)

[Severity: Low]
Should this kprobe refusal check be folded as a subtest into
prog_tests/uprobe_user_simd.c instead of adding a standalone
user_simd_context.c test and BPF program?

Commit "selftests/bpf: Test current user SIMD register access" already
added uprobe_user_simd.c for bpf_get_user_simd_reg(), and each standalone
progs/ file builds its own BPF object and skeleton across all test_progs
flavors.

Running this as an architecture-independent test__start_subtest() case
alongside the x86-64 uprobe subtest (using test__skip() on other
architectures) would avoid the extra build overhead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208213000.2441=
599-1-deparker@redhat.com?part=3D5
