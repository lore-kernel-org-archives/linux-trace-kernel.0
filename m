Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765388;
	b=CwTCo1mdNyEtgVcNzb6im1hah4kWwQu8b4uY9yOrU0/ZRGcevhvfBcHjvsFHvzoJZG8f
	 BocIjsHVvPnTy/UTGJpRz3bjtsbPslbX4w9Q4Jf4zUvtBfK4FHFhZjRh/L58OdHQYUd/O
	 wrhG1IgKBxfj5aZPUqcrUkr11JXMn2UIeynhm3AKzCHHe6G4cdD7sJPIZ4T0QylxLHUGN
	 qU8cpeKRPptf/FuYRONQQO7H4i5pdK4m2yNafbmwjFpjN8J1JrE0+GxwLR/QzWh5Gghcn
	 Xp6KsENL90uLbNzIVhhjgGN9CqIMqfO9qlVFCflaFJoljj61mHxKr39KICdfRUKF3pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765388;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=k7gezRBPwr3AUiBor2fUoAaDWG54VX2S5l7JD9/n6I4=;
	b=FIx7B5iFsfeMIjG9fFlmfLYdxgkY3HKBGgge1Z2td/Wpw4TIJA80f1ChNahj9BBJSh8y
	 vqye8o7KPIOyFpIIX4Nf7+Tr5Kq1eVu+hC2n05/XxqRrvsRfhhcU84eP4+Q4W/gu2achi
	 8XJZ1NEs5bmGqPeP5N81sNIy7CCPOc9lJh8VoDsxdwCixB9Wl8yhStMovetfafgpaAzwB
	 NlmRPnRG+up4p42GRM0brN+C8zIl22KtqOvqKH9dG4h2cSQmKlXLKtDeW8NSoa8QVBWqS
	 /Py7qyKpF9pg+Gpq4s5eZBMQL/iPAfuK9k7POPmqkwe38LV8m9Xz6igN0+roVLS1/Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mx+SIXGg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82CB8606A32F
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:29:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mx+SIXGg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1DB41F00936;
	Tue,  8 Dec 2026 21:29:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765388;
	bh=k7gezRBPwr3AUiBor2fUoAaDWG54VX2S5l7JD9/n6I4=;
	h=Date:From:To:Cc:Subject;
	b=mx+SIXGgymq1Hld09F3mTTGwmy/lxuIiMWE/rpvrog0DmGF3EcfSWHpCvEqnczTHS
	 /3+bpp74HuvwWBdJUr8sKsBiqMMNhDdhyYCycpdc76Cu66FNjkf6bhdr80SZHNXXZ2
	 aRuQUBfGTYtQoN3ttoBt/ruvzOWxj0a/5LclpHUVuQy5iecHIiDIIj03ai7INxEq58
	 fR9jWjZByrr0UK2JMiWT4UuJblANxpqTl7Gkr6t3yKUdx3eAGFDHDIcQRn5oFBWQnO
	 KS6BXth4MNY/N93YzoDiAsZBuvYv1pFB0W8jQ1YLYMuZOLeN56YA1EBav19YHVdvaI
	 qvSNW3TZPRz8A==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 58EDB780043;
	Tue,  8 Dec 2026 16:29:47 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Tue, 08 Dec 2026 16:29:47 -0500
X-ME-Sender: <xms:y3YYa9nW5n3MT36aE52XsiGgFTJO6M94ygs2EUhl6gN24MNbME5tqA>
    <xme:y3YYazpE6xlfyI9HMPFrtbMLfFJqWlG7mQqJo6tCzhKS88VQ9-nQ2B0bKpGFu8MvL
    umyK6qkzyuJDtC5-H-Rt-exIOIlolt7pi4Kt0GNyTDXFsrmH60cSKIq>
