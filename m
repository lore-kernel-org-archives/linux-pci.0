Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798093373;
	b=xJXGrvdBxsBjW6gbRsvoiFGXS7YJBHxXs8vDel9APwGN/i64GuUzO+Bm05cjkEPNUsk9
	 ibizpuplQ7uwr3JktI+M01vJ9qBtVU5RiSq3RTnIVUKcSFGfhmD5zL9k3Hg0tNF19ygQu
	 LIzxaiaeM3dq9zhwvWkt/WfSb/3foENG7S/EIFcx09jkJxC+O8elMzH/uQOWSU/CBBz2S
	 7yai9sZuAb3KHeikHQ91iClr88XeBUE8XbikzVdGVW6DGswrLUCrOOk4qrTpHC58D+B84
	 xABXDkJPGBVYncMutJoz58uyWXeMCoH1a+djxTJjNMAUoAc5kKs8YyN+jWlLsB5UcIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798093373;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=MMHYEvXKpwaEgWCF8dlpQpHUpP91dCP0FtJj0W4Y9Dc=;
	b=4xLju+WTwHsYQ4GTRg3+XrgJaPXfTGhgnUEhqmOqvQEWscZ+y6k8azhPVCIEQx9URCyE
	 JfwK9a0QE0ZWyIrMmUNIv6MwfLXYBNLb32/gMuZg58sHGqOa+3avcNt4QeENXQifML34F
	 iFCorofns3kApSOtAl7cmPmuJ1RK4kflz1dUlJM9gtCW/YQdOwjzTmkaKRWqydxHaa57h
	 bH6mt8FItkPbju+3bHNwMPNRqjtt08HSRggzTJgqG6bgpuUuc/nywg1xZcoqOqm0bfbF+
	 643Al/mO5qV3LCy2/tysbk8Zjw201Tf9FesGrnsTvHvEd9S6fz2i5xfUlne6+d9P5vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=semi.ac.cn;
	spf=pass smtp.mailfrom=semi.ac.cn;
	arc=none smtp.remote-ip=159.226.251.21
Received: from cstnet.cn (smtp21.cstnet.cn [159.226.251.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD20A606A33C;
	Thu, 24 Dec 2026 06:22:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD20A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=semi.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=semi.ac.cn
Received: from localhost.localdomain (unknown [159.226.228.11])
	by APP-01 (Coremail) with SMTP id qwCowACXXe0iuixrwBGyAA--.35532S2;
	Thu, 24 Dec 2026 14:22:33 +0800 (CST)
From: Gaobin Huang <huanggaobin23@semi.ac.cn>
To: bhelgaas@google.com,
	linux-pci@vger.kernel.org
Cc: ilpo.jarvinen@linux.intel.com,
	tj@kernel.org,
	lukas@wunner.de,
	krishna.chundru@oss.qualcomm.com,
	rathodpriyank@google.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] PCI/sysfs: Hold device reference across device_remove_file_self() in remove_store()
Date: Thu, 24 Dec 2026 14:22:23 +0800
Message-Id: <20261224062223.1727139-1-huanggaobin23@semi.ac.cn>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:qwCowACXXe0iuixrwBGyAA--.35532S2
X-Coremail-Antispam: 1UD129KBjvJXoW3Gr15GFy7Gw15KryDJFy8AFb_yoW7XF13pF
	ZrJFyYgrW8GryxWwsrZF48ZFy5Cws3X34rurWxWwn29anrZFyaqFy5JFWj9ry5XFZ7KF43
	JF15tw4rXFWUJaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9qb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4
	vEx4A2jsIEc7CjxVAFwI0_Cr1j6rxdM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r
	18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6r47MxAIw28IcxkI7VAKI48JMxC20s
	026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_
	JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14
	v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xva
	j40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVWUJV
	W8JbIYCTnIWIevJa73UjIFyTuYvjxUyFoXDUUUU
X-CM-SenderInfo: xkxd0wxjdruxrqstq2xhplhtffof0/1tbiCRQLDGssfdg9pAABsg

Commit bc6caf02ccce ("pci: use device_remove_file_self() instead of
device_schedule_callback()") replaced device_schedule_callback() with
device_remove_file_self() in remove_store().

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

Take a pci_dev reference before calling device_remove_file_self() and
release it after pci_stop_and_remove_bus_device_locked() returns,
keeping the struct pci_dev (and its pci_bus reference) alive until
removal finishes.

Also return early in pci_stop_and_remove_bus_device() if
PCI_DEV_REMOVED is already set so a racing caller that loses the
pci_rescan_remove_lock does not issue spurious config-space accesses
in pci_stop_dev() -> pci_pme_active() against an already-removed
device.

Fixes: bc6caf02ccce ("pci: use device_remove_file_self() instead of device_schedule_callback()")
Cc: stable@vger.kernel.org
Signed-off-by: Gaobin Huang <huanggaobin23@semi.ac.cn>
Reviewed-by: Priyank Rathod <rathodpriyank@google.com>
---
Changes since v1 [1]:
- Scoped pdev to the if (val) block in remove_store() and switched to
  __free(pci_dev_put) (Ilpo Järvinen).
- Trimmed the quoted diff lines and redundant pci_dev_get()/pci_dev_put()
  mentions from the commit message (Ilpo Järvinen).
- Added Priyank Rathod's Reviewed-by tag.

[1] https://lore.kernel.org/linux-pci/20261221102306.85428-1-huanggaobin23@semi.ac.cn/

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
index 1f21856aa..eecfcd334 100644
--- a/drivers/pci/pci-sysfs.c
+++ b/drivers/pci/pci-sysfs.c
@@ -520,8 +520,13 @@ static ssize_t remove_store(struct device *dev, struct device_attribute *attr,
 	if (kstrtoul(buf, 0, &val) < 0)
 		return -EINVAL;
 
-	if (val && device_remove_file_self(dev, attr))
-		pci_stop_and_remove_bus_device_locked(to_pci_dev(dev));
+	if (val) {
+		struct pci_dev *pdev __free(pci_dev_put) =
+			pci_dev_get(to_pci_dev(dev));
+
+		if (device_remove_file_self(dev, attr))
+			pci_stop_and_remove_bus_device_locked(pdev);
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
-- 
2.34.1

