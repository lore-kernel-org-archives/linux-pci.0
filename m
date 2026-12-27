Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798411634;
	b=a5yX8z8N1vB1l2T3kiOJ+56CWR2LrzET+It2Y5DqJgzMt5VKaD+L7pk+ZAb1oItJBQpe
	 xatU1i7UmJsjW2rdfw4AQSO/2SenU4ScJUnZNwJddwZZQ7pYthJl1Y4lbF9QKBCOlHeI8
	 ACgrO6yVqYgCvOwZDK9kxIQwXU1wDcqrh0d0S/jaLMHX07HOBQoIHOoqR9z+kGqyBjxrz
	 kYAbV5/W5ouMdVZmf+WxCg9rer1jF2oaB4hK5kKFoCY9xjgH9I+r1C7T3TW615fM/V3+8
	 zQOeryIy0gQUuGYZS83q73rDFxCbi3TwO2rJiYLbhaxIjQwCiAijHxnxaqhJhukdH4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798411634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=H4b99gssCDg9am7HOvX38y41sGvkwWMMQNoy/JKfSA0=;
	b=KzF/B9WoHMmiSFse2srl/0/b8QTp+C+XElQQkw0vvdwxS5Z+XJCPhkVx4n6N2G1CjPux
	 WJFZ0OmXpKR+hUCTVdyqbdGPsQIwB6YAdR96Qjy3wA0hiDeQBQeEgRvxexIvIBb1adecY
	 kw6JjfcxcWi2R/9MbVzTAEddM6mlcUtxAvWazwYLFFpGSPbArt0mkuDbKtHGwKGbordtZ
	 aERiVHyhd6K02zrus8Ny/aKNYEoaxXohtknlLwb8YRNUEVCE17saw9fkDi3UdDhDEW+uf
	 44wuEmK+SrAxawdQIxUn66cC/MEk4bZkifNDtjJw+X2d9lIrXkcgkGnJW3ncLiAs1uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="F/QEX/uF";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A2E960A2611
	for <linux-pci@vger.kernel.org>; Sun, 27 Dec 2026 22:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A2E960A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F/QEX/uF
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso29697995e9.2
        for <linux-pci@vger.kernel.org>; Sun, 27 Dec 2026 14:47:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798411631; x=1799016431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H4b99gssCDg9am7HOvX38y41sGvkwWMMQNoy/JKfSA0=;
        b=F/QEX/uFBnXzvR5z0iHbWyG+/aa7DLJhXOHAwhBTCLRGF08+rZ8uK9I8wd2x9ICV8B
         znhO6YVIvyZnleQ5u3/H7wvOfvL+9YUkcSDnr4MiyVqDDUREw/Qe3i7YwWY8ec9iJg/M
         aJuQNN7dSULgIa9nzSjkPXoK9rjp6xJd+deXQZqFOoV2cKOxVzkeA3oLXRmbWqQ3vgO/
         jW4pSJ57EPxB6KsS/xXiG0ifLj9b+HF3e7kUJ5pYgUgXO11GAJUvxQK+Rj/bFcztxOO0
         gR8POtLcG2njnD2DqUe6Y4Hn5mFUp50V1sJNN25NP6D6/Ro0jyAg8Fm3hZQL/UQXeBLL
         f/Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798411631; x=1799016431;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H4b99gssCDg9am7HOvX38y41sGvkwWMMQNoy/JKfSA0=;
        b=PNK736nU98g73RjyPxpphEkNsckSohEPxVC3tyVfvK7yfNxXLF7lwqpPiczOWO6vkm
         ea9/GRFeQvmFV/C+j9YK5Q2SQYDHaLyo7DakJ9PE/i8GPVnhPjdxc4VqzqD3LlEDKKmz
         ockwjim5Jm6CJ1gn2WOZdnrjcPxOkjUyAztIgMXwIBRClOQYNMF2XpV5mCB8OQ8Ff1+H
         HX4q1wEdxRdtPU1hrhDA7zemDMTmCQRD7efuoQGThn6WMct66X3rJOgToWTeS9bMyOap
         Gt5EQ0LlGcUwS6Fk3FEAeyTJb2oiQ5c5ps1/e5szTEA08qEfago/DmbjoKNhonnWLi1B
         tXhA==
