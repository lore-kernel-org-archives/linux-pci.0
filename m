Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798433856;
	b=FysS5Nd4jlPGiiA6p86HBiLGJc4zfSxUjVdclJTJ5w3go7KiE1nm2fabW8Si2oyt0rCR
	 XOAJYC3W51UbYWaFeyWfh21DNzBWrwGdnw9bOqWajDXMQN73r1Fa7GN/rDuQ144VXmltF
	 IIHhq4Bd48dF2n4dZWajB+vCJJWt8lPaqWBK3kOF4/iPg5pFAqTHi+Vkh0lN86S3Vmr9E
	 igQtaFvvrjK1ZkBkPb64SYaQs9TeSBASO2DuPN6n6xqwkW4ao+TFdZq8OngHTHZn8LAL+
	 6xUITZligpXQtdzTkHUJT1dh/VEaOIEAfm6CCWrDsa25DJ0WzCZHpJ/Oa2Fg8AhMkfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798433856;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b5TmgGQkGEM/RwC+xQVeKM1Qoz9XK/wUzhQNPIAhgLs=;
	b=wqzAyXb5O7LZ/wyk/kMq48/My0wzJJv946rzM7A2KEDXer+pD/pXl2QssIauBcgOPqp+
	 N1/UtzkNmrKcbzoRGtx7SNRP8cuUOVnyxJdPxuMfptjv0GQSDJVcwtK6bXXvSSN6MJ1+s
	 HlUkw5s9D+osUJUPULClwNtV2H4DAZ5ZOT1K20oBIYh0aU4b4oevAZ9qWcUb4jGzEislW
	 9lE6sPXcDJcosJ3HvR7iqB427HAsoiTB1rfOn3lTaFfflbYpAypuObiAnEq1ljF6htkaa
	 6ypujiu2WCBhpthwkAyRUNw59NJSYVWU+SuEycTc9RuPTMQv2YVE7JDQBfzPrxi37Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ho2UeLmB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FIpryMfg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC731606A31F
	for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 04:57:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC731606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ho2UeLmB;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FIpryMfg
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3pGBD106516
	for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 04:57:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=b5TmgGQkGEM/RwC+xQVeKM
	1Qoz9XK/wUzhQNPIAhgLs=; b=Ho2UeLmBPMJxlCNnkWNAo12AA6Act/RH8FQ+gg
	XoASPdUxfqt2g65kQQpe9EAbBMZ+9nmOoCqb8IL3ttuDfkNpJQ5PeT+ikz2uJYsB
	1er6uIx8BmBCr/uXNcQ+1liAiTmQg7448hkbBh6lIaUhUvizGJSBfu7WDwCNOU8A
	a5F/h+rtnDTLQImc65D83mgVCJUbAXNYQ57vSyN7v92tBI9qoNvxugpTKL8r5AWo
	XqIDe777PjKLI3OMe97woCAIEHGeVC5R/Vs8m+1hP44lulUIuDmk7QVyYJ3Uia8O
	WjCHTOY71DvZBvNnXusaZbGKt52wl7Z6YGafiydM3YFRJCzg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt2xp461a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 04:57:29 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0d2faaaccso3923831b3a.1
        for <linux-pci@vger.kernel.org>; Sun, 27 Dec 2026 20:57:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798433848; x=1799038648; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=b5TmgGQkGEM/RwC+xQVeKM1Qoz9XK/wUzhQNPIAhgLs=;
        b=FIpryMfghYqcd3k2yeFI64b465T0tXot+bVBXRNpq/7oYJreWhaCMnSk/Y8NjnINcw
         jdE9ucJRqJVCMQdn2xy13kt2+O6inslCqO82PSdl33o+E4lyPY/bG5svcWl2DnSQS6sg
         tc5fpAs/Lt8OzeMN8dIRBPOqWxRIUOsYsKOl3ng2Dm92Aemv3OdggziaUxGMx4Y75mqZ
         SwKLx/me7qLgLHnFZdUMps5+zmozb40DoVaHnjMKneYLO9U+tpbxrQSlQ4gQRehAeRZI
         HF4hOTp6vwmNe9zTgccsw2U2b9/LSqcSS38rFHMQkxbIRHDvAO75aQsOq+X9W9eFue+4
         n1rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798433848; x=1799038648;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=b5TmgGQkGEM/RwC+xQVeKM1Qoz9XK/wUzhQNPIAhgLs=;
        b=Qbkdbl0tUoXx4UjTQvY2fsXyvJBOnEhDMacO+d/npyYyqJEnnCUui0XJvnsj1WjcGB
         LsUtqfTVA6ogHp1zzCiWjhkPYga08ELkPNfy7VkP+OC1Y7hLE2dy0JX86YNBgWac1SrB
         8Sdj/DRDQnsh3g/wgbwci2whkoiuulgeI54Yws3sw2I6Uk9KBvKHRo18IxXnacgjR/zv
         6FP3NzQ+LeBx8mt9JuZMOOXPhKpqet42+hWQ7GnttNBNFvACU+k+eOgraBGUlm3QxKKm
         dQAGgdGYm/aOySjcsIG0IuD6iYjctCQAwdHG6ScanUAflnoHZAam4tWTcrpdIquUQboe
         b9Lw==
