Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584601;
	b=IDWagtdZHDr3Qaa09Y253s+EfF+HI42/kztIMkMPU0FlvBwxcKw/I/tfZHtOqaZt17lA
	 mf5rEZv9hQtoaY63rhYGzoq1s4lT9hGwQtt7crcXVAiM7yIh8b0LMUfiuuCvwwTXjawhl
	 155Rr/a99RE8NanMpRLE9bNpIGhACIqpQJ2EzyCmbIYqj5Ow91FTU7bsI5eqCcUkfmvEH
	 +3/SYNloUo6MGn2uzK9emmRAdOgGDijgW3+aoZ2bCB5fatoyXBPbdJgHnKuszJdAhFmgl
	 oOdKiYw3cfI6jep08GZIDeJAhFl2xKcvFoBpcHt2S9cP3RwriXFgL06pC9DNik6sCwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584601;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=iKAjLOVqDURlsQr9eBd40wIc6RtID53U8B9Ris0alS8=;
	b=SjO1hvZn11BC7dyA9kfiBANhBwZyTu3+GSycXju26gaxX+4ISIlsq80zMBCQ58XaWGBC
	 Gv5ONqoX9YO9R79Qr8LyGHPqqWQIx+tdGbJTGyehPcNhXAEk/Y2zPV+eG+Yde4gl3x924
	 +1oAbEyAgQuwiK3j0LnuAhzBvZR1m4Eis8i84EDwLUV66YRHTNfqnTCujTjkG6D4M5M+N
	 YtHiWtU33q/SotvC/Xt88eQpaeaBdeWXdGnYNDXnK1t1rJabPPBRTvBd3N29eh4dUZGiY
	 rgBbcpF7sbGW4NYIQiAMUxF0bYEf0NOL84MJUFcIbWXjwrRvQuwAL2uStAyzwNnwoFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=joshtriplett.org;
	spf=pass smtp.mailfrom=joshtriplett.org;
	dkim=pass header.d=joshtriplett.org header.i=@joshtriplett.org header.a=rsa-sha256 header.s=fm1 header.b=nMYBxs1y;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zCBu8gsW;
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDA0B606A321
	for <linux-pci@vger.kernel.org>; Sun,  6 Dec 2026 19:16:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDA0B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=joshtriplett.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=joshtriplett.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=joshtriplett.org header.i=@joshtriplett.org header.a=rsa-sha256 header.s=fm1 header.b=nMYBxs1y;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zCBu8gsW
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 0D6C97A0198
	for <linux-pci@vger.kernel.org>; Sun,  6 Dec 2026 14:16:40 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Sun, 06 Dec 2026 14:16:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	joshtriplett.org; h=cc:content-type:content-type:date:date:from
	:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to; s=fm1; t=1796584598; x=1796670998; bh=iKAjLOVqDU
	RlsQr9eBd40wIc6RtID53U8B9Ris0alS8=; b=nMYBxs1y2NlssF77Mp7smDShKl
	tEhPw44tnEduyR3Dg3uN5LmjoTkrOTLLNRZAIjF6qsPI0FlI1G2HerbqkIttISCY
	ef/ZnrSmjbfkYRge2zOGUSoNrp2iF+RzUgukctk/vlvQur9X5pnjpa120i+ZjwhF
	hbmlMotL4NAYF/n2+7Q7EOiMxUe6PTA+4bBTfuV46QKjcC5IaXrpFdSa/QlCDEzP
	Hm5ZcLZ2LTsOJv6Xrsp/itPKA17jFv/oCfiU0Cm9dnihNgh0L783sKwtgpeR8CFS
	F7DpFCQKDN+cKyj5jY1xkFWeWnxgYmzrFT1xUDfZxvIDYKdLsDNwQrNycZkg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:message-id
	:mime-version:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796584598; x=
	1796670998; bh=iKAjLOVqDURlsQr9eBd40wIc6RtID53U8B9Ris0alS8=; b=z
	CBu8gsWMiiCnm/ksgd8kvBTSRhzwy/wYkqv0AdaW1gStREwlmFywGu9QejVu9oG0
	pjPx6IplBmtfcyPpd/n0vvaXDPcS1MNkzrOKfEjBad5R3fGkpj8ePbgmM9WKyB8c
	wOWlcjTve7ayvk9ImnHtG7ObKaSpcCce00gV9KsVaCAy4rdUIczrg0HcU3tHH6oH
	fvOHI7zXLQw9UYXlhQB4HNxkjeKq2AmIqZM7dAH9SE6marq+S8KyKN7bl49nfg2c
	TC8T7OPdjivejt+bw5Q2EteLhXaPHpmLeGxlC2Xi65mT6I3Gzip/UfnaRKzmXiDZ
	zkidimKbuwKkcijXbdlMg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=joshtriplett.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796584598; d=joshtriplett.org;
	mf=PGpvc2hAam9zaHRyaXBsZXR0Lm9yZz4=;
	rt=PGxpbnV4LXBjaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:bTiwM29kBb8ViktZABAn9R8pTS8pDoKzU3azDsoiwYMaZhu
	GuVJ2fORajiqDcnaLvlTGu+z0syZBWeR/4nPPn3Qr5ecdJT5TUUIGsc54nFJUIhu
	+4+xwMWdZT2D/teT6TqVGFUrF/C8a6PPgm3hW1jOU1mMz7GMy9g7x+StR9sTpUcI
	PUETGmQXH5q3WfPfd2gcUFvBtDyBGeLKQm7a54Fa2vPW9CZXn9mMKMED2T/HNoXe
	A6Ws4vJYYITIe1GQwzz3WZWk9ln5WENh+rGGYQ8WGkuL7djrKseyUmJpHlfJiK+1
	uQSGcS6cFBhgVrdMgeLAsqbmrZ4hqHzz11ET0XQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=content-disposition,content-type,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:HSZL5KDPVf/khPIHB4TTFf/uQ01isozUJICXWRI/eok=:n7xgDwVu4hGKMBmA8n1arA6uM05NRkWBUvGvuCLRVVc=;
