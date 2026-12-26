Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798245152;
	b=gr9+8Kn+HnBuCqseblA3wobxrRWc696nTJuNwxv4HBNjSO4vxR6fawTpY86FjrlURMKU
	 tAxvUlEEZUU4DZIn+MZfVGb41DPpMo131dAvG5r8UvTVvUr5NR5Mxzzvj6cVzS3ikVbmt
	 dqJTNyw8g26kVGffUA8HQnP9fKW2U6Iozaa/Ip/KNqZ2KEP1upMjbSmg/Wgvu9di5HipA
	 li04e5X1ihxfyRZ4X+6S5zkWVv3CYz8x7nA6uucYMY/2glG2RDhSEYIjH5VSr/OPzWyed
	 D1OQcYsWIc2/ouAd/gat+SlRshq/i6Tih3ciDMc2dI0OzkGnbHIU1ppeM81Ey9JgGqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798245152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KS4hUKMGgJ6IZamFNhP4bi8bzN/Iogxp1uJubbKbdE8=;
	b=Ycgh+D+A1QliYUhK/8p68VIDpjQqXK6tblKxKt6FkkqaGBVSpAMDLECYqpqR5RT4Bb0g
	 EC+kJlpA/FS7plkKDi0jCN88akc+373jH9h5VQUEC8OFO27bNkG9DsE7/SeDTYAB65lGo
	 suhHPSCcGJ+5Do1GgYU9hy0YfkAQruLFCbp2F5KpOifJwriuqPbIs/XN6unWFxeD5Yll2
	 8OeUO42s3Ab0BTxn4uLlvMRS74bkxsch1H6Jy8pRA0hWZ9OqRSojLATIWP1wiyoTnRjtI
	 uWl20YwdKeYikTBmt7bsD5V9Ls7GpC+fzA5mjiyscVNHuJgiipv5I2c/a5uracFR7AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddMgNurZ;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C938606A326
	for <linux-pci@vger.kernel.org>; Sat, 26 Dec 2026 00:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C938606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddMgNurZ
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6da6da36764so218634a12.0
        for <linux-pci@vger.kernel.org>; Fri, 25 Dec 2026 16:32:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798245150; x=1798849950; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KS4hUKMGgJ6IZamFNhP4bi8bzN/Iogxp1uJubbKbdE8=;
        b=ddMgNurZzw8y8CtoLeSsge7hgmUd7qpk/NDF1qjo8GXYESGcAu7YZI60ENAjXLXA/y
         /dlGdzLcXVevV7p5NDJZnvPFP3SmOMn8kOOZRKa/VNFL5cIhz9vumW8vAGq7+L8rsRdR
         3e6SDzeFUCVuXS6a/BioS8QyYoZtPJn6apON7KiwC7Jm/1rLmivp9csdnxFZxBtFZuFI
         SFwiPM9LXbvjISC2KK0RRoWjl/IPBhcVtOYcwt7M2t/bwZnEMuTK6uZPIxw0D6FKHgKe
         OwTMHJDXF00hnDGkJrACA7n0I8HkHVfLxEkYMevEA6PkDaEn8IjMgKuCH1R0YUpNkIA5
         fMCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798245150; x=1798849950;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KS4hUKMGgJ6IZamFNhP4bi8bzN/Iogxp1uJubbKbdE8=;
        b=OGBOwrG2DF6t/Ep3SQpktwfy0Hw63Fmv/s4ILxp1+QKYbCabAb+BD5UCqqtNVQnBvK
         uObVm/RTQCIdhHO93VU7Xlt2PjYpthi+Q9Y2uzyIzzbTLWn4bgLkj2pp3bviT4KMV7lx
         +Euvyf8pDGBRCmGFmgtevvx62Q7gRw8b0bYN20MSFTrozauMR4vztb6KIvyAGMyDErb+
         FSwvV954wC/1qPQuAKWG2oXPB5ITzCkOh0DYZ5OnY5V7LZzBYGIt2Hzi1pkS3jTueD7U
         QsSRppEXsoOpv++Ac/WFIbU29m0pa5fxKk4xGE1sNV+yHvmT9A+4FQ2+an1CcTqrtApI
         AIeA==
X-Forwarded-Encrypted: i=1; AL+hErF8oHYcMFOU+YMJBWHFf07rq/EOVvccgmEMjiM6G6n4WzSF3bTvDTR4oQFPsHfzj1V+z+FTPTRf3jI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaHsigLE+TofW6FvIR/DrA6ioY4Wlq/OYmW7rpHueP27d4lheQ
	XW509YZjvKIETvHQoZ4drA3s6cIPoHDVZSxksXm1Ntf8vMihjGSMR95X