X-Forwarded-Encrypted: i=1; AL+hErEC2jL4hDh+yau98alSId1Fu9+ApSi7hwOgdBDcJ8A9iTd2IrvaMzjnTVtfdzn881DtwbQetVRZOG4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfY+AXykSztPLn9IOu34wtJUOeICsz0GhAhF7J/J9mb+n1aDba
	sLEahJ1pkaj/Kxk3hWpVnXnRafk2S9eL29vPjDMRdMosV08V5tEjcpldRpOYIWJGfGzvyXJK2XN
	IL/aJE+5X3Dc9yl9yQjW4+FuTaC3iR/U60VEmW9nf5MsuPmdwWfkbvF8cW3OagxE=
X-Gm-Gg: AZFdTZc+SsChE+uPehZkgCoRbwJdJkbIPJg1hbA4FWDbZfFSvvaauQPZX4tvEjm7BDF
	fFCXvsol9o2eATPt/oAzPGNwRa4N0zuvveWZMJcqEfdkulNor81yjxrfZysjvq0tcwVWOC23C3v
	hZHxtf7PoP6oS1EbF5+Ocrx7EbJLA8/pJ5VnfF/sylKMp0RgmUxM4QCnQHQ+urKbbSIKse/aZra
	OPl34iPFD+lkoyJAUFL59w5w8/vY2EtehpN1/uRfpOlJ6CPENG8xZrMi+jNZedlNgAQ260s6m86
	Cz/gVvtYFBEvFzug1SrfnKXx1oB2/yIxqOpzBoXFDKrEh6GrG14JtxsvNg0PtkH8dnPBp31Ul7+
	2nCG4iqHZeUKu4c2OkAlZ1kBYs0J7HpSeaiJ29z0pBnKOAc+o5NB7UKJ1/cFFQvM/ng8V7MKCQU
	mqHxkWY0efE4I6IH5dRqydPh3Af/+UiGmlZMoOIGsldshvcNuOX/su34+mS3SWg03ht/fkHfzU
X-Received: by 2002:a05:6a00:1826:b0:8f2:2617:d689 with SMTP id d2e1a72fcca58-8f274d9d7b1mr14982721b3a.32.1798433847964;
        Sun, 27 Dec 2026 20:57:27 -0800 (PST)
X-Received: by 2002:a05:6a00:1826:b0:8f2:2617:d689 with SMTP id d2e1a72fcca58-8f274d9d7b1mr14982701b3a.32.1798433847429;
        Sun, 27 Dec 2026 20:57:27 -0800 (PST)
