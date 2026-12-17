Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797473732;
	b=y58sWNATNKifZljtgrK0AEG4cVEJ9B0kPSQX6S4vaGYyQIGcZPLV5vX025ZGC3J1b2uC
	 e92gHKkIzvXXA20zipfPvnaaTLNdHjYcPX4HDBuBfMc4sfmD/zZrn6xd/ZzdTItSAIZVA
	 J1uvQ5x+vsTQ78QRQajG1G3VFxaeYQA1zXPy9uypAFB6ORw4k+2xFyLphdReWeAfhsnah
	 t87U0PY2XaBRrEERl0Q+y/73iBXafpdIneF/YjAuTkp91WCsJ2K6t6TfFL4/e9HmIfJEB
	 tunaKJ9XQciKamaYQBL6s84KQDtNTCez+igpTJxbLBossjSQQiCWXepJQfNwroV+r2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797473732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Ewb9MB6NiUt1G5JIupfpA6yFoUSp6ReL7Gt7igFX8G4=;
	b=Cd8sB4E1Q5OrsPxrWQaRPPbXGmZYuR3Px2N75kAQiaKiV/yhrLgyTG6QVzpnkHZIt19T
	 MVTbEbiaTLFf/y+OIfvFCubVIHFCI24kTpzdxChU67voowx5X2e33l1OHGqRccGhs1Hxy
	 OmVfWQcjqjCcuS+CZ18TtRaBolybQtSWmYZ0xgEofbXmjQtbdPZtCTW6FAtzVjEYYe77J
	 zb84IL9XmHG8eqtqnOapVe+UjPUrGrILRoeb7mHdABgUpCpDjp5/IahVbXgWbQx01dZMc
	 97VLJ81CHjaeRFcWbxokO2wALJL2i6PZXDxEWXFklad7J3XeVJILChD2idWgGmuUKIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="oYC9B8c/";
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86930606A31D
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 02:15:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86930606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oYC9B8c/
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0a5868265so2451795ad.1
        for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 18:15:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797473731; x=1798078531; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ewb9MB6NiUt1G5JIupfpA6yFoUSp6ReL7Gt7igFX8G4=;
        b=oYC9B8c/g2lkIerNjCoRI9o+19w+eVD7AYzQO+kd0QIJKCsv5N3Kf4khPwbEU3pzVK
         sJ5HG385vA5+8DaLcJvXi7tQvYgXeXIBKRx/Tl9l+3hi7VN2N9iGAHDEy+L3wzw7qa/Z
         REOGHaGChR/44zHauD8UDJD8cORFDncmyRRT3LrldRjmK6hQc25tjaMG8YdksctnS9sn
         y8NlWdm6/yfShqom/Iz4Db3L30msIQ1P9chubW1ylVWxscDugPG8RitYKupp99l2XCsi
         XRYHc4MOblZPw1rSLk0Q/zif1Y74SufpvXEdY98U5L6yoNQCWw6pUatYZhMCH1wOvNga
         2PYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797473731; x=1798078531;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ewb9MB6NiUt1G5JIupfpA6yFoUSp6ReL7Gt7igFX8G4=;
        b=GRRHXLpfjVtjtIWMKy6Vv8uZVsRageitFYk/NmEG5FW9Eoy3tUfBmp+2sJ1MRKCRDE
         zKY9zDkJ+ZHZdM+KLFroscQhnubP0xkkYG9AD3VN1bQMr0kaXuG5y+5ofjZvVhsBPwNC
         EU0DTHdFHynT4QrQpmg6CPDtNkVYNvegIXnxDHQex7oEu3VbSnaMnHYqnMWthgQnjJc5
         Egg11AueV2S8RPmqZt/M9TAEcegF5xTGag5/m5kBOPyf6ts6OkxeqecXnGTeeraj3Izk
         oX/P00D4t2jkOo7zG1dePIyvXbyhTrLJ/e3049sPrCZ4n2f5urtOjI2YC3bJr2RVrNih
         uh0w==
X-Forwarded-Encrypted: i=1; AL+hErGLueocmw7wV4OaeCcm8lhhSXYcipxvd+eWPlJsuM+jY3wsOl1C5NCErisNOHPvoj948wOWK5KUrKw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVKtieu7d2APoMKFYAf/q4uT88s41Ymn45vTUCgBQ/00Zt2/N1
	lEHDbSNwLnuUEXbWO/MCbr3NChpo2zByi7ZhSD5ad9dV+f6MKZeZoDyZZAlc46q3+LbWT2Bzb+9
	+q8ihqA9xD3Im8Q6scrSdVZr6u4TkoSHlUg==
X-Received: from ploq3.prod.google.com ([2002:a17:903:1aa3:b0:2f4:9e50:37f4])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:d551:b0:2e9:7dda:bfc7 with SMTP id d9443c01a7336-2f548cad6abmr2983975ad.66.1797473730734;
 Wed, 16 Dec 2026 18:15:30 -0800 (PST)
