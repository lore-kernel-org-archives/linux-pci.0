Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798744744;
	b=Ah1VI1QBT1R8AIncWpyEgTX0AppQOrHDdCVKuz47uIMO4kY4CuJpDC0k2pF+P1FvZP5o
	 tT/qKEn364BRz2XTpK/ZRcL1LZRVON5pz5v8BISb+Ah5LJ/29eTCtFXiPV9xHH5iRmOSd
	 nVbHv+GvfbjiFHqdrAX7rPAatvJxiMDIxwZla/M88ZVJIgGZdSGVlj7XUi4xciaznhMic
	 106Q2UNyE3pFErDcqgrs3/vvduuXa2qfo3flCaI0v5gZ6zHDVZhPAITZfufD1xWASianG
	 NpiBR8Jy9fJ8NwaBGIL05bfb4uGccDMy4J7NEIsP2PM0peybnRQGswefrjm0tl/JabA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798744744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=VTnguWvgytB/lzPiiGzbaonZ0FSJr+wjPQH5gPzxBPU=;
	b=ZMonBmf0liCkFjq1V54uB43r0tOo5kDT0lwCR89Hq1IBtmU6x/+Z+H7TAmOROgyK4E5z
	 Jp/e+aTPc+iOmBf8GkNEteHqx0OyJcuEluwdHLhUj1odNdW1dHRCJgqET0X79TVsXFJ9M
	 NtZ58dvRETvv4szm5RpPz4e5LzdKwjYuDcoeLrBtkoy8Iy7se4nfY63oRTbOTFyJ/T+0j
	 A2H+cqNUrk4+icPsZ22HP5j++zejc4udrGbz3H23ur7DMGOgtfSH7qkP9bP8q2TEPYOgE
	 aShConrgLXv8/FwVb08Qt4U2XBuSIY9CdPSJ3FeQer3s3np06GF9piFkQ5SRm5HKQnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="dN/MoY/X";
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2A49606A692
	for <linux-pci@vger.kernel.org>; Thu, 31 Dec 2026 19:19:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2A49606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dN/MoY/X
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bc7656575bso4841257a91.1
        for <linux-pci@vger.kernel.org>; Thu, 31 Dec 2026 11:19:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798744743; x=1799349543; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VTnguWvgytB/lzPiiGzbaonZ0FSJr+wjPQH5gPzxBPU=;
        b=dN/MoY/XxKOIY7H7BsX5SmWCZTA+K4mezSApVtegdQqPLb18VZrQKL91hTpNyq47Qb
         zTB1tnEIEDgEwAiY5MarIAI1SRA3esw0lVjGscQ5/WJQgUWQQSP+GhS5HX1p/9a5mXtv
         wrgFLAZlAL6wVPzn1gYYbx2SMZhAL6CAiPIVY98srWgQoLnNhbjWae19DeRyaldgp9wm
         bn2DmXj+xqDqSiurN51ZcpYCi6xe5VgLgwU6l2Pbc/iKxtVphWvHPsaE6sBsO82b1z0G
         gDFlzf4Xf8YpD1cSFJ1XsQLxahKhRtUhfCBMJBWyOgOEB8vRycs7OTeNWxiOqJKys1q/
         asfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798744743; x=1799349543;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VTnguWvgytB/lzPiiGzbaonZ0FSJr+wjPQH5gPzxBPU=;
        b=1+AE5hbja6EtaHZAKTE0SvgGF0DsWdNkMOqUdAyvc8FqrYlpux5LciUIaRmbepXppB
         JRBWoxUswF9UhD0EduVjcDbmVK0xpdK8/JsLU4UdtxfsXp1DY66q17/XuWc0whXwEFrt
         6idUcOEkS24noVUkk6bHJW0hZVBz96a0ZOkJSzIGLLJatw7Q1BxUop1fVjzJCrjntQAq
         aZSB4zt07X2ra0mzHze/c8b+24KMLe5keX8KoOrO9tqLzpilcUICAWiaM4wH5n8fyp6s
         SvSBJr0WgpidABs+rvHy1yTjVmyt6ZewZHzjDUavPEanN+WXalAgZHUWaK6aV0sTxpBH
         jpAg==
