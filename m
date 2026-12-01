Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796103357;
	b=It6I2F1wMSZAJudTeGGARVpEGiIrHcx6b5LpPvL6BnF/87lzaH/lvX2E+O3SVNznVqtC
	 reQqxUf4V3aJrvmhNSvi1YPIiwmSoi+hcOVgLLMT6FQQtY00zv1Xrq/bsIy5QabWMfveK
	 968A+Sr79Vrr40goJCGaWU6nwotNJS77b4xsF8fEwaDAprnvjdGowpng4v7W3Kjb3F2uP
	 nTOypac/Q0z1NaHQDOqlgMX1TXDwG8wLUn5NtIiJmX9UxJjzGOCx/VEmqtcs8nW1kYqYI
	 dJiYGIo+2er8ikiumADjP+MCWFeAj845ds8QU0ZnXpY3czyj3DtKXAAxCoQe3PHT+5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103357;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=36PHG3OK/y7D3RBfJSS+O6is40lmG8hMNN0GKQgzvu4=;
	b=L69CR6elJwGn38xQJjZqYFiuK5X1KKnAUPfMdVIzna7pbC2kAl2oBVDfs0gu2bo9Lp9g
	 FOtWmn3K1B4CiJnWWm0aZZh5ikgxUzWMQGJcJK5b2+obA0zHPOdnAky+Alhub9wy7SNqb
	 8RcRW5zYPP+3O5QgvkNYZiyR6riH5lyMpBNK+YcU0YIxXwK/IULdljZsYqyPIv19DCT1p
	 8POBNadyE1ycqx83fDUZDEsL4PzH2J7uwPeEDoaEJ73/i+/KCrLpAemzP2pJEvP+BbhyT
	 B/7xQ5RWq3Td6uUg7zF/nmKtcaWInsH+PgwEoDhvFclUh8N3R8Ad3ysY+HPgBVFYwLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=joshtriplett.org;
	spf=pass smtp.mailfrom=joshtriplett.org;
	dkim=pass header.d=joshtriplett.org header.i=@joshtriplett.org header.a=rsa-sha256 header.s=fm3 header.b=Zb11ghCl;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=qKvKmumT;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA8AE606A320
	for <linux-pci@vger.kernel.org>; Tue,  1 Dec 2026 05:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA8AE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=joshtriplett.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=joshtriplett.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=joshtriplett.org header.i=@joshtriplett.org header.a=rsa-sha256 header.s=fm3 header.b=Zb11ghCl;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=qKvKmumT
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id D9512140094E
	for <linux-pci@vger.kernel.org>; Tue,  1 Dec 2026 00:35:54 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Tue, 01 Dec 2026 00:35:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	joshtriplett.org; h=cc:content-type:content-type:date:date:from
	:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to; s=fm3; t=1796103354; x=1796189754; bh=36PHG3OK/y
	7D3RBfJSS+O6is40lmG8hMNN0GKQgzvu4=; b=Zb11ghClM6GciW+viWpTkXqdbw
	1ISSoWosulM01+grH/xMqhOhP1tSbmyk1c3zmH5MeUTxzTZLaj5zP7YtRRlMzPIg
	WUTP/3EF+4+cErIjnfCCrxJt7AAWuRPSsV9mZAMRi7SMGdgTVy3VJYp6ywdEqXoq
	o5+c6NStb1+eO6AE3qqZvc79j2DLf7ELp14x12/KM7WbnvHEMsfB0LOFICsWi/HN
	p3xn1bvlhqmv1CXarLHtpJeWY/TlUT+Y6f8nGmwjPnNT68+vaP9vODjfDbi+ez3J
	pHg1Akc1jkh+KSGTdcQpaBAwqDGgV/Ahgg1PByZ8tflETLjAdc980hrXP6Mw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:message-id
	:mime-version:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796103354; x=
	1796189754; bh=36PHG3OK/y7D3RBfJSS+O6is40lmG8hMNN0GKQgzvu4=; b=q
	KvKmumTLcDDMuFbfFZPpvjKRm4vOO9ICnJgXxO66ifn9D7XhgeUwswZfiuHrlBQO
	vd9FzeowbFfdsX9XubAo1vwSyLaxwut+NK1W0B66YT7uRLQytV4APvCZj+A1x0g4
	lYic5AMqMSaBcINDURIpm13MJE9CrXW9rVRye3RPNrZSHij5W0WB8NuoK6W7efpe
	2B06fPMlL4qCiXV5OjiblhlRcfOXmsX7dk3401DiMVs7BKRvJBWhcUo0lGcqBjW/
	dW7rn4iPF7pgk8ACVrVzHMGTfZUnNjOtje5W4L+ZXYHyuMPBBM15nh4HUh7GtxQQ
	mNxJEfiUObjUbJJAhZvLQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=joshtriplett.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796103354; d=joshtriplett.org;
	mf=PGpvc2hAam9zaHRyaXBsZXR0Lm9yZz4=;
	rt=PGxpbnV4LXBjaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Z6WT51rs/Bz8+0kQOHprQTpGoMqX8GvTkaG7ziDrXMa61AI
	XbWrMwxo7LNo/oSMOqGOFIiYenfey+HtF+o92AKon5O1xU+ZIkt7QJLOMbtPSl1h
	R3ZG8X8R+y6kNkIgQxbMLBp3O5rEfbxYQdk8JqVOzEV1nTbvEpgOw2eBsi7vXRl8
	9jqmjvyyJxfAM71KOZtLtS5geSbDI02eBNIDIr2oIAlgqiZtzLBAqYz/ZDYePSKG
	y8IJh4jiTl6/cmjYwqqTd+dFxeqq3hBqMakcDfh7aQy6gvS8tPKBpvq78nMDl+4y
	MsZzOqFiA44ggbeihJh66WcZnAD7YL9mpgMrY4A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=content-disposition,content-type,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:f3ip6P9Fs9ZaTj1Oj+IELuzU/cB9B1cMTjsxetC2y64=:oS+b6RiBIr1Je4UU1i3Csf6+Z/eWVzCV50mpKwPrfpg=;
