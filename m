Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492959;
	b=PMJzfK+qaqQc4tmqQw8xgG6ihMmIgeRog4DW4Fn6h9zJ3PK+maaBWHOyuf4Uo7CE3Mfg
	 Sgyrp2xE34HkFxh2A8lT6xDGUkklSLabNNhXOBHCfO5h3SuyIuDYx8ZRwKj9sXXeraapr
	 x+p1lc+Vl5C371jDk0U5Y5gkXTO6Sep/aajP+XnK7RDYPXr5inC4wy7Tj9WohJF+zsYvL
	 8FpZfd9WkZPQ24RqfT1R6ak8x5sJr0DYhww/ojhJAfJNfLIlJi7D7Fe+iwUPsPH+guE6D
	 1sKGLM27ueLqpEhIEoXvR1i61usyrg88EerBfl4PnWIT2+vs2X5IedYyXRVzgtm3YJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492959;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=zZgDhFEeXeGb++7PcIkBz2w9pIotT81cMz9qU+HbY60=;
	b=bIFEswucDjIRwemusYRR7m20AmN+0yK7vNDF5CP9b8iljC5Ys84vXiYXUxqqb3VxytAQ
	 acc7rOpk4Rvr46z43oeghfbPcXZiFeOUp6uTFrG3iXiO9YrDlyyYSFqyLkJv6uUUta2X3
	 kCMgK7WUaRNUOUG1z+b7kMBqfXi1ASal8/e9YlJ555+cp5Z5E2g/uHbz6BvnDzf6cKPBx
	 lJFfuTrNIMPbnP/ZVO43tMdR+nSQpc8VhA5hylOWlt8/zbL2NuPlqkf+A5MQKAHsumlwS
	 z7rwIAcL0O30k278ceEF/OMaLM71DwhdSo0Accj42/OFb1TsE4d3N6nUqRMFeCzAU4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=joshtriplett.org;
	spf=pass smtp.mailfrom=joshtriplett.org;
	dkim=pass header.d=joshtriplett.org header.i=@joshtriplett.org header.a=rsa-sha256 header.s=fm1 header.b=njd3QsiD;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=PHlYl8Rm;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85ED8606A31D
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 07:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85ED8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=joshtriplett.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=joshtriplett.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=joshtriplett.org header.i=@joshtriplett.org header.a=rsa-sha256 header.s=fm1 header.b=njd3QsiD;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=PHlYl8Rm
Received: from phl-compute-08.internal (phl-compute-08.internal [10.202.2.48])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 8C7CB1400242
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 02:35:57 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-08.internal (MEProxy); Thu, 17 Dec 2026 02:35:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	joshtriplett.org; h=cc:content-type:content-type:date:date:from
	:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to; s=fm1; t=1797492957; x=1797579357; bh=zZgDhFEeXe
	Gb++7PcIkBz2w9pIotT81cMz9qU+HbY60=; b=njd3QsiDTeDs4lWOs5El9s2kbK
	tUhBGAew/gHbpdnSQ8zAdHNeq+N+IZgjAJQmGBaAI6HMtiSvF/fz4mZ/5KpmzeOG
	y3BXDWBO/nd/62lXlpWZW+t36+cJlgJFb3AGYGvSyddeyUYA1ymdBa7S6wqUouEX
	Qi8MfSORfEQCsrEqg3zBYOshat3pfOLVy+2jCZiMvfzasQKNNnEzmax4XNvpMb+F
	UEAv9AlEtVQHVNNIJfVLT6WQecLNbUYK7zHHaBUBvL5iw/BsJ8MhTxK7jU4Nd5Ru
	seK6ZoPxeQpBQFu37GttRT4/siwbr0u2tqwc9jSKRafoHguRiobhFgFX0rYQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:message-id
	:mime-version:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797492957; x=
	1797579357; bh=zZgDhFEeXeGb++7PcIkBz2w9pIotT81cMz9qU+HbY60=; b=P
	HlYl8RmI4JviYflzohGYUhpvP6/zBWBk6eyVZSIK6G/7OQSNKvSTg5FHI9+4PfAy
	iqag7RvHCiSnUgzKKUjvLO+JOhEAEv9byVoke0YlImWCVj1zMCCwNd61a/XHYOMJ
	pMY42Ib1Y21bOwnigFoZd0seSLS9VQYfbULQcEKL57ey1e0CT/Wl9e2S5bPsNx+D
	cX79e9FOWg3rQG4Hha/lUhJUUvjq5cS/r+TbK9Y+Z0z7UZMDQUWpRi2HGg3SmD7/
	SGTurjgnGjb5CRTvkf8MKu5Fu/dT36M1REqOJL/oJ82+yzBGZ/EGX2nllQUnQ3Up
	kFzvx39YytmBz8zyP7wIA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=joshtriplett.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797492957; d=joshtriplett.org;
	mf=PGpvc2hAam9zaHRyaXBsZXR0Lm9yZz4=;
	rt=PGxpbnV4LXBjaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:nfbk/zBi2tQI0g9A0rd7zR1LgcnY4EhAYARM8/xptc0z9/x
	fH6kbqeGlK84Wp5JNL+81WrZzIPrNRa1Tf3LpMLBOfCNsKiw8qBIbF45/OemDZ2j
	3UcmS+X2XM8bO2G3R4w03SDW/Aei49SwRhHYVgP3Sk7pdEpSRkBVIMwfjz690OGO
	KRE7VMTwf9n425eTonSObR7u88b1fOi5P860GYdaYLelv6xktGt9l3UELQIeqvGV
	VbvX65QNWkx+3nHPc+SNEgBqe+xIeph6C+KGLNCEy4HBNT55tznTfS/UtrGW6Bh6
	Z2zLwp54WquSItryY+jRdX5g4KABKje3Zykbzpw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=content-disposition,content-type,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:DFf593OGHQwqji0pYjeY4n+GAxGMrRVTsDWVlXMxfIs=:x+6jIH5+ojtDWaEQOSplnh7I6kmJ10Im4B18sHdLU24=;
