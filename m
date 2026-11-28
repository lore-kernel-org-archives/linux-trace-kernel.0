Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795946975;
	b=iK0Q+QxtlJIcq6nf0RaJdk3PjO+FkrgZkFcN7dxEzZUJuFAx1Xqu+kYgWQ0KkAxaPfZT
	 QQiD0nXDyVTSxEUlCddrM4FVPReB7s6RENgJFcRyyPt9D7yGDfjYuXManRGQwMEiVU9T5
	 lS+ZQscX0rnyF/Z0bu+ooOFTWdPUPBbutyDtGTxF1LwcjvlkflEwhn+c0cGwbWM2chdru
	 WtR8OQh9LwTlpYPBTyxAR3YcxsgER7WIF+9l0DK6kY+CQj6uyaGbPAMpJAHFLw4AMEAPk
	 ijx3lBDryKTiyA4TZOCBNWu2UAZDgVIxSPaCmzzVvGiOWx/4Rdx3MSSH9Qzxs8lclSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795946975;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Bh3RZXcb3uYbEKnqZcXYEq+hkSmhNaRpNyZW4NzrGuc=;
	b=Epjo42g7w6PdBLewyhFPrclsm0wRom4qm3qFXRQY9X9FsRmI5S6IQxkkLCS/m83SLGS4
	 vA8FV9vfMaMrKsRQgF5nyHqu9eE0Gj7H5Kj+ltEqFrGKbxfv52lARqDfnfToBFz4O6TEc
	 laL5Qgc/swdbjIQtWhl6r523hOF5jAJScF6KiN3LDa5I7L8wLAJt+B1REwosRdjMqh+3A
	 685qj7kfIfGAQ68SE73ASkZkHUku5ZmPPG7Xzxmb0azvdSSzPMNCVwyqAC0dwskDTvubR
	 rvFHco7fgOmjaY9kK25sLUS4a5PXxcEtegtBqWeyFMVRoLoywn3YpS7jcxWwCA8OlhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E1KaPxAt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA90606A32A;
	Sun, 29 Nov 2026 10:09:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E1KaPxAt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BA6C1F0089A;
	Sun, 29 Nov 2026 10:09:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795946974;
	bh=Bh3RZXcb3uYbEKnqZcXYEq+hkSmhNaRpNyZW4NzrGuc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E1KaPxAtSMIcPZT9biRDTxnFHY6kHxbmtbqkW7Qnp7ePOawK8DRzcNV+xzlLE5er2
	 F4ljNGZ3aO5DNjoviylc7QRZhhQuPSSAuKo/ILDlQwxM4mdgWnE6DoA57HlJGNScx1
	 BPiyDu9W+9d0MJ70QQCSbo+CIy/Ja1DcMrQyjib9O45jzYOsUaGRyQ8bDBxOwZPSdD
	 BzcHQlIrDL++s+QWQdvcKqvrhcaIH/MjJi8nE9NcSpGHk7J4P8g5MbDvshThTWaivz
	 0RexDd1shKD++ESrJILyfuXgjY5oFzBWiHtERHNq0QWsvEkCCKo/jrEN3qyfMFO4DJ
	 voHwUZA4BMZNw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: snambakam@microsoft.com, Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, Andrew Morton <akpm@linux-foundation.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: [RFC PATCH v2 5/5] Documentation: bootconfig: Document multiple bootconfigs and selection
Date: Sat, 28 Nov 2026 01:16:25 +0000
Message-ID: <20261128011620.54399-6-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261128011620.54399-1-mhiramat@kernel.org>
References: <20261128011620.54399-1-mhiramat@kernel.org>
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

Document stacked initrd bootconfigs, #BOOTCONFIG-ID naming rules,
index 0 default semantics, XBC_CONFIG_MAX (32) limits, backward
compatibility and single-image requirements, bootconfig= command-line
selection syntax, updated CONFIG_CMDLINE_FROM_BOOTCONFIG selection
rules, and tools/bootconfig -i usage in
Documentation/admin-guide/bootconfig.rst.

Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 Documentation/admin-guide/bootconfig.rst | 82 ++++++++++++++++++++++--
 1 file changed, 76 insertions(+), 6 deletions(-)

diff --git a/Documentation/admin-guide/bootconfig.rst b/Documentation/admin-guide/bootconfig.rst
index 3d6412458c8b..72be0df4cb3d 100644
--- a/Documentation/admin-guide/bootconfig.rst
+++ b/Documentation/admin-guide/bootconfig.rst
@@ -199,11 +199,11 @@ to/from initrd image. You can build it by the following command::
  # make -C tools/bootconfig
 
 To add your boot config file to initrd image, run bootconfig as below
-(Old data is removed automatically if exists)::
+(Old default data is replaced if it exists)::
 
  # tools/bootconfig/bootconfig -a your-config /boot/initrd.img-X.Y.Z
 
-To remove the config from the image, you can use -d option as below::
+To remove all boot config files from the image, use the -d option as below::
 
  # tools/bootconfig/bootconfig -d /boot/initrd.img-X.Y.Z
 
@@ -212,6 +212,69 @@ kernel to look for the bootconfig at the end of the initrd file.
 Alternatively, build your kernel with the ``CONFIG_BOOT_CONFIG_FORCE``
 Kconfig option selected.
 
