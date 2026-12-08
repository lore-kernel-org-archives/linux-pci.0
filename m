Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744079;
	b=zs08UpnfsP9vv3lkaJhhUQYq/f1ZTefaZbdt0MXYwO9u0b87Lmk8UcijdhUokIY1M+hs
	 bB6elF3QSZF0fFsSP1ZImIxDiNySDQBiGyZfFagQQcUf4cGaH/i1ePty8BaMaGufZhSfA
	 V44KYXpoXwb1bPf0GymGZ9JYYTzaSO8+Sa6yQEeIzZo287QqjyJtkyhu6H3CjzRxBbBdr
	 5dZbg1s7tC30AW0YNmiocSCMC0SlbkcIxFdpdG0oeUnhF8ufEZpS5msqMry4/+mPjqHb0
	 2WVzP2WqfrxoIA4IPj0qfwFU4lnScFwpY1xZ3cq65kGwWFV34zkxJxYf2AeSRwE/85w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744079;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=Vm9VA+lgtmBm9q6mlD2XFawu00y0T31Jq9Pqot6Uh0c=;
	b=2gztRnSemk0b0eJMVy4Mf/O6R9LtSutMHw3jlVdlQGjpUzYWJOKMJBowGWX9D2PlVQWk
	 SeagyOMStTgezVY2yo//YthZ3E6weZPG7EVHsSX+qPlpyAYrL4TfFDHzCqU+9cSLUohqO
	 UGyrjef8kfH11vOG49/3htb/AnDD81UWfyH2dKzN/VklplJvFcxUmQTPO/NWtcMpeGmai
	 fCqCDKFQBVgN8NkligWx1oPCeMyrHXgXY7GEOPWYgTSBYb7aXQ7bG79PdJEFYfe0KFt1G
	 0ewJrg+BztlXQyuBkiiPiwC9Xdc58oDSQBOfIcDcJJIxBlmXs84ydwt31mDJZYyElGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VTFWgPxN;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1933160A2623;
	Tue,  8 Dec 2026 15:34:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1933160A2623
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VTFWgPxN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Vm
	9VA+lgtmBm9q6mlD2XFawu00y0T31Jq9Pqot6Uh0c=; b=VTFWgPxNEewEJCgvkX
	tZ7Z1lcK0lGK+DQJnn/IeV47zAszM+wd4w2xluj/OqFrBBOHEt9i/GLCS84/NLHG
	7nFC3SPm6/o+9wqy9knL6fmvi4gjSkTqfYTm3xKF+MF9qcGBGjKUwPArvv+q87Gg
	OC2NcXnKpCGYSHUpkB3lDcgzE=