X-Forwarded-Encrypted: i=1; AL+hErFrLCF7f7kbJlOg3t6FzygeFjMLOhDCjil9Uex4qogRzWvQBzxK5lDYoYMLm3DQNi6c7RGZYRCVKvA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+6Fl3tytisbukD59GPCM3czAoOlhK0VfIOuTIOTusER7GdM2S
	XnZvpNj2p93FIeuWi9o7Uchb/W30Z2/bU2GzPo7cFRRZ2OTClKqpd60U
X-Gm-Gg: AZFdTZfntzQGsuso5aKkpf6RZQ/t7Rojx3e3DDlyI6sDsoORUC86wj6+WCMSr9tGlon
	XbUr059R10y0WcTV2tUNktimm75r+bw0nLROOveBeD5//2dQN7mJzx0YhI0ejclthnlAB3U5xP+
	zsvPmO8r5juUiDMPFydqryXPZOJwf4/foJkyJjjDSEWV6CfmFU8Uf2/XssIkChjfPlA/6IaGvz4
	kitQjHRrA34BVyjxPpjbNydSJT5jLHVQbaaeN5u9eUEbfovAdM+MAQXUybZmP0JlrNTthIYNlNR
	o9pNBj1o1vhWWkWRTvFCEOsZZGAGAGgLs11mCw3AI3voi5OnzlnZqaKdXtittbhG3uZKXNex+4J
	UMH+q3uroQhiug/RV0x4NcHNJg09d2sizEPPv5IrrAdBrDiQEiKAeS7J/8LNJRZZbbB7PVs3783
	UeYph45Ua5N/B84JuG7Dk6+aTHwGblQ72tvGaOh0ydz8rI3AX6UuqS0VPkmCqx2tnoEq6Vct3HN
	exKE8dQP3Ro6r5AXdzwEIqRSRhYhghxBNmHBPIpKHfOdsUDlFzHcR6YmOs9S/SiNxypR7+bZumq
	g6NOfuy5iuLHqsPWuVQnfGw8oO32rz4vX+XqmqagBp//AzTiThRl/znBwXyTebfJijY/zsDxUk9
	9q1kMxCY2ZIMKz6TZnyX5UX3Z6aVIQHwFI1NoCHKWdZ6VzwMUKmvk0rduzj3bHja5pgb5moTXx9
	ymxJ0aTHkdNefKsclTO9r6lS27K1G/oA==
X-Received: by 2002:a05:600c:1d29:b0:4bd:cc48:2506 with SMTP id 5b1f17b1804b1-4bdcf8cc1f5mr265197825e9.15.1798411630706;
        Sun, 27 Dec 2026 14:47:10 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:ed2f:af9e:d82c:597d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm384515835e9.0.2026.12.27.14.47.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:47:10 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org
Cc: linux-renesas-soc@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	linux-kernel@vger.kernel.org,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	stable@vger.kernel.org
Subject: [PATCH 7/7] PCI: rzg3s-host: Support multiple MSI receive register groups
Date: Sun, 27 Dec 2026 22:46:58 +0000
Message-ID: <20261227224658.152862-8-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227224658.152862-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261227224658.152862-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

The MSI receive logic has up to 16 register groups (MSIRCVEn,
MSIRCVMSGDATAn, MSIRCVMSKn and MSIRCVSTATn), each handling 32 MSIs.
With Message Data Enable set, an incoming MSI is recorded in the group
whose message data matches Message Data[31:5], at the status bit
selected by Message Data[4:0].

The driver only uses group 0, so it is limited to 32 MSIs even on SoCs
that implement more groups.

