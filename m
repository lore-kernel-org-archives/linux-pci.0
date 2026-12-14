Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273023;
	b=l3U3/0JH+jTZ7MxMpxojPQDwoWlHCOJdJQmIdVMYL0TkpevGacQ8YUL/H5VtlcRhz9lY
	 9+guqttxoRi/xN+lIj6IQns5vOspeK97l3uFFBH8KctItdpj1JFSDfuQHcpX+ul8X7ciN
	 boX3ArBDan+muAyU6eZEYlq63mV+ZRQ41N70yTCliLH+6UKnBpJn/N/gNh9LfiB573FN5
	 4sKgcDG2WJWOx9nnEJDHQSUO9CoCHR+sXlHIOEZckFDrZYggHIHWtuWN/aHpqOsH2SeOb
	 oMkj69dg2SbwGdiz/iGQ1hrTt90p59wqCrQn2jKxqGjPGW8DzLl8zAwFIvECftyt5Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ojSvtrbhfvdBbU7kCvemjwubH1w++r7GQrxAXYnLwMI=;
	b=5eKD65LMKrRpm4Zs1m6eXADDJghU6r1o5n84kebg7jL+lNp9Yf4h/fjZOBH13gtxvXrI
	 lWHQcGAYTOr/YbO76mDwpb0kjZ0kzJX7Bvz0e/SPjQkrPKlC5/2ch2NU1wxhe9rlrY6Gd
	 9o7hiuWxZZg0XJdQVY/IKxMa0lvdvdBeTBEUI3N9bOaQ0ArVFKcs9u+nxyt91GQ/BDOk2
	 wAKgrsJ7MHU+84U7LcxV5ubQmbZ6HZO882jFVN0WNp7Pc3tOOjpaYIpdGI5fZH2NQgYwI
	 cOW20JPrl62NBzlmbQwmDLLj0Yne9PPLHyr1hKlcQHez9AXxro+Zyj4Hsc4LxULsoag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gzhpDzA3;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF6F60A2601
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 18:30:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABF6F60A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gzhpDzA3
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8615cc92488so4366705a34.2
        for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 10:30:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273022; x=1797877822; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ojSvtrbhfvdBbU7kCvemjwubH1w++r7GQrxAXYnLwMI=;
        b=gzhpDzA3ORRZLccmTn39TJCmIR83CnmaH369lMkWrbT/hTDs3nGtj/3wQs87u3iNCU
         7iLIOuqjOTkorckexzt38gtZsPQOFpuiS0tmrFrgR1AiDVbaV8LSxBUCXgEKYqPyOV6Z
         zS75nhLBY1oF09l1It/9y4rMA/kSqBkmqSGFC9TB2OVOJc6LANcKKJHiFuMmhYws5Rye
         oGPbgMXFs62hQfVShktr01vo0OVvAPZ4sP8duI+loPP5LdUm+Bj1wSUNPV7PdzR3Cgy7
         Me6kpfkvvYsOQ3ccucERRvpdn85Bi+wJChmKp3R0hJinY7sg1OiSJ2pg6jJlNQmGC2ES
         vVnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273022; x=1797877822;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ojSvtrbhfvdBbU7kCvemjwubH1w++r7GQrxAXYnLwMI=;
        b=2j66DDkcjnATg62htIf7KB8D6G311K36NirG1zhKt97MdAz2G0Os1Jr31427Vqt9g1
         kTEI6eTVOKhPqlw4h/1GfhuEHSvfoqngZ7YzBXSaL/zwIpXAQ5Oge5ZRKAD1jxTeNr7P
         X0rmwDhaJbc265FopYpwvFokaaNY05yMvj2EXgfizCiMccERnBHyzklD1RkdgvW0GRXF
         jxlM/nvOy2a/Pp2FMPdmXZBeNS+isGjo/ACjFNLgFLlL38pfsGi578NpBqMmL2VHVAR3
         9HvU+sNVw9RoZwujO6Tct7tOGsULrveHWzNNm2KJ9MeSq2D8IYJ1ja7w9/247aTYFHk1
         l4cw==
X-Forwarded-Encrypted: i=1; AL+hErERFA4vglS7fe4vBiAaiog2bCaeUvaYz4bdnCYE8rDxV1yAYja0b1Kb+olCvaGQAAjWA5Srr8atfHk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/yWRKNYShyw2n9NhuKk6fsWyMYK104sasyE/r4mGkQvYDPkPe6
	WyUuUaP7G4k2upNISXf/JwVFZwdlhR5WLjVEcc1QU3YExhvg1JHpf3Vfb8sLYho/VrINSkAX92D
	oVad0G7c3sqHqhg==
X-Received: from japv23.prod.google.com ([2002:a02:cbb7:0:b0:60b:77aa:12a3])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:3084:b0:71a:cf47:2b68 with SMTP id 006d021491bc7-71c5fb50e51mr6688955eaf.20.1797273021396;
 Mon, 14 Dec 2026 10:30:21 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:23 +0000
