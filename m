Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273030;
	b=ofQ1cae0RrI9vrRR6SypSZ5Wc4ZSiG/2QIxPkowpqIVh7CgejDT5r/smJn7ero37Dgz/
	 YadhlnFsiZCBo12Neqk1zG3iczVcnKcORYNBH0fylKSlb1rDFivNMn19Tynrm+1ZkfNBY
	 aGO48ORNjW6bnUE31vZhmOseT4FPb0WO+L0ieZDhwCYe9E/PXgP0UvfCCVe+qFZrIUfYz
	 VWZOQjuQaNX593AZBPMsT2y6KE/nUo94SyFna9J78BnkQMuJTyoACwte+ywBg75eMzGiZ
	 1A2ITbsk0PA6PZokw3bQCco/Xjfe//OcHe/ivCJdkOWz4j1QDUMEDH6rWfPZPxtEDhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=aIeOHlFMplWqnefWx5EcWdSi9E9IwF1uYtQkaJ7L9bg=;
	b=0JOr0/oYLOKdskWkce4h90mtZyLMuF9isHSpwzT2p5gmT7I0aO1ZLpuK2ekltuLk63Gz
	 x6c1v+43Tbs63tV4ds+RSZCg/TDcsn/VhDaHEpYHC1qO9vxvWCAT1gIKMie8S0ig5XkQR
	 EyuAD1JLz6lZ80cGhKZtL9SglFa/BbMJYURkvaXZwiRYgAOXv8y6C4z/sy6xtUCQRncvc
	 ChwI/7W0APyNS6p32kjzBnU2jrUVpzVqAOk71AjbgwciVAT3NK8U7/Tx7zVQ3c1Lytpc3
	 at83A2Qqnm9MpqJcob69jNAdZ6QuRo0C/OZzkPEmEOA+vJrKVARt93NO44wylOCGzNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="MM1t3v/Q";
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E01B760A5BC0
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 18:30:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E01B760A5BC0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MM1t3v/Q
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8632a144987so3286784a34.2
        for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 10:30:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273029; x=1797877829; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aIeOHlFMplWqnefWx5EcWdSi9E9IwF1uYtQkaJ7L9bg=;
        b=MM1t3v/QuqmTPRQqRDLk71srlidUJ+euTVuK55eZcszr5rELyxL4q+vFVMVjWVIQxQ
         OXuU43PPR+RpB9uriaxdjFMUWN3ta8mAGvrbHrnnD0/O6OzOofUdR7r5yL0mmh3CdtoZ
         Qrs5SVyMKZrswfA68/+9fpIa8WCGQ/iyL1Vb8KL0a3zYucjomk0U9Ny4PCN/A9H7SZE9
         hVawqMfMtTC27Mx0MQ94y2/z2+YbL85D/ZfAS7wAI9TG7aP2GflkifUVrpC3h4tpyFsS
         xPybuIRmAbTFIhklZJa4a+pkKiot7R0DQ9lEdJE/fNJt7bjiT7893AmXKNyCF+gBup+V
         m9+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273029; x=1797877829;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aIeOHlFMplWqnefWx5EcWdSi9E9IwF1uYtQkaJ7L9bg=;
        b=YkSqd7tM2nlFTC7iprjrCKN1tAc8shthLcXDDwABD4jrdwgAxAZk+RqEh9xz3XNrSR
         2WO2Ul/xlMBIejhGysbjDbnHSDMOSX6yrZfpMIW47GFBa3oXJzzHGdJWyLyQvaEDtwkO
         CLCAKzmveypJAhqhs/9M+3HDkUf2WzBuO8ZbQm76fUOm+I+GNpMrQbSb0rbXKE2fYh4w
         Bb/xqeZVoPxbdzfnzeUcysP3YrYy01FnLk1kOchDGjoUSAmX3NaLeD03gh7Hp+BJaZ4u
         Ro7YjZ2Qn1UgSmELaJDy4oG0V7c56WNS9POflKbOXJTWFx3+gokailNea91Vv+iPJMfS
         rpQg==
X-Forwarded-Encrypted: i=1; AL+hErEA+V0gxAUwgfQv4mpEdbuHipeOHr+5vmJNSoPwc/vMOXZPNHRBI5v5zD26pvxKLqnJvtZumZoYuXY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tqYMdesssYP/o/14J0m6wV43pn7aYIjqyuMHwVbfR2KZ2jaoN
	vPxrvQ5Dr+QkpiFlTIIqujyfyxthbm3ja+zay9/Jv3uX/2N68HhPckKCe59KV4VnyMBPQmtwOI7
	OJuZ3f2UcjcmHpw==