Received: from hu-lmr-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm18995050b3a.10.2026.12.27.20.57.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 20:57:27 -0800 (PST)
From: Lokanadha M R <lokanadha.r@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 10:26:49 +0530
Subject: [PATCH v3] PCI/portdrv: Don't clear bus mastering enabled before
 probe
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-portdrv-keep-bus-master-v3-1-92af953ba2cd@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIABDsMWsC/4WNQQ6CMBBFr0K6tqQtBYIr72FcQDuVqlDsQKMh3
 N2CGxcaN5O85M97M0HwFpDsk5l4CBat6yNku4Sotu7PQK2OTAQTBRe8pIPzo/aBXgEG2kxIuxp
 H8LTJNGOmFDIzksTvwYOxj818PL0Zp+YCalx166K1ODr/3NKBr7v/lcApp8CqsgChdFbxg0NM7
 1N9U67r0njIGgviQyf4b52IOpnnnOVGG8maL7plWV4ZnGjQJgEAAA==
X-Change-ID: 20261217-portdrv-keep-bus-master-b3d00f7243f4
To: Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>,
        Brian Norris <briannorris@chromium.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>, linux-pci@vger.kernel.org,
        venkata.kakani@oss.qualcomm.com, ganapatrao.kulkarni@oss.qualcomm.com,
        trilok.soni@oss.qualcomm.com, jonathan.cameron@oss.qualcomm.com,
        ashok.raj@oss.qualcomm.com, rathodpriyank@google.com,
        Lokanadha M R <lokanadha.r@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798433843; l=4103;
 i=lokanadha.r@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=6idc0+aQQWVF9SLAjpahU62VwXD7ucRmgRpsfebuJQs=;
 b=fO5ME68oePDYPQThXKEvOuI9/FHIP3kF6iTPwtap68eA+6rxdOMnBRFmbIgmbzOSlavTSEgdz
 YnqbyJHK3AZDAII080Y8gUxVed+EBPZkRzYv32DsuRKfp/PK8rD7wYv
X-Developer-Key: i=lokanadha.r@oss.qualcomm.com; a=ed25519;
 pk=hejqui6C44ATGn7yYfvsuGroznJDvX60SUDAMGS7OxQ=
X-Proofpoint-ORIG-GUID: CPVAfBF6scbFhgXJyw1-sZAV8zB2xWgU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAxOCBTYWx0ZWRfX61TjCF2gp2H1
 RAyzB5jjDLKRsFktv8iwzgcJl1VG83TicnBZw2+jY+o7WIEF+eGqblBsPWF1T7ljDxGXhSiM3gI
 udV6Bp0RQwhmmmduxlxcc/VhULT7EibpUN9SR7eW/REbsm1+oLCVI10BbnoiL3z8cFit7TeZXnY
 htQu4bhSVvTHpHGSRfcpQVo4nsAZ+UQcRHj5cX8I4kzJmvg32tbQnD2cjJWGTbk8fg7OsoSwa9s
 cx6rlHAIcekwcmENLIkN/YLTLL9uonnZCXa8C60oI6DZVNq71tNHE3JS5aBMvRNyEtSVu7vVGJS
 4+r8JFAKLc92FgctppG6wy1ZFrFHvjqA5eXPKpzfeRPaMQTfDIBO1Yae+A1X4UxrQXte5BA+89p
 Y5hHIdtX2bWYfoRlae0z1Py5mTOdJ2zOAErR/uLVkAmOBLl+KlKZoN0NHTv+FqQTNWh3K0xHXXS
 dmvWC+eZ9By6AGP3z1Q==
X-Proofpoint-GUID: CPVAfBF6scbFhgXJyw1-sZAV8zB2xWgU
X-Authority-Analysis: v=2.4 cv=CrEq4X4D c=1 sm=1 tr=0 ts=6b31ec39 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=88mNM_zJXoxOoFJtRNkA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAxOCBTYWx0ZWRfX2VcyOIK9paR3
 6jLASRWGw70/24SaCdfOPYOPOPj2H59JkdjbL5mLntyMntBfpuhwPJdRAUn8rEr4WNLiXCRUuqC
 44dqhO8uv6WjyC9GVcehyqQwv2vmp5c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 clxscore=1015 malwarescore=0
 spamscore=0 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280018