In-Reply-To: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182938.3188494-5-dmatlack@google.com>
Subject: [PATCH v2 04/18] selftests/liveupdate: Support building the kexec
 tests against nolibc
From: David Matlack <dmatlack@google.com>
To: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org, 
	liveupdate@lists.linux.dev
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	David Matlack <dmatlack@google.com>, Jacob Pan <jacob.pan@linux.microsoft.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Jordan Richards <jordanrichards@google.com>, 
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, Mike Rapoport <rppt@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Parav Pandit <parav@nvidia.com>, 
	Pasha Tatashin <tatashin@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
	Pranjal Shrivastava <praan@google.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
	Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a NOLIBC=1 mode to the liveupdate selftests Makefile, which builds
the tests that run across kexec, and the init process that runs them in
vmtest.sh's VMs, as static binaries against nolibc.

vmtest.sh builds these binaries with its own compiler invocations
today, and this mode will let it use the Makefile instead. The
liveupdate test is not built in this mode since it uses the kselftest
harness, which requires libc. make clean removes the binaries of both
modes.

Build with -fno-stack-protector in this mode, since nolibc does not set
up the thread pointer that the stack protector reads its canary from.
With compilers that enable the stack protector by default, e.g. on
Ubuntu, the binaries would otherwise crash.

Fix two warnings in init.c that show up now that it is built with -Wall:
an unused variable, and status possibly being used uninitialized if
waitpid() fails.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 tools/testing/selftests/liveupdate/Makefile | 16 ++++++++++++++++
 tools/testing/selftests/liveupdate/init.c   |  4 ++--
 2 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/liveupdate/Makefile b/tools/testing/selftests/liveupdate/Makefile
index 31517a07f531..98982cd236a4 100644
--- a/tools/testing/selftests/liveupdate/Makefile
+++ b/tools/testing/selftests/liveupdate/Makefile
@@ -1,6 +1,13 @@
 # SPDX-License-Identifier: GPL-2.0-only
 
+# With NOLIBC=1, build the tests that run across kexec, and the init process
+# that runs them, as static binaries against nolibc. vmtest.sh uses this to
+# build the initrds for its VMs.
+ifeq ($(NOLIBC),)
 TEST_GEN_PROGS += liveupdate
+else
+TEST_GEN_FILES += init
+endif
 
 TEST_GEN_PROGS_EXTENDED += luo_kexec_simple
 TEST_GEN_PROGS_EXTENDED += luo_multi_session
@@ -12,6 +19,12 @@ TEST_FILES += do_kexec.sh
 include ../lib.mk
 include lib/libliveupdate.mk
 
+ifneq ($(NOLIBC),)
+CFLAGS += -static -nostdlib -nostdinc -I$(top_srcdir)/tools/include/nolibc
+# nolibc does not set up the thread pointer that the stack protector
+# reads its canary from.
+CFLAGS += -fno-stack-protector
+endif
 CFLAGS += $(KHDR_INCLUDES)
 CFLAGS += -Wall -O2 -Wno-unused-function
 CFLAGS += -MD
@@ -31,4 +44,7 @@ $(TEST_GEN_PROGS) $(TEST_GEN_PROGS_EXTENDED): $(OUTPUT)/%: $(OUTPUT)/%.o $(LIBLI
 	$(CC) $(CFLAGS) $(CPPFLAGS) $(LDFLAGS) $(TARGET_ARCH) $< $(LIBLIVEUPDATE_O) $(LDLIBS) -o $@
 
 EXTRA_CLEAN += $(TEST_O)
+# Clean up the binaries of both modes regardless of NOLIBC.
+EXTRA_CLEAN += $(OUTPUT)/liveupdate $(OUTPUT)/liveupdate.o $(OUTPUT)/liveupdate.d
+EXTRA_CLEAN += $(OUTPUT)/init $(OUTPUT)/init.d
 EXTRA_CLEAN += $(TEST_DEP_FILES)
diff --git a/tools/testing/selftests/liveupdate/init.c b/tools/testing/selftests/liveupdate/init.c
index fb08bd58b9b9..824c9da2facf 100644
--- a/tools/testing/selftests/liveupdate/init.c
+++ b/tools/testing/selftests/liveupdate/init.c
@@ -115,7 +115,8 @@ static int run_test(int stage)
 		_exit(1);
 	}
 
-	waitpid(pid, &status, 0);
+	if (waitpid(pid, &status, 0) < 0)
+		return -1;
 
 	return (WIFEXITED(status) && WEXITSTATUS(status) == 0) ? 0 : -1;
 }
@@ -144,7 +145,6 @@ static int get_current_stage(void)
 int main(int argc, char *argv[])
 {
 	int current_stage;
-	int err;
 
 	if (mount_filesystems())
 		goto err_reboot;
-- 
2.56.1.987.g2ec0ab4260-goog