Received: from SYPC (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgCnH55wIxhrpnZ8Kg--.24172S4;
	Tue, 08 Dec 2026 23:34:10 +0800 (CST)
From: Yang Siyuan <hsyysy@163.com>
To: linux-pci@vger.kernel.org
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	x86@kernel.org,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H . Peter Anvin" <hpa@zytor.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 13/13] PCI: Serialize ECAM registration with BAR resize
Date: Tue,  8 Dec 2026 23:33:43 +0800
Message-ID: <20261208153343.3327713-3-hsyysy@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208153343.3327713-1-hsyysy@163.com>
References: <20261208153307.3326815-1-hsyysy@163.com>
 <20261208153343.3327713-1-hsyysy@163.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:QCgvCgCnH55wIxhrpnZ8Kg--.24172S4
X-Coremail-Antispam: 1Uf129KBjvJXoWxXrWxXrWUAF1kCr4kKr1xXwb_yoWrCryfpF
	Z8uw4jyr1rWw13WrsIyr18Zr4fZ3Z2gFyUJFWxGwnxZF17Cas2qr1FyFyj9F1fXrWDArWY
	qrWq93yDWF4DJaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U_PEhUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7hLF+WsYI3IYrQAA3X

BAR resize temporarily releases the resources that share a bridge window
and restores them if the operation fails.  If an ECAM region is
registered during that window, restoring a BAR that now overlaps ECAM is
rejected, and the driver may re-enable memory decoding to the stale
hardware BAR address.

Add pci_resize_lock and hold it across the whole resize/rollback
transaction.  pci_mmconfig_insert(), pci_mmconfig_delete() and the
late_initcall pci_mmcfg_late_insert_resources() take the same lock before
pci_mmcfg_lock, so ECAM cannot appear or disappear while a resize is in
progress; pci_mmcfg_running_state is updated under that lock too.

This covers every caller of the public pci_resize_resource() (sysfs, xe,
i915 and amdgpu), not just the sysfs path.

Signed-off-by: Yang Siyuan <hsyysy@163.com>
---
 arch/x86/pci/mmconfig-shared.c | 19 +++++++++++++++----
 drivers/pci/pci.c              |  7 +++++++
 drivers/pci/rebar.c            |  2 ++
 include/linux/pci.h            |  2 ++
 4 files changed, 26 insertions(+), 4 deletions(-)

diff --git a/arch/x86/pci/mmconfig-shared.c b/arch/x86/pci/mmconfig-shared.c
index 08ee50cd1..fe6319601 100644
--- a/arch/x86/pci/mmconfig-shared.c
+++ b/arch/x86/pci/mmconfig-shared.c
@@ -822,14 +822,21 @@ static int __init pci_mmcfg_late_insert_resources(void)
 {
 	struct pci_mmcfg_region *cfg;
 
-	pci_mmcfg_running_state = true;
-
-	pr_debug("%s() pci_probe %#x\n", __func__, pci_probe);
-
 	/* If we are not using ECAM, don't insert the resources. */
 	if ((pci_probe & PCI_PROBE_MMCONF) == 0)
 		return 1;
 
+	/*
+	 * An async or deferred probe may resize a BAR while this runs.
+	 * Hold pci_resize_lock so the resize cannot observe ECAM in the
+	 * middle of being inserted; pci_mmcfg_running_state changes under
+	 * the same lock.
+	 */
+	guard(mutex)(&pci_resize_lock);
+	pci_mmcfg_running_state = true;
+
+	pr_debug("%s() pci_probe %#x\n", __func__, pci_probe);
+
 	/*
 	 * Attempt to insert the mmcfg resources but not with the busy flag
 	 * marked so it won't cause request errors when __request_region is
@@ -1272,6 +1279,8 @@ static int __pci_mmconfig_insert(struct device *dev, u16 seg, u8 start, u8 end,
 	struct resource *tmp = NULL;
 	struct pci_mmcfg_region *cfg;
 
+	guard(mutex)(&pci_resize_lock);
+
 	dev_dbg(dev, "%s(%04x [bus %02x-%02x])\n", __func__, seg, start, end);
 
 	if (!(pci_probe & PCI_PROBE_MMCONF) || pci_mmcfg_arch_init_failed)
@@ -1380,6 +1389,8 @@ int pci_mmconfig_delete(u16 seg, u8 start, u8 end)
 {
 	struct pci_mmcfg_region *cfg;
 
+	guard(mutex)(&pci_resize_lock);
+
 	mutex_lock(&pci_mmcfg_lock);
 	list_for_each_entry_rcu(cfg, &pci_mmcfg_list, list,
 				pci_mmcfg_lock_held())
diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index a9d111c8e..84c36256a 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -39,6 +39,13 @@
 
 DEFINE_MUTEX(pci_slot_mutex);
 
+/*
+ * Serialize BAR resize/rollback transactions with ECAM registration and
+ * removal.  ECAM can make the old BAR address invalid while it is
+ * temporarily released for a resize.
+ */
+DEFINE_MUTEX(pci_resize_lock);
+
 const char *pci_power_names[] = {
 	"error", "D0", "D1", "D2", "D3hot", "D3cold", "unknown",
 };
diff --git a/drivers/pci/rebar.c b/drivers/pci/rebar.c
index 5bbdc9470..994d01778 100644
--- a/drivers/pci/rebar.c
+++ b/drivers/pci/rebar.c
@@ -300,6 +300,8 @@ int pci_resize_resource(struct pci_dev *dev, int resno, int size,
 {
 	struct pci_host_bridge *host;
 
+	guard(mutex)(&pci_resize_lock);
+
 	/* Check if we must preserve the firmware's resource assignment */
 	host = pci_find_host_bridge(dev->bus);
 	if (host->preserve_config)
diff --git a/include/linux/pci.h b/include/linux/pci.h
index fdab350fe..020014420 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -1542,6 +1542,8 @@ int __must_check pci_assign_resource(struct pci_dev *dev, int i);
 int pci_release_resource(struct pci_dev *dev, int resno);
 
 /* Resizable BAR related routines */
+extern struct mutex pci_resize_lock;
+
 int pci_rebar_bytes_to_size(u64 bytes);
 resource_size_t pci_rebar_size_to_bytes(int size);
 u64 pci_rebar_get_possible_sizes(struct pci_dev *pdev, int bar);
-- 
2.56.1