Date: Thu, 17 Dec 2026 02:15:30 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217021529.2588799-2-rathodpriyank@google.com>
Subject: [PATCH] PCI/DPC: Don't inherit firmware ERR_COR signaling settings
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: Mahesh J Salgaonkar <mahesh@linux.ibm.com>, "Oliver O'Halloran" <oohall@gmail.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
Content-Type: text/plain; charset="UTF-8"

dpc_enable() preserves all DPC Control bits other than DPC Trigger
Enable and DPC Interrupt Enable, so ERR_COR signaling configured by
firmware stays in effect after the OS takes control of DPC:

- If DPC ERR_COR Enable is Set, and either Correctable Error Reporting
  Enable in Device Control or DPC SIG_SFW Enable is Set, the port sends
  an ERR_COR Message each time DPC is triggered (PCIe r7.0 sec
  6.2.11.2).  DPC SIG_SFW Enable alone sends nothing; it is an
  alternative to Correctable Error Reporting Enable for gating DPC and
  DL_Active ERR_COR signaling (sec 7.9.14.3, Table 7-281).
- If DL_Active ERR_COR Enable is Set, and either Correctable Error
  Reporting Enable or DPC SIG_SFW Enable is Set, the port sends an
  ERR_COR Message each time the Link transitions to DL_Active (sec
  6.2.11.5).

The kernel uses DPC interrupts (and Data Link Layer State Changed
interrupts) and doesn't use these Messages.  DPC and DL_Active ERR_COR
signaling do not Set Correctable Error Detected, so AER logs them
without any associated error status.  The spec recommends that operating
systems use interrupts and describes ERR_COR signaling as primarily
intended for firmware.

Define the three DPC Control register bits used for ERR_COR signaling
(PCI_EXP_DPC_CTL_ERR_COR, PCI_EXP_DPC_CTL_DL_ACTIVE, and
PCI_EXP_DPC_CTL_SIG_SFW; PCIe r7.0 sec 7.9.14.3, Table 7-281) and clear
them in dpc_enable().  Clearing these bits is safe even when the
corresponding optional capabilities are not implemented, as their
default value is 0b.  This is a policy change: DPC Completion Control
and Poisoned TLP Egress Blocking Enable are left unchanged, and firmware
that handles DPC itself via EDR is unaffected because dpc_enable() is
only used when the OS controls DPC natively.

Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---

I've seen firmware leave DPC ERR_COR Enable set on a Switch Downstream
Port, so AER logged a correctable error on every DPC trigger with no
matching status.

 drivers/pci/pcie/dpc.c        | 8 +++++++-
 include/uapi/linux/pci_regs.h | 3 +++
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/pcie/dpc.c b/drivers/pci/pcie/dpc.c
index e030811a43c7..3d936615d007 100644
--- a/drivers/pci/pcie/dpc.c
+++ b/drivers/pci/pcie/dpc.c
@@ -461,7 +461,13 @@ static void dpc_enable(struct pcie_device *dev)
 			      PCI_EXP_DPC_STATUS_INTERRUPT);
 
 	pci_read_config_word(pdev, dpc + PCI_EXP_DPC_CTL, &ctl);
-	ctl &= ~PCI_EXP_DPC_CTL_EN_MASK;
+	/*
+	 * DPC events are signaled with DPC interrupts.  Disable ERR_COR
+	 * signaling of DPC and DL_Active events, which firmware may have
+	 * enabled but the kernel doesn't use.
+	 */
+	ctl &= ~(PCI_EXP_DPC_CTL_EN_MASK | PCI_EXP_DPC_CTL_ERR_COR |
+		 PCI_EXP_DPC_CTL_DL_ACTIVE | PCI_EXP_DPC_CTL_SIG_SFW);
 	ctl |= PCI_EXP_DPC_CTL_EN_FATAL | PCI_EXP_DPC_CTL_INT_EN;
 	pci_write_config_word(pdev, dpc + PCI_EXP_DPC_CTL, ctl);
 }
diff --git a/include/uapi/linux/pci_regs.h b/include/uapi/linux/pci_regs.h
index facaa324bd86..e9bf7f4d7594 100644
--- a/include/uapi/linux/pci_regs.h
+++ b/include/uapi/linux/pci_regs.h
@@ -1092,6 +1092,9 @@
 #define  PCI_EXP_DPC_CTL_EN_FATAL	0x0001	/* Enable trigger on ERR_FATAL message */
 #define  PCI_EXP_DPC_CTL_EN_NONFATAL	0x0002	/* Enable trigger on ERR_NONFATAL message */
 #define  PCI_EXP_DPC_CTL_INT_EN		0x0008	/* DPC Interrupt Enable */
+#define  PCI_EXP_DPC_CTL_ERR_COR	0x0010	/* DPC ERR_COR Enable */
+#define  PCI_EXP_DPC_CTL_DL_ACTIVE	0x0080	/* DL_Active ERR_COR Enable */
+#define  PCI_EXP_DPC_CTL_SIG_SFW	0x0100	/* DPC SIG_SFW Enable */
 
 #define PCI_EXP_DPC_STATUS		0x08	/* DPC Status */
 #define  PCI_EXP_DPC_STATUS_TRIGGER	    0x0001 /* Trigger Status */

base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e
