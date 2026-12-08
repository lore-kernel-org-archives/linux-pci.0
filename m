Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701941;
	b=QNDzKUPAp71gUo36PA3SjtW04/ffX93ITkSVraIkiN7cdxI5f0gnMg5vg/fcqB/87h9W
	 Q03KODonhvB2jvL8JT9UgqrOy0l/vxmQaTheTnTaL4yvY89a7+bkJKAwJGIuQ2iWEOsh8
	 ml/RzFMUC/H5vhkOVIjpHC/3MyURUhawLjDMbkp035zxfCY4rWYCnlJ+hYEPTy1cZrH8d
	 k4nRqssRotgGgzCPWangOy2XQoGbXkRynucHxNL73YgvHhC13WvxzwMeHgwTQldQcIhVe
	 d840wjdASwBy8PLdBmhb4NGJ66n4HPzk3/qW130QeuUif87jojFodtwzEHaBpBcyIkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701941;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=9WMOeywPYheXx0a6iujOpch+glBKLvlVta4YlDChx2c=;
	b=dbGNBTz90TISZNwcOCBeMvTySvLax4u7k8yblgW8dPyVVHuEyRSxuCJywIsYR6ZFLuUT
	 +31l7z6uJaGLzmRLQOEUhq74WmdMc0WCUAM1CKGaJfUyPrq4qqzJ2yWJjh8l5bldR/Lez
	 P7VNgKqzR3v+lgnhK/ieSWxaRhNin8c2BuZcSb0jlAVhPrInmAPNI0bRCsuVP3TW6TJD9
	 NJUTRw+4OciHxMqH2VJkyLMSsEKOBMIWxnNmlRg0tOiPfMtbpQMA7E3h7pMeQcdsYc77L
	 rDlVJDID302S30dcIshI/lGZYqOPwa7HFa9qIsQmU7mDVeHIxN3DV/yAKNcCfwMA08A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QPP9gQ7T;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE4F606A6AA;
	Tue,  8 Dec 2026 03:52:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DE4F606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QPP9gQ7T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=9W
	MOeywPYheXx0a6iujOpch+glBKLvlVta4YlDChx2c=; b=QPP9gQ7TA5lrMnXBWr
	x7Jq35T/20JxpSl77UA0CjdPSFA42RKbZDhm/3xxWGcRItL8V5Ttu+G6CYGQJdo/
	eWiJJT5Nmq4IH2OBY/54aI7dnEbrr/ewf5wFxkYbefPz4wxL5kzbyVLn+d4biBP+
	CVOA+PGWjPiBbsxI7P7WrcQms=
Received: from SYPC (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgB3Q3XVfhdrw85VKg--.31753S4;
	Tue, 08 Dec 2026 11:51:51 +0800 (CST)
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
Subject: [PATCH v3 13/13] PCI: Serialize ECAM registration with BAR resize
Date: Tue,  8 Dec 2026 11:51:28 +0800
Message-ID: <20261208035128.2801816-3-hsyysy@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208035128.2801816-1-hsyysy@163.com>
References: <20261208035054.2801415-1-hsyysy@163.com>
 <20261208035128.2801816-1-hsyysy@163.com>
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
X-CM-TRANSID:PygvCgB3Q3XVfhdrw85VKg--.31753S4
X-Coremail-Antispam: 1Uf129KBjvJXoWxXrWxXrW8Ar4kJF4DCr13XFb_yoW5ur1fpF
	ZxZw1UKr18Wwn0qrsIvF48ur4fu3Z2gFy5GrWxKwnxZFnFyas2qr1Yya4j9F13XrWDArWa
	qr4q93yDWF1DJaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U_PEhUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7Rh2qmsXftjVpAAA3C

BAR resize temporarily releases the resources that share a bridge window
and restores them if the operation fails.  If an ECAM region is
registered during that window, restoring a BAR that now overlaps ECAM is
rejected, and the driver may re-enable memory decoding to the stale
hardware BAR address.

Add pci_resize_lock and hold it across the whole resize/rollback
transaction.  pci_mmconfig_insert() and pci_mmconfig_delete() take the
same lock before pci_mmcfg_lock, so ECAM cannot appear or disappear while
a resize is in progress.

This covers every caller of the public pci_resize_resource() (sysfs, xe,
i915 and amdgpu), not just the sysfs path.

Signed-off-by: Yang Siyuan <hsyysy@163.com>
---
 arch/x86/pci/mmconfig-shared.c | 4 ++++
 drivers/pci/pci.c              | 7 +++++++
 drivers/pci/rebar.c            | 2 ++
 include/linux/pci.h            | 2 ++
 4 files changed, 15 insertions(+)

diff --git a/arch/x86/pci/mmconfig-shared.c b/arch/x86/pci/mmconfig-shared.c
index e1ed41fb0..123bc314e 100644
--- a/arch/x86/pci/mmconfig-shared.c
+++ b/arch/x86/pci/mmconfig-shared.c
@@ -1179,6 +1179,8 @@ int pci_mmconfig_insert(struct device *dev, u16 seg, u8 start, u8 end,
 	struct resource *tmp = NULL;
 	struct pci_mmcfg_region *cfg;
 
+	guard(mutex)(&pci_resize_lock);
+
 	dev_dbg(dev, "%s(%04x [bus %02x-%02x])\n", __func__, seg, start, end);
 
 	if (!(pci_probe & PCI_PROBE_MMCONF) || pci_mmcfg_arch_init_failed)
@@ -1259,6 +1261,8 @@ int pci_mmconfig_delete(u16 seg, u8 start, u8 end)
 {
 	struct pci_mmcfg_region *cfg;
 
+	guard(mutex)(&pci_resize_lock);
+
 	mutex_lock(&pci_mmcfg_lock);
 	list_for_each_entry_rcu(cfg, &pci_mmcfg_list, list,
 				pci_mmcfg_lock_held())
diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 0a40d4a71..4cf7f9b8e 100644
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
index 5a31bbb54..718c7bfbb 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -1530,6 +1530,8 @@ int __must_check pci_assign_resource(struct pci_dev *dev, int i);
 int pci_release_resource(struct pci_dev *dev, int resno);
 
 /* Resizable BAR related routines */
+extern struct mutex pci_resize_lock;
+
 int pci_rebar_bytes_to_size(u64 bytes);
 resource_size_t pci_rebar_size_to_bytes(int size);
 u64 pci_rebar_get_possible_sizes(struct pci_dev *pdev, int bar);
-- 
2.56.1