X-Received: from ilmx15.prod.google.com ([2002:a92:de0f:0:b0:53c:2374:b4f7])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:c0d9:20b0:71c:81f7:44ae with SMTP id 006d021491bc7-71c81f748a3mr660943eaf.36.1797273028554;
 Mon, 14 Dec 2026 10:30:28 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:29 +0000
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
Message-ID: <20261214182938.3188494-11-dmatlack@google.com>
Subject: [PATCH v2 10/18] selftests/liveupdate: Add a test driver for PCI Live Update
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

Add luo_pci_test_driver.ko, a test-only PCI driver that the PCI Live
Update selftests use to preserve PCI devices. The driver has no ID
table, so it only binds to devices whose driver_override is set to
luo_pci_test_driver, and hands out a file for each of its devices
through /dev/luo_pci_test_driver. Userspace can preserve these files in
a Live Update session, and the driver's Live Update file handler then
preserves, unpreserves, retrieves and finishes the device with the PCI
Live Update APIs. Other than enabling the device and bus mastering, the
driver leaves the device alone, so that tests can check how the PCI core
treats it.

The driver lives in modules/, a directory for the kernel modules used
by the Live Update selftests, which the selftests build through
TEST_GEN_MODS_DIR.

Add the driver, and tools/testing/selftests/liveupdate/pci/ where its
interface header lives, to the PCI LIVE UPDATE entry in MAINTAINERS.

Signed-off-by: David Matlack <dmatlack@google.com>
Acked-by: Pasha Tatashin <tatashin@kernel.org>
---
 MAINTAINERS                                   |   2 +
 tools/testing/selftests/liveupdate/.gitignore |   3 +
 tools/testing/selftests/liveupdate/Makefile   |   2 +
 .../selftests/liveupdate/modules/Makefile     |  20 ++
 .../liveupdate/modules/luo_pci_test_driver.c  | 278 ++++++++++++++++++
 .../liveupdate/pci/luo_pci_test_driver.h      |  53 ++++
 6 files changed, 358 insertions(+)
 create mode 100644 tools/testing/selftests/liveupdate/modules/Makefile
 create mode 100644 tools/testing/selftests/liveupdate/modules/luo_pci_test_driver.c
 create mode 100644 tools/testing/selftests/liveupdate/pci/luo_pci_test_driver.h

diff --git a/MAINTAINERS b/MAINTAINERS
index bbd8d7748bd7..6d4a175d1571 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -21643,6 +21643,8 @@ F:	drivers/pci/liveupdate.c
 F:	drivers/pci/liveupdate.h
 F:	include/linux/kho/abi/pci.h
 F:	include/linux/pci_liveupdate.h
+F:	tools/testing/selftests/liveupdate/modules/luo_pci_test_driver.c
+F:	tools/testing/selftests/liveupdate/pci/
 
 PCI MSI DRIVER FOR ALTERA MSI IP
 L:	linux-pci@vger.kernel.org
diff --git a/tools/testing/selftests/liveupdate/.gitignore b/tools/testing/selftests/liveupdate/.gitignore
index 47c670bf532b..9bf744e4f138 100644
--- a/tools/testing/selftests/liveupdate/.gitignore
+++ b/tools/testing/selftests/liveupdate/.gitignore
@@ -9,3 +9,6 @@
 !config
 !config.*
 !Makefile
+
+# Generated by kbuild when building modules/ in place
+*.mod.c
diff --git a/tools/testing/selftests/liveupdate/Makefile b/tools/testing/selftests/liveupdate/Makefile
index 98982cd236a4..82e7ea3f9314 100644
--- a/tools/testing/selftests/liveupdate/Makefile
+++ b/tools/testing/selftests/liveupdate/Makefile
@@ -16,6 +16,8 @@ TEST_GEN_PROGS_EXTENDED += luo_stress_files
 
 TEST_FILES += do_kexec.sh
 
+TEST_GEN_MODS_DIR := modules
+
 include ../lib.mk
 include lib/libliveupdate.mk
 