X-ME-Sender: <xms:3JAja4qkr3yEp7HyURqCTY8rY7iGvhZPlc4Jk6ykziYdYo1EgoXwdQ>
    <xme:3JAjayX-mt30r4oJOKSokXYLtMC3gCApUNAMyX9XuqYkoeOowGEDdpPUUo5t8WJuQ
    XYpQhBRIPO10edc4HATw0lf7-lAnKds8YEYZ1IOI0gQsVa9XCO9kuY4>
X-ME-Received: <xmr:3JAja13B5sKMCnrgHVhQ1BXA9QMEoVxklYc3B_zyL2KcaCb58_p5Ofqn8Q>
X-ME-Proxy-Cause: dmFkZTEiAsNpGzLo2v8xfmmfOhU9blPfOM5WGDrgPyoyT8Zhpho1aasc9wOafJ+zl1HxLd
    IosXfb6T/yTniv36uvhWH1nh8NYyqO/hOWM2silIR3y//VMlbe6Vz7p3363z0fJ+96ouJx
    +HVP/nBrWSl7ehmKaMLW+aThdlqNMlYUvsV/X24LULaKZZD2zBWDAyoVT6nKZ0JxHyqlDz
    j7bX/dL8XgnObB2PIzV317ig61+//gyBzWigEWI06FGDjv/ji3Pq8nddEL6qyBOYOWf33p
    p2GoDg8llMwWCaD6mCZKFRQtxTLCnomm6yiYESntf6urG/30LBZyd5+PwMO2m1yQvA82Ii
    ik4uEpQ54/Nn87gj82L49VZBWO5RhHt5ut7idNwz1HMZ1m613WyydEwHn10jHhOkEBZ4Xn
    JFOOnocU0Yh1vWAI2j1WYxXFc5CnlyTe54nvqS7Q4B5PtIodh/Za+WGPGrOfvlIxaomizB
    8PFAdQysS6jFPgoIET5JX+nnkVQ7ZnSieV8x5B5U1LQC1vrvi1Bw2SRUnGUg8HZf13mP4P
    Ib2PklRDgqPzFwP82fzTt6Qh+YONifhZ5RL+OinmN6AbvidgLIjBvNL8tFPjYb5Z81tWmB
    AzYgtKaENt+9oen/sankXGWn375LWRgKFn1Z7rwB659r0p17kd5Zq+OkNnjw
X-ME-Proxy: <xmx:3JAjaxQqNmZSkGevBH9ida7-A-KIxIdcLkkr23vMuln-fiu5Is_MoA>
    <xmx:3JAja5RquHCvD7OmuJY8oUO_lGX7LJuUDBTTwRWfjau7lQjoSlfr-w>
    <xmx:3JAjayWY1OTmqd6aTiZ7fuK5OZfzLskUgo2yvG4AtF1DRac5YUpewA>
    <xmx:3JAjazKZzakoBGEEsZAQ__vNN8vlFIcVHtzJrx_UP_S-RfmoPR4fXg>
    <xmx:3ZAja--JmDw0-xefcXDfnLRQtxIovSJu1bRC1Kb9O5oPyWI_hKLhoars>
