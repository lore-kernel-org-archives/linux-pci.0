Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644113;
	b=UM84hH0EI30wnxbR2s5C1nqi5ceTWQd5UEuBHLrueVhYjJADJqT06YkT2GbaxzzRnPm6
	 hIjy5WDLLL6If5U4Q+aa7YezqjmhOW/DCezk6HxPk8QIraUTknDiDJr4HJYmsRbT6xvnX
	 ZsMe+eDRqYcoaYOMsyiExnI6bpyk7vBBnL5TfY0sYhB3Nb8Qo/ebZ8zQ+88sgfSCYkOF7
	 2ztfiHBg5lpGLVEVd9pyWA7T9hoKOV0pH1NNZ6pkK3Pun2pk+MxJ+G2e6VOoMml85HrA3
	 ezcJBuo4P/WfcxzX3jD0pan6LnfJ1INlK45HcAb54ci9ct9K10zHaXFG4tBJkGTjZvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644113;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy;
	bh=lOyNrAaTHVkdFsHy73e2mHsJk8tIH66cl6xN6f7KV0U=;
	b=kgtVLtuW8zaUlgtExcOBjZQvsbPIp1IWex/IwrciKWqtrz7iyJ93V8rQ3xPi2wt5y4uQ
	 GJuv7lQEbbVQjqzdvw7/ViUyPshnU2VQ8u5x2jy5XQKgb38hSOS0siuLP9ZRelxK4mHeM
	 wKRwBNBVwlaaKKl+VSBoOb74Ht2eriw4R7cKxi82czOF6BwvkCth9EuUSjT1pGKIuua9U
	 M6upkKeHI/u0hbZ5LA6jKBOEfi+13jfTMVnxSYe1+wa/ASGNLAduBzY4ASuUZ0WA4McaG
	 BFA0A7vMPosPH223vpURRe30MDszHh4n3I1BtYNWpbr5t3n+d/kgixqDeekutTGfHdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Hx5r4rve;
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B28AD606A6BE;
	Mon,  7 Dec 2026 11:48:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B28AD606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Hx5r4rve
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=lOyNrAaTHVkdFsHy73e2mHsJk8tIH66cl6xN6f7KV0U=;
	b=Hx5r4rve8gPEXDt1F8zQ9Npx+IBK6KKTc3h1ScUDnVcZqDqJZE1U0Tx1yprkekTC4zz0GPpFw
	31PgFLpym+bLMRKu4RXx/gJGbDLE7F3mm0NE49jlZvsJKCPLJfrY4vLR3e5L9vtJs6Itb1FV43z
	u48Hu69vz0e7L+fNVoXfn1w=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jjgLy2rSkz1T4Lk;
	Mon,  7 Dec 2026 19:47:22 +0800 (CST)
Received: from kwepemo500009.china.huawei.com (unknown [7.202.194.199])
	by mail.maildlp.com (Postfix) with ESMTPS id 6D9F54056D;
	Mon,  7 Dec 2026 19:48:29 +0800 (CST)
Received: from localhost.localdomain (10.50.163.32) by
 kwepemo500009.china.huawei.com (7.202.194.199) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 19:48:28 +0800
From: Chengwen Feng <fengchengwen@huawei.com>
To: <alex@shazbot.org>, <jgg@ziepe.ca>, <helgaas@kernel.org>
CC: <wathsala.vithanage@arm.com>, <wei.huang2@amd.com>, <zhipingz@meta.com>,
	<wangzhou1@hisilicon.com>, <wangyushan12@huawei.com>,
	<liuyonglong@huawei.com>, <kvm@vger.kernel.org>, <linux-pci@vger.kernel.org>
Subject: [PATCH v23 12/14] vfio/pci: Add IV-ST TPH policy and TPH_PROGRAM batch programming support
Date: Mon, 7 Dec 2026 19:48:16 +0800
Message-ID: <20261207114818.44003-13-fengchengwen@huawei.com>
X-Mailer: git-send-email 2.17.1
In-Reply-To: <20261207114818.44003-1-fengchengwen@huawei.com>
References: <20261207114818.44003-1-fengchengwen@huawei.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemo500009.china.huawei.com (7.202.194.199)

Extend the NO-ST baseline with an IV-ST policy and introduce
VFIO_DEVICE_FEATURE_TPH_PROGRAM for batch programming of architected ST
entries.

- Add VFIO_PCI_TPH_POLICY_IV_ST and extend the tph_policy module
  parameter:
  * IV-ST: expose IV mode and architected ST table access, hide DS
- Restrict TPH control register writes to NO-ST and IV-ST only;
  block device-specific TPH mode, and clear architected ST entries
  whenever TPH requester is enabled
- VFIO TPH GET reports PROG_ST_NONE and PROG_ST_CPU capabilities after
  opt-in
- Add VFIO_DEVICE_FEATURE_TPH_PROGRAM (SET-only) to batch program
  architected ST entries for NONE and CPU (volatile/persistent) sources
  when TPH is enabled (in Non-NO ST mode)