diff --git a/tools/testing/selftests/liveupdate/modules/Makefile b/tools/testing/selftests/liveupdate/modules/Makefile
new file mode 100644
index 000000000000..6efbbd21ecc5
--- /dev/null
+++ b/tools/testing/selftests/liveupdate/modules/Makefile
@@ -0,0 +1,20 @@
+# SPDX-License-Identifier: GPL-2.0
+#
+# Kernel modules used by the Live Update selftests.
+
+TESTMODS_DIR := $(realpath $(dir $(abspath $(lastword $(MAKEFILE_LIST)))))
+KDIR ?= /lib/modules/$(shell uname -r)/build
+
+obj-m += luo_pci_test_driver.o
+
+# Ensure that KDIR exists, otherwise skip the compilation
+modules:
+ifneq ("$(wildcard $(KDIR))", "")
+	$(Q)$(MAKE) -C $(KDIR) modules M=$(TESTMODS_DIR)
+endif
+
+# Ensure that KDIR exists, otherwise skip the clean target
+clean:
+ifneq ("$(wildcard $(KDIR))", "")
+	$(Q)$(MAKE) -C $(KDIR) clean M=$(TESTMODS_DIR)
+endif
diff --git a/tools/testing/selftests/liveupdate/modules/luo_pci_test_driver.c b/tools/testing/selftests/liveupdate/modules/luo_pci_test_driver.c
new file mode 100644
index 000000000000..6a7f57853598
--- /dev/null
+++ b/tools/testing/selftests/liveupdate/modules/luo_pci_test_driver.c
@@ -0,0 +1,278 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Test-only PCI driver for the PCI Live Update selftests.
+ *
+ * Binds to the devices that userspace points at it with driver_override, and
+ * lets userspace preserve them across a Live Update. It has no ID table, so it
+ * never claims a device by itself. Userspace gets a file for a bound device
+ * from the /dev/luo_pci_test_driver misc device, and preserves that file in a
+ * Live Update session. Other than enabling the device and bus mastering, the
+ * driver leaves the device alone so that the selftests can check how the PCI
+ * core treats it.
+ *
+ * Copyright (c) 2026, Google LLC.
+ * David Matlack <dmatlack@google.com>
+ */
+#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
+
+#include <linux/anon_inodes.h>
+#include <linux/fs.h>
+#include <linux/liveupdate.h>
+#include <linux/miscdevice.h>
+#include <linux/module.h>
+#include <linux/pci.h>
+#include <linux/pci_liveupdate.h>
+#include <linux/uaccess.h>
+
+#include "../pci/luo_pci_test_driver.h"
+
+#define LUPT_FILE_NAME "[luo_pci_test_driver]"
+
+struct lupt_device {
+	bool incoming_at_probe;
+};
+
+static struct pci_driver lupt_driver;
+
+/* Returns a reference to a device bound to this driver, or NULL. */
+static struct pci_dev *lupt_get_bound_device(u32 domain, u16 bdf)
+{
+	struct pci_dev *pdev;
+
+	pdev = pci_get_domain_bus_and_slot(domain, PCI_BUS_NUM(bdf),
+					   bdf & 0xff);
+	if (!pdev)
+		return NULL;
+
+	if (READ_ONCE(pdev->driver) != &lupt_driver) {
+		pci_dev_put(pdev);
+		return NULL;
+	}
+
+	return pdev;
+}
+
+static long lupt_device_ioctl(struct file *file, unsigned int cmd,
+			      unsigned long arg)
+{
+	struct luo_pci_test_device dev = {};
+	struct pci_dev *pdev = file->private_data;
+	struct lupt_device *ldev;
+
+	if (cmd != LUO_PCI_TEST_GET_STATUS)
+		return -ENOTTY;
+
+	dev.domain = pci_domain_nr(pdev->bus);
+	dev.bdf = pci_dev_id(pdev);
+
+	device_lock(&pdev->dev);
+	if (pdev->driver == &lupt_driver) {
+		ldev = pci_get_drvdata(pdev);
+		if (ldev->incoming_at_probe)
+			dev.flags |= LUO_PCI_TEST_INCOMING_AT_PROBE;
+	}
+	device_unlock(&pdev->dev);
+
+	if (pci_liveupdate_is_incoming(pdev))
+		dev.flags |= LUO_PCI_TEST_INCOMING;
+
+	if (copy_to_user((void __user *)arg, &dev, sizeof(dev)))
+		return -EFAULT;
+
+	return 0;
+}
+
+static int lupt_device_release(struct inode *inode, struct file *file)
+{
+	pci_dev_put(file->private_data);
+	return 0;
+}
+
+static const struct file_operations lupt_device_fops = {
+	.owner = THIS_MODULE,
+	.unlocked_ioctl = lupt_device_ioctl,
+	.release = lupt_device_release,
+};
+
+static long lupt_ctl_ioctl(struct file *file, unsigned int cmd,
+			   unsigned long arg)
+{
+	struct luo_pci_test_device dev;
+	struct pci_dev *pdev;
+	int fd;
+
+	if (cmd != LUO_PCI_TEST_GET_DEVICE_FD)
+		return -ENOTTY;
+
+	if (copy_from_user(&dev, (void __user *)arg, sizeof(dev)))
+		return -EFAULT;
+
+	pdev = lupt_get_bound_device(dev.domain, dev.bdf);
+	if (!pdev)
+		return -ENODEV;
+
+	/* On success, releasing the file drops the reference to pdev. */
+	fd = anon_inode_getfd(LUPT_FILE_NAME, &lupt_device_fops, pdev,
+			      O_RDWR | O_CLOEXEC);
+	if (fd < 0)
+		pci_dev_put(pdev);
+
+	return fd;
+}
+
+static const struct file_operations lupt_ctl_fops = {
+	.owner = THIS_MODULE,
+	.unlocked_ioctl = lupt_ctl_ioctl,
+};
+
+static struct miscdevice lupt_miscdev = {
+	.minor = MISC_DYNAMIC_MINOR,
+	.name = "luo_pci_test_driver",
+	.fops = &lupt_ctl_fops,
+};
+
+static bool lupt_can_preserve(struct liveupdate_file_handler *handler,
+			      struct file *file)
+{
+	return file->f_op == &lupt_device_fops;
+}
+
+static int lupt_preserve(struct liveupdate_file_op_args *args)
+{
+	struct pci_dev *pdev = args->file->private_data;
+	int ret;
+
+	ret = pci_liveupdate_preserve(pdev);
+	if (ret)
+		return ret;
+
+	args->serialized_data = (u64)pci_domain_nr(pdev->bus) << 16 |
+				pci_dev_id(pdev);
+	return 0;
+}
+
+static void lupt_unpreserve(struct liveupdate_file_op_args *args)
+{
+	pci_liveupdate_unpreserve(args->file->private_data);
+}
+
+static int lupt_retrieve(struct liveupdate_file_op_args *args)
+{
+	u32 domain = args->serialized_data >> 16;
+	u16 bdf = args->serialized_data & 0xffff;
+	struct pci_dev *pdev;
+	struct file *file;
+
+	/* The device must be bound to this driver before it is retrieved. */
+	pdev = lupt_get_bound_device(domain, bdf);
+	if (!pdev)
+		return -ENODEV;
+
+	file = anon_inode_getfile(LUPT_FILE_NAME, &lupt_device_fops, pdev,
+				  O_RDWR);
+	if (IS_ERR(file)) {
+		pci_dev_put(pdev);
+		return PTR_ERR(file);
+	}
+
+	args->file = file;
+	return 0;
+}
+
+static bool lupt_can_finish(struct liveupdate_file_op_args *args)
+{
+	return args->retrieve_status > 0;
+}
+
+static void lupt_finish(struct liveupdate_file_op_args *args)
+{
+	pci_liveupdate_finish(args->file->private_data);
+}
+
+static const struct liveupdate_file_ops lupt_file_ops = {
+	.can_preserve = lupt_can_preserve,
+	.preserve = lupt_preserve,
+	.unpreserve = lupt_unpreserve,
+	.retrieve = lupt_retrieve,
+	.can_finish = lupt_can_finish,
+	.finish = lupt_finish,
+	.owner = THIS_MODULE,
+};
+
+static struct liveupdate_file_handler lupt_fh = {
+	.ops = &lupt_file_ops,
+	.compatible = "luo-pci-test-driver-v1",
+};
+
+static int lupt_probe(struct pci_dev *pdev, const struct pci_device_id *id)
+{
+	struct lupt_device *ldev;
+	int ret;
+
+	ldev = devm_kzalloc(&pdev->dev, sizeof(*ldev), GFP_KERNEL);
+	if (!ldev)
+		return -ENOMEM;
+
+	ldev->incoming_at_probe = pci_liveupdate_is_incoming(pdev);
+
+	ret = pcim_enable_device(pdev);
+	if (ret)
+		return ret;
+
+	pci_set_master(pdev);
+	pci_set_drvdata(pdev, ldev);
+
+	pci_info(pdev, "Bound to %s device\n",
+		 ldev->incoming_at_probe ? "incoming-preserved" :
+					   "non-preserved");
+	return 0;
+}
+
+static struct pci_driver lupt_driver = {
+	.name = LUO_PCI_TEST_DRIVER,
+	.probe = lupt_probe,
+};
+
+static int __init lupt_init(void)
+{
+	int ret;
+
+	ret = liveupdate_register_file_handler(&lupt_fh);
+	if (ret)
+		return ret;
+
+	ret = pci_liveupdate_register_flb(&lupt_fh);
+	if (ret)
+		goto err_unregister_fh;
+
+	ret = misc_register(&lupt_miscdev);
+	if (ret)
+		goto err_unregister_flb;
+
+	ret = pci_register_driver(&lupt_driver);
+	if (ret)
+		goto err_deregister_misc;
+
+	return 0;
+
+err_deregister_misc:
+	misc_deregister(&lupt_miscdev);
+err_unregister_flb:
+	pci_liveupdate_unregister_flb(&lupt_fh);
+err_unregister_fh:
+	liveupdate_unregister_file_handler(&lupt_fh);
+	return ret;
+}
+module_init(lupt_init);
+
+static void __exit lupt_exit(void)
+{
+	pci_unregister_driver(&lupt_driver);
+	misc_deregister(&lupt_miscdev);
+	pci_liveupdate_unregister_flb(&lupt_fh);
+	liveupdate_unregister_file_handler(&lupt_fh);
+}
+module_exit(lupt_exit);
+
+MODULE_DESCRIPTION("Test-only PCI driver for the PCI Live Update selftests");
+MODULE_LICENSE("GPL");
diff --git a/tools/testing/selftests/liveupdate/pci/luo_pci_test_driver.h b/tools/testing/selftests/liveupdate/pci/luo_pci_test_driver.h
new file mode 100644
index 000000000000..621e41c66df5
--- /dev/null
+++ b/tools/testing/selftests/liveupdate/pci/luo_pci_test_driver.h
@@ -0,0 +1,53 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Interface between the PCI Live Update selftests and the luo_pci_test_driver
+ * kernel module.
+ *
+ * Copyright (c) 2026, Google LLC.
+ * David Matlack <dmatlack@google.com>
+ */
+#ifndef SELFTESTS_LIVEUPDATE_PCI_LUO_PCI_TEST_DRIVER_H
+#define SELFTESTS_LIVEUPDATE_PCI_LUO_PCI_TEST_DRIVER_H
+
+#include <linux/ioctl.h>
+#include <linux/types.h>
+
+#define LUO_PCI_TEST_DRIVER	"luo_pci_test_driver"
+#define LUO_PCI_TEST_DEVICE	"/dev/luo_pci_test_driver"
+#define LUO_PCI_TEST_MODULE	"/luo_pci_test_driver.ko"
+
+/* The device was incoming-preserved when the driver probed it. */
+#define LUO_PCI_TEST_INCOMING_AT_PROBE	(1 << 0)
+/* The device is currently incoming-preserved. */
+#define LUO_PCI_TEST_INCOMING		(1 << 1)
+
+/**
+ * struct luo_pci_test_device - A PCI device and its status
+ * @domain: PCI domain (segment) number
+ * @bdf: PCI bus, device and function number
+ * @flags: LUO_PCI_TEST_* flags, set by LUO_PCI_TEST_GET_STATUS
+ */
+struct luo_pci_test_device {
+	__u32 domain;
+	__u16 bdf;
+	__u16 flags;
+};
+
+#define LUO_PCI_TEST_IOC_TYPE	0xB8
+
+/*
+ * Issued on LUO_PCI_TEST_DEVICE. Returns a new file descriptor for a
+ * device bound to luo_pci_test_driver, which can be preserved in a Live
+ * Update session.
+ */
+#define LUO_PCI_TEST_GET_DEVICE_FD \
+	_IOW(LUO_PCI_TEST_IOC_TYPE, 0, struct luo_pci_test_device)
+
+/*
+ * Issued on a device file descriptor. Returns the device's domain, BDF and
+ * LUO_PCI_TEST_* flags.
+ */
+#define LUO_PCI_TEST_GET_STATUS \
+	_IOR(LUO_PCI_TEST_IOC_TYPE, 1, struct luo_pci_test_device)
+
+#endif /* SELFTESTS_LIVEUPDATE_PCI_LUO_PCI_TEST_DRIVER_H */
-- 
2.56.1.987.g2ec0ab4260-goog

