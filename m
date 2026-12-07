Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644122;
	b=u867ZUKeUDKYH2Ju87/QmiO7RUIkS4ZdIwEp6RXmx1weoWQ3QSfVZAn6Z9V3aJBFSxAF
	 LhQgrippwC/5CATYkZozbWx8THVw+Nj/lpmaoXDyuryyF5TBPatyZSQHzp+w/wtxP7YwP
	 lqjaFLhjBJjH6nm8uhokG7DwqIUQF3Buw97zjl6aR9PZLYZ7fHF8MdSpk5C+3izFh1a1Q
	 WlSEHb6OKdOyFKIsZZDVJf7yCqyqpWCqfoHZabo0LEtvvk5WOBy0gpxCOR/va9Eq/G4U5
	 Z2mMAeEIzTnCip59A1bC3/ZSNwfGJFBt8dXmpbLDH8U9tbngthdDnyHiGK2pNpDV3xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644122;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy;
	bh=sQbaTFtiQNMnWEcQRrbuC3pLmow9C9iWYk7Eh5/P9wc=;
	b=Aeg7+CrjNnWeYpvekS19zxO8psctSEDVDcLwLiuW1E1QD/ctFXMPqJJcJVp2uYMi4ESw
	 bLYZDY8NdFHm39B2sN8fM6uHPmIJoMR9IqzXOZDFcVqMLkKkVeJor2RmpCmJM67pusTby
	 Dnq+xANyPGD0ZM9g2vi4Sh95ZiPglC6glSmF3p0nIY/zO+2wKvA44c/vKLLiBV/cNLysr
	 ZsmGIH0qV29DcnLXP7YNU7m4AOW84Xqzk0IoCt+Ra4m8jn5FZCPE1g6wV3dd8hu01nvzk
	 p0ss48H644wZZSaOjQaP+WEu/sHPWLz6gczWMJ2DZ61hBrO5SCH1UqOog4El0UsLVog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=GNpoWEKB;
	arc=none smtp.remote-ip=113.46.200.225
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 727A7606A686;
	Mon,  7 Dec 2026 11:48:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 727A7606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=GNpoWEKB
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=sQbaTFtiQNMnWEcQRrbuC3pLmow9C9iWYk7Eh5/P9wc=;
	b=GNpoWEKBZZkdtAQAv2nl61kdEabF9axpX5IRLA8VxbrxiD5WGffSe/7BvMOp8tIY3JIpRzBnC
	COuioh2XeokHH1erNIgS3wnWAbrAEsihdrH8zdDfd6E9CXqwr9ouJerlc8AE6zgnH9v519jgQ7P
	0dI+gzTTGSY8I0kQMeFi1KA=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jjgLZ73Mcz1K980;
	Mon,  7 Dec 2026 19:47:02 +0800 (CST)
Received: from kwepemo500009.china.huawei.com (unknown [7.202.194.199])
	by mail.maildlp.com (Postfix) with ESMTPS id BE4F34055B;
	Mon,  7 Dec 2026 19:48:29 +0800 (CST)
Received: from localhost.localdomain (10.50.163.32) by
 kwepemo500009.china.huawei.com (7.202.194.199) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 19:48:29 +0800
From: Chengwen Feng <fengchengwen@huawei.com>
To: <alex@shazbot.org>, <jgg@ziepe.ca>, <helgaas@kernel.org>
CC: <wathsala.vithanage@arm.com>, <wei.huang2@amd.com>, <zhipingz@meta.com>,
	<wangzhou1@hisilicon.com>, <wangyushan12@huawei.com>,
	<liuyonglong@huawei.com>, <kvm@vger.kernel.org>, <linux-pci@vger.kernel.org>
Subject: [PATCH v23 13/14] vfio/pci: Add DS-ST TPH policy and TPH_RESOLVE capability
Date: Mon, 7 Dec 2026 19:48:17 +0800
Message-ID: <20261207114818.44003-14-fengchengwen@huawei.com>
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

Extend the VFIO TPH policy model beyond NO-ST and IV-ST, add DS-ST
policy and introduce VFIO_DEVICE_FEATURE_TPH_RESOLVE for steering tag (ST)
lookup.

