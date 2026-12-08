Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768057;
	b=jtG7wh9d1DC63g84ieNxLeI7lC0qptZGXyNqXt9m2ZEwEK2CVblEbEGiug0H3zkC8fJv
	 SJ5kUD/zER8PZ0lYhmDKMr9Y4aEBWhGGk9hsu1vnwMQwivlfX04gsq0HQ1PqCL4Eyp3uv
	 bBmju+q4Isc+0VLVIzWbwhXS+mIGK/BxeRVMTF4Fru+7sGFumYir75CiQn1bQ/mx4mLgB
	 dt35tYSoexjmcbG8tI94qCE1faTF/2miouj5UZzPEiSIOt0zVSmuCK5m6Y816zxIZq9M+
	 qsZcYhHSpcsO6Lu3/gTZHrdys6+rwVyl16ymlam5lRDT0ZEsSZgEpQTINA2HlOIpp9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768057;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PJTmXcEcIAl8KAQ+jBHcxXsJl/cjYWzhRNvl9xcgGHQ=;
	b=VBT1cE8nysmbvRHlxaqZ1gtfawjP52wiohXHsEuAxeit6A4W7zt7Pw36pb38OniWIwrv
	 O7GfQTbNnTFIGvt6m3RM4dKCojsz5GDJHp0kQsGC5G4xycb4HTM32238CXMoiUmwtvyqV
	 sCjkVUXN2/F+PAQRFkJQnrgRu/IHNrzg8ZxeuWljqBa1AOwDE87BgH0wlQYOPtHzjmd6F
	 C61NECoT/HfW5wVLwH0KM1HU+1Cm8AM7Asgof/h+j11oXkC7RgDXgMe9pR4ndIgdi5r+D
	 18+/QKCBGkJIlI1khk5VwXPrtHL9OYOUTkOWs9XE6J9otZ2R5+Cyjc0FdlHmqgV+g3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YM1OfC3e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D6FC606A31D;
	Tue,  8 Dec 2026 22:14:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YM1OfC3e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3ECE1F00936;
	Tue,  8 Dec 2026 22:14:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796768057;
	bh=PJTmXcEcIAl8KAQ+jBHcxXsJl/cjYWzhRNvl9xcgGHQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YM1OfC3eqhaGQ3X7ICzDxcZOZiaxs21hntXh7WBXEo6EPrWAaHx+uxCSYZGbp4oyr
	 Z2jytumyQiuFeJx5pL8UHNnzp2eEgXfbRli4T2UQSjihHzBzGUZ2gkjElOrvy/H1iB
	 MDYMsw3UX6ROyzgw7f+zTB6slvqWS4SR4CgWh0Zg6n/XTXo+NiI+3sGmhiOuuuGCkw
	 SJmNK0XPjbkSjzAia+4/NpZJWz+tt9MLXiNxVOusCcoNNLjkDA49PLon4pTjMLC1Du
	 2QP1XLClqBTy+S3MGvOdGewt4L7vstS7XNBJ028QsTVLqil8RxXHe5NsybNrr/ZIYf
	 DDQZbF5KUay0Q==
Message-ID: <sashiko-outbox-257608@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH bpf-next 3/5] bpf: Add kfunc to read current user
 SIMD registers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek Parker" <deparker@redhat.com>, bpf@vger.kernel.org
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261208213000.2441599-4-deparker@redhat.com>
References: <20261208213000.2441599-1-deparker@redhat.com>
 <20261208213000.2441599-4-deparker@redhat.com>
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
Date: Tue, 08 Dec 2026 22:14:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] uprobes: prepending bpf_run_ctx grows struct uprobe_task to
  kmalloc-192
--

commit 71fed4e5a8bd14d897edf8e1b95dd63a656eba5f
Author: Derek Parker <deparker@redhat.com>

bpf: Add kfunc to read current user SIMD registers

This commit adds the bpf_get_user_simd_reg() kfunc so uprobe BPF programs
can read user-space SIMD registers of the current task.  It records the
active bpf_run_ctx in struct uprobe_task while dispatching uprobe programs
to distinguish them from kernel probes.

Link: https://lore.kernel.org/bpf/20220512074321.2090073-1-davemarchevsky@f=
b.com/
Link: https://lore.kernel.org/bpf/CAO658oXvAN12PFQhAQR2UXs78K-1vF3tAefd6-To=
EzzQucNM=3DQ@mail.gmail.com/

[ ... ]

> diff --git a/include/linux/uprobes.h b/include/linux/uprobes.h
> index 43b250bff1625..6364fce26bdc4 100644
> --- a/include/linux/uprobes.h
> +++ b/include/linux/uprobes.h
> @@ -124,6 +124,9 @@ struct hprobe {
>   * uprobe_task: Metadata of a task while it singlesteps.
>   */
>  struct uprobe_task {
> +#ifdef CONFIG_BPF_EVENTS
> +	struct bpf_run_ctx *bpf_run_ctx;
> +#endif
>  	enum uprobe_task_state		state;
> =20
>  	unsigned int			depth;

[Severity: Medium]
Does prepending bpf_run_ctx at the start of struct uprobe_task push it from
kmalloc-128 into kmalloc-192?

On 64-bit builds without lockdep, struct uprobe_task was 128 bytes across
two cachelines.  Inserting an 8-byte pointer at offset 0 grows it to 136
bytes, increasing per-thread slab usage in alloc_utask() by 50%.

The 8-byte shift also splits ri_timer across cachelines 0 and 1 (bytes
32..71) and pushes auprobe onto a third cacheline (offset 128).

Moving signal_denied into the 4-byte padding hole after ri_seqcount and
placing bpf_run_ctx at the end would keep struct uprobe_task at 128 bytes,
keep ri_timer within cacheline 0, and co-locate bpf_run_ctx with
active_uprobe and auprobe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208213000.2441=
599-1-deparker@redhat.com?part=3D3