X-ME-Sender: <xms:lbQVa7b3GZ-jRkkpn-wwjZuRX3KL7qy-7hWQnz0JZYNZav2DdVUf-w>
    <xme:lbQVa61vDnblbA0WqJTd-K-HTdxqDMJJQdwrm1cbualf2NCaSY7qDbKoV6SJGlXcF
    -jsH3FxoYP6xrtc1CtSp_5IF4zCA4hHGTFGJVkoLkAbHHKCXxpxSNTH>
X-ME-Received: <xmr:lbQVa9tq2pa3qEeVStYH7WRwvelBwuWiJIOgOwphoDU7dKsnZOtLRQKEHA>
X-ME-Proxy-Cause: dmFkZTFbND9n3tQUIpXyoCp1YrjcErygIZnaXuT92a2Vau02u2+28tDfn7MC/gTcSY5Pbm
    A1FGsFzeukw78uSVqc87eUXnG+u8P1FQiugng5pmCR684AsPWvDGS3oNos7uYXFZ3YXDZM
    Z9qeKNTEgUa31WdaWqyx/+qrmvdwUxJq53x+4xXvxNHgy3wKuVeJHhFEt2nvMYW3SmPR7f
    Xvvq/34T3uqkREjujGwTl2n5q5gXWeu8Ft2zdiS6h2og+M2grN71IKhL5+22ze38MiDMfM
    QpEI7QG8sKkGWnFf+1L0iMtyJWoDvfZn4VyjNYt+eSuZlriVpU1LTI7/14PsNve2+CRhrO
    YogzeOlhMx2Kg+Wyu3S0cyVG+RghGI2DB9mA2j9+xDrzV/kPG2DkyU5ctxefBpi7E4sY27
    ZY90rJGxUfzYZQ6lmwPh9BF6tLQMtwecEbqJmtzEby0PuMSrAEjKp2zq5M6OyI2LIQ4o6T
    u+h00qCpwffljYk49082yOp6EEiOdJkf6EeMtehZF1QpBkAHfmNpdECfbeB6VTrK2FlpWW
    bceHPl70QSy0ZOWkzAhzoLEcakufXchA5Q5GzK0wHhrjlt+CFjyCp7cbbgc+LvZIRVCX09
    gdRcEdvjUKjyPLw9hpu6TLZ3pka8R+scTbZ5Hd0ENOpqGBDgmy3zuh8GIQEw
X-ME-Proxy: <xmx:lbQVa-AQdjlIXlQm5gP_J1svRe2VM-4ZlCKgg-tlwqgqtbWcDTyLYw>
    <xmx:lbQVawZ6mXO4_RVx1PXWQjJEKcsrhOkcuIZxyc1MDEMDF9sUcg67Dw>
    <xmx:lbQVaw-4NYHK1Okybh_WlsiCXpFRwggOwppqHu4y2vexjyK2S69rYg>
    <xmx:lbQVa0hgYgvTAX0IjMkueZjOJs_6_yAyI0SDYAM79ECDRLfcf0SvvQ>
    <xmx:lrQVa77xiOMKIdQYCAdY15M0UFvcT6LJ9U4Yoe-ZJ0p4B1aFf5xBMEdQ>