- Add VFIO_PCI_TPH_POLICY_DS_ST, extend module parameter valid range
  * DS-ST: expose TPH_RESOLVE for CPU source steering tag lookup;
           ST programming supports NONE and CPU sources
  Note: In this 'DS-ST mode', device-specific ST tables are not preserved
        across PCI resets, userspace must re-establish ST state after
        reset. The kernel cannot validate these ST entries, so this mode
        is not recommended for general virtualization usecases
- Relax TPH control register write check to allow NS/IV/DS mode selection
- Implement TPH_RESOLVE:
  * Support CPU volatile / persistent memory source steering tag resolution
  * Return resolved steering tag (ST) when capability is advertised
- Advertise TPH_RESOLVE capability only when hardware reports DS-ST support
- Update module parameter description to document DS-ST caveat

Signed-off-by: Chengwen Feng <fengchengwen@huawei.com>
---
 drivers/vfio/pci/vfio_pci.c        | 11 +++++-
 drivers/vfio/pci/vfio_pci_config.c |  2 +-
 drivers/vfio/pci/vfio_pci_core.c   | 61 ++++++++++++++++++++++++++++--
 drivers/vfio/pci/vfio_pci_priv.h   |  1 +
 include/uapi/linux/vfio.h          | 37 ++++++++++++++++++
 5 files changed, 105 insertions(+), 7 deletions(-)