Feedback-ID: i83e94755:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 02:35:54 -0500 (EST)
Date: Wed, 16 Dec 2026 23:35:53 -0800
From: Josh Triplett <josh@joshtriplett.org>
To: Borislav Petkov <bp@alien8.de>, Bjorn Helgaas <bhelgaas@google.com>,
	Lukas Wunner <lukas@wunner.de>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, linux-pci@vger.kernel.org,
	x86@kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4] pci: Prefer MMCONFIG for all config space accesses on
 x86-64, if available
Message-ID: <dc509bc1924dbefaf9f791c4ee0ae6b5ab78ee54.1797492790.git.josh@joshtriplett.org>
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

I think this state is now ready for the merge window.

v4:
- Change X86 to X86-64 in parameter documentation, since it has no effect on
  32-bit.
- Use `bool` for `pci_no_prefer_mmconf` rather than `int`.
- Mark `pci_no_prefer_mmconf` as `__ro_after_init`.
- Fix inaccurate boot-time message. (Message left as `printk` to avoid
  gratuitous unreltaed conversion to `pr_info` in a file that does not
  yet use it.)
- Note: Sashiko also flagged a race condition in the PCIe ECAM handling, and an
  issue if any caller passes a negative PCI register, but both of those are
  pre-existing issues not caused by this patch. They'd be worth addressing
  separately, but they're not related to this patch and they'd be an unrelated
  change.

v3: Disable on x86-32, where mmcfg takes pci_config_lock. Disable with a
    pre-2015 BIOS out of caution, as suggested by Lukas Wunner.

v2: Remove Kconfig option, as suggested by Borislav Petkov. Add quirk
    for K8 systems.

 .../admin-guide/kernel-parameters.txt         |  2 +
 arch/x86/include/asm/pci_x86.h                |  6 ++
 arch/x86/pci/common.c                         | 58 ++++++++++++++++++-
 arch/x86/pci/direct.c                         |  3 +-
 arch/x86/pci/init.c                           |  2 +
 5 files changed, 66 insertions(+), 5 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 0b3c140babd9..2dd5f3efe949 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -5079,6 +5079,8 @@ Kernel parameters
 				disable the use of PCIE advanced error reporting.
 		nodomains	[PCI] Disable support for multiple PCI
 				root domains (aka PCI segments, in ACPI-speak).
+		no_prefer_mmconf	[X86-64] Don't prefer use of MMCONFIG for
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
index 63105b29fbf5..7b17482ab71e 100644
--- a/arch/x86/pci/common.c
+++ b/arch/x86/pci/common.c
@@ -26,6 +26,9 @@ unsigned int pci_probe = PCI_PROBE_BIOS | PCI_PROBE_CONF1 | PCI_PROBE_CONF2 |
 
 static int pci_bf_sort;
 int pci_routeirq;
+#ifdef CONFIG_PCI_MMCONFIG
+static bool pci_no_prefer_mmconf __ro_after_init;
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
+		pci_no_prefer_mmconf = true;
+
+	/*
+	 * Some K8 systems advertise MMCONFIG but it fails for the northbridge.
+	 */
+	if (boot_cpu_data.x86_vendor == X86_VENDOR_AMD &&
+	    boot_cpu_data.x86 == 0x0f)
+		pci_no_prefer_mmconf = true;
+
+	/*
+	 * Out of caution, only allow this for sufficiently new systems.
+	 */
+	if (dmi_get_bios_year() < 2015)
+		pci_no_prefer_mmconf = true;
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
+		pci_no_prefer_mmconf = true;
+		return NULL;
+	} else if (!strcmp(str, "nommconf")) {
 		pci_probe &= ~PCI_PROBE_MMCONF;
 		return NULL;
 	}
diff --git a/arch/x86/pci/direct.c b/arch/x86/pci/direct.c
index a51074c55982..c2878321b0f6 100644
--- a/arch/x86/pci/direct.c
+++ b/arch/x86/pci/direct.c
@@ -264,8 +264,7 @@ void __init pci_direct_init(int type)
 {
 	if (type == 0)
 		return;
-	printk(KERN_INFO "PCI: Using configuration type %d for base access\n",
-		 type);
+	printk(KERN_INFO "PCI: Configuration type %d available\n", type);
 	if (type == 1) {
 		raw_pci_ops = &pci_direct_conf1;
 		if (raw_pci_ext_ops)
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