Feedback-ID: i83e94755:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 14:16:35 -0500 (EST)
Date: Sun, 6 Dec 2026 11:16:34 -0800
From: Josh Triplett <josh@joshtriplett.org>
To: Borislav Petkov <bp@alien8.de>, Bjorn Helgaas <bhelgaas@google.com>,
	Lukas Wunner <lukas@wunner.de>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, linux-pci@vger.kernel.org,
	x86@kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] pci: Prefer MMCONFIG for all config space accesses on
 x86-64, if available
Message-ID: <70e179ed86b4e3068a2ea1e5a5ed93b0dde2c961.1796583540.git.josh@joshtriplett.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Even when MMCONFIG is available, PCIe currently defaults to IO-based
accesses for the first 256 bytes of config space.

IO-based accesses are serialized, and can cause substantial scalability
issues when initializing a large number of devices on a system with many
CPUs. (Those often coincide, because many systems have PCIe devices per
CPU.) On x86-64, MMCONFIG doesn't require serialization.

Prefer MMCONFIG on x86-64, even for the first 256 bytes of config space.

Some K8 systems have a BIOS that advertises MMCONFIG, but it fails for
northbridge devices; disable this on such systems. Also disable it on
any system with a pre-2015 BIOS.

Provide a `pci=no_prefer_mmconf` in case people encounter any issues.

Tested on an AWS c8i.48xlarge system, with 192 CPUs, over five boots
with and five boots without.

Without:
PCI init 266ms
Boot to minimal /init 726ms

With:
PCI init 213ms (~20% faster)
Boot to minimal /init 661ms (~9% faster)

Signed-off-by: Josh Triplett <josh@joshtriplett.org>
---
v3: Disable on x86-32, where mmcfg takes pci_config_lock. Disable with a
    pre-2015 BIOS out of caution, as suggested by Lukas Wunner.

v2: Remove Kconfig option, as suggested by Borislav Petkov. Add quirk
    for K8 systems.

 .../admin-guide/kernel-parameters.txt         |  2 +
 arch/x86/include/asm/pci_x86.h                |  6 ++
 arch/x86/pci/common.c                         | 58 ++++++++++++++++++-
 arch/x86/pci/init.c                           |  2 +
 4 files changed, 65 insertions(+), 3 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 0b3c140babd9..871b1f189291 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -5079,6 +5079,8 @@ Kernel parameters
 				disable the use of PCIE advanced error reporting.
 		nodomains	[PCI] Disable support for multiple PCI
 				root domains (aka PCI segments, in ACPI-speak).
+		no_prefer_mmconf	[X86] Don't prefer use of MMCONFIG for
+				base (<256) config space accesses.
 		nommconf	[X86] Disable use of MMCONFIG for PCI
 				Configuration
 		check_enable_amd_mmconf [X86] check for and enable
diff --git a/arch/x86/include/asm/pci_x86.h b/arch/x86/include/asm/pci_x86.h
index 70533fdcbf02..eca53d27e99d 100644
--- a/arch/x86/include/asm/pci_x86.h
+++ b/arch/x86/include/asm/pci_x86.h
@@ -138,6 +138,12 @@ static inline int pci_direct_probe(void) { return -1; }
 static inline  void pci_direct_init(int type) { }
 #endif
 
+#ifdef CONFIG_PCI_MMCONFIG
+extern void pci_quirk_no_prefer_mmconf(void);
+#else
+static inline void pci_quirk_no_prefer_mmconf(void) { }
+#endif
+
 #ifdef CONFIG_PCI_BIOS
 extern void pci_pcbios_init(void);
 #else
diff --git a/arch/x86/pci/common.c b/arch/x86/pci/common.c
index 63105b29fbf5..3f3b110fae31 100644
--- a/arch/x86/pci/common.c
+++ b/arch/x86/pci/common.c
@@ -26,6 +26,9 @@ unsigned int pci_probe = PCI_PROBE_BIOS | PCI_PROBE_CONF1 | PCI_PROBE_CONF2 |
 
 static int pci_bf_sort;
 int pci_routeirq;