diff --git a/drivers/vfio/pci/vfio_pci.c b/drivers/vfio/pci/vfio_pci.c
index 664775bb3526..0369069e7f6a 100644
--- a/drivers/vfio/pci/vfio_pci.c
+++ b/drivers/vfio/pci/vfio_pci.c
@@ -64,7 +64,7 @@ static unsigned int tph_policy;
 static int tph_policy_set(const char *val, const struct kernel_param *kp)
 {
 	return param_set_uint_minmax(val, kp, VFIO_PCI_TPH_POLICY_NO_ST,
-				     VFIO_PCI_TPH_POLICY_IV_ST);
+				     VFIO_PCI_TPH_POLICY_DS_ST);
 }
 static const struct kernel_param_ops tph_param_ops = {
 	.set = tph_policy_set,
@@ -74,7 +74,14 @@ module_param_cb(tph_policy, &tph_param_ops, &tph_policy, 0644);
 MODULE_PARM_DESC(tph_policy,
 	"Global TPH policy level (0=default No-ST):\n"
 	"0 = No-ST mode: ST programming unavailable\n"
-	"1 = Add IV-ST mode: ST programming supports NONE/CPU sources\n");
+	"1 = Add IV-ST mode: ST programming supports NONE/CPU sources\n"
+	"2 = Add DS-ST mode: RESOLVE returns ST for CPU sources;\n"
+	"                    ST programming supports NONE/CPU sources\n"
+	"    Note: In this 'Add DS-ST mode', device-specific ST tables are\n"
+	"          not preserved across PCI resets, userspace must re-establish\n"
+	"          ST state after reset. The kernel cannot validate these ST\n"
+	"          entries, so this mode is not recommended for general\n"
+	"          virtualization usecases.");
 
 static bool vfio_pci_dev_in_denylist(struct pci_dev *pdev)
 {
diff --git a/drivers/vfio/pci/vfio_pci_config.c b/drivers/vfio/pci/vfio_pci_config.c
index 1bff03c4f5ef..a1c485ce3988 100644
--- a/drivers/vfio/pci/vfio_pci_config.c
+++ b/drivers/vfio/pci/vfio_pci_config.c
@@ -1260,7 +1260,7 @@ static int vfio_tph_config_write(struct vfio_pci_core_device *vdev, int pos,
 	cap = vdev->tph_vcap;
 	mode = FIELD_GET(PCI_TPH_CTRL_MODE_SEL_MASK, new_ctrl);
 	req = FIELD_GET(PCI_TPH_CTRL_REQ_EN_MASK, new_ctrl);
-	if (mode > PCI_TPH_ST_IV_MODE || !(cap & (1u << mode)) ||
+	if (mode > PCI_TPH_ST_DS_MODE || !(cap & (1u << mode)) ||
 		req == 0x2 /* reserved */ ||
 		(req == PCI_TPH_REQ_EXT_TPH && !(cap & PCI_TPH_CAP_EXT_TPH)))
 		goto out; /* Drop invalid or unsupported write value. */
diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci_core.c
index c576a8d5b1f7..86c3f6ba5970 100644
--- a/drivers/vfio/pci/vfio_pci_core.c
+++ b/drivers/vfio/pci/vfio_pci_core.c
@@ -1805,12 +1805,17 @@ static void vfio_pci_tph_dev_deinit(struct vfio_pci_core_device *vdev)
 static u32 vfio_pci_tph_get_capability(struct vfio_pci_core_device *vdev)
 {
 	bool has_arch_st;
+	u32 cap = 0;
 
 	has_arch_st = vfio_pci_tph_has_architected_st(vdev);
-	if (!has_arch_st)
-		return 0;
+	if (has_arch_st)
+		cap |= VFIO_DEVICE_TPH_CAP_PROG_ST_NONE |
+		       VFIO_DEVICE_TPH_CAP_PROG_ST_CPU;
 
-	return VFIO_DEVICE_TPH_CAP_PROG_ST_NONE | VFIO_DEVICE_TPH_CAP_PROG_ST_CPU;
+	if (vdev->tph_vcap & PCI_TPH_CAP_ST_DS)
+		cap |= VFIO_DEVICE_TPH_CAP_RESOLVE_CPU_ST;
+
+	return cap;
 }
 
 static int vfio_pci_core_feature_tph(struct vfio_pci_core_device *vdev,
@@ -1855,7 +1860,8 @@ static u32 vfio_pci_tph_get_src_mask(struct vfio_pci_core_device *vdev)
 
 	if (flags & VFIO_DEVICE_TPH_CAP_PROG_ST_NONE)
 		src_mask |= VFIO_DEVICE_TPH_SRC_NONE;
-	if (flags & VFIO_DEVICE_TPH_CAP_PROG_ST_CPU)
+	if (flags & (VFIO_DEVICE_TPH_CAP_PROG_ST_CPU |
+		     VFIO_DEVICE_TPH_CAP_RESOLVE_CPU_ST))
 		src_mask |= VFIO_DEVICE_TPH_SRC_CPU_VOLATILE |
 			    VFIO_DEVICE_TPH_SRC_CPU_PERSISTENT;
 
@@ -2008,6 +2014,50 @@ static int vfio_pci_core_feature_tph_program(struct vfio_pci_core_device *vdev,
 	return ret;
 }
 
+static int vfio_pci_core_feature_tph_resolve(struct vfio_pci_core_device *vdev,
+			u32 flags,
+			struct vfio_device_feature_tph_resolve __user *arg,
+			size_t argsz)
+{
+	struct vfio_device_feature_tph_resolve resolve;
+	u32 user_flags, src_mask;
+	bool extended;
+	u16 tag = 0;
+	int ret;
+
+	if (!vdev->tph_opt_in || !(vdev->tph_vcap & PCI_TPH_CAP_ST_DS))
+		return -EOPNOTSUPP;
+
+	ret = vfio_check_feature(flags, argsz, VFIO_DEVICE_FEATURE_GET,
+				 sizeof(resolve));
+	if (ret != 1)
+		return ret;
+
+	if (copy_from_user(&resolve, arg, sizeof(resolve)))
+		return -EFAULT;
+
+	user_flags = resolve.flags;
+	extended = !!(user_flags & VFIO_DEVICE_TPH_EXTENDED);
+	if (extended && !pcie_ext_tph_supported(vdev->pdev))
+		return -EOPNOTSUPP;
+	user_flags &= ~VFIO_DEVICE_TPH_EXTENDED;
+
+	src_mask = vfio_pci_tph_get_src_mask(vdev) & ~VFIO_DEVICE_TPH_SRC_NONE;
+	if (user_flags & ~src_mask || !is_power_of_2(user_flags))
+		return -EINVAL;
+
+	ret = vfio_pci_tph_resolve_st_tag(vdev->pdev, user_flags, resolve.src,
+					  extended, &tag);
+	if (ret != 0)
+		return ret;
+
+	resolve.valid = VFIO_DEVICE_TPH_VALID_ST;
+	resolve.rsv   = 0;
+	resolve.st    = tag;
+
+	return copy_to_user(arg, &resolve, sizeof(resolve)) ? -EFAULT : 0;
+}
+
 int vfio_pci_core_ioctl_feature(struct vfio_device *device, u32 flags,
 				void __user *arg, size_t argsz)
 {
@@ -2037,6 +2087,9 @@ int vfio_pci_core_ioctl_feature(struct vfio_device *device, u32 flags,
 	case VFIO_DEVICE_FEATURE_TPH_PROGRAM:
 		return vfio_pci_core_feature_tph_program(vdev, flags,
 							 arg, argsz);
+	case VFIO_DEVICE_FEATURE_TPH_RESOLVE:
+		return vfio_pci_core_feature_tph_resolve(vdev, flags,
+							 arg, argsz);
 	default:
 		return -ENOTTY;
 	}
diff --git a/drivers/vfio/pci/vfio_pci_priv.h b/drivers/vfio/pci/vfio_pci_priv.h
index 6b48fa38e51b..6cc8e32d1686 100644
--- a/drivers/vfio/pci/vfio_pci_priv.h
+++ b/drivers/vfio/pci/vfio_pci_priv.h
@@ -14,6 +14,7 @@
 enum vfio_pci_tph_policy {
 	VFIO_PCI_TPH_POLICY_NO_ST = 0,
 	VFIO_PCI_TPH_POLICY_IV_ST,
+	VFIO_PCI_TPH_POLICY_DS_ST,
 };
 
 struct vfio_pci_ioeventfd {
diff --git a/include/uapi/linux/vfio.h b/include/uapi/linux/vfio.h
index c7e2ef172a47..ccf57b5569a0 100644
--- a/include/uapi/linux/vfio.h
+++ b/include/uapi/linux/vfio.h
@@ -1603,6 +1603,9 @@ struct vfio_device_feature_zpci_fmb_read {
  *    device TPH hardware.
  * 5. Program steering tag (ST) table entries by VFIO_DEVICE_FEATURE_TPH_PROGRAM
  *    if the device has an architected ST table.
+ * 6. Query the ST value for a given CPU ID via VFIO_DEVICE_FEATURE_TPH_RESOLVE
+ *    for DS-ST capable devices, userspace may then configure the ST through
+ *    device MMIO or firmware interfaces.
  */
 #define VFIO_DEVICE_FEATURE_TPH			16
 
@@ -1624,6 +1627,10 @@ struct vfio_device_feature_tph {
  * for either volatile or persistent memory type.
  */
 #define VFIO_DEVICE_TPH_CAP_PROG_ST_CPU		(1u << 1)
+/*
+ * Supports resolving a steering tag (ST) from a CPU source handle.
+ */
+#define VFIO_DEVICE_TPH_CAP_RESOLVE_CPU_ST	(1u << 2)
 
 /*
  * VFIO_DEVICE_FEATURE_TPH_PROGRAM - Batch program architected steering tag
@@ -1684,6 +1691,36 @@ struct vfio_device_feature_tph_program {
 /* Source holds a persistent memory CPU ID */
 #define VFIO_DEVICE_TPH_SRC_CPU_PERSISTENT	(1u << 4)
 
+/*
+ * VFIO_DEVICE_FEATURE_TPH_RESOLVE - Resolve TPH attributes from given source
+ *
+ * GET only
+ *
+ * Requires prior successful SET on VFIO_DEVICE_FEATURE_TPH, otherwise
+ * this feature will return error.
+ *
+ * @flags: IN - source type selector (see VFIO_DEVICE_TPH_SRC_*)
+ *         and steering tag namespace selector (see VFIO_DEVICE_TPH_EXTENDED)
+ *         Note: only one source type (except VFIO_DEVICE_TPH_SRC_NONE) is
+ *               permitted; combining source type bits are rejected.
+ * @src:   IN - source identifier, e.g. CPU ID when SRC_CPU_VOLATILE is set
+ *         in flags
+ * @valid: OUT - bitmap indicating valid output fields, see
+ *         VFIO_DEVICE_TPH_VALID_*
+ * @rsv:   OUT - Reserved for future extension, kernel returns zero
+ * @st:    OUT - TPH steering tag (valid when VALID_ST is set in valid)
+ */
+#define VFIO_DEVICE_FEATURE_TPH_RESOLVE		18
+
+struct vfio_device_feature_tph_resolve {
+	__u32 flags;
+	__u32 src;
+	__u8  valid;
+#define VFIO_DEVICE_TPH_VALID_ST (1u << 0) /* st holds valid steering tag */
+	__u8  rsv;
+	__u16 st;
+};
+
 /* -------- API for Type1 VFIO IOMMU -------- */
 
 /**
-- 
2.17.1

