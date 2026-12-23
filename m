Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033998;
	b=APVeUjqh6XaaRCf3KLf+C4clbrMBqAEMMrfkyRWR5qz69j5o0FgPOqHCK22SFXsOty7U
	 iO699TLnnLEp5EtVi5wz5cPHz1hVXDK76LTSgWTERIAvmL6ImR2dBam8KkcWWsTlqLoo9
	 QQrHhN2deHBRdOHAca8pM2FUfE9FcYUz/VbiCVPownsIDzk0WNZrhguBYFSrPpRkIrAyn
	 sgN78/45lfpGH+QKzGcMg8XTWEq4G2gHNkqVXolgCh77x5dFN5N84zcvwF6hbgntVbElb
	 mv7eJIvViqCyvzELAvz2WXXlw4z54b3D2uQjXro2fLhQUy8fE/t3omba73uSjWdynmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033998;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer;
	bh=WoxHdhDkVzXBWNEFg/iF7AlncMIwoPt1QO5HaXShZrs=;
	b=BDSyzzpaPyhzDum7T7x8+gipF5/k4E8koFkpLdUFHxDtzinNHv4SIawz7IDlhjUndKzA
	 Buc7MHIwbgZtBlTMhqYHIa12poGPjOMlKgtTHPmQDnwgL3fgui8K3drQ43CJuP7F1s7Dk
	 TC0FXyPiJ1ydC7E18tg6T11AUx4JQHHSYrTzaCX918OAkZfWu5R8EGCP/jU3kos611RKm
	 h87xZuZQ/yN1O1rDR0/VknYHogPeYgUPBQBopYAARM9hU1gZ0TgDf5u8R4C/xkD8XpUlX
	 i5M/G6ASRpVBQQhzrNKXKCrYLd7/ZLEZnLOWSnztgyklWwT2oPzUvFdaHshx2/oqirg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nMXkGoXG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89C5D606A31A;
	Wed, 23 Dec 2026 13:53:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nMXkGoXG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E72981F000D9;
	Wed, 23 Dec 2026 13:53:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798033998;
	bh=WoxHdhDkVzXBWNEFg/iF7AlncMIwoPt1QO5HaXShZrs=;
	h=From:Subject:Date:To:Cc;
	b=nMXkGoXGNM7exhohw3vu6lC5NIxPpiMj75WCpDfocWks7DDzrVrX8iKCsp1aKrn1A
	 y8Is99GOav4QTQLKRLjsUyYeXKFJ2NPA8lWumFHzAS1LVjLBYnnDlvKtPeRUAIuVQX
	 rKa+1HpiypSGpvR5/XCe0kZDFQVV2ZsjnMZH6NDb/xBvSslxtLsPb9r5A+8yz6Xm/n
	 xFX/AqnFzQUE41IoBplTw1T4YsCO1tF/f7pIsALW6gy4ExSwIL3Bxzg/fMN05EmYnC
	 R/KKysWtfnFf4jhRwpXSuUBHqP5c+pRyXczg8KXz5QWkNLXOBPFg+RKS1xb9IlgEg8
	 5kETjEVELO2bw==
From: "Mario Limonciello (AMD)" <superm1@kernel.org>
Subject: [PATCH 0/2] PCI: Disable PME IRQ in D3 on AMD USB4 tunneled Root
 Ports
Date: Wed, 23 Dec 2026 07:53:02 -0600
Message-Id: <20261223-amd-usb4-rp-no-msi-v1-0-edf94f443358@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqEMAxA4atI1gba+AN6FXFhNWoEqzTjIIh3n
 zouv8V7FygHYYU6uSDwV1Q2H2HTBPq58xOjDNFAhkpLRNitAx7qcgw7+g1XFayszZ3hImNTQQz
 3wKOc/2nTvtbDLdx/nhPc9w8a23+CdgAAAA==
X-Change-ID: 20261222-amd-usb4-rp-no-msi-9114b0e53e09
To: Bjorn Helgaas <bhelgaas@google.com>, westeri@kernel.org
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, 
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, linux-pci@vger.kernel.org, 
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Freeman Z <SHD-ISAC@outlook.com>, Aico <igotmysoul@gmail.com>, 
 Marco Sousa <marcomsousa@gmail.com>, Joe Curzone <jcurzone@gmail.com>, 
 "Mario Limonciello (AMD)" <superm1@kernel.org>
X-Mailer: b4 0.16.0

On some AMD platforms, a runtime-suspended Root Port used for USB4 PCIe
tunneling cannot deliver its own PME as an MSI: the platform returns
Unsupported Request for the MSI write while the Root Port is in D3hot.  The
UR triggers DPC, which disables the tunneled link, so a device hot-plugged
in this state never enumerates.

The firmware also signals the same wake as an ACPI GPE that does
Notify(Device Wake) on the Root Port, and that path works.  These Root
Ports have no INTx pin, so MSI can't be turned off without breaking
pciehp, and disabling native PCIe PME permanently would drop in-band
PM_PME from downstream tunneled devices while the Root Port stays in D0.

Instead, keep native PCIe PME enabled in D0 and disable PME Interrupt
Enable (and clear PCI_EXP_RTSTA_PME) while the Root Port is suspended in
D3, re-enabling it on resume.  Also clear pme_poll on these Root Ports to
avoid 1s polling in D3hot before the first ACPI wake.

Patch 1 adds a per-device no_d3_pme_irq flag and runtime PM callbacks to
pcie_pme so a quirk can disable PME interrupts while suspended while
keeping native PME active in D0.  Patch 2 sets no_d3_pme_irq and clears
pme_poll for AMD Root Ports with a "usb4-host-interface" property.

Changes in v2:
- Drop the patch moving PCI_CLASS_SERIAL_USB_USB4 to pci_ids.h; trust the
  "usb4-host-interface" ACPI property on AMD Root Ports directly.
- Keep PCIE_PORT_SERVICE_PME enabled in D0 so in-band PM_PME from
  downstream tunneled devices still works; disable PMEIE only while
  suspended (runtime suspend and system suspend) instead of permanently.
- Clear PCI_EXP_RTSTA_PME on suspend and resume (including runtime PM) so
  ACPI runtime wakeup is not blocked by stale Root PME Status.
- Clear pme_poll on matched AMD USB4 tunneled Root Ports to avoid 1s
  polling in D3hot before the first ACPI wake.

---
Mario Limonciello (AMD) (2):
      PCI/PME: Allow quirks to disable PME interrupts while suspended
      x86/PCI: Disable PME IRQ in D3 on AMD USB4 tunneled Root Ports

 arch/x86/pci/fixup.c   | 27 +++++++++++++++++++++++++++
 drivers/pci/pcie/pme.c | 49 ++++++++++++++++++++++++++++++++++++++++++++++---
 include/linux/pci.h    |  1 +
 3 files changed, 74 insertions(+), 3 deletions(-)
---
base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
change-id: 20261222-amd-usb4-rp-no-msi-9114b0e53e09

Best regards,
--  
Mario Limonciello <superm1@kernel.org>