+Attaching Multiple Boot Configs to Initrd
+-----------------------------------------
+
+Multiple bootconfig files (up to 32) can be stacked at the end of an initrd
+image, which is useful for Unified Kernel Images (UKIs) that bundle a base
+configuration alongside scenario-specific or debug overlays::
+
+ [initrd][block 0 (default)][block 1 (id1)][block 2 (id2)]...
+
+Each block has its own ``#BOOTCONFIG\n`` footer. Named blocks carry an
+in-band comment header on their first line (``#BOOTCONFIG-ID: <id>\n``).
+Identifiers must be 1 to 31 characters long, start with an ASCII letter or
+underscore (``[A-Za-z_]`` -- leading digits are reserved for 0-based indices),
+and contain only ASCII letters, digits, ``_``, ``-``, or ``.``.
+
+To attach or replace a named bootconfig, pass ``-i <id>`` to ``bootconfig``::
+
+ # tools/bootconfig/bootconfig -a base.bconf /boot/initrd.img-X.Y.Z
+ # tools/bootconfig/bootconfig -i debug -a debug.bconf /boot/initrd.img-X.Y.Z
+ # tools/bootconfig/bootconfig -i trace -a trace.bconf /boot/initrd.img-X.Y.Z
+
+To inspect or preview the merged result on the host, or selectively delete
+configs::
+
+ # tools/bootconfig/bootconfig /boot/initrd.img-X.Y.Z
+ # tools/bootconfig/bootconfig -l -i ,debug /boot/initrd.img-X.Y.Z
+ # tools/bootconfig/bootconfig -d -i debug /boot/initrd.img-X.Y.Z
+
+The block at index ``0`` is the default bootconfig. ``bootconfig -a`` without
+``-i`` always places the unnamed block at index ``0``; deleting index ``0``
+(``bootconfig -d -i 0``) promotes the next block to index ``0`` (making it the
+new default). At boot time, ``bootconfig`` parameters before ``--`` are
+evaluated left-to-right:
+
+- ``bootconfig`` (bare): selects only the default config (index ``0``).
+- ``bootconfig=id1,id2`` (or ``bootconfig=0,2``): selects and merges the
+  listed IDs or 0-based indices in initrd stack order. An empty entry such as
+  ``bootconfig=,debug`` is shorthand for ``0,debug``.
+- ``bootconfig=+debug``: appends ``debug`` onto an earlier ``bootconfig=...``
+  selection on the command line (or onto index ``0`` if no prior
+  ``bootconfig`` parameter appeared).
+- ``bootconfig=`` (empty value): clears earlier selections and loads no
+  bootconfig (unless ``CONFIG_BOOT_CONFIG_FORCE=y`` is set, which forces
+  index ``0`` when no config is selected).
+
+Selected configs are merged in stack order (index ``0`` first, later overlays
+after), so overlays can use ``:=`` and ``+=`` to override or extend base keys.
+
+.. warning::
+
+   - **Older kernels**: A kernel without multi-bootconfig support strips and
+     loads only the outermost trailer (the last overlay) as the sole
+     bootconfig, leaving earlier trailers inside the initrd where
+     ``unpack_to_rootfs()`` will fail with ``Initramfs unpacking failed`` (or
+     fall back to ``CONFIG_BLK_DEV_RAM``).
+   - **Older tools**: An older ``tools/bootconfig -a/-d`` operates only on the
+     outermost trailer and leaves earlier stacked blocks behind.
+   - **Single contiguous trailer stack**: Inner trailers must end at the exact
+     start of the next trailer with no inter-image padding. All stacked
+     bootconfig blocks must therefore be attached at the tail of a single
+     initrd image via ``tools/bootconfig -i`` rather than split across
+     separately padded initrd images or UKI initrd addons.
+
 Embedding a Boot Config into Kernel
 -----------------------------------
 
@@ -254,10 +317,12 @@ an architecture that selects ``CONFIG_ARCH_SUPPORTS_CMDLINE_FROM_BOOTCONFIG``.
 Currently only x86 selects it; on other architectures the embedded
 bootconfig still works, but only through the late runtime parser.
 
-The same ``bootconfig`` opt-in applies as elsewhere: the rendered keys
-are prepended only when ``bootconfig`` (in any form) appears on the
-kernel command line, or when ``CONFIG_BOOT_CONFIG_FORCE`` is set, which
-defaults to ``y`` when ``CONFIG_BOOT_CONFIG_EMBED`` is set.
+The same ``bootconfig`` selection rules apply as elsewhere: the rendered
+keys are prepended only when index 0 (or the embedded bootconfig's ID) is
+selected via ``bootconfig`` on the kernel command line, or when
+``CONFIG_BOOT_CONFIG_FORCE`` is set (which defaults to ``y`` when
+``CONFIG_BOOT_CONFIG_EMBED`` is set) and no active ``bootconfig=...``
+selection overrides it.
 
 For example, given::
 
@@ -367,6 +432,11 @@ the padding null characters.)
 Anyway, since bootconfig command verifies it when appending a boot config
 to initrd image, user can notice it before boot.
 
+When stacking multiple bootconfig files in an initrd, up to 32 files can be
+attached. Each individual file must fit within 32KB, while the combined size
+of all stacked files in the initrd may exceed 32KB as long as the subset
+selected at boot fits within 32KB and the node limit.
+
 
 Bootconfig APIs
 ===============
-- 
2.43.0

