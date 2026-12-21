Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848609;
	b=gfdtjS3iN2g1lv0+EM1rXZqOv+12zb7PwVbC369Zzicua31EsLycS9AA+BjxhyPaEtfN
	 raGjO2HQR8htRQ2tJ+UAiKI4mFqdL5i1/L9qWew1y/gMzQIUzhkP3aX6o4NO2kvg6BPBp
	 QuAlC1Y2tdgZbgPNZ2traOBwrB3AV6c863A3UtjHLcx75kWEWqvMKZWe98o1Feu2cqnq9
	 icVwy3N8+102QQzMu1oXrazAnz9RnPjwu7EVT6mvBMY31B0JrY6TRm8QQIhY6DWMLyvAd
	 R0zni8fYSltoYrNZyI1K0haVjQeka5x9zOElJcDGerJVYvd11ui6hp8ucpSb6HRqQjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848609;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=LeAwxA7vq0EXpc7PFvbOMS2Vtk7armAHWkH7uf/CIZU=;
	b=ZhV2kbbylVntJPXLBxXGaC1YoGlpp/48c99wKG0GmgtwplPLSRoNXOdB8OY00DXF95iz
	 eiW0jgYRFm1UJS3AUp8WYJI6l2Zaop8Ke6ucfPBOKumjbucAw1YBBnzZoByBgMVRNSsIo
	 +6Is58XlEcK7J1W3Bmx1rXNyaRTsyiKRZg31nl93MXP7bu3r5RPsi68T6SFR6fMzJSBD3
	 KWk0uEWwXJ37FxiudoshLzdr85XS/g+KfREAvvLO/M2qnV3NWREiMLHArIcqKUnJJyc/4
	 mcl4Rf/mlwRdKQPuF1mSKzPmKs2XJTjzMlTPhNCedCslIgbnWsqw7N8o2gEDlwbUJrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=semi.ac.cn;
	spf=pass smtp.mailfrom=semi.ac.cn;
	arc=none smtp.remote-ip=159.226.251.21
