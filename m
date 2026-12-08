Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751653;
	b=Yg8FR7p9L03WjdRt0JEVX8bGucpOH184TlNjQQP7f7eRiZ08jvRbG2coaGhwtMS2DRwo
	 3cCXjPMlWlr5CvT4aPX0Kg2zKRYhIylsDOuggs+7YEEQXmKjyldTPbLs24d1bXWvjHnXv
	 sg3TWhx09nMYZxvl5gi56IXCnuVFOBmD/b/DRHAC8pGHn87cqo+iKH9+c9UgCnCotKspz
	 qBeGiiqot6v+7so6mJ2NvlMhGcATT3VReqd1HCZ+H1kMj/4SV0m25cU4AQBNMz3UkiMJz
	 ugymb3yuNQ76fBv6beqr2hqKFeJaIWzZoRuj+sMHcXRh38gKlc4/gAWg1D9GzlFSbOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751653;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=8H/Nkcwda6mRuGwrcHL66gH83UaZhwxhI67svf3GAnA=;
	b=mFVkCnPqcppWnEBd+t1sFn77wXnDZKbtY4fez7Tsnalwdft+FQmLwsk1EwfV/569D3af
	 1UWuF7N0fULkRLjzY+wgZvBJLlBKuZf8dh0MS8KyeDQ7OWPqWlGbhlhh9+K2qUi3ApKTv
	 KvjsxCVW2rHTVDx1a2Vr20vAjTWBsrHIlDWuIb6l5DX8lmgJUiGwinxVMVGOY2t9TPFiF
	 VghM0k8TQjMIxKE+e5D0/Ai3f1dtApyvFxdaciLJdfi65cYlPf0j91TVbp2+Vh9I272RB
	 Dh3j0jQtsuDLuwSvM1KhPdc/1nlVvsXpH5KIA6xNnNLDwKeRq7vFhM5FB2rKTR5BdDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=RHtUfbTi;
	arc=none smtp.remote-ip=216.40.44.16
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E421B606A68C;
	Tue,  8 Dec 2026 17:40:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E421B606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=RHtUfbTi
Received: from omf15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 5876BC018D;
	Tue,  8 Dec 2026 17:40:51 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf15.hostedemail.com (Postfix) with ESMTPA id 9598517;
	Tue,  8 Dec 2026 17:40:49 +0000 (UTC)
Date: Tue, 8 Dec 2026 12:40:48 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Matthias Bertschy <matthias.bertschy@gmail.com>
Cc: stable@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Mykyta Yatsenko <yatsenko@meta.com>, linux-trace-kernel@vger.kernel.org,
 bpf@vger.kernel.org, regressions@lists.linux.dev
Subject: Re: [REGRESSION] 7.1.y: BPF programs on syscall enter tracepoints
 only run on CPUs with a perf event
Message-ID: <20261208124048.0fa604d1@gandalf.local.home>
In-Reply-To: <CAJr6hDTZ0-G+wiwctRzQ5Wed2Pt4Qr43+54pUDnnE6ueWRWGwA@mail.gmail.com>
References: <CAJr6hDTZ0-G+wiwctRzQ5Wed2Pt4Qr43+54pUDnnE6ueWRWGwA@mail.gmail.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: qfd1rpr84593sumgzogfm7n77o33c4s3
X-Rspamd-Server: rspamout02
X-Rspamd-Queue-Id: 9598517
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18e3PPYaHqwFtNObv9Pm27hu7OyFGz0mRk=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=8H/Nkcwda6mRuGwrcHL66gH83UaZhwxhI67svf3GAnA=; b=RHtUfbTiiKraL4fR0j4L0p0EOVuWpjog4iX4b6yGFBwL6PYSlezuu4DJNtFC9Wu/dBUBNQbzMZVrGo8J7edm3kVrgA9b2CXzTeePq8o4OBPQQVLjd1xcembp67hp+J3dtVF7vzevn5s1QNBqxx5fQfQP+fcw2juaLH6QOkud1TY=
X-HE-Tag: 1796751649-669404
X-HE-Meta: U2FsdGVkX180ufyb7iRqf+UwiwTlA3+sfuDERz7d9Peah52BvJt8chqaPq9bEh6O2n8eTwvA7DI2dsVFIQ3KWe3hPXxVyITIN8tPBMCOgu/7IM75mQKxvlDNJnJlNhcYRvcVo4zQhpQUWG/8cdlyPK0D2gKlyQrhorMymkJxRiOILvoOmm7YRQvpa+5sW/MRpV5TXKxVC7hDMv7raJmBa3YlX1VjjMtWraiHwADOW089cL6DwbacJG29XbQqEDJNNVA7RQU7z0mt/Nih0E4T/lXtQIGPIpUxCfaTa6svbptY5iMh2k6KQPQ6uwgSgj2Dnk2v6/YF0hPBsHF/CDL5gPkQEOBAcFvk

On Tue, 8 Dec 2026 13:51:33 +0100
Matthias Bertschy <matthias.bertschy@gmail.com> wrote:

> Possible fixes
> --------------
> 
> Either drop the early return from the mayfault block in 7.1.y, keeping
> the existing "if (!valid_prog_array && hlist_empty(head))" check after
> it, or backport 57918341dd19 before be94a3a77e7e, as in mainline.

The only fix is simply to revert be94a3a77e7e ("tracing: perf: Fix stale
head for perf syscall tracing").

It had the wrong fixes, and was incorrectly backported to 7.1. It doesn't
fix anything in that release. It just creates this bug. That commit's fixes
should have been:

 Fixes: 57918341dd19e ("bpf: Add sleepable support for classic tracepoint programs")

Which was introduced in 7.2.

-- Steve
