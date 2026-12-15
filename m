Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343302;
	b=KEgJODAxcygwsOCsmSw/tiNWKUhKiaklhDhC4aAyDmqDCnhkzW8ZyW8CPfxdUWhR+y2H
	 sDP1+m6sqQ3YWVWWZff6z9dmAZRySaSEvmPbRf/UHgc345qNYGkgm/lyEdy6Z4I3nZF9E
	 H9W68O5BeK6Jg5ZQeGVu60nSMcXmA85jb6JCtnEqZlLrBFA/vMke26SXAiFQHxLkATnSK
	 1yZy2/Sz9ncvjXOicQUNVV5Idms5I42DEJMgttf13dyB3r1mdiWqqDrozpw6meLQZG+MK
	 W4huS5isoQlSJESZ33zB7ShuQChk05hYJTWghLmytE2aOMXJYti38YHrPVBbluWUssA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343302;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=MszplKUrPsmjXUJ7er7X5BIMS8n+LWw4eC7/bNViTQk=;
	b=BkyOpX52ljCVfStZeObbp0M6WVN5zKSOlT2cEE3jV23WUhxxFbd/QUWMxu6cGKpRFl9s
	 9On3pB1+yvsHKOpBbcW7/FyFQvK4XpWhW29NuS7yqPLaIQKPjCb3HVvgJ9JreSz+DaEim
	 xs7+E8L2lol0cAujGpSIGpQJzXLuQQ62pS003lSCIkzNgWHD0YxhVKEHjkNWZay3cjD+k
	 tuzlaYmDMmv8xZG21DZ0o4ooNuJ+lui5IBT/CNFjwWTK6A5oAuODZii0THIjpYWc7eaTz
	 taMfdDBZyBiFI5arWBpu4ru5tb9M27vDJTY4JxrPO/K5C9H/pnG/cj9yndxhx2bKscg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Q55hfGoy;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 122C1606A31F;
	Tue, 15 Dec 2026 14:01:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 122C1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Q55hfGoy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=MszplKUrPsmjXUJ7er7X5BIMS8n+LWw4eC7/bNViTQk=;
	b=Q55hfGoy1hi9SUjo0d4Re4lMI+Y4DuKnvtnt2VBaOQOMjujn+d3zWqAUh7UgQh
	eXXDV6u8B/cTKVukNQGvSQtyDZZJlJdkPwK76+dz3c/OkKbsHKA/9t9t1yCjOXkE
	YQ2eiX3qg0kqydcnzk6PuC8H302Q9VrIedARb3SZbiG6c=
From: Chaosheng Qu <quchaosheng000406@163.com>
To: Tomas Glozar <tglozar@redhat.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/2] rtla/tests: cover cleanup on abnormal exits
Date: Tue, 15 Dec 2026 22:01:10 +0800
Message-ID: <1797343270.110852.5498857502380@163.com>
In-Reply-To: <CAP4=nvTHmH9tiDa2eN+WED0jgTzCACe0GjGzxpgtfN4N_+SZ5A@mail.gmail.com>
References: <cover.1795262546.git.chaosheng.qu.linux@gmail.com> <b52251473d0f5f87e7041d2d2de7a7db8319cff2.1795262546.git.chaosheng.qu.linux@gmail.com> <CAP4=nvTHmH9tiDa2eN+WED0jgTzCACe0GjGzxpgtfN4N_+SZ5A@mail.gmail.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDn11QmSCFr7UEnOA--.31517S3
X-Coremail-Antispam: 1Uf129KBjvdXoWrZw4UGr4kXr17tFWUWr4xCrg_yoW3Wrg_u3
	s5KasrJwsrXrn7Cw4fGrnFvry3GrWkur93Cw4jqr4xtryrta4UGF9FgryrCF13Wa4Fqr9x
	urZ5Ja4fCr1I9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUUtkuDUUUUU==
X-CM-SenderInfo: xtxfxtprvkv0bjqqikiqw6il2tof0z/xtbC5Ac+s2shSCePeQAA39

Yes, that sounds better than a separate cleanup.t.  Reusing check() and
timeout keeps one harness, and a 10 s timeout is long enough for rtla to
install the handler in practice.

One thing to keep in mind for the SIGTERM case: the instance directory is
created before set_signals(), so a timeout that fires very early can still
race the handler.  The /proc/<pid>/status SigCgt wait in v4 was there for
that; with a 10 s timeout the window is small, and if it ever shows up the
fix is to wait for the handler instead of the directory.

I can send a v5 of the test against your tree once the SIGTERM patch is in,
unless you would rather fold the test into your series.  I will keep the
stop_tracing_us reset test out of it, since that belongs with your reset
fix.

Thanks,
Chaosheng