X-ME-Sender: <xms:ulwOa6XTGWF5bFuHJ6RsaHsQALLKKdmFdDh9eJOFJoqateEjnQT7ng>
    <xme:ulwOay_bIf_PJa6CmpBfGMrRG0UcWxHyB4C9fhFjDzwn6A_-e6DMgavTA2yhUIySx
    TEvyAq_w69aGIGNfacM3bTp7-PyHWgST_23F_18i2_1Ut6gGM7APt4N>
X-ME-Received: <xmr:ulwOay0eZiA0X8458EPPKb8YUF9RxhoRrwsch4xJcBaTuZAVZoTeh5oFJg>
X-ME-Proxy-Cause: dmFkZTEwhtzIrOPGXQWV0/og31/VHv287U1heknV3pRjPew4ywNt0phTyh+cAprJvZhZ0N
    sK5VdUVPmAUI71uePSJg66bKPk3IZflkqFwT9P8WXSn/5YKogBx8SHx6xcCMliij2QEiPy
    TUPkt5rff+/kRWWumXgA5v+mxQq/1m4TUDt8r+k0omlW8TL28ZztMwUGvXKwMysDFOLWFs
    2TbcO2LwErjf0hYLqGUViT8ieyg0ojH9EhcqD78vgnHqcXwD2pRhzoUyI8unnWOz/QiadD
    XVZQgfVP+t7j32bzw+fEIH7OOcyCuNcdvA+dwmPtFN8v5mpLkwwNxUjRdR8HFo1StAh+XH
    6S8hKL9YktytgUwdjKqiUkP6M823K0S5rKNXZddzreaPi0/k3GdcyI6jUDp1jG9RDIb9i0
    nrXVZnL/NzSwHxJEXdjH2985DfUOHq8EprZJu2/OXqjZvWJl19vjgJhKSXcR48aoINBKM3
    Hs3IGBm+rveYHW5vUTHYko4T+9DKldVyqLXyxyLbaLl52C8byTz/WWOiHhIR3BP44oB6Ov
    qk3oxoNs/FrkrJZxe9Y7lm8dCnWaScnTnY3tbFJhotHprC30esPca/GUuQIJ61qBPJR9wB
    4VzYujCuv1r/UC5Vkmpahkz5lhAkCsQQR1o46DbT9nVfKhzcbBkZ8xMqJyAw
X-ME-Proxy: <xmx:ulwOa_dbSOmbaLElrtCeHNLbf4kb1O1WO4DaMsqd5d1EOHXAYHB-3g>
    <xmx:ulwOaxCy6fw8NsG9-7wPPETYDwdId6cALv0YrWfafB50klWdF8i1qQ>
    <xmx:ulwOa-9Uosc1lIQu5VErdz5fbccGVPuL-YGoltYIbWZCIhB5UAXsNw>
    <xmx:ulwOa9ro6_qUcp4wQPhYGQZ3E7K88Q1E0iKruidQPRhG1yVwBU71Tg>
    <xmx:ulwOazTGMLURPmEMMvZw_MVdQMmvT-33TY4L3xFIa4dDpMQAemt2zb9c>
Feedback-ID: i83e94755:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 00:35:52 -0500 (EST)
Date: Mon, 30 Nov 2026 21:35:51 -0800
From: Josh Triplett <josh@joshtriplett.org>
To: Borislav Petkov <bp@alien8.de>, Bjorn Helgaas <bhelgaas@google.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, linux-pci@vger.kernel.org,
	x86@kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] pci: Prefer MMCONFIG for all config space accesses if
 available
Message-ID: <4b37c09a330f78db0ac3265a9b8e278d1d7d6f1c.1796103197.git.josh@joshtriplett.org>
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
CPU.)

Prefer MMCONFIG even for the first 256 bytes of config space.

The only systems known to have an issue with this are some K8 systems,
where the BIOS advertises MMCONFIG but it fails for northbridge devices;
disable this on such systems, and provide a `pci=no_prefer_mmconf` to in
case any other such systems arise.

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
v2: Remove Kconfig option, as suggested by Borislav Petkov. Add quirk
    for K8 systems.

Happy to see either version applied, whichever folks prefer.

 .../admin-guide/kernel-parameters.txt         |  2 +
 arch/x86/include/asm/pci_x86.h                |  6 +++
 arch/x86/pci/common.c                         | 46 +++++++++++++++++--
 arch/x86/pci/init.c                           |  2 +
 4 files changed, 53 insertions(+), 3 deletions(-)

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
index 63105b29fbf5..5ad2f108686e 100644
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
@@ -455,6 +480,18 @@ void __init dmi_check_pciprobe(void)
 	dmi_check_system(pciprobe_dmi_table);
 }
 
+#ifdef CONFIG_PCI_MMCONFIG
+void __init pci_quirk_no_prefer_mmconf(void)
+{
+	/*
+	 * Some K8 systems advertise MMCONFIG but it fails for the northbridge.
+	 */
+	if (boot_cpu_data.x86_vendor == X86_VENDOR_AMD &&
+	    boot_cpu_data.x86 == 0x0f)
+		pci_no_prefer_mmconf = 1;
+}
+#endif
+
 void pcibios_scan_root(int busnum)
 {
 	struct pci_bus *bus;
@@ -551,7 +588,10 @@ char *__init pcibios_setup(char *str)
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