- All ST programming is gated behind tph_opt_in and policy checks
- Register a per-device cpuhp offline callback: automatically clear ST
  entries bound to an offlined CPU and set those ST values to zero

Signed-off-by: Chengwen Feng <fengchengwen@huawei.com>
---
 drivers/vfio/pci/vfio_pci.c        |   5 +-
 drivers/vfio/pci/vfio_pci_config.c |  57 ++++-
 drivers/vfio/pci/vfio_pci_core.c   | 383 ++++++++++++++++++++++++++++-
 drivers/vfio/pci/vfio_pci_priv.h   |   1 +
 include/linux/vfio_pci_core.h      |   7 +
 include/uapi/linux/vfio.h          |  81 +++++-
 6 files changed, 524 insertions(+), 10 deletions(-)

diff --git a/drivers/vfio/pci/vfio_pci.c b/drivers/vfio/pci/vfio_pci.c
index 77764eabb71a..664775bb3526 100644
--- a/drivers/vfio/pci/vfio_pci.c
+++ b/drivers/vfio/pci/vfio_pci.c
@@ -64,7 +64,7 @@ static unsigned int tph_policy;
 static int tph_policy_set(const char *val, const struct kernel_param *kp)
 {
 	return param_set_uint_minmax(val, kp, VFIO_PCI_TPH_POLICY_NO_ST,
-				     VFIO_PCI_TPH_POLICY_NO_ST);
+				     VFIO_PCI_TPH_POLICY_IV_ST);
 }
 static const struct kernel_param_ops tph_param_ops = {
 	.set = tph_policy_set,
@@ -73,7 +73,8 @@ static const struct kernel_param_ops tph_param_ops = {
 module_param_cb(tph_policy, &tph_param_ops, &tph_policy, 0644);
 MODULE_PARM_DESC(tph_policy,
 	"Global TPH policy level (0=default No-ST):\n"
-	"0 = No-ST mode: ST programming unavailable\n");
+	"0 = No-ST mode: ST programming unavailable\n"
+	"1 = Add IV-ST mode: ST programming supports NONE/CPU sources\n");
 
 static bool vfio_pci_dev_in_denylist(struct pci_dev *pdev)
 {
diff --git a/drivers/vfio/pci/vfio_pci_config.c b/drivers/vfio/pci/vfio_pci_config.c
index 38f747de82d8..1bff03c4f5ef 100644
--- a/drivers/vfio/pci/vfio_pci_config.c
+++ b/drivers/vfio/pci/vfio_pci_config.c
@@ -722,6 +722,7 @@ static void vfio_lock_and_set_power_state(struct vfio_pci_core_device *vdev,
 	}
 
 	vfio_pci_set_power_state(vdev, state);
+	vfio_pci_core_tph_flush_st(vdev);
 	if (__vfio_pci_memory_enabled(vdev))
 		vfio_pci_dma_buf_move(vdev, false);
 	up_write(&vdev->memory_lock);
@@ -1135,6 +1136,16 @@ static void vfio_tph_vcap_rewrite(struct vfio_pci_core_device *vdev, int pos)
 		val &= ~PCI_TPH_CAP_EXT_TPH;
 	}
 
+	if (!pcie_tph_dsm_supported(pdev)) {
+		/*
+		 * Mask IV/DS mode, ST location and ST size fields if
+		 * DSM is not supported. So userspace only sees NO-ST
+		 * capability.
+		 */
+		val &= ~(PCI_TPH_CAP_ST_IV | PCI_TPH_CAP_ST_DS |
+			 PCI_TPH_CAP_LOC_MASK | PCI_TPH_CAP_ST_MASK);
+	}
+
 	if (vdev->tph_policy == VFIO_PCI_TPH_POLICY_NO_ST) {
 		/*
 		 * NO-ST policy: mask IV/DS mode, ST location and ST size fields.
@@ -1142,6 +1153,14 @@ static void vfio_tph_vcap_rewrite(struct vfio_pci_core_device *vdev, int pos)
 		 */
 		val &= ~(PCI_TPH_CAP_ST_IV | PCI_TPH_CAP_ST_DS |
 			 PCI_TPH_CAP_LOC_MASK | PCI_TPH_CAP_ST_MASK);
+	} else if (vdev->tph_policy == VFIO_PCI_TPH_POLICY_IV_ST) {
+		/*
+		 * Add IV policy: mask DS mode, drop ST location and size
+		 * if device does not support IV mode.
+		 */
+		val &= ~PCI_TPH_CAP_ST_DS;
+		if (!(val & PCI_TPH_CAP_ST_IV))
+			val &= ~(PCI_TPH_CAP_LOC_MASK | PCI_TPH_CAP_ST_MASK);
 	}
 
 	*vptr = cpu_to_le32(val);
@@ -1170,6 +1189,37 @@ static int vfio_tph_config_read(struct vfio_pci_core_device *vdev, int pos,
 	return ret != 0 ? ret : count;
 }
 
+static void vfio_tph_st_table_clear(struct vfio_pci_core_device *vdev,
+				    bool clear_hw)
+{
+	struct pci_dev *pdev = vdev->pdev;
+	int ret = 0;
+	int i;
+
+	if (vdev->tph_st_data == NULL)
+		return;
+
+	if (!clear_hw) {
+		for (i = 0; i < vdev->tph_st_size; i++)
+			WRITE_ONCE(vdev->tph_st_data[i], 0);
+		return;
+	}
+
+	if (pdev->current_state != PCI_D0) {
+		for (i = 0; i < vdev->tph_st_size; i++)
+			WRITE_ONCE(vdev->tph_st_data[i],
+				VFIO_TPH_ST_DATA_NEED_CLEAR);
+		return;
+	}
+	for (i = 0; i < vdev->tph_st_size; i++) {
+		ret = pcie_tph_set_st_entry(pdev, i, 0);
+		if (ret != 0)
+			break;
+	}
+	for (i = 0; i < vdev->tph_st_size; i++)
+		WRITE_ONCE(vdev->tph_st_data[i], 0);
+}
+
 static int vfio_tph_config_write(struct vfio_pci_core_device *vdev, int pos,
 				 int count, struct perm_bits *perm,
 				 int offset, __le32 val)
@@ -1210,7 +1260,7 @@ static int vfio_tph_config_write(struct vfio_pci_core_device *vdev, int pos,
 	cap = vdev->tph_vcap;
 	mode = FIELD_GET(PCI_TPH_CTRL_MODE_SEL_MASK, new_ctrl);
 	req = FIELD_GET(PCI_TPH_CTRL_REQ_EN_MASK, new_ctrl);
-	if (mode != PCI_TPH_ST_NS_MODE || !(cap & (1u << mode)) ||
+	if (mode > PCI_TPH_ST_IV_MODE || !(cap & (1u << mode)) ||
 		req == 0x2 /* reserved */ ||
 		(req == PCI_TPH_REQ_EXT_TPH && !(cap & PCI_TPH_CAP_EXT_TPH)))
 		goto out; /* Drop invalid or unsupported write value. */
@@ -1222,9 +1272,12 @@ static int vfio_tph_config_write(struct vfio_pci_core_device *vdev, int pos,
 
 	if (req == PCI_TPH_REQ_TPH_ONLY || req == PCI_TPH_REQ_EXT_TPH) {
 		pcie_disable_tph(pdev);
-		pcie_enable_tph_ext(pdev, mode, req);
+		ret = pcie_enable_tph_ext(pdev, mode, req);
+		if (ret == 0)
+			vfio_tph_st_table_clear(vdev, true);
 	} else if (req == PCI_TPH_REQ_DISABLE) {
 		pcie_disable_tph(pdev);
+		vfio_tph_st_table_clear(vdev, false);
 	}
 
 out:
diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci_core.c
index 429fced126f2..c576a8d5b1f7 100644
--- a/drivers/vfio/pci/vfio_pci_core.c
+++ b/drivers/vfio/pci/vfio_pci_core.c
@@ -11,6 +11,7 @@
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
 #include <linux/aperture.h>
+#include <linux/cpuhotplug.h>
 #include <linux/debugfs.h>
 #include <linux/device.h>
 #include <linux/eventfd.h>
@@ -525,6 +526,7 @@ int vfio_pci_core_runtime_resume(struct vfio_pci_core_device *vdev)
 	 * low power mode.
 	 */
 	down_write(&vdev->memory_lock);
+	vfio_pci_core_tph_flush_st(vdev);
 	if (vdev->pm_wake_eventfd_ctx) {
 		eventfd_signal(vdev->pm_wake_eventfd_ctx);
 		__vfio_pci_runtime_pm_exit(vdev);
@@ -576,6 +578,9 @@ static void vfio_pci_core_map_bars(struct vfio_pci_core_device *vdev)
 	}
 }
 
+static int vfio_pci_tph_dev_init(struct vfio_pci_core_device *vdev);
+static void vfio_pci_tph_dev_deinit(struct vfio_pci_core_device *vdev);
+
 int vfio_pci_core_enable(struct vfio_pci_core_device *vdev)
 {
 	struct pci_dev *pdev = vdev->pdev;
@@ -633,7 +638,10 @@ int vfio_pci_core_enable(struct vfio_pci_core_device *vdev)
 	if (ret)
 		goto out_free_zdev;
 
-	vdev->tph_opt_in = 0;
+	/* After identifying the capability, initialize TPH. */
+	ret = vfio_pci_tph_dev_init(vdev);
+	if (ret != 0)
+		goto out_free_config;
 
 	msix_pos = pdev->msix_cap;
 	if (msix_pos) {
@@ -659,6 +667,8 @@ int vfio_pci_core_enable(struct vfio_pci_core_device *vdev)
 
 	return 0;
 
+out_free_config:
+	vfio_config_free(vdev);
 out_free_zdev:
 	vfio_pci_zdev_close_device(vdev);
 out_free_state:
@@ -712,6 +722,7 @@ void vfio_pci_core_disable(struct vfio_pci_core_device *vdev)
 	/* Stop the device from further DMA */
 	pci_clear_master(pdev);
 
+	vfio_pci_tph_dev_deinit(vdev);
 	/* Reset TPH state on user session exit */
 	pcie_disable_tph(vdev->pdev);
 
@@ -1606,12 +1617,202 @@ static int vfio_pci_core_feature_token(struct vfio_pci_core_device *vdev,
 	return 0;
 }
 
-static u32 vfio_pci_tph_get_capability(struct vfio_pci_core_device *vdev)
+static enum cpuhp_state vfio_tph_cpuhp_state;
+
+static int vfio_pci_tph_cpuhp_offline(unsigned int cpu, struct hlist_node *node)
 {
-	/* NO-ST only, no capability bits exposed now */
+	struct vfio_pci_core_device *vdev =
+		hlist_entry(node, struct vfio_pci_core_device, tph_cpuhp_node);
+	bool has_match = false;
+	int i, ret;
+	u64 entry;
+	u16 cmd;
+
+	if (vdev->tph_st_data == NULL)
+		return 0;
+
+	for (i = 0; i < vdev->tph_st_size; i++) {
+		entry = READ_ONCE(vdev->tph_st_data[i]);
+		has_match = entry & VFIO_TPH_ST_DATA_MAPPED &&
+			    (entry & VFIO_TPH_ST_DATA_CPUMASK) == cpu;
+		if (has_match)
+			break;
+	}
+	if (!has_match)
+		return 0;
+
+	ret = pm_runtime_get_if_active(&vdev->pdev->dev);
+	if (ret > 0) {
+		cmd = vfio_pci_memory_lock_and_enable(vdev);
+		for (i = 0; i < vdev->tph_st_size; i++) {
+			entry = READ_ONCE(vdev->tph_st_data[i]);
+			has_match = entry & VFIO_TPH_ST_DATA_MAPPED &&
+				    (entry & VFIO_TPH_ST_DATA_CPUMASK) == cpu;
+			if (!has_match)
+				continue;
+
+			if (vdev->pdev->current_state == PCI_D0) {
+				pcie_tph_set_st_entry(vdev->pdev, i, 0);
+				WRITE_ONCE(vdev->tph_st_data[i], 0);
+			} else {
+				WRITE_ONCE(vdev->tph_st_data[i],
+					VFIO_TPH_ST_DATA_NEED_CLEAR);
+			}
+		}
+		vfio_pci_memory_unlock_and_restore(vdev, cmd);
+		pm_runtime_put(&vdev->pdev->dev);
+	} else {
+		down_write(&vdev->memory_lock);
+		for (i = 0; i < vdev->tph_st_size; i++) {
+			entry = READ_ONCE(vdev->tph_st_data[i]);
+			has_match = entry & VFIO_TPH_ST_DATA_MAPPED &&
+				    (entry & VFIO_TPH_ST_DATA_CPUMASK) == cpu;
+			if (!has_match)
+				continue;
+			WRITE_ONCE(vdev->tph_st_data[i],
+				   VFIO_TPH_ST_DATA_NEED_CLEAR);
+		}
+		up_write(&vdev->memory_lock);
+	}
+
 	return 0;
 }
 
+static int vfio_pci_tph_cpuhp_init(void)
+{
+	int ret;
+
+	ret = cpuhp_setup_state_multi(CPUHP_AP_ONLINE_DYN,
+				      "vfio/pci/tph:online",
+				      NULL,
+				      vfio_pci_tph_cpuhp_offline);
+	if (ret < 0)
+		return ret;
+
+	vfio_tph_cpuhp_state = ret;
+	return 0;
+}
+
+static void vfio_pci_tph_cpuhp_deinit(void)
+{
+	cpuhp_remove_multi_state(vfio_tph_cpuhp_state);
+}
+
+void vfio_pci_core_tph_flush_st(struct vfio_pci_core_device *vdev)
+{
+	u16 cmd = 0;
+	u64 entry;
+	int i;
+
+	if (vdev->tph_st_data == NULL)
+		return;
+
+	for (i = 0; i < vdev->tph_st_size; i++) {
+		entry = READ_ONCE(vdev->tph_st_data[i]);
+		if (entry == VFIO_TPH_ST_DATA_NEED_CLEAR)
+			break;
+	}
+	if (i == vdev->tph_st_size)
+		return;
+
+	if (vdev->pdev->current_state != PCI_D0)
+		return;
+
+	pci_read_config_word(vdev->pdev, PCI_COMMAND, &cmd);
+	if (!(cmd & PCI_COMMAND_MEMORY))
+		pci_write_config_word(vdev->pdev, PCI_COMMAND,
+				      cmd | PCI_COMMAND_MEMORY);
+	for (i = 0; i < vdev->tph_st_size; i++) {
+		entry = READ_ONCE(vdev->tph_st_data[i]);
+		if (entry == VFIO_TPH_ST_DATA_NEED_CLEAR) {
+			pcie_tph_set_st_entry(vdev->pdev, i, 0);
+			WRITE_ONCE(vdev->tph_st_data[i], 0);
+		}
+	}
+	if (!(cmd & PCI_COMMAND_MEMORY))
+		pci_write_config_word(vdev->pdev, PCI_COMMAND, cmd);
+}
+
+static u32 vfio_pci_tph_get_st_table_size(struct vfio_pci_core_device *vdev)
+{
+	struct pci_dev *pdev = vdev->pdev;
+	u32 loc = pcie_tph_get_st_table_loc(pdev);
+	int ret;
+
+	if (loc == PCI_TPH_LOC_CAP) {
+		return pcie_tph_get_st_table_size(pdev);
+	} else if (loc == PCI_TPH_LOC_MSIX) {
+		ret = pci_msix_vec_count(pdev);
+		if (ret < 0)
+			return 0;
+		return ret;
+	} else {
+		return 0;
+	}
+}
+
+static bool vfio_pci_tph_has_architected_st(struct vfio_pci_core_device *vdev)
+{
+	u32 loc = vdev->tph_vcap & PCI_TPH_CAP_LOC_MASK;
+
+	return (loc == PCI_TPH_LOC_CAP || loc == PCI_TPH_LOC_MSIX) &&
+		vdev->tph_st_size > 0;
+}
+
+static int vfio_pci_tph_dev_init(struct vfio_pci_core_device *vdev)
+{
+	bool has_arch_st;
+	u32 st_size;
+	int ret;
+
+	vdev->tph_opt_in = 0;
+	vdev->tph_st_data = NULL;
+	vdev->tph_st_size = vfio_pci_tph_get_st_table_size(vdev);
+
+	has_arch_st = vfio_pci_tph_has_architected_st(vdev);
+	if (!has_arch_st)
+		return 0;
+
+	st_size = vdev->tph_st_size;
+	vdev->tph_st_data = kcalloc(st_size, sizeof(*vdev->tph_st_data),
+				   GFP_KERNEL);
+	if (vdev->tph_st_data == NULL)
+		return -ENOMEM;
+
+	ret = cpuhp_state_add_instance_nocalls(vfio_tph_cpuhp_state,
+					       &vdev->tph_cpuhp_node);
+	if (ret != 0) {
+		kfree(vdev->tph_st_data);
+		vdev->tph_st_data = NULL;
+		return ret;
+	}
+
+	return 0;
+}
+
+static void vfio_pci_tph_dev_deinit(struct vfio_pci_core_device *vdev)
+{
+	if (vdev->tph_st_data != NULL) {
+		cpuhp_state_remove_instance_nocalls(vfio_tph_cpuhp_state,
+						    &vdev->tph_cpuhp_node);
+		kfree(vdev->tph_st_data);
+		vdev->tph_st_data = NULL;
+	}
+	vdev->tph_opt_in = 0;
+	vdev->tph_vcap = 0;
+}
+
+static u32 vfio_pci_tph_get_capability(struct vfio_pci_core_device *vdev)
+{
+	bool has_arch_st;
+
+	has_arch_st = vfio_pci_tph_has_architected_st(vdev);
+	if (!has_arch_st)
+		return 0;
+
+	return VFIO_DEVICE_TPH_CAP_PROG_ST_NONE | VFIO_DEVICE_TPH_CAP_PROG_ST_CPU;
+}
+
 static int vfio_pci_core_feature_tph(struct vfio_pci_core_device *vdev,
 				     u32 flags,
 				     struct vfio_device_feature_tph __user *arg,
@@ -1647,6 +1848,166 @@ static int vfio_pci_core_feature_tph(struct vfio_pci_core_device *vdev,
 	return copy_to_user(arg, &tph, sizeof(tph)) ? -EFAULT : 0;
 }
 
+static u32 vfio_pci_tph_get_src_mask(struct vfio_pci_core_device *vdev)
+{
+	u32 flags = vfio_pci_tph_get_capability(vdev);
+	u32 src_mask = 0;
+
+	if (flags & VFIO_DEVICE_TPH_CAP_PROG_ST_NONE)
+		src_mask |= VFIO_DEVICE_TPH_SRC_NONE;
+	if (flags & VFIO_DEVICE_TPH_CAP_PROG_ST_CPU)
+		src_mask |= VFIO_DEVICE_TPH_SRC_CPU_VOLATILE |
+			    VFIO_DEVICE_TPH_SRC_CPU_PERSISTENT;
+
+	return src_mask;
+}
+
+static int vfio_pci_tph_resolve_st_tag(struct pci_dev *pdev, u32 src_bits,
+				       u32 src_handle, bool extended, u16 *st)
+{
+	u8 req_type = extended ? PCI_TPH_REQ_EXT_TPH : PCI_TPH_REQ_TPH_ONLY;
+	u32 cpu_srcs = VFIO_DEVICE_TPH_SRC_CPU_VOLATILE |
+		       VFIO_DEVICE_TPH_SRC_CPU_PERSISTENT;
+	int ret = 0;
+
+	if ((src_bits & cpu_srcs) &&
+		(src_handle >= nr_cpu_ids || !cpu_online(src_handle))) {
+		*st = 0;
+		return -EINVAL;
+	}
+
+	if (src_bits & VFIO_DEVICE_TPH_SRC_NONE)
+		*st = 0;
+	else if (src_bits & VFIO_DEVICE_TPH_SRC_CPU_VOLATILE)
+		ret = pcie_tph_get_cpu_st_ext(pdev, TPH_MEM_TYPE_VM,
+					      req_type, src_handle, st);
+	else if (src_bits & VFIO_DEVICE_TPH_SRC_CPU_PERSISTENT)
+		ret = pcie_tph_get_cpu_st_ext(pdev, TPH_MEM_TYPE_PM,
+					      req_type, src_handle, st);
+	else
+		ret = -EINVAL;
+
+	if (ret != 0)
+		*st = 0;
+
+	return ret;
+}
+
+static int vfio_pci_core_feature_tph_program(struct vfio_pci_core_device *vdev,
+			u32 flags,
+			struct vfio_device_feature_tph_program __user *arg,
+			size_t argsz)
+{
+	struct vfio_device_feature_tph_program program;
+	u32 user_flags, src_mask, st_size;
+	struct pci_dev *pdev = vdev->pdev;
+	bool extended, stop_on_zero;
+	u32 *src_handle = NULL;
+	u16 *tags = NULL;
+	int ret, i, k;
+	u16 cmd;
+
+	if (!vdev->tph_opt_in ||
+		!vfio_pci_tph_has_architected_st(vdev))
+		return -EOPNOTSUPP;
+
+	ret = vfio_check_feature(flags, argsz, VFIO_DEVICE_FEATURE_SET,
+				 sizeof(program));
+	if (ret != 1)
+		return ret;
+
+	if (copy_from_user(&program, arg, sizeof(program)))
+		return -EFAULT;
+
+	user_flags = program.flags;
+	extended = !!(user_flags & VFIO_DEVICE_TPH_EXTENDED);
+	if (extended && !pcie_ext_tph_supported(vdev->pdev))
+		return -EOPNOTSUPP;
+	user_flags &= ~VFIO_DEVICE_TPH_EXTENDED;
+
+	stop_on_zero = !!(user_flags & VFIO_DEVICE_TPH_REQUIRE_ST);
+	if (stop_on_zero && (user_flags & VFIO_DEVICE_TPH_SRC_NONE))
+		return -EINVAL;
+	user_flags &= ~VFIO_DEVICE_TPH_REQUIRE_ST;
+
+	src_mask = vfio_pci_tph_get_src_mask(vdev);
+	if (user_flags & ~src_mask || !is_power_of_2(user_flags))
+		return -EINVAL;
+
+	st_size = vdev->tph_st_size;
+	if (program.start >= st_size || program.count == 0 ||
+		program.count > st_size - program.start)
+		return -EINVAL;
+
+	if (!(user_flags & VFIO_DEVICE_TPH_SRC_NONE)) {
+		src_handle = memdup_array_user(u64_to_user_ptr(program.srcs),
+					       program.count, sizeof(u32));
+		if (IS_ERR(src_handle))
+			return PTR_ERR(src_handle);
+	}
+	tags = kcalloc(program.count, sizeof(u16), GFP_KERNEL_ACCOUNT);
+	if (!tags) {
+		ret = -ENOMEM;
+		goto out;
+	}
+
+	cpus_read_lock();
+
+	for (i = 0; i < program.count; i++) {
+		ret = vfio_pci_tph_resolve_st_tag(pdev, user_flags,
+						  src_handle ? src_handle[i] : 0,
+						  extended, &tags[i]);
+		if (ret == 0 && !(stop_on_zero && tags[i] == 0))
+			continue;
+		if (!stop_on_zero) {
+			cpus_read_unlock();
+			goto out;
+		}
+		ret = 0;
+		break;
+	}
+	if (i == 0) {
+		cpus_read_unlock();
+		goto out;
+	}
+
+	cmd = vfio_pci_memory_lock_and_enable(vdev);
+	if (vdev->pdev->current_state != PCI_D0) {
+		ret = -EIO;
+		vfio_pci_memory_unlock_and_restore(vdev, cmd);
+		cpus_read_unlock();
+		goto out;
+	}
+	if (pcie_tph_get_enabled_mode(vdev->pdev) <= PCI_TPH_ST_NS_MODE) {
+		ret = -EINVAL;
+		vfio_pci_memory_unlock_and_restore(vdev, cmd);
+		cpus_read_unlock();
+		goto out;
+	}
+
+	ret = pcie_tph_set_st_entries(pdev, program.start, i, tags);
+	if (ret == 0) {
+		for (k = 0; k < i; k++)
+			WRITE_ONCE(vdev->tph_st_data[program.start + k],
+				(src_handle != NULL && tags[k] > 0) ?
+				VFIO_TPH_ST_DATA_MAPPED | src_handle[k] :
+				0);
+		ret = i;
+	} else {
+		/* pcie_tph_set_st_entries() disabled TPH on failure */
+		for (k = 0; k < st_size; k++)
+			WRITE_ONCE(vdev->tph_st_data[k], 0);
+	}
+	vfio_pci_memory_unlock_and_restore(vdev, cmd);
+
+	cpus_read_unlock();
+
+out:
+	kfree(tags);
+	kfree(src_handle);
+	return ret;
+}
+
 int vfio_pci_core_ioctl_feature(struct vfio_device *device, u32 flags,
 				void __user *arg, size_t argsz)
 {
@@ -1673,6 +2034,9 @@ int vfio_pci_core_ioctl_feature(struct vfio_device *device, u32 flags,
 		return vfio_pci_zdev_feature_fmb_read(vdev, flags, arg, argsz);
 	case VFIO_DEVICE_FEATURE_TPH:
 		return vfio_pci_core_feature_tph(vdev, flags, arg, argsz);
+	case VFIO_DEVICE_FEATURE_TPH_PROGRAM:
+		return vfio_pci_core_feature_tph_program(vdev, flags,
+							 arg, argsz);
 	default:
 		return -ENOTTY;
 	}
@@ -2712,12 +3076,23 @@ static void vfio_pci_core_cleanup(void)
 {
 	vfio_pci_uninit_perm_bits();
 	rcu_barrier();
+	vfio_pci_tph_cpuhp_deinit();
 }
 
 static int __init vfio_pci_core_init(void)
 {
+	int ret;
+
+	ret = vfio_pci_tph_cpuhp_init();
+	if (ret != 0)
+		return ret;
+
 	/* Allocate shared config space permission data used by all devices */
-	return vfio_pci_init_perm_bits();
+	ret = vfio_pci_init_perm_bits();
+	if (ret != 0)
+		vfio_pci_tph_cpuhp_deinit();
+
+	return ret;
 }
 
 module_init(vfio_pci_core_init);
diff --git a/drivers/vfio/pci/vfio_pci_priv.h b/drivers/vfio/pci/vfio_pci_priv.h
index eef76a401edb..6b48fa38e51b 100644
--- a/drivers/vfio/pci/vfio_pci_priv.h
+++ b/drivers/vfio/pci/vfio_pci_priv.h
@@ -13,6 +13,7 @@
 
 enum vfio_pci_tph_policy {
 	VFIO_PCI_TPH_POLICY_NO_ST = 0,
+	VFIO_PCI_TPH_POLICY_IV_ST,
 };
 
 struct vfio_pci_ioeventfd {
diff --git a/include/linux/vfio_pci_core.h b/include/linux/vfio_pci_core.h
index 17c4ad490dc2..1669753310a3 100644
--- a/include/linux/vfio_pci_core.h
+++ b/include/linux/vfio_pci_core.h
@@ -153,7 +153,13 @@ struct vfio_pci_core_device {
 	struct list_head	dmabufs;
 	u8			tph_policy;
 	u8			tph_opt_in;
+	u16			tph_st_size;
 	u32			tph_vcap;
+	u64			*tph_st_data;
+#define VFIO_TPH_ST_DATA_CPUMASK	(0xFFFFFFFFull)
+#define VFIO_TPH_ST_DATA_MAPPED		(1ull << 63)
+#define VFIO_TPH_ST_DATA_NEED_CLEAR	(1ull << 62)
+	struct hlist_node	tph_cpuhp_node;
 };
 
 enum vfio_pci_io_width {
@@ -179,6 +185,7 @@ long vfio_pci_core_ioctl(struct vfio_device *core_vdev, unsigned int cmd,
 		unsigned long arg);
 int vfio_pci_core_ioctl_feature(struct vfio_device *device, u32 flags,
 				void __user *arg, size_t argsz);
+void vfio_pci_core_tph_flush_st(struct vfio_pci_core_device *vdev);
 int vfio_pci_ioctl_get_region_info(struct vfio_device *core_vdev,
 				   struct vfio_region_info *info,
 				   struct vfio_info_cap *caps);
diff --git a/include/uapi/linux/vfio.h b/include/uapi/linux/vfio.h
index 52d324139644..c7e2ef172a47 100644
--- a/include/uapi/linux/vfio.h
+++ b/include/uapi/linux/vfio.h
@@ -1590,8 +1590,9 @@ struct vfio_device_feature_zpci_fmb_read {
  *
  * SET: Opt-in to enable the VFIO TPH feature for the device; flags must be
  *      zero.
- * GET: Return VFIO-usable TPH capability bits in flags (currently zero).
- *      Returns an error if SET opt-in has not been performed.
+ * GET: Return VFIO-usable TPH capability bits in flags (see
+ *      VFIO_DEVICE_TPH_CAP_*). Returns an error if SET opt-in has not been
+ *      performed.
  *
  * Typical userspace sequence:
  * 1. Read virtualized PCI TPH capability via VFIO config space access to
@@ -1600,6 +1601,8 @@ struct vfio_device_feature_zpci_fmb_read {
  * 3. Invoke GET to retrieve the set of TPH capabilities accessible via VFIO.
  * 4. Write the TPH control register through VFIO config space to activate
  *    device TPH hardware.
+ * 5. Program steering tag (ST) table entries by VFIO_DEVICE_FEATURE_TPH_PROGRAM
+ *    if the device has an architected ST table.
  */
 #define VFIO_DEVICE_FEATURE_TPH			16
 
@@ -1607,6 +1610,80 @@ struct vfio_device_feature_tph {
 	__u32 flags;
 };
 
+/*
+ * Capability bits returned by VFIO_DEVICE_FEATURE_TPH GET
+ */
+
+/*
+ * Supports programming steering tag (ST) entries using the NONE source.
+ * This source resolves to a zero ST value.
+ */
+#define VFIO_DEVICE_TPH_CAP_PROG_ST_NONE	(1u << 0)
+/*
+ * Supports programming steering tag (ST) entries using a CPU source handle,
+ * for either volatile or persistent memory type.
+ */
+#define VFIO_DEVICE_TPH_CAP_PROG_ST_CPU		(1u << 1)
+
+/*
+ * VFIO_DEVICE_FEATURE_TPH_PROGRAM - Batch program architected steering tag
+ * (ST) table entries. This interface only operates on the architected ST
+ * table described by the PCIe TPH ST Table Location field; it does not
+ * manage device-specific (DS) ST storage or any vendor-private ST array.
+ *
+ * SET only
+ *
+ * Prerequisites before invoking this feature:
+ * 1. Call VFIO_DEVICE_FEATURE_TPH with SET to enable vfio TPH permission;
+ * 2. Write the TPH control register to activate device hardware TPH logic.
+ *
+ * @flags: IN - source type selector (see VFIO_DEVICE_TPH_SRC_*) and
+ *         steering tag namespace selector (see VFIO_DEVICE_TPH_EXTENDED) and
+ *         failure policy (see VFIO_DEVICE_TPH_REQUIRE_ST)
+ *         Note: only one source type is permitted; combining source type bits
+ *               is rejected.
+ * @start: IN - first architected ST table index
+ * @count: IN - number of contiguous entries to program
+ * @srcs:  IN - user pointer to array of source u32 handles (CPU ID for CPU
+ *         sources, ignored for SRC_NONE)
+ *
+ * Return value: >=0 = number of entries successfully programmed;
+ *               <0  = negative errno (for example, -EIO if the device is not
+ *                     in D0 power state). If a hardware write failure occurs,
+ *                     TPH is disabled on the device and must be re-enabled
+ *                     before subsequent programming operations.
+ *
+ * CPU offline note: When a CPU goes offline, the kernel automatically clears
+ * all ST table entries mapped to that CPU, setting those ST values to zero.
+ *
+ * Note: For ST tables located in the MSI-X table, target MSI-X vectors must
+ *       be allocated via VFIO_DEVICE_SET_IRQS before programming. Otherwise
+ *       the batch fails and TPH is disabled on the device.
+ */
+#define VFIO_DEVICE_FEATURE_TPH_PROGRAM		17
+
+struct vfio_device_feature_tph_program {
+	__u32 flags;
+	__u16 start;
+	__u16 count;
+	__aligned_u64 srcs;
+};
+
+/* Use extended 16-bit steering tag namespace */
+#define VFIO_DEVICE_TPH_EXTENDED		(1u << 0)
+/*
+ * Stop the batch when an entry fails to resolve or resolves to a zero
+ * steering tag. Programming halts at that entry; the returned count
+ * is the number of entries successfully programmed before the stop.
+ */
+#define VFIO_DEVICE_TPH_REQUIRE_ST		(1u << 1)
+/* Source resolves to a zero steering tag (ST) */
+#define VFIO_DEVICE_TPH_SRC_NONE		(1u << 2)
+/* Source holds a volatile memory CPU ID */
+#define VFIO_DEVICE_TPH_SRC_CPU_VOLATILE	(1u << 3)
+/* Source holds a persistent memory CPU ID */
+#define VFIO_DEVICE_TPH_SRC_CPU_PERSISTENT	(1u << 4)
+
 /* -------- API for Type1 VFIO IOMMU -------- */
 
 /**
-- 
2.17.1