Add the number of groups to the SoC data: 16 for RZ/G3E and RZ/V2H(P),
and 1 for RZ/G3S and RZ/G3L. The MSI data is the hwirq, so program
group n with message data n * 32, making it match hwirqs n * 32 to
n * 32 + 31. Size the MSI bitmap, IRQ domain and MSI window from the
number of groups. This raises the number of MSIs on RZ/G3E and
RZ/V2H(P) to 512. MSI-X is still not supported, so a single device can
use at most 32 vectors; the larger pool helps when several devices use
MSI.

All groups share the single INTMSI_RC interrupt, and there is no
summary register. Reading every group's status register on each
interrupt would add 16 MMIO reads to every MSI. Track which groups have
MSIs allocated and read only those, so the common single-device case
still needs one status read per interrupt. Clear the status bits of a
region when it is allocated and freed, so stale bits in a group that is
no longer read cannot be left behind.

RZ/G3S and RZ/G3L keep their current behaviour.

Fixes: 007c7304d80f ("PCI: rzg3s-host: Add support for RZ/V2H(P) SoC")
Fixes: 8197ec49a206 ("PCI: rzg3s-host: Add support for RZ/G3E PCIe controller")
Cc: stable@vger.kernel.org
Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Reviewed-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 drivers/pci/controller/pcie-rzg3s-host.c | 164 ++++++++++++++++-------
 1 file changed, 119 insertions(+), 45 deletions(-)

diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/controller/pcie-rzg3s-host.c
index aa0320371895..f9a64ba635c0 100644
--- a/drivers/pci/controller/pcie-rzg3s-host.c
+++ b/drivers/pci/controller/pcie-rzg3s-host.c
@@ -130,13 +130,16 @@
 #define RZG3S_PCI_RESET_RST_GP_B		BIT(1)
 #define RZG3S_PCI_RESET_RST_B			BIT(0)
 
-#define RZG3S_PCI_MSIRE(id)			(0x600 + (id) * 0x10)
+#define RZG3S_PCI_MSIRE(group)			(0x600 + (group) * 0x10)
 #define RZG3S_PCI_MSIRE_ENA			BIT(0)
 
-#define RZG3S_PCI_MSIRM(id)			(0x608 + (id) * 0x10)
+#define RZG3S_PCI_MSIRMD(group)			(0x604 + (group) * 0x10)
+#define RZG3S_PCI_MSIRMD_DATA			GENMASK(31, 5)
+
+#define RZG3S_PCI_MSIRM(group)			(0x608 + (group) * 0x10)
 
 /* Register is R/W1C, it doesn't require locking. */
-#define RZG3S_PCI_MSIRS(id)			(0x60c + (id) * 0x10)
+#define RZG3S_PCI_MSIRS(group)			(0x60c + (group) * 0x10)
 
 #define RZG3S_PCI_AWBASEL(id)			(0x1000 + (id) * 0x20)
 #define RZG3S_PCI_AWBASEL_WIN_ENA		BIT(0)
@@ -181,10 +184,13 @@
 /* Maximum number of windows */
 #define RZG3S_MAX_WINDOWS			8
 
-/* Number of MSI interrupts per register */
-#define RZG3S_PCI_MSI_INT_PER_REG		32
-/* The number of MSI interrupts */
-#define RZG3S_PCI_MSI_INT_NR			RZG3S_PCI_MSI_INT_PER_REG
+/* Number of MSI interrupts per MSI receive register group */
+#define RZG3S_PCI_MSI_INT_PER_GROUP		32
+/* Maximum number of MSI receive register groups */
+#define RZG3S_PCI_MSI_MAX_GROUPS		16
+/* Maximum number of MSI interrupts */
+#define RZG3S_PCI_MSI_INT_MAX			(RZG3S_PCI_MSI_MAX_GROUPS * \
+						 RZG3S_PCI_MSI_INT_PER_GROUP)
 
 /* Timeouts experimentally determined */
 #define RZG3S_REQ_ISSUE_TIMEOUT_US		2500