X-ME-Proxy-Cause: dmFkZTF41o3QzgndFsXwNIFb0bOy9Bi1oQTE/Gjj5Vy00Z37zuJK4IPSAwebJXvqkLz6k9
    sccbBUXV4dzcMoP2qhma+gh6FSgM6JOKg584B9KVlSzKCQYbvjv83Cjg7w/z8Sf1sxTicp
    JoH74iXHL4ywpZ18/5TWC4x1BbAd9qFGDTvGFeBjmn0NuVEkBpvUcIxg7qhbK0e6g6Vueb
    l5isQR6BDrA1W5iu4JQFJu46p+2KoTA5YqVUcpjiER/J1NkhDBMhVGps937+djiJOIEPxK
    IlX8XraJKkLoXx5figAqdisDAnuLuiAcD+eWenLrzNACxT0UPhoU/gQResw/xaQyUqSkkZ
    MVWbwSSzRBJZyknsG/9mHz6Cc4b7djmuc7FqHd37Di9g2iTYACxq3nPNgwxZ8gNkFAqjCO
    Cqhn5TyH7cM7fL/j/1LuQ1rQrwmyDiEMAHTqWJasJk0zFy+3dog4+1ME9KA0eUqlUF7Rc/
    8b4F+l9kxwIp/5CBpRW5op3/zEebYUK2vdUZCdXZcR86gNA+0KIfOHcS1ciZOiQ2kOPfYx
    D2JpGb1u0/Yd7xHRuQeljmgmFMisMXerP1kjdadaL4GwHCvBpH78AcSxsvvSjDP2eo5Gqu
    WiU1c3f1YnntQ+Qw6MCcJjZLGeCi38B5duLsSj5+PHphIqtVQwvwQ1ZWW5Hg
X-ME-Proxy: <xmx:y3YYaxuSGwkieS6cWOgLpk4LiB3oglJisupfnmx6nqsTLqPp5n646Q>
    <xmx:y3YYa16JLsBBlvAhbXsZeBz4-79DJ2PaHFsGRvzLQ2zig0qXNdbBiw>
    <xmx:y3YYazcX1Ble2KfJY-VsSOWfcsgAsC4Q33s4QIzvveD8SVHDdtRyWg>
    <xmx:y3YYa1V7f_0afVy7IXNtdm9RjJfLC2u-YcBLaxoXeQ-s1njhKDYvFw>
    <xmx:y3YYa4UtvAgra-JAUEDCNVkTvOWpmPnV6tOMnUnHH2vTm78-sSkmgWDX>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 17122F60088; Tue,  8 Dec 2026 16:29:47 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AQTuYwOhV_MN
Date: Tue, 08 Dec 2026 16:29:26 -0500
From: "Chris Mason" <mason@kernel.org>
To: rostedt@goodmis.org, mhiramat@kernel.org, petr.pavlu@suse.com,
 linux-trace-kernel@vger.kernel.org, linux-modules@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, mcgrof@kernel.org, da.gomez@kernel.org,
 samitolvanen@google.com, atomlin@atomlin.com, jolsa@kernel.org,
 ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 mjambigi@linux.ibm.com, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <20261208005001.15208-1-mason@kernel.org>
Subject: [PATCH v3 0/4] tracing: Reject event references on coming modules
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi everyone,

This is v3 of the AI generated fix for perf events on modules that fail to load.
Kernels without modules get a stub for strong_try_module_get() now, and nothing
else has changed.

- Patch 1: a fix for strong_try_module_get() itself.  symbol_get() can hit its
  BUG_ON() while a module is unloading.
- Patch 2: prep patch.
- Patch 3: the fix for tracing.
- Patch 4: BPF uses the function too.

A few other places can use freed memory if a load fails, and this series doesn't
change them: validate_probe_symbol(), trace_fprobe_create_internal(),
register_kprobe(), register_fprobe(), and perf events on synthetic events that a
module has created.

AI generated tests reproduce the use-after-free and the BUG_ON(), and both are
gone with these patches.  The ftrace and BPF selftests give the same results as
before.

Changes since v2:

- Patch 2: put strong_try_module_get() inside CONFIG_MODULES (Sashiko).

Changes since v1:

- Patch 3: use strong_try_module_get() (Steven, Petr).
- Patches 1, 2 and 4: new.

v2: https://lore.kernel.org/all/20261207201254.15208-1-mason@kernel.org/
v1: https://lore.kernel.org/all/20261204130200.15208-1-mason@kernel.org/

This is on top of v7.4-rc6, and patch 4 needs the bpf fixes in there.

Chris Mason (4):
  module: Remove BUG_ON() from strong_try_module_get()
  module: Move strong_try_module_get() to module.h
  tracing: Reject event references on coming modules
  bpf: Use strong_try_module_get()

 include/linux/module.h       | 31 +++++++++++++++++++++++++++++++
 include/linux/trace_events.h |  2 +-
 kernel/module/main.c         | 16 ----------------
 kernel/trace/bpf_trace.c     | 10 ++--------
 kernel/trace/trace_events.c  |  2 +-
 5 files changed, 35 insertions(+), 26 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