X-Forwarded-Encrypted: i=1; AL+hErEJ2OBWAaMTsn8bsHUL5rFgazebpJNU6jkoHBhJxa+Br3wDzoGIkCQ1wVUnl8EVrXMIrr/folNrG1k=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9qBDb2CbYDErhGV3uJKy2l6hUYDhEOb+JW5RuNqpcCGaUnWwg
	fs6GsCMD5g98wRrbPwY3474WWbCVZTbYxcTmMDdB8ZpdwWq5grh0DNKX8Mv/WkcwjST/CwSSX9b
	PjDeMg5nNPWWT8oQhc1hcuC8siRtWVHFz4g==
X-Received: from pjbin17.prod.google.com ([2002:a17:90b:4391:b0:3b4:c0b:389d])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:52d0:b0:3bb:72b1:2445 with SMTP id 98e67ed59e1d1-3bbbb7d61demr24404471a91.46.1798744742647;
 Thu, 31 Dec 2026 11:19:02 -0800 (PST)
Date: Thu, 31 Dec 2026 19:19:02 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261231191901.396714-2-rathodpriyank@google.com>
Subject: [PATCH] PCI/AER: Expose AER mask and severity registers in sysfs
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: "=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Lukas Wunner <lukas@wunner.de>, 
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, 
	Sourabh Jain <sourabhjain@linux.ibm.com>, "Oliver O'Halloran" <oohall@gmail.com>, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The AER Uncorrectable Error Mask, Uncorrectable Error Severity, and
Correctable Error Mask registers (PCIe r7.0, sec 7.8.4.3, 7.8.4.4, 7.8.4.6)
can currently only be inspected with setpci.

Add admin-only read-only uncorrectable_mask, uncorrectable_severity, and
correctable_mask attributes to /sys/bus/pci/devices/<dev>/aer/ for devices
with an AER Capability, along with their ABI documentation.  Reads follow
existing PCI config sysfs readers using pci_config_pm_runtime_get() and
pci_user_read_config_dword(), failing with -EACCES in D3cold and -ENODEV
after a surprise removal.

Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
Standalone patch on pci/next (82b2a2eebcde); has no dependency on the
saved-state serialization series and applies cleanly alongside it.

Testing:
  - Verified standalone build and boot in QEMU q35 (lockdep enabled) on
    pci/next (82b2a2eebcde): attributes appear with mode 0400 on
    AER-capable devices, return hardware register values, and reject
    writes with zero dmesg or lockdep splats.
  - Verified W=1 C=2 KCFLAGS="-Werror", get_abi.py validate,
    checkpatch.pl --strict, and Kconfig matrix (CONFIG_PCIEAER=n,
    CONFIG_PM=n, CONFIG_PCI_IOV=n, CONFIG_PCI=n).
 .../ABI/testing/sysfs-bus-pci-devices-aer     | 17 +++++
 drivers/pci/pcie/aer.c                        | 72 ++++++++++++++++++-
 2 files changed, 88 insertions(+), 1 deletion(-)

diff --git a/Documentation/ABI/testing/sysfs-bus-pci-devices-aer b/Documentation/ABI/testing/sysfs-bus-pci-devices-aer
index 1d7d91a564c1..ae6b7eddae12 100644
--- a/Documentation/ABI/testing/sysfs-bus-pci-devices-aer
+++ b/Documentation/ABI/testing/sysfs-bus-pci-devices-aer
@@ -178,3 +178,20 @@ Description:	Ratelimit burst for non-fatal uncorrectable error logs.
 
 		Writing 0, or any negative value, suppresses all logs
 		unless the interval attribute is also 0.
+
+PCIe AER register configuration
+-------------------------------
+
+These attributes show up under PCIe devices that have an AER Capability.
+
+What:		/sys/bus/pci/devices/<dev>/aer/uncorrectable_mask
+What:		/sys/bus/pci/devices/<dev>/aer/uncorrectable_severity
+What:		/sys/bus/pci/devices/<dev>/aer/correctable_mask
+Date:		December 2026
+KernelVersion:	7.5.0
+Contact:	linux-pci@vger.kernel.org
+Description:	Read the AER Uncorrectable Error Mask, Uncorrectable Error
+		Severity, and Correctable Error Mask registers (PCIe r7.0,
+		sec 7.8.4.3, 7.8.4.4, 7.8.4.6) as hexadecimal values.
+		Visible on devices with an AER Capability; reading requires
+		CAP_SYS_ADMIN.
diff --git a/drivers/pci/pcie/aer.c b/drivers/pci/pcie/aer.c
index b657055772f9..1afcd98c290c 100644
--- a/drivers/pci/pcie/aer.c
+++ b/drivers/pci/pcie/aer.c
@@ -16,6 +16,7 @@
 #define dev_fmt pr_fmt
 
 #include <linux/bitops.h>
