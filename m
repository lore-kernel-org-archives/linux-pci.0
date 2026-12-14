Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274903;
	b=H12aKbTRiLhMUsDDS6nlVDXA12DLbCTIi9xBITCc6uKQl4Nv+/lX3DQdFoIZnOErmCyj
	 jlmfzszgL3RbNvJVH0dbtXVNe5vPxBN2bMTLpHppYwlrJKEPxVuQB1wUoBUBd0fYqbHxO
	 1INOLX9lt+oNeESHaFawUixkc9Vh34by+CYwxr3aA9/09Xk2LFtLnG37NcciCmILR18iy
	 ly0AfPX9jj/JvKFZMo/rEJ1oYXf+7d2GCIcQDqyt07pwz/mUbGQAeoJ28UzoQwj0SLRaH
	 CqV+Nn+6yC7JVw1yvQOLGujtyEwz+hmY3uQyGzyQNAZvjDR8kvOmgQz1a0j33du9Uzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274903;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+DRbT/ErSVMaNRUrCp55ytkpYNL/lAUZzo7pppuujvA=;
	b=Fy3+puyZsSAETI3hEndJgMrv3lqhyhNWg+JqiBxEKvUp1vhxpASPaiWZ3wTkXu+hNilD
	 zYOm8ttD+Q5/3aI3DiJXmZsHtB6iVgT+hRq5oUBz9c7jWzJ+OxCfzWHQVFjqdPNTpvDEk
	 LNSUzNXTYsW7eKdUrptwmFMzSJ0fZCFTokcFhec9lhXNaU4jydqKkx7AT57US4Sw1SvQg
	 fs4QAetcclN3o40q/+aGnGsvcbqO/jWSRKrk/oItpgB4PMSmcKbE6zbQiXWv7VrIA2Sgo
	 +M4gb9dRrHVdRFimbMcL1/stV8KP5Rzd1JLPeqAuJRn/eqtQrr1O2K6UDmgd/I7oMSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MlIBhzQZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D638606A31D
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 19:01:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MlIBhzQZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31E591F00936;
	Mon, 14 Dec 2026 19:01:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274903;
	bh=+DRbT/ErSVMaNRUrCp55ytkpYNL/lAUZzo7pppuujvA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=MlIBhzQZaHa/ccZ+hDbSaTknQpNq5OHKn8IlG4YY0OE2jl/zvekDcu06x14GDcMiA
	 4TbKoplDl3XVsE17HgJAHx8kjNEMjIMr55Zp+g9zpn7GjHWkThTQEi14BlkI3sTGWr
	 B4FCHAMOltiajQJcoeGDIx0rFiCQD4QUhU+MHZKkoIY/mtYAOLaYFI5Q+br+MV20LE
	 MIq0HnELNSLcMf3PKFIvOAO2RbG8nXdXbN80ISkPBZm8EkqO/oLH6c4PansLiWPfcO
	 vpFlF/QushEcH2XT1DST8p/pErcyXJAFSeLRBNGsQQ4x8x6Snp+mpWS+Hn0bJ5BRos
	 5c6h+gShpE0Gg==
Message-ID: <sashiko-outbox-269320@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 04/18] selftests/liveupdate: Support building the
 kexec tests against nolibc
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Matlack" <dmatlack@google.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261214182938.3188494-5-dmatlack@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-5-dmatlack@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 19:01:42 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests/liveupdate: toggling NOLIBC reuses stale cross-mode
  objects
- [Low] selftests/liveupdate: init target misses OUTPUT dir creation and
  init.d include
--

commit 3856483d4f7e5cb469c289ee8ab2e93962f25311
Author: David Matlack <dmatlack@google.com>

selftests/liveupdate: Support building the kexec tests against nolibc

This commit adds a NOLIBC=3D1 mode to the liveupdate selftests Makefile to
build the kexec tests and init as static nolibc binaries, and fixes two
compiler warnings in init.c.

> diff --git a/tools/testing/selftests/liveupdate/Makefile b/tools/testing/=
selftests/liveupdate/Makefile
> index 31517a07f531f..98982cd236a4a 100644
> --- a/tools/testing/selftests/liveupdate/Makefile
> +++ b/tools/testing/selftests/liveupdate/Makefile
> @@ -1,6 +1,13 @@
>  # SPDX-License-Identifier: GPL-2.0-only
> =20
> +# With NOLIBC=3D1, build the tests that run across kexec, and the init p=
rocess
> +# that runs them, as static binaries against nolibc. vmtest.sh uses this=
 to
> +# build the initrds for its VMs.
> +ifeq ($(NOLIBC),)
>  TEST_GEN_PROGS +=3D liveupdate
> +else
> +TEST_GEN_FILES +=3D init
> +endif

[Severity: Low]
Can building init via TEST_GEN_FILES fail on an out-of-tree build into a
fresh OUTPUT directory?

Without an explicit rule, $(OUTPUT)/init falls back to $(OUTPUT)/%:%.c in
tools/testing/selftests/lib.mk, which does not run mkdir -p $(@D).  Direct
builds into a non-existent OUTPUT directory can fail if $(OUTPUT)/init runs
before another rule creates $(OUTPUT).

Also, CFLAGS +=3D -MD emits $(OUTPUT)/init.d (which EXTRA_CLEAN removes),
but TEST_DEP_FILES omits it, so header edits will not rebuild init.

[ ... ]

> @@ -12,6 +19,12 @@ TEST_FILES +=3D do_kexec.sh
>  include ../lib.mk
>  include lib/libliveupdate.mk
> =20
> +ifneq ($(NOLIBC),)
> +CFLAGS +=3D -static -nostdlib -nostdinc -I$(top_srcdir)/tools/include/no=
libc
> +# nolibc does not set up the thread pointer that the stack protector
> +# reads its canary from.
> +CFLAGS +=3D -fno-stack-protector
> +endif
>  CFLAGS +=3D $(KHDR_INCLUDES)
>  CFLAGS +=3D -Wall -O2 -Wno-unused-function
>  CFLAGS +=3D -MD

[Severity: Low]
Will toggling NOLIBC in the same OUTPUT directory without make clean reuse
stale objects from the other mode?

Both modes place TEST_GEN_PROGS_EXTENDED, TEST_O, and LIBLIVEUPDATE_O
($(OUTPUT)/libliveupdate/lu_utils.o) at the same paths without tracking
NOLIBC.  Running make then make NOLIBC=3D1 leaves dynamically linked libc
luo_* binaries in place, or fails to link when a test is later rebuilt.

Separating output paths for NOLIBC=3D1 or recording the mode as a dependency
would prevent cross-mode mixing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214182938.3188=
494-1-dmatlack@google.com?part=3D4