Received: from cstnet.cn (smtp21.cstnet.cn [159.226.251.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D392606A31A;
	Mon, 21 Dec 2026 10:23:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D392606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=semi.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=semi.ac.cn
Received: from localhost.localdomain (unknown [159.226.228.94])
	by APP-01 (Coremail) with SMTP id qwCowADHUvIV_ihrEY19AA--.3576S2;
	Mon, 21 Dec 2026 18:23:23 +0800 (CST)
From: Gaobin Huang <huanggaobin23@semi.ac.cn>
To: bhelgaas@google.com,
	linux-pci@vger.kernel.org
Cc: tj@kernel.org,
	lukas@wunner.de,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] PCI/sysfs: Hold device reference across device_remove_file_self() in remove_store()
Date: Mon, 21 Dec 2026 18:23:06 +0800
Message-Id: <20261221102306.85428-1-huanggaobin23@semi.ac.cn>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:qwCowADHUvIV_ihrEY19AA--.3576S2
X-Coremail-Antispam: 1UD129KBjvJXoWxur47Jw1xtr43JF4rKr43GFg_yoW7Jw4DpF
	ZrJFyYgry8Gr17Wws7ZF48uFy5uws3X34rWr4xWwn29anrZFyaqFy5JFWj9ry5XFZ7KF43
	JF15tw1rXFWUJaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Ib7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJr0_GcWl84ACjcxK6I
	8E87Iv6xkF7I0E14v26rxl6s0DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18Mc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	c7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r4DMxAIw28IcxkI7VAKI48JMxC20s026x
	CaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_
	JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r
	1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_
	Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVWUJVW8Jb
	IYCTnIWIevJa73UjIFyTuYvjxUyUDXUUUUU
X-CM-SenderInfo: xkxd0wxjdruxrqstq2xhplhtffof0/1tbiBgIIDGso2L2LwgAAsv

Commit bc6caf02ccce ("pci: use device_remove_file_self() instead of
device_schedule_callback()") replaced device_schedule_callback() with
device_remove_file_self() in remove_store():

	if (val && device_remove_file_self(dev, attr))
		pci_stop_and_remove_bus_device_locked(to_pci_dev(dev));

Unlike device_schedule_callback(), which took an explicit kobject
reference before running asynchronously, device_remove_file_self()
breaks the kernfs active protection on the remove attribute without
holding a reference on @dev.

When remove_store() on a child PCI device races with concurrent
removal of an ancestor PCI bridge (e.g., concurrent writes to a parent
bridge's and child endpoint's sysfs remove attributes, or hot-unplug):

  1. The child remove_store() calls device_remove_file_self(),
     allowing device_del() on the child to proceed without waiting,
     and then blocks on pci_lock_rescan_remove().
  2. The ancestor removal holds pci_rescan_remove_lock, recursively
     runs pci_remove_bus_device() -> pci_destroy_dev() on the child,
     and drops the last reference via put_device(), freeing the child
     struct pci_dev synchronously.
  3. The child remove_store() acquires pci_rescan_remove_lock and
     passes the freed struct pci_dev to pci_stop_and_remove_bus_device():

	BUG: KASAN: slab-use-after-free in pci_stop_bus_device+0x1c/0xd0
	Read of size 8 at addr ffff88810530e018
	Call Trace:
	 pci_stop_bus_device+0x1c/0xd0
	 pci_stop_and_remove_bus_device+0x35/0x70
	 pci_stop_and_remove_bus_device_locked+0x1f/0x30
	 remove_store+0xf9/0x110
	Freed by task 117:
	 kfree+0x179/0x530
	 device_release+0x81/0x140
	 put_device+0x24/0x30
	 pci_remove_bus_device+0x1c1/0x1e0
	 pci_remove_bus_device+0x64/0x1e0
	 pci_stop_and_remove_bus_device_locked+0x1f/0x30
	 remove_store+0xf9/0x110

Take a pci_dev reference with pci_dev_get() before calling
device_remove_file_self() and release it with pci_dev_put() after
pci_stop_and_remove_bus_device_locked() returns, keeping the struct
pci_dev (and its pci_bus reference) alive until removal finishes.

Also return early in pci_stop_and_remove_bus_device() if
PCI_DEV_REMOVED is already set so a racing caller that loses the
pci_rescan_remove_lock does not issue spurious config-space accesses
in pci_stop_dev() -> pci_pme_active() against an already-removed
device.

Fixes: bc6caf02ccce ("pci: use device_remove_file_self() instead of device_schedule_callback()")
Cc: stable@vger.kernel.org
Signed-off-by: Gaobin Huang <huanggaobin23@semi.ac.cn>
---
Tooling note:
Surfaced during automated QEMU/KVM lifecycle testing.  An AI coding
assistant helped draft the initial analysis, patch, and changelog;
I reviewed all code changes and verified the fix under KASAN+LOCKDEP
in KVM.

 drivers/pci/pci-sysfs.c | 9 +++++++--
 drivers/pci/pci.h       | 5 +++++
 drivers/pci/remove.c    | 2 ++
 3 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/pci-sysfs.c b/drivers/pci/pci-sysfs.c
index 1f21856aa..a8323be85 100644
--- a/drivers/pci/pci-sysfs.c
+++ b/drivers/pci/pci-sysfs.c
@@ -515,13 +515,18 @@ static struct device_attribute dev_attr_dev_rescan = __ATTR(rescan, 0200, NULL,
 static ssize_t remove_store(struct device *dev, struct device_attribute *attr,
 			    const char *buf, size_t count)
 {
+	struct pci_dev *pdev = to_pci_dev(dev);
 	unsigned long val;
 
 	if (kstrtoul(buf, 0, &val) < 0)
 		return -EINVAL;
 
-	if (val && device_remove_file_self(dev, attr))
-		pci_stop_and_remove_bus_device_locked(to_pci_dev(dev));
+	if (val) {
+		pci_dev_get(pdev);
+		if (device_remove_file_self(dev, attr))
+			pci_stop_and_remove_bus_device_locked(pdev);
+		pci_dev_put(pdev);
+	}
 	return count;
 }
 static DEVICE_ATTR_IGNORE_LOCKDEP(remove, 0220, NULL,
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index ba3c3fddd..71f9eaa31 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -840,6 +840,11 @@ static inline bool pci_dev_test_and_set_removed(struct pci_dev *dev)
 	return test_and_set_bit(PCI_DEV_REMOVED, &dev->priv_flags);
 }
 
+static inline bool pci_dev_is_removed(const struct pci_dev *dev)
+{
+	return test_bit(PCI_DEV_REMOVED, &dev->priv_flags);
+}
+
 static inline void pci_dev_allow_binding(struct pci_dev *dev)
 {
 	set_bit(PCI_DEV_ALLOW_BINDING, &dev->priv_flags);
diff --git a/drivers/pci/remove.c b/drivers/pci/remove.c
index e711ac1d4..e61dee324 100644
--- a/drivers/pci/remove.c
+++ b/drivers/pci/remove.c
@@ -126,6 +126,8 @@ static void pci_remove_bus_device(struct pci_dev *dev)
 void pci_stop_and_remove_bus_device(struct pci_dev *dev)
 {
 	lockdep_assert_held(&pci_rescan_remove_lock);
+	if (pci_dev_is_removed(dev))
+		return;
 	pci_stop_bus_device(dev);
 	pci_remove_bus_device(dev);
 }