+#include <linux/capability.h>
 #include <linux/cper.h>
 #include <linux/dev_printk.h>
 #include <linux/pci.h>
@@ -781,11 +782,63 @@ const struct attribute_group aer_stats_attr_group = {
 aer_ratelimit_attrs(correctable)
 aer_ratelimit_attrs(nonfatal)
 
+static int aer_config_read(struct pci_dev *pdev, int reg, u32 *val)
+{
+	int ret;
+
+	if (!capable(CAP_SYS_ADMIN))
+		return -EPERM;
+
+	if (!pdev->aer_cap || pci_dev_is_disconnected(pdev))
+		return -ENODEV;
+
+	pci_config_pm_runtime_get(pdev);
+	if (pci_dev_is_disconnected(pdev))
+		ret = -ENODEV;
+	else if (pdev->current_state == PCI_D3cold)
+		ret = -EACCES;
+	else
+		ret = pci_user_read_config_dword(pdev, pdev->aer_cap + reg,
+						 val);
+	pci_config_pm_runtime_put(pdev);
+	if (!ret && PCI_POSSIBLE_ERROR(*val))
+		return -ENODEV;
+
+	return ret;
+}
+
+static ssize_t aer_reg_show(struct device *dev, int reg, char *buf)
+{
+	u32 val;
+	int ret;
+
+	ret = aer_config_read(to_pci_dev(dev), reg, &val);
+	if (ret)
+		return ret;
+
+	return sysfs_emit(buf, "0x%08x\n", val);
+}
+
+#define AER_REG_ATTR(name, reg)						\
+static ssize_t name##_show(struct device *dev,				\
+			   struct device_attribute *attr, char *buf)	\
+{									\
+	return aer_reg_show(dev, PCI_ERR_##reg, buf);			\
+}									\
+static DEVICE_ATTR_ADMIN_RO(name)
+
+AER_REG_ATTR(uncorrectable_mask, UNCOR_MASK);
+AER_REG_ATTR(uncorrectable_severity, UNCOR_SEVER);
+AER_REG_ATTR(correctable_mask, COR_MASK);
+
 static struct attribute *aer_attrs[] = {
 	&dev_attr_correctable_ratelimit_interval_ms.attr,
 	&dev_attr_correctable_ratelimit_burst.attr,
 	&dev_attr_nonfatal_ratelimit_interval_ms.attr,
 	&dev_attr_nonfatal_ratelimit_burst.attr,
+	&dev_attr_uncorrectable_mask.attr,
+	&dev_attr_uncorrectable_severity.attr,
+	&dev_attr_correctable_mask.attr,
 	NULL
 };
 
@@ -796,7 +849,24 @@ static bool aer_group_visible(struct kobject *kobj)
 	return !!pdev->aer_info;
 }
 
-DEFINE_SIMPLE_SYSFS_GROUP_VISIBLE(aer);
+static umode_t aer_attr_visible(struct kobject *kobj,
+				struct attribute *a, int n)
+{
+	struct pci_dev *pdev = to_pci_dev(kobj_to_dev(kobj));
+
+	if (a == &dev_attr_correctable_ratelimit_interval_ms.attr ||
+	    a == &dev_attr_correctable_ratelimit_burst.attr ||
+	    a == &dev_attr_nonfatal_ratelimit_interval_ms.attr ||
+	    a == &dev_attr_nonfatal_ratelimit_burst.attr)
+		return a->mode;
+
+	if (!pdev->aer_cap)
+		return 0;
+
+	return a->mode;
+}
+
+DEFINE_SYSFS_GROUP_VISIBLE(aer);
 
 const struct attribute_group aer_attr_group = {
 	.name = "aer",

base-commit: 82b2a2eebcde98efd5791b269cb9b037b57da4f9
-- 
2.98.0.rc2.307.g244b56dba8-goog