Since commit 834171efeeff ("PCI/portdrv: Allow probing even without
child services"), pcie_port_device_register() calls pci_clear_master()
when a port ends up with no services.  Before that commit, the same path
called pci_disable_device() and failed the probe.  pci_disable_device()
clears Bus Master only when the enable count drops to zero.

On a Root Port or Switch Downstream Port, Bus Master Enable controls
forwarding of Memory Requests from the secondary side upstream.  When it
is clear, the port handles them as Unsupported Requests.  Clearing it
breaks DMA for every device below the port, not only MSI from the port
itself.

Bus mastering may already be enabled when portdrv probes the port.
pci_enable_device() on a downstream device calls pci_enable_bridge() for
the bridges above it, which enables each bridge and sets Bus Master.
Usually portdrv binds first, and the later pci_enable_bridge() sets Bus
Master again.  But if the port's probe is deferred, e.g. because the
port is behind an IOMMU whose driver has not registered yet, the probe
is retried after drivers for devices below the port have bound.
portdrv then clears Bus Master under a running device, and nothing sets
it again.

Seen on an arm64 ACPI system with Root Ports behind an SMMUv3 and no
port service interrupts.  The AHCI controller below a port can no longer
fetch its commands, and IDENTIFY times out:

  ata2.00: qc timeout after 5000 msecs (cmd 0xec)
  ata2.00: failed to IDENTIFY (I/O error, err_mask=0x4)

Check whether Bus Master is already enabled before calling
pci_set_master(), and clear it in the no-services path only if it was
not, so the port undoes only what it set itself.

Fixes: 834171efeeff ("PCI/portdrv: Allow probing even without child services")
Suggested-by: Manivannan Sadhasivam <mani@kernel.org>
Signed-off-by: Lokanadha M R <lokanadha.r@oss.qualcomm.com>
---
Changes in v3:
- Go back to the v1 approach of clearing Bus Master only if this
  function enabled it, but read PCI_COMMAND instead of relying on
  dev->is_busmaster.
- Link to v2: https://lore.kernel.org/all/20261221-portdrv-keep-bus-master-v2-1-455105fdf40b@oss.qualcomm.com/

Changes in v2:
- Don't snapshot dev->is_busmaster; instead call pci_set_master() only
  after pcie_init_service_irqs() succeeds and drop pci_clear_master()
  from this path.
- Link to v1: https://lore.kernel.org/all/20261217-portdrv-keep-bus-master-v1-1-e0976e2cd391@oss.qualcomm.com/
---
 drivers/pci/pcie/portdrv.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/pci/pcie/portdrv.c b/drivers/pci/pcie/portdrv.c
index f1beb440a3dc..7f656e041202 100644
--- a/drivers/pci/pcie/portdrv.c
+++ b/drivers/pci/pcie/portdrv.c
@@ -327,6 +327,8 @@ static int pcie_port_device_register(struct pci_dev *dev)
 {
 	int irqs[PCIE_PORT_DEVICE_MAXSERVICES];
 	int status, capabilities, i;
+	u16 cmd;
+	bool bme_set;
 
 	/* Enable PCI Express port device */
 	status = pci_enable_device(dev);
@@ -338,7 +340,10 @@ static int pcie_port_device_register(struct pci_dev *dev)
 	if (!capabilities)
 		return 0;
 
+	pci_read_config_word(dev, PCI_COMMAND, &cmd);
+	bme_set = cmd & PCI_COMMAND_MASTER;
 	pci_set_master(dev);
+
 	/*
 	 * Initialize service irqs. Don't use service devices that
 	 * require interrupts if there is no way to generate them.
@@ -364,12 +369,14 @@ static int pcie_port_device_register(struct pci_dev *dev)
 
 out:
 	/*
-	 * With no child services, we shouldn't need bus mastering or any IRQ
-	 * vectors we allocated.
+	 * With no child services, we shouldn't need any IRQ vectors we
+	 * allocated. Clear bus mastering only if it wasn't already enabled
+	 * before probe.
 	 */
 	if (!capabilities) {
 		pci_free_irq_vectors(dev);
-		pci_clear_master(dev);
+		if (!bme_set)
+			pci_clear_master(dev);
 	}
 
 	return 0;

---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261217-portdrv-keep-bus-master-b3d00f7243f4

Best regards,
--  
Lokanadha M R <lokanadha.r@oss.qualcomm.com>