X-Gm-Gg: AZFdTZfmGRmgpxhZsiO/6BmilS2L2XNtpcA6uHnCUB2Q7oYp8VZC2w//a6Kt2LBBRfn
	8pfpgXzvpjhUqY3l8L+zkZ+tJdLQjAo5J1RyRIEzcxWYouoD8BzW12tbHVsuQYFLVIX35G8hdc7
	zQteqXWhXg7QJVWlmPNWtAMOQu4qLPnKsPh53CFGi6nOftleoRc/JKy/4U/Vrjo3f8CfoSSXJI5
	6m/TryKM4f8qqTN90edNdvi4KGYT4GxrWo9QaM9YmQA5deQCOVoz387UybGA53CIIzWIZJsZFIu
	UgP1CD2OjXwdP1KZ0f0UQvwg3tFKikdXwvHGYxnGX1pWVASMc7Lcm+mItiMvALJ1/157iMCs8eL
	jWZKd+6rFfJ6I5CwlyLFc8GZIdKdOMl7GMckCyt+Xn68cMm1KiEqVtq0Nlka/Yqwexxqz4sQpS2
	A4sa+md26vyR+ImtZoD3JyxZZbp+YJiCbQVauRVBDOEEZcyNNRj6Tj2vSkABlWRWKIyxORraatv
	JhIyonwH2FvCdNcRkaBWa3IQsuhudiWqF44BIX/zeKZakjMTpdYYdarWZbgQn20mVy7mI9k6uLA
	mO6ZsFGS6/hoS+3pUcMxvLvVHGVtK5/nWSctQ58x4a98RzS80u0XYR3/KKblANMHi8x0a4REOM3
	I
X-Received: by 2002:a05:6402:364a:b0:6d4:4f99:5177 with SMTP id 4fb4d7f45d1cf-6d44fa89589mr5141172a12.38.1798245150474;
        Fri, 25 Dec 2026 16:32:30 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d36dba61c4sm3414853a12.10.2026.12.25.16.32.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:32:30 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: Jim Quinlan <jim2101024@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Rob Herring <robh@kernel.org>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Anatoliy Shulika <shulikaa@icloud.com>,
	bcm-kernel-feedback-list@broadcom.com,
	linux-pci@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH 2/2] PCI: brcmstb: Unmask the MSIs in CPU_INTR1 on BCM4908
Date: Sat, 26 Dec 2026 01:32:26 +0100
Message-ID: <20261226003226.2560732-3-kudzo51@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226003226.2560732-1-kudzo51@gmail.com>
References: <20261226003226.2560732-1-kudzo51@gmail.com>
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

The PCIe core of BCM4908 has an interrupt controller of its own,
CPU_INTR1, between its interrupt blocks and its line to the GIC.
Everything in it is masked after a reset. The MSI block latches an MSI,
CPU_INTR1 shows it as pending, and the CPU does not get an interrupt.

Unmask the output of the MSI block. INTx stays masked: it would raise the
same line, and the MSI handler does not look at it.

The register and the bit are the ones that Broadcom's GPL driver for the
bcm963xx SoCs uses for CPU_INTR1.

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 drivers/pci/controller/pcie-brcmstb.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/pci/controller/pcie-brcmstb.c b/drivers/pci/controller/pcie-brcmstb.c
index 99495281013d..ef8b0bd2f5f5 100644
--- a/drivers/pci/controller/pcie-brcmstb.c
+++ b/drivers/pci/controller/pcie-brcmstb.c
@@ -159,6 +159,13 @@
 #define  MSI_INT_MASK_SET		0x10
 #define  MSI_INT_MASK_CLR		0x14
 
+/*
+ * BCM4908: level-1 interrupt controller between the interrupt blocks of
+ * the PCIe core and the GIC. Everything in it is masked after a reset.
+ */
+#define PCIE_CPU_INTR1_MASK_CLR				0x940c
+#define  PCIE_CPU_INTR1_MSI				BIT(9)
+
 /* Error report registers */
 #define PCIE_OUTB_ERR_TREAT				0x6000
 #define  PCIE_OUTB_ERR_TREAT_CONFIG		0x1
@@ -946,6 +953,14 @@ static int brcm_pcie_post_setup_bcm2712(struct brcm_pcie *pcie)
 	return 0;
 }
 
+static int brcm_pcie_post_setup_bcm4908(struct brcm_pcie *pcie)
+{
+	/* INTx stays masked: the MSI handler on the same GIC line ignores it */
+	writel(PCIE_CPU_INTR1_MSI, pcie->base + PCIE_CPU_INTR1_MASK_CLR);
+
+	return 0;
+}
+
 static void add_inbound_win(struct inbound_win *b, u8 *count, u64 size,
 			    u64 cpu_addr, u64 pci_offset)
 {
@@ -1991,6 +2006,7 @@ static const struct pcie_cfg_data bcm4908_cfg = {
 	.soc_base	= BCM4908,
 	.perst_set	= brcm_pcie_perst_set_4908,
 	.bridge_sw_init_set = brcm_pcie_bridge_sw_init_set_generic,
+	.post_setup	= brcm_pcie_post_setup_bcm4908,
 	.num_inbound_wins = 3,
 	.quirks		= CFG_QUIRK_PERST_PCIE_REV_CUTOFF,
 	.flags		= CFG_FLG_HAS_UBUS_REMAP,
-- 
2.98.0

