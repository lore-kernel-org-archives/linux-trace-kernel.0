Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374097;
	b=MVWc5EEdG4dhInVn8DLVtRZN7/G/SfIXsI4Kvx1/U6aybT/U5CDpXlYWv0bVLZqz2lAq
	 prdQtLVp25BHDF51F3a2m9AMVfIT1ZFWLF6ONqB+r6pTsBHabtzlmHhWVrjXCl/Yb50yX
	 FM54waexyIC06z26i3BcZ28L2m/Rx5/yYKPMzLGAJMsQ4nIV7Tbd5pFJFAJEhk/SzDkar
	 bdbNmx7Lc3muNJ047ugLCO9ec9M2o64Vs/w7agBQPqTf8FY5hFabj9hmgnSgp4WDcjbzK
	 P40b4bDxGszHP00q55aZdcUZysXSfkkCL3EhX4HZgEIrf7uqfiqae5w4VKL3QQFREGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374097;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KbfPnvv4MHj6RVuOpA68ceACIYyu+B6s90tey3FURaU=;
	b=m6aKupUVM0T893x7WtKJFrvqXBtOPMNf2LmGoIrkr93pyGz7s+EMKNauQ+qk0uaBbeQ3
	 tMAYK8x7H1q1Rd0rA1XcrRboR4SXK7cBlmvCFLXGCdb8W/Bf27tjeWYKpasLXtY0shFOQ
	 bnb93W2gtHL1a89vAek8frIuNsTuUtE5vXRhJzMvAh9+h61AQntjoF0qAuaS5i3pCdghQ
	 Mjt+dOfrLflk44nZXmjVq3nbouBH05RrLVPKbCcugME+f9FuSnwN8cCyuJfRU72mupngK
	 6wEbLf6XEQpJ/gbW6xQ7SnwhqBM99yy+3WWD5sYswfeKIQWzZCODEp0CfrTM1bz2Kgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SH3+cbQ8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DCD5606A31D;
	Tue, 15 Dec 2026 22:34:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SH3+cbQ8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CE591F00936;
	Tue, 15 Dec 2026 22:34:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797374097;
	bh=KbfPnvv4MHj6RVuOpA68ceACIYyu+B6s90tey3FURaU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SH3+cbQ8bGaaDpzg9gqqQFUBLNb6CVbz1QvpRNzHYMBYg3TjDn2AKx387DfU+/ir8
	 51ZEasVuLdEQYdJJU5IhsQu6AX5AXhwTLKT7Hv7HjA9dqHpCy5I4In++gzmgAXUGoM
	 M/aj988a59XTHWQidsOpQL5uiuEJ0C7f2d7bXi/lWWS6h+bMKpPAhDsg8RWxTi7WyS
	 O94Y8DoVR7UJByr2liIxGvPXiF+8IC29cofq8XoMeeBserLBb4WBuan8v2gnxg2yLc
	 Uwaw1MTlvhpEY2O3UGKIKgM2J+HLarbcixIDRyjgKnVXGrj0KBZnUbsNetfsARUi2F
	 jSmcwotitfINA==
Message-ID: <sashiko-outbox-271524@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] uprobes: Fix 32-bit aliasing in valid_ref_ctr_vma()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nikolai Dokutovich" <ndokutovich@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org
In-Reply-To: <20261215221652.95-1-ndokutovich@gmail.com>
References: <20261215221652.95-1-ndokutovich@gmail.com>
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
Date: Tue, 15 Dec 2026 22:34:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] uprobes: signed shift overflow and u64 promotion in
  valid_ref_ctr_vma()
--

commit 47f4fb9f00c9605ebe867c251fb33016b258f045
Author: Nikolai Dokutovich <ndokutovich@gmail.com>

uprobes: Fix 32-bit aliasing in valid_ref_ctr_vma()

This commit changes valid_ref_ctr_vma() to check uprobe->ref_ctr_offset
against the VMA's 64-bit file-offset range instead of comparing an unsigned
long address from offset_to_vaddr() against vm_start and vm_end.

> diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
> index 747c680b1f6ea..02d532265e199 100644
> --- a/kernel/events/uprobes.c
> +++ b/kernel/events/uprobes.c
> @@ -281,14 +281,16 @@ static void delayed_uprobe_remove(struct uprobe *up=
robe, struct mm_struct *mm)
>  static bool valid_ref_ctr_vma(struct uprobe *uprobe,
>  			      struct vm_area_struct *vma)
>  {
> -	unsigned long vaddr =3D offset_to_vaddr(vma, uprobe->ref_ctr_offset);
> -
> -	return uprobe->ref_ctr_offset &&
> -		vma->vm_file &&
> -		file_inode(vma->vm_file) =3D=3D uprobe->inode &&
> -		(vma->vm_flags & (VM_WRITE|VM_SHARED)) =3D=3D VM_WRITE &&
> -		vma->vm_start <=3D vaddr &&
> -		vma->vm_end > vaddr;
> +	loff_t start;
> +
> +	if (!uprobe->ref_ctr_offset || !vma->vm_file ||
> +	    file_inode(vma->vm_file) !=3D uprobe->inode ||
> +	    (vma->vm_flags & (VM_WRITE | VM_SHARED)) !=3D VM_WRITE)
> +		return false;
> +
> +	start =3D (loff_t)vma_start_pgoff(vma) << PAGE_SHIFT;
> +	return uprobe->ref_ctr_offset >=3D start &&
> +	       uprobe->ref_ctr_offset < start + (vma->vm_end - vma->vm_start);

[Severity: High]
Can the left shift and unsigned promotion here cause valid_ref_ctr_vma() to
accept an unrelated VMA on 64-bit kernels?

When vma_start_pgoff(vma) is 1UL << (63 - PAGE_SHIFT), start wraps to
LLONG_MIN, so uprobe->ref_ctr_offset >=3D start is true for any positive
offset.  Adding unsigned long (vma->vm_end - vma->vm_start) then promotes
start to unsigned long long, so the upper bound matches every positive offs=
et.

An unprivileged user can create such a private writable VMA on any readable
file via mmap() at pgoff (LLONG_MAX - PAGE_SIZE) >> PAGE_SHIFT, mremap() to
grow it by two pages (check_prep_vma() does not re-check file_mmap_ok()),
and munmap() of the first two pages so __split_vma() advances vm_pgoff.

This is a regression: the old offset_to_vaddr() check rejected this VMA.
Now update_ref_ctr() passes a bit-63-set address to get_user_pages_remote()
and fails with -EFAULT, allowing an unprivileged user to abort system-wide
uprobe_register() or leak struct uprobe in uprobe_unregister_nosync().

Comparing in page-offset units (rejecting ref_ctr_offset <=3D 0, then check=
ing
pgoff >=3D vma_start_pgoff(vma) && pgoff - vma_start_pgoff(vma) < vma_pages=
(vma)
with u64 pgoff =3D (u64)uprobe->ref_ctr_offset >> PAGE_SHIFT) avoids both
32-bit truncation and 64-bit overflow.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215221652.95-1=
-ndokutovich@gmail.com?part=3D1