+#ifdef CONFIG_PCI_MMCONFIG
+static int pci_no_prefer_mmconf;
+#endif
 int noioapicquirk;
 #ifdef CONFIG_X86_REROUTE_FOR_BROKEN_BOOT_IRQS
 int noioapicreroute = 0;
@@ -40,9 +43,20 @@ const struct pci_raw_ops *__read_mostly raw_pci_ext_ops;
 int raw_pci_read(unsigned int domain, unsigned int bus, unsigned int devfn,
 						int reg, int len, u32 *val)
 {
+	bool tried_mmconf = false;
+
+#ifdef CONFIG_PCI_MMCONFIG
+	if (!pci_no_prefer_mmconf && raw_pci_ext_ops == &pci_mmcfg) {
+		int ret = raw_pci_ext_ops->read(domain, bus, devfn, reg, len, val);
+
+		if (ret != -EINVAL)
+			return ret;
+		tried_mmconf = true;
+	}
+#endif
 	if (domain == 0 && reg < 256 && raw_pci_ops)
 		return raw_pci_ops->read(domain, bus, devfn, reg, len, val);
-	if (raw_pci_ext_ops)
+	if (!tried_mmconf && raw_pci_ext_ops)
 		return raw_pci_ext_ops->read(domain, bus, devfn, reg, len, val);
 	return -EINVAL;
 }
@@ -50,9 +64,20 @@ int raw_pci_read(unsigned int domain, unsigned int bus, unsigned int devfn,
 int raw_pci_write(unsigned int domain, unsigned int bus, unsigned int devfn,
 						int reg, int len, u32 val)
 {
+	bool tried_mmconf = false;
+
+#ifdef CONFIG_PCI_MMCONFIG
+	if (!pci_no_prefer_mmconf && raw_pci_ext_ops == &pci_mmcfg) {
+		int ret = raw_pci_ext_ops->write(domain, bus, devfn, reg, len, val);
+
+		if (ret != -EINVAL)
+			return ret;
+		tried_mmconf = true;
+	}
+#endif
 	if (domain == 0 && reg < 256 && raw_pci_ops)
 		return raw_pci_ops->write(domain, bus, devfn, reg, len, val);
-	if (raw_pci_ext_ops)
+	if (!tried_mmconf && raw_pci_ext_ops)
 		return raw_pci_ext_ops->write(domain, bus, devfn, reg, len, val);
 	return -EINVAL;
 }
@@ -455,6 +480,30 @@ void __init dmi_check_pciprobe(void)
 	dmi_check_system(pciprobe_dmi_table);
 }
 
+#ifdef CONFIG_PCI_MMCONFIG
+void __init pci_quirk_no_prefer_mmconf(void)
+{
+	/*
+	 * Disallow this on 32-bit, where mmcfg serializes on pci_config_lock.
+	 */
+	if (IS_ENABLED(CONFIG_X86_32))
+		pci_no_prefer_mmconf = 1;
+
+	/*
+	 * Some K8 systems advertise MMCONFIG but it fails for the northbridge.
+	 */
+	if (boot_cpu_data.x86_vendor == X86_VENDOR_AMD &&
+	    boot_cpu_data.x86 == 0x0f)
+		pci_no_prefer_mmconf = 1;
+
+	/*
+	 * Out of caution, only allow this for sufficiently new systems.
+	 */
+	if (dmi_get_bios_year() < 2015)
+		pci_no_prefer_mmconf = 1;
+}
+#endif
+
 void pcibios_scan_root(int busnum)
 {
 	struct pci_bus *bus;
@@ -551,7 +600,10 @@ char *__init pcibios_setup(char *str)
 	}
 #endif
 #ifdef CONFIG_PCI_MMCONFIG
-	else if (!strcmp(str, "nommconf")) {
+	else if (!strcmp(str, "no_prefer_mmconf")) {
+		pci_no_prefer_mmconf = 1;
+		return NULL;
+	} else if (!strcmp(str, "nommconf")) {
 		pci_probe &= ~PCI_PROBE_MMCONF;
 		return NULL;
 	}
diff --git a/arch/x86/pci/init.c b/arch/x86/pci/init.c
index 0bb3b8b44e4e..f452adc25c37 100644
--- a/arch/x86/pci/init.c
+++ b/arch/x86/pci/init.c
@@ -13,6 +13,8 @@ static __init int pci_arch_init(void)
 
 	type = pci_direct_probe();
 
+	pci_quirk_no_prefer_mmconf();
+
 	if (!(pci_probe & PCI_PROBE_NOEARLY))
 		pci_mmcfg_early_init();
 
-- 
2.55.0