@@ -257,6 +263,7 @@ struct rzg3s_pcie_leqctl {
  * struct rzg3s_pcie_msi - RZ/G3S PCIe MSI data structure
  * @domain: IRQ domain
  * @map: bitmap with the allocated MSIs
+ * @groups: bitmap of MSI receive register groups with allocated MSIs
  * @dma_addr: address of the allocated MSI window
  * @window_base: base address of the MSI window
  * @pages: allocated pages for MSI window mapping
@@ -265,7 +272,8 @@ struct rzg3s_pcie_leqctl {
  */
 struct rzg3s_pcie_msi {
 	struct irq_domain *domain;
-	DECLARE_BITMAP(map, RZG3S_PCI_MSI_INT_NR);
+	unsigned long *map;
+	unsigned long groups;
 	dma_addr_t dma_addr;
 	dma_addr_t window_base;
 	unsigned long pages;
@@ -305,6 +313,7 @@ struct rzg3s_pcie_host;
  * @num_cfg_resets: number of configuration resets
  * @num_pcie_controllers: number of PCIe controllers
  * @num_leqctl_entries: number of LEQCTL entries
+ * @num_groups: number of MSI receive register groups
  * @autonomous_eq: Flag indicating if autonomous equalization should be enabled
  */
 struct rzg3s_pcie_soc_data {
@@ -322,6 +331,7 @@ struct rzg3s_pcie_soc_data {
 	u8 num_cfg_resets;
 	u8 num_pcie_controllers;
 	u8 num_leqctl_entries;
+	u8 num_groups;
 	bool autonomous_eq;
 };
 
@@ -389,6 +399,11 @@ struct rzg3s_pcie_host {
 static DEFINE_SPINLOCK(rzv2h_lane_lock);
 static u8 rzv2h_num_total_lanes;
 
+static unsigned int rzg3s_pcie_get_num_msi(struct rzg3s_pcie_host *host)
+{
+	return host->data->num_groups * RZG3S_PCI_MSI_INT_PER_GROUP;
+}
+
 static int rzg3s_sysc_config_func(struct rzg3s_sysc *sysc,
 				  enum rzg3s_sysc_func_id fid, u32 val)
 {
@@ -608,11 +623,11 @@ static void rzg3s_pcie_intx_irq_handler(struct irq_desc *desc)
 
 static irqreturn_t rzg3s_pcie_msi_irq(int irq, void *data)
 {
-	u8 regs = RZG3S_PCI_MSI_INT_NR / RZG3S_PCI_MSI_INT_PER_REG;
-	DECLARE_BITMAP(bitmap, RZG3S_PCI_MSI_INT_NR) = {0};
+	DECLARE_BITMAP(bitmap, RZG3S_PCI_MSI_INT_MAX) = {0};
 	struct rzg3s_pcie_host *host = data;
 	struct rzg3s_pcie_msi *msi = &host->msi;
-	unsigned long bit;
+	unsigned long groups, group, bit;
+	unsigned int num_msi;
 	u32 status;
 
 	status = readl_relaxed(host->axi + RZG3S_PCI_PINTRCVIS);
@@ -625,23 +640,30 @@ static irqreturn_t rzg3s_pcie_msi_irq(int irq, void *data)
 	writel_relaxed(RZG3S_PCI_MSGRCVIS_MRI,
 		       host->axi + RZG3S_PCI_MSGRCVIS);
 
-	for (u8 reg_id = 0; reg_id < regs; reg_id++) {
-		status = readl_relaxed(host->axi + RZG3S_PCI_MSIRS(reg_id));
-		bitmap_write(bitmap, status, reg_id * RZG3S_PCI_MSI_INT_PER_REG,
-			     RZG3S_PCI_MSI_INT_PER_REG);
+	/*
+	 * All groups share INTMSI_RC and there is no summary register. Only
+	 * read the groups that have MSIs allocated, every MMIO read is a round
+	 * trip to the controller and this runs once per MSI.
+	 */
+	groups = READ_ONCE(msi->groups);
+	for_each_set_bit(group, &groups, host->data->num_groups) {
+		status = readl_relaxed(host->axi + RZG3S_PCI_MSIRS(group));
+		bitmap_write(bitmap, status, group * RZG3S_PCI_MSI_INT_PER_GROUP,
+			     RZG3S_PCI_MSI_INT_PER_GROUP);
 	}
 
-	for_each_set_bit(bit, bitmap, RZG3S_PCI_MSI_INT_NR) {
+	num_msi = rzg3s_pcie_get_num_msi(host);
+	for_each_set_bit(bit, bitmap, num_msi) {
 		int ret;
 
 		ret = generic_handle_domain_irq(msi->domain, bit);
 		if (ret) {
-			u8 reg_bit = bit % RZG3S_PCI_MSI_INT_PER_REG;
-			u8 reg_id = bit / RZG3S_PCI_MSI_INT_PER_REG;
+			u8 reg_bit = bit % RZG3S_PCI_MSI_INT_PER_GROUP;
 
+			group = bit / RZG3S_PCI_MSI_INT_PER_GROUP;
 			/* Unknown MSI, just clear it */
 			writel_relaxed(BIT(reg_bit),
-				       host->axi + RZG3S_PCI_MSIRS(reg_id));
+				       host->axi + RZG3S_PCI_MSIRS(group));
 		}
 	}
 
@@ -652,22 +674,22 @@ static void rzg3s_pcie_msi_irq_ack(struct irq_data *d)
 {
 	struct rzg3s_pcie_msi *msi = irq_data_get_irq_chip_data(d);
 	struct rzg3s_pcie_host *host = rzg3s_msi_to_host(msi);
-	u8 reg_bit = d->hwirq % RZG3S_PCI_MSI_INT_PER_REG;
-	u8 reg_id = d->hwirq / RZG3S_PCI_MSI_INT_PER_REG;
+	u8 reg_bit = d->hwirq % RZG3S_PCI_MSI_INT_PER_GROUP;
+	u8 group = d->hwirq / RZG3S_PCI_MSI_INT_PER_GROUP;
 
-	writel_relaxed(BIT(reg_bit), host->axi + RZG3S_PCI_MSIRS(reg_id));
+	writel_relaxed(BIT(reg_bit), host->axi + RZG3S_PCI_MSIRS(group));
 }
 
 static void rzg3s_pcie_msi_irq_mask(struct irq_data *d)
 {
 	struct rzg3s_pcie_msi *msi = irq_data_get_irq_chip_data(d);
 	struct rzg3s_pcie_host *host = rzg3s_msi_to_host(msi);
-	u8 reg_bit = d->hwirq % RZG3S_PCI_MSI_INT_PER_REG;
-	u8 reg_id = d->hwirq / RZG3S_PCI_MSI_INT_PER_REG;
+	u8 reg_bit = d->hwirq % RZG3S_PCI_MSI_INT_PER_GROUP;
+	u8 group = d->hwirq / RZG3S_PCI_MSI_INT_PER_GROUP;
 
 	guard(raw_spinlock_irqsave)(&host->hw_lock);
 
-	rzg3s_pcie_update_bits(host->axi, RZG3S_PCI_MSIRM(reg_id), BIT(reg_bit),
+	rzg3s_pcie_update_bits(host->axi, RZG3S_PCI_MSIRM(group), BIT(reg_bit),
 			       BIT(reg_bit));
 }
 
@@ -675,12 +697,12 @@ static void rzg3s_pcie_msi_irq_unmask(struct irq_data *d)
 {
 	struct rzg3s_pcie_msi *msi = irq_data_get_irq_chip_data(d);
 	struct rzg3s_pcie_host *host = rzg3s_msi_to_host(msi);
-	u8 reg_bit = d->hwirq % RZG3S_PCI_MSI_INT_PER_REG;
-	u8 reg_id = d->hwirq / RZG3S_PCI_MSI_INT_PER_REG;
+	u8 reg_bit = d->hwirq % RZG3S_PCI_MSI_INT_PER_GROUP;
+	u8 group = d->hwirq / RZG3S_PCI_MSI_INT_PER_GROUP;
 
 	guard(raw_spinlock_irqsave)(&host->hw_lock);
 
-	rzg3s_pcie_update_bits(host->axi, RZG3S_PCI_MSIRM(reg_id), BIT(reg_bit),
+	rzg3s_pcie_update_bits(host->axi, RZG3S_PCI_MSIRM(group), BIT(reg_bit),
 			       0);
 }
 
@@ -712,16 +734,48 @@ static struct irq_chip rzg3s_pcie_msi_bottom_chip = {
 	.irq_compose_msi_msg	= rzg3s_pcie_irq_compose_msi_msg,
 };
 
+/* Must be called with msi->map_lock held */
+static void rzg3s_pcie_msi_update_groups(struct rzg3s_pcie_msi *msi)
+{
+	struct rzg3s_pcie_host *host = rzg3s_msi_to_host(msi);
+	unsigned long groups = 0;
+
+	for (unsigned int group = 0; group < host->data->num_groups; group++) {
+		if (bitmap_read(msi->map, group * RZG3S_PCI_MSI_INT_PER_GROUP,
+				RZG3S_PCI_MSI_INT_PER_GROUP))
+			__set_bit(group, &groups);
+	}
+
+	WRITE_ONCE(msi->groups, groups);
+}
+
+static void rzg3s_pcie_msi_clear_status(struct rzg3s_pcie_host *host,
+					irq_hw_number_t hwirq,
+					unsigned int order)
+{
+	unsigned int reg_bit = hwirq % RZG3S_PCI_MSI_INT_PER_GROUP;
+	unsigned int group = hwirq / RZG3S_PCI_MSI_INT_PER_GROUP;
+
+	writel_relaxed(GENMASK(reg_bit + BIT(order) - 1, reg_bit),
+		       host->axi + RZG3S_PCI_MSIRS(group));
+}
+
 static int rzg3s_pcie_msi_domain_alloc(struct irq_domain *domain,
 				       unsigned int virq, unsigned int nr_irqs,
 				       void *args)
 {
 	struct rzg3s_pcie_msi *msi = domain->host_data;
+	struct rzg3s_pcie_host *host = rzg3s_msi_to_host(msi);
+	unsigned int order = order_base_2(nr_irqs);
 	int hwirq;
 
 	scoped_guard(mutex, &msi->map_lock) {
-		hwirq = bitmap_find_free_region(msi->map, RZG3S_PCI_MSI_INT_NR,
-						order_base_2(nr_irqs));
+		hwirq = bitmap_find_free_region(msi->map, rzg3s_pcie_get_num_msi(host),
+						order);
+		if (hwirq >= 0) {
+			rzg3s_pcie_msi_clear_status(host, hwirq, order);
+			rzg3s_pcie_msi_update_groups(msi);
+		}
 	}
 
 	if (hwirq < 0)
@@ -742,10 +796,19 @@ static void rzg3s_pcie_msi_domain_free(struct irq_domain *domain,
 {
 	struct irq_data *d = irq_domain_get_irq_data(domain, virq);
 	struct rzg3s_pcie_msi *msi = domain->host_data;
+	struct rzg3s_pcie_host *host = rzg3s_msi_to_host(msi);
+	unsigned int order = order_base_2(nr_irqs);
 
 	guard(mutex)(&msi->map_lock);
 
-	bitmap_release_region(msi->map, d->hwirq, order_base_2(nr_irqs));
+	/*
+	 * The MSI handler skips empty groups. Clear stale status (W1C) for
+	 * the entire reserved region before releasing it, including any
+	 * padding from rounding nr_irqs up to a power of two.
+	 */
+	rzg3s_pcie_msi_clear_status(host, d->hwirq, order);
+	bitmap_release_region(msi->map, d->hwirq, order);
+	rzg3s_pcie_msi_update_groups(msi);
 }
 
 static const struct irq_domain_ops rzg3s_pcie_msi_domain_ops = {
@@ -777,7 +840,7 @@ static int rzg3s_pcie_msi_allocate_domains(struct rzg3s_pcie_msi *msi)
 	struct irq_domain_info info = {
 		.fwnode		= dev_fwnode(dev),
 		.ops		= &rzg3s_pcie_msi_domain_ops,
-		.size		= RZG3S_PCI_MSI_INT_NR,
+		.size		= rzg3s_pcie_get_num_msi(host),
 		.host_data	= msi,
 	};
 
@@ -792,15 +855,13 @@ static int rzg3s_pcie_msi_allocate_domains(struct rzg3s_pcie_msi *msi)
 
 static int rzg3s_pcie_msi_hw_setup(struct rzg3s_pcie_host *host)
 {
-	u8 regs = RZG3S_PCI_MSI_INT_NR / RZG3S_PCI_MSI_INT_PER_REG;
 	struct rzg3s_pcie_msi *msi = &host->msi;
 
 	/*
-	 * Set MSI window size. HW will set the window to
-	 * RZG3S_PCI_MSI_INT_NR * 4 bytes.
+	 * Set MSI window size. HW will set the window to num_msi * 4 bytes.
 	 */
 	writel_relaxed(FIELD_PREP(RZG3S_PCI_MSIRCVWMSKL_MASK,
-				  RZG3S_PCI_MSI_INT_NR - 1),
+				  rzg3s_pcie_get_num_msi(host) - 1),
 		       host->axi + RZG3S_PCI_MSIRCVWMSKL);
 
 	/* Set MSI window address and enable MSI window */
@@ -811,10 +872,17 @@ static int rzg3s_pcie_msi_hw_setup(struct rzg3s_pcie_host *host)
 		       RZG3S_PCI_MSIRCVWADRL_MSG_DATA_ENA,
 		       host->axi + RZG3S_PCI_MSIRCVWADRL);
 
-	/* Set MSI receive enable */
-	for (u8 reg_id = 0; reg_id < regs; reg_id++) {
+	/*
+	 * With Message Data Enable set, an MSI is recorded in register group
+	 * n when Message Data[31:5] matches the group's message data, at the
+	 * status bit selected by Message Data[4:0]. The MSI data is the hwirq,
+	 * so give group n the message data n * 32 and enable it.
+	 */
+	for (u8 group = 0; group < host->data->num_groups; group++) {
+		writel_relaxed(FIELD_PREP(RZG3S_PCI_MSIRMD_DATA, group),
+			       host->axi + RZG3S_PCI_MSIRMD(group));
 		writel_relaxed(RZG3S_PCI_MSIRE_ENA,
-			       host->axi + RZG3S_PCI_MSIRE(reg_id));
+			       host->axi + RZG3S_PCI_MSIRE(group));
 	}
 
 	/* Enable message receive interrupts */
@@ -831,7 +899,7 @@ static int rzg3s_pcie_msi_hw_setup(struct rzg3s_pcie_host *host)
 
 static int rzg3s_pcie_msi_setup(struct rzg3s_pcie_host *host)
 {
-	size_t size = RZG3S_PCI_MSI_INT_NR * sizeof(u32);
+	size_t size = rzg3s_pcie_get_num_msi(host) * sizeof(u32);
 	struct rzg3s_pcie_msi *msi = &host->msi;
 	struct device *dev = host->dev;
 	int id, ret;
@@ -900,8 +968,6 @@ static int rzg3s_pcie_msi_setup(struct rzg3s_pcie_host *host)
 
 static void rzg3s_pcie_msi_hw_teardown(struct rzg3s_pcie_host *host)
 {
-	u8 regs = RZG3S_PCI_MSI_INT_NR / RZG3S_PCI_MSI_INT_PER_REG;
-
 	/* Disable MSI */
 	rzg3s_pcie_update_bits(host->axi, RZG3S_PCI_PINTRCVIE,
 			       RZG3S_PCI_PINTRCVIE_MSI, 0);
@@ -911,8 +977,8 @@ static void rzg3s_pcie_msi_hw_teardown(struct rzg3s_pcie_host *host)
 			       RZG3S_PCI_MSGRCVIE_MSG_RCV, 0);
 
 	/* Disable MSI receive enable */
-	for (u8 reg_id = 0; reg_id < regs; reg_id++)
-		writel_relaxed(0, host->axi + RZG3S_PCI_MSIRE(reg_id));
+	for (u8 group = 0; group < host->data->num_groups; group++)
+		writel_relaxed(0, host->axi + RZG3S_PCI_MSIRE(group));
 
 	/* Disable MSI window */
 	writel_relaxed(0, host->axi + RZG3S_PCI_MSIRCVWADRL);
@@ -920,7 +986,7 @@ static void rzg3s_pcie_msi_hw_teardown(struct rzg3s_pcie_host *host)
 
 static void rzg3s_pcie_teardown_msi(struct rzg3s_pcie_host *host)
 {
-	size_t size = RZG3S_PCI_MSI_INT_NR * sizeof(u32);
+	size_t size = rzg3s_pcie_get_num_msi(host) * sizeof(u32);
 	struct rzg3s_pcie_msi *msi = &host->msi;
 
 	rzg3s_pcie_msi_hw_teardown(host);
@@ -945,6 +1011,10 @@ static int rzg3s_pcie_init_msi(struct rzg3s_pcie_host *host)
 	if (ret)
 		return ret;
 
+	msi->map = devm_bitmap_zalloc(dev, rzg3s_pcie_get_num_msi(host), GFP_KERNEL);
+	if (!msi->map)
+		return -ENOMEM;
+
 	msi->irq = platform_get_irq_byname(pdev, "msi");
 	if (msi->irq < 0)
 		return dev_err_probe(dev, msi->irq, "Failed to get MSI IRQ!\n");
@@ -2145,6 +2215,7 @@ static const struct rzg3s_pcie_soc_data rzg3s_soc_data = {
 	.cfg_resets = rzg3s_soc_cfg_resets,
 	.num_cfg_resets = ARRAY_SIZE(rzg3s_soc_cfg_resets),
 	.num_pcie_controllers = 1,
+	.num_groups = 1,
 	.config_post_init = rzg3s_pcie_config_post_init,
 	.config_deinit = rzg3s_pcie_config_deinit,
 	.init_phy = rzg3s_soc_pcie_init_phy,
@@ -2171,6 +2242,7 @@ static const struct rzg3s_pcie_soc_data rzg3e_soc_data = {
 	.power_resets = rzg3e_soc_power_resets,
 	.num_power_resets = ARRAY_SIZE(rzg3e_soc_power_resets),
 	.num_pcie_controllers = 1,
+	.num_groups = RZG3S_PCI_MSI_MAX_GROUPS,
 	.config_pre_init = rzg3e_pcie_config_pre_init,
 	.config_post_init = rzg3e_pcie_config_post_init,
 	.config_deinit = rzg3e_pcie_config_deinit,
@@ -2198,6 +2270,7 @@ static const struct rzg3s_pcie_soc_data rzg3l_soc_data = {
 	.power_resets = rzg3e_soc_power_resets,
 	.num_power_resets = ARRAY_SIZE(rzg3e_soc_power_resets),
 	.num_pcie_controllers = 1,
+	.num_groups = 1,
 	.config_pre_init = rzg3e_pcie_config_pre_init,
 	.config_post_init = rzg3e_pcie_config_post_init,
 	.config_deinit = rzg3e_pcie_config_deinit,
@@ -2222,6 +2295,7 @@ static const struct rzg3s_pcie_soc_data rzv2h_soc_data = {
 	.power_resets = rzg3e_soc_power_resets,
 	.num_power_resets = ARRAY_SIZE(rzg3e_soc_power_resets),
 	.num_pcie_controllers = 2,
+	.num_groups = RZG3S_PCI_MSI_MAX_GROUPS,
 	.config_pre_init = rzg3e_pcie_config_pre_init,
 	.config_post_init = rzg3e_pcie_config_post_init,
 	.config_deinit = rzg3e_pcie_config_deinit,
-- 
2.56.1

